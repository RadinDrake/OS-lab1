// Console input and output.
// Input is from the keyboard or serial port.
// Output is written to the screen and serial port.

#include "types.h"
#include "defs.h"
#include "param.h"
#include "traps.h"
#include "spinlock.h"
#include "sleeplock.h"
#include "fs.h"
#include "file.h"
#include "memlayout.h"
#include "mmu.h"
#include "proc.h"
#include "x86.h"

static void consputc(int);

static int panicked = 0;

static struct {
  struct spinlock lock;
  int locking;
} cons;

static void
printint(int xx, int base, int sign)
{
  static char digits[] = "0123456789abcdef";
  char buf[16];
  int i;
  uint x;

  if(sign && (sign = xx < 0))
    x = -xx;
  else
    x = xx;

  i = 0;
  do{
    buf[i++] = digits[x % base];
  }while((x /= base) != 0);

  if(sign)
    buf[i++] = '-';

  while(--i >= 0)
    consputc(buf[i]);
}
//PAGEBREAK: 50

// Print to the console. only understands %d, %x, %p, %s.
void
cprintf(char *fmt, ...)
{
  int i, c, locking;
  uint *argp;
  char *s;

  locking = cons.locking;
  if(locking)
    acquire(&cons.lock);

  if (fmt == 0)
    panic("null fmt");

  argp = (uint*)(void*)(&fmt + 1);
  for(i = 0; (c = fmt[i] & 0xff) != 0; i++){
    if(c != '%'){
      consputc(c);
      continue;
    }
    c = fmt[++i] & 0xff;
    if(c == 0)
      break;
    switch(c){
    case 'd':
      printint(*argp++, 10, 1);
      break;
    case 'x':
    case 'p':
      printint(*argp++, 16, 0);
      break;
    case 's':
      if((s = (char*)*argp++) == 0)
        s = "(null)";
      for(; *s; s++)
        consputc(*s);
      break;
    case '%':
      consputc('%');
      break;
    default:
      // Print unknown % sequence to draw attention.
      consputc('%');
      consputc(c);
      break;
    }
  }

  if(locking)
    release(&cons.lock);
}

void
panic(char *s)
{
  int i;
  uint pcs[10];

  cli();
  cons.locking = 0;
  // use lapiccpunum so that we can call panic from mycpu()
  cprintf("lapicid %d: panic: ", lapicid());
  cprintf(s);
  cprintf("\n");
  getcallerpcs(&s, pcs);
  for(i=0; i<10; i++)
    cprintf(" %p", pcs[i]);
  panicked = 1; // freeze other CPU
  for(;;)
    ;
}

//PAGEBREAK: 50
#define BACKSPACE 0x100
#define CRTPORT 0x3d4
static ushort *crt = (ushort*)P2V(0xb8000);  // CGA memory

static void
cgaputc(int c)
{
  int pos;

  // Cursor position: col + 80*row.
  outb(CRTPORT, 14);
  pos = inb(CRTPORT+1) << 8;
  outb(CRTPORT, 15);
  pos |= inb(CRTPORT+1);

  if(c == '\n')
    pos += 80 - pos%80;
  else if(c == BACKSPACE){
    if(pos > 0) --pos;
  } else
    crt[pos++] = (c&0xff) | 0x0700;  // black on white

  if(pos < 0 || pos > 25*80)
    panic("pos under/overflow");

  if((pos/80) >= 24){  // Scroll up.
    memmove(crt, crt+80, sizeof(crt[0])*23*80);
    pos -= 80;
    memset(crt+pos, 0, sizeof(crt[0])*(24*80 - pos));
  }

  outb(CRTPORT, 14);
  outb(CRTPORT+1, pos>>8);
  outb(CRTPORT, 15);
  outb(CRTPORT+1, pos);
  crt[pos] = ' ' | 0x0700;
}

void
consputc(int c)
{
  if(panicked){
    cli();
    for(;;)
      ;
  }

  if(c == BACKSPACE){
    uartputc('\b'); uartputc(' '); uartputc('\b');
  } else
    uartputc(c);
  cgaputc(c);
}

#define INPUT_BUF 128

struct {
  char buf[INPUT_BUF];
  uint r;  // Read index
  uint w;  // Write index
  uint e;  // End of edited text
  uint c;  // Cursor position
} input;

#define C(x)  ((x)-'@')  // Control-x
#define KEY_LF  0xE4
#define KEY_RT  0xE5

// Move the hardware cursor left without erasing text.
static void
cursorleft(int n)
{
  int pos;
  int i;

  for(i = 0; i < n; i++)
    uartputc('\b');

  outb(CRTPORT, 14);
  pos = inb(CRTPORT+1) << 8;
  outb(CRTPORT, 15);
  pos |= inb(CRTPORT+1);

  if(pos >= n)
    pos -= n;
  else
    pos = 0;

  outb(CRTPORT, 14);
  outb(CRTPORT+1, pos >> 8);
  outb(CRTPORT, 15);
  outb(CRTPORT+1, pos);
}

