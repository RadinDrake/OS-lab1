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

// Selection modes.
#define SEL_NONE      0   // normal mode
#define SEL_SELECTING 1   // after first Ctrl+I: anchor set, cursor moving
#define SEL_SELECTED  2   // after second Ctrl+I: range [sa, sb) is fixed

struct {
  char buf[INPUT_BUF];
  uint r;  // Read index
  uint w;  // Write index
  uint e;  // End of edited text
  uint c;  // Cursor position (always w <= c <= e)

  int selmode;  // SEL_NONE / SEL_SELECTING / SEL_SELECTED
  uint sa;      // first selection point (anchor)
  uint sb;      // second selection point (valid in SEL_SELECTED)
} input;

// Clipboard (copy buffer). Lines never exceed INPUT_BUF characters.
static char clip[INPUT_BUF];
static uint cliplen = 0;

#define C(x)  ((x)-'@')  // Control-x
#define KEY_LF  0xE4
#define KEY_RT  0xE5

#define HL_ATTR   0x7000  // black on grey: selected text
#define NORM_ATTR 0x0700  // grey on black: normal text

// Move the hardware cursor left without erasing text.
static void
cursorleft(int n)
{
  int pos;

  outb(CRTPORT, 14);
  pos = inb(CRTPORT + 1) << 8;
  outb(CRTPORT, 15);
  pos |= inb(CRTPORT + 1);

  pos -= n;
  if(pos < 0)
    pos = 0;

  outb(CRTPORT, 14);
  outb(CRTPORT + 1, pos >> 8);
  outb(CRTPORT, 15);
  outb(CRTPORT + 1, pos);
}

static void
cursorright(int n)
{
  int pos;

  outb(CRTPORT, 14);
  pos = inb(CRTPORT + 1) << 8;
  outb(CRTPORT, 15);
  pos |= inb(CRTPORT + 1);

  pos += n;
  if(pos >= 25 * 80)
    pos = 25 * 80 - 1;

  outb(CRTPORT, 14);
  outb(CRTPORT + 1, pos >> 8);
  outb(CRTPORT, 15);
  outb(CRTPORT + 1, pos);
}

// Compute the selected range [lo, hi) in buffer indices.
static void
sel_range(uint *lo, uint *hi)
{
  uint b;

  b = (input.selmode == SEL_SELECTING) ? input.c : input.sb;
  if(input.sa < b){
    *lo = input.sa;
    *hi = b;
  } else {
    *lo = b;
    *hi = input.sa;
  }
}

// Repaint the attributes of the current input line on the screen so
// that exactly the selected characters are highlighted.
// Requires the hardware cursor to be at input.c.
static void
highlight(void)
{
  int pos, base, p;
  uint i, lo = 0, hi = 0;

  outb(CRTPORT, 14);
  pos = inb(CRTPORT+1) << 8;
  outb(CRTPORT, 15);
  pos |= inb(CRTPORT+1);

  if(input.selmode != SEL_NONE)
    sel_range(&lo, &hi);

  base = pos - (int)(input.c - input.w);  // screen cell of input.w
  for(i = input.w; i < input.e; i++){
    p = base + (int)(i - input.w);
    if(p < 0 || p >= 25*80)
      continue;
    crt[p] = (crt[p] & 0x00ff) |
             ((i >= lo && i < hi) ? HL_ATTR : NORM_ATTR);
  }
}

// Move the cursor to buffer index idx (no selection handling).
static void
moveto(uint idx)
{
  if(idx < input.c)
    cursorleft(input.c - idx);
  else if(idx > input.c)
    cursorright(idx - input.c);
  input.c = idx;
}

// End selection mode and remove the highlight.
static void
sel_cancel(void)
{
  if(input.selmode != SEL_NONE){
    input.selmode = SEL_NONE;
    highlight();
  }
}

// Cursor movement requested by the user (arrows, Ctrl+Q, Ctrl+E).
// While selecting, the highlight follows the cursor.
// If a finished selection exists, moving the cursor ends it.
static void
movecursor(uint idx)
{
  if(idx < input.w)
    idx = input.w;
  if(idx > input.e)
    idx = input.e;

  if(input.selmode == SEL_SELECTED)
    sel_cancel();

  moveto(idx);

  if(input.selmode == SEL_SELECTING)
    highlight();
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

// The buffer is full: move to the end and hand the line to readers.
static void
commit(void)
{
  movecursor(input.e);
  input.w = input.e;
  input.c = input.e;
  wakeup(&input.r);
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

    if(input.e == input.r + INPUT_BUF)
      commit();
  }
}

