// rle.c - Run-Length Encoding user program for xv6
//
// Usage:  rle encode <file>   -> writes "encoded.txt"
//         rle decode <file>   -> writes "decoded.txt"
//
// Format: every run of identical bytes is stored as  <char>,<count>;
//         e.g. "aaabbc"  ->  "a,3;b,2;c,1;"
//
// Decoding is a small state machine (CHAR -> COMMA -> NUMBER), so it is
// unambiguous even when the run character is itself ',' ';' a digit or '\n'.
// All state is kept across read() calls, so runs / tokens that straddle the
// boundary between two read() chunks are handled correctly.

#include "types.h"
#include "stat.h"
#include "user.h"
#include "fcntl.h"

#define BUFSZ    512
#define ENC_OUT  "encoded.txt"
#define DEC_OUT  "decoded.txt"

enum { S_CHAR, S_COMMA, S_NUM };

static void
usage(void)
{
  printf(2, "usage: rle encode|decode <input file>\n");
  exit();
}

// write() exactly n bytes or abort.
static void
xwrite(int fd, char *p, int n)
{
  if(write(fd, p, n) != n){
    printf(2, "rle: write error\n");
    exit();
  }
}

// Store decimal representation of n in buf, return its length.
static int
utoa(uint n, char *buf)
{
  char tmp[12];
  int i = 0, len = 0;

  do {
    tmp[i++] = '0' + (n % 10);
    n /= 10;
  } while(n > 0);
  while(i > 0)
    buf[len++] = tmp[--i];
  return len;
}

// Output one token:  <c>,<count>;
static void
emit_run(int fd, char c, uint count)
{
  char out[16];            // 1 + 1 + (max 10 digits) + 1 = 13 bytes
  int len = 0;

  out[len++] = c;
  out[len++] = ',';
  len += utoa(count, out + len);
  out[len++] = ';';
  xwrite(fd, out, len);
}

// Output 'count' copies of c (in chunks so a huge count cannot overflow
// the small xv6 user stack).
static void
emit_chars(int fd, char c, uint count)
{
  char chunk[BUFSZ];
  uint k, m;

  m = count < sizeof(chunk) ? count : sizeof(chunk);
  for(k = 0; k < m; k++)
    chunk[k] = c;
  while(count > 0){
    m = count < sizeof(chunk) ? count : sizeof(chunk);
    xwrite(fd, chunk, m);
    count -= m;
  }
}

static void
encode(int in, int out)
{
  char buf[BUFSZ];
  int n, i;
  int have = 0;            // is a run currently open?
  char cur = 0;
  uint count = 0;

  while((n = read(in, buf, sizeof(buf))) > 0){
    for(i = 0; i < n; i++){
      if(have && buf[i] == cur){
        count++;
      } else {
        if(have)
          emit_run(out, cur, count);
        cur = buf[i];
        count = 1;
        have = 1;
      }
    }
  }
  if(n < 0){
    printf(2, "rle: read error\n");
    exit();
  }
  if(have)                 // flush the last run (empty file -> nothing)
    emit_run(out, cur, count);
}

static void
bad_format(void)
{
  printf(2, "rle: input is not valid RLE data (expected <char>,<count>;)\n");
  exit();
}

static void
decode(int in, int out)
{
  char buf[BUFSZ];
  int n, i;
  int state = S_CHAR;
  char cur = 0;
  uint count = 0;
  int digits = 0;
  char c;

  while((n = read(in, buf, sizeof(buf))) > 0){
    for(i = 0; i < n; i++){
      c = buf[i];
      switch(state){
      case S_CHAR:         // any byte is allowed here
        cur = c;
        state = S_COMMA;
        break;
      case S_COMMA:
        if(c != ',')
          bad_format();
        count = 0;
        digits = 0;
        state = S_NUM;
        break;
      case S_NUM:
        if(c >= '0' && c <= '9'){
          count = count * 10 + (c - '0');
          digits++;
        } else if(c == ';' && digits > 0){
          emit_chars(out, cur, count);
          state = S_CHAR;
        } else {
          bad_format();
        }
        break;
      }
    }
  }
  if(n < 0){
    printf(2, "rle: read error\n");
    exit();
  }
  if(state != S_CHAR)      // file ended in the middle of a token
    bad_format();
}

int
main(int argc, char *argv[])
{
  int encoding = 0, in, out;
  char *outname;

  if(argc != 3)
    usage();

  if(strcmp(argv[1], "encode") == 0)
    encoding = 1;
  else if(strcmp(argv[1], "decode") == 0)
    encoding = 0;
  else {
    printf(2, "rle: invalid mode '%s' (use encode or decode)\n", argv[1]);
    exit();
  }

  outname = encoding ? ENC_OUT : DEC_OUT;

  if(strcmp(argv[2], outname) == 0){
    printf(2, "rle: input and output file are the same (%s)\n", outname);
    exit();
  }

  if((in = open(argv[2], O_RDONLY)) < 0){
    printf(2, "rle: cannot open %s\n", argv[2]);
    exit();
  }

  // xv6 has no O_TRUNC: opening an existing file with O_CREATE keeps its old
  // contents, so a shorter new output would leave stale bytes at the end.
  // Remove the old file first (unlink of a missing file just fails, harmless).
  unlink(outname);
  if((out = open(outname, O_CREATE | O_WRONLY)) < 0){
    printf(2, "rle: cannot create %s\n", outname);
    close(in);
    exit();
  }

  if(encoding)
    encode(in, out);
  else
    decode(in, out);

  close(in);
  close(out);
  exit();
}