// Redraw the text from the cursor to the end.
static void
redraw_tail(void)
{
  uint i;

  for(i = input.c; i < input.e; i++)
    consputc(input.buf[i % INPUT_BUF]);

  // Erase the old last character if necessary.
  consputc(' ');

  // Return to the logical cursor position.
  cursorleft(input.e - input.c + 1);
}

// Insert a character at the cursor position.
static void
insertchar(int ch)
{
  uint i;

  for(i = input.e; i > input.c; i--)
    input.buf[i % INPUT_BUF] =
      input.buf[(i - 1) % INPUT_BUF];

  input.buf[input.c % INPUT_BUF] = ch;
  input.e++;
  input.c++;

  consputc(ch);

  if(ch == '\n' || ch == C('D')){
    input.w = input.e;
    wakeup(&input.r);
  } else {
    redraw_tail();

    if(input.e == input.r + INPUT_BUF){
      input.w = input.e;
      wakeup(&input.r);
    }
  }
}

// Delete the character immediately before the cursor.
static void
delete_before_cursor(void)
{
  uint i;

  if(input.c <= input.w)
    return;

  for(i = input.c - 1; i < input.e - 1; i++)
    input.buf[i % INPUT_BUF] =
      input.buf[(i + 1) % INPUT_BUF];

  input.e--;
  input.c--;

  cursorleft(1);
  redraw_tail();
}

void
cursorright(int n)
{
  ushort pos;

  while(n-- > 0){
    outb(CRTPORT, 14);
    pos = inb(CRTPORT + 1) << 8;
    outb(CRTPORT, 15);
    pos |= inb(CRTPORT + 1);

    pos++;

    outb(CRTPORT, 14);
    outb(CRTPORT + 1, pos >> 8);
    outb(CRTPORT, 15);
    outb(CRTPORT + 1, pos);
  }
}

void
consoleintr(int (*getc)(void))
{
  int c, doprocdump = 0;

  acquire(&cons.lock);

  while((c = getc()) >= 0){
    switch(c){

    case C('P'):
      doprocdump = 1;
      break;

    // Ctrl+Q: move to beginning of current line.
    case C('Q'):
      cursorleft(input.c - input.w);
      input.c = input.w;
      break;

    // Ctrl+E: move to end of current line.
    case C('E'):
      while(input.c < input.e){
        consputc(input.buf[input.c % INPUT_BUF]);
        input.c++;
      }
      break;

    // Left arrow.
    case KEY_LF:
      if(input.c > input.w){
        cursorleft(1);
        input.c--;
      }
      break;

    // Right arrow.
    case KEY_RT:
      if(input.c < input.e){
        cursorright(1);
        input.c++;
      }
      break;

    // Ctrl+U: clear the current input line.
    case C('U'):
      while(input.c < input.e){
        consputc(input.buf[input.c % INPUT_BUF]);
        input.c++;
      }
      while(input.c > input.w)
        delete_before_cursor();
      break;

    // Backspace.
    case C('H'):
    case '\x7f':
      delete_before_cursor();
      break;

    default:
      if(c != 0 && input.e - input.r < INPUT_BUF){
        c = (c == '\r') ? '\n' : c;

        // Enter and Ctrl+D finish the current line
        // at its end, not in the middle.
        if(c == '\n' || c == C('D')){
          while(input.c < input.e){
            consputc(input.buf[input.c % INPUT_BUF]);
            input.c++;
          }
        }

        insertchar(c);
      }
      break;
    }
  }

  release(&cons.lock);

  if(doprocdump)
    procdump();
}

int
consoleread(struct inode *ip, char *dst, int n)
{
  uint target;
  int c;

  iunlock(ip);
  target = n;
  acquire(&cons.lock);
  while(n > 0){
    while(input.r == input.w){
      if(myproc()->killed){
        release(&cons.lock);
        ilock(ip);
        return -1;
      }
      sleep(&input.r, &cons.lock);
    }
    c = input.buf[input.r++ % INPUT_BUF];
    if(c == C('D')){  // EOF
      if(n < target){
        // Save ^D for next time, to make sure
        // caller gets a 0-byte result.
        input.r--;
      }
      break;
    }
    *dst++ = c;
    --n;
    if(c == '\n')
      break;
  }
  release(&cons.lock);
  ilock(ip);

  return target - n;
}

int
consolewrite(struct inode *ip, char *buf, int n)
{
  int i;

  iunlock(ip);
  acquire(&cons.lock);
  for(i = 0; i < n; i++)
    consputc(buf[i] & 0xff);
  release(&cons.lock);
  ilock(ip);

  return n;
}

void
consoleinit(void)
{
  initlock(&cons.lock, "console");

  devsw[CONSOLE].write = consolewrite;
  devsw[CONSOLE].read = consoleread;
  cons.locking = 1;

  ioapicenable(IRQ_KBD, 0);
}