// Insert n characters of s at the cursor (used by paste).
// The caller guarantees there is room for n more characters.
static void
insertstr(char *s, uint n)
{
  uint i;

  for(i = input.e; i > input.c; i--)
    input.buf[(i - 1 + n) % INPUT_BUF] =
      input.buf[(i - 1) % INPUT_BUF];

  for(i = 0; i < n; i++)
    input.buf[(input.c + i) % INPUT_BUF] = s[i];

  input.e += n;

  // Print the new text and the shifted tail, then come back.
  for(i = input.c; i < input.e; i++)
    consputc(input.buf[i % INPUT_BUF]);

  input.c += n;
  cursorleft(input.e - input.c);
}

// Delete buffer range [lo, hi) and leave the cursor at lo.
static void
delete_range(uint lo, uint hi)
{
  uint i, n;

  n = hi - lo;
  moveto(lo);

  for(i = lo; i + n < input.e; i++)
    input.buf[i % INPUT_BUF] =
      input.buf[(i + n) % INPUT_BUF];
  input.e -= n;

  for(i = lo; i < input.e; i++)
    consputc(input.buf[i % INPUT_BUF]);
  for(i = 0; i < n; i++)      // erase the leftover old cells
    consputc(' ');

  cursorleft(input.e - lo + n);
}

// Delete the selected text and end selection mode.
static void
sel_delete(void)
{
  uint lo, hi;

  sel_range(&lo, &hi);
  input.selmode = SEL_NONE;
  if(hi > lo)
    delete_range(lo, hi);
  highlight();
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
      movecursor(input.w);
      break;

    // Ctrl+E: move to end of current line.
    case C('E'):
      movecursor(input.e);
      break;

    // Left arrow.
    case KEY_LF:
      movecursor(input.c > input.w ? input.c - 1 : input.c);
      break;

    // Right arrow.
    case KEY_RT:
      movecursor(input.c < input.e ? input.c + 1 : input.c);
      break;

    // Ctrl+I: start / finish selection.
    case C('I'):
      if(input.selmode == SEL_NONE){
        input.selmode = SEL_SELECTING;
        input.sa = input.c;
      } else if(input.selmode == SEL_SELECTING){
        input.sb = input.c;
        if(input.sa == input.sb)
          input.selmode = SEL_NONE;   // empty selection
        else
          input.selmode = SEL_SELECTED;
      } else {
        // Already selected: start a new selection here.
        input.selmode = SEL_SELECTING;
        input.sa = input.c;
      }
      highlight();
      break;

    // Ctrl+C: copy the selection; the selection stays.
    case C('C'):
      if(input.selmode == SEL_SELECTED){
        uint lo, hi, i;

        sel_range(&lo, &hi);
        for(i = lo; i < hi; i++)
          clip[i - lo] = input.buf[i % INPUT_BUF];
        cliplen = hi - lo;
      }
      break;

    // Ctrl+V: replace the selection with the clipboard,
    // or insert it at the cursor if nothing is selected.
    case C('V'):
      if(input.selmode == SEL_SELECTING)
        break;

      if(input.selmode == SEL_SELECTED)
        sel_delete();

      {
        uint n = cliplen;
        uint used = input.e - input.r;
        uint room = INPUT_BUF - used;

        if(n > room)
          n = room;

        if(n > 0){
          insertstr(clip, n);

          if(input.e == input.r + INPUT_BUF)
            commit();
        }
      }
      break;

    // Ctrl+U: clear the current input line.
    case C('U'):
      sel_cancel();
      delete_range(input.w, input.e);
      break;

    // Backspace.
    case C('H'):
    case '\x7f':
      if(input.selmode == SEL_SELECTED)
        sel_delete();
      else if(input.selmode == SEL_NONE && input.c > input.w)
        delete_range(input.c - 1, input.c);
      break;

    default:
      if(c >= 0xE0 && c <= 0xE9)
        break;                         // other special keys: ignore

      if(c != 0){
        c = (c == '\r') ? '\n' : c;

        if(c == '\n' || c == C('D')){
          // Enter and Ctrl+D finish the current line
          // at its end, not in the middle.
          sel_cancel();
          movecursor(input.e);
        } else if(input.selmode == SEL_SELECTING){
          break;                       // only movement is allowed here
        } else if(input.selmode == SEL_SELECTED){
          sel_delete();                // typed character replaces selection
        }

        if(input.e - input.r < INPUT_BUF)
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