// Shell.

#include "types.h"
#include "user.h"
#include "fcntl.h"

// Parsed command representation
#define EXEC  1
#define REDIR 2
#define PIPE  3
#define LIST  4
#define BACK  5

#define MAXARGS 10

struct cmd {
  int type;
};

struct execcmd {
  int type;
  char *argv[MAXARGS];
  char *eargv[MAXARGS];
};

struct redircmd {
  int type;
  struct cmd *cmd;
  char *file;
  char *efile;
  int mode;
  int fd;
};

struct pipecmd {
  int type;
  struct cmd *left;
  struct cmd *right;
};

struct listcmd {
  int type;
  struct cmd *left;
  struct cmd *right;
};

struct backcmd {
  int type;
  struct cmd *cmd;
};

int fork1(void);  // Fork but panics on failure.
void panic(char*);
struct cmd *parsecmd(char*);

// Shell input line size; matches the console's INPUT_BUF.
#define MAXLINE   128
// Size of a command after alias expansion (alias value + arguments).
#define MAXEXP    (2*MAXLINE)

// History: the last HISTSIZE commands. Command number k (1-based,
// never reused) lives in history[(k-1) % HISTSIZE].
#define HISTSIZE  10
char history[HISTSIZE][MAXLINE];
int histcount;   // number of commands ever added

// Aliases: valid until this shell exits.
#define NALIAS    16
#define ALIASNAME 32
struct alias {
  char name[ALIASNAME];
  char value[MAXLINE];
} aliases[NALIAS];
int naliases;

// Execute cmd.  Never returns.
void
runcmd(struct cmd *cmd)
{
  int p[2];
  struct backcmd *bcmd;
  struct execcmd *ecmd;
  struct listcmd *lcmd;
  struct pipecmd *pcmd;
  struct redircmd *rcmd;

  if(cmd == 0)
    exit();

  switch(cmd->type){
  default:
    panic("runcmd");

  case EXEC:
    ecmd = (struct execcmd*)cmd;
    if(ecmd->argv[0] == 0)
      exit();
    exec(ecmd->argv[0], ecmd->argv);
    printf(2, "exec %s failed\n", ecmd->argv[0]);
    break;

  case REDIR:
    rcmd = (struct redircmd*)cmd;
    close(rcmd->fd);
    if(open(rcmd->file, rcmd->mode) < 0){
      printf(2, "open %s failed\n", rcmd->file);
      exit();
    }
    runcmd(rcmd->cmd);
    break;

  case LIST:
    lcmd = (struct listcmd*)cmd;
    if(fork1() == 0)
      runcmd(lcmd->left);
    wait();
    runcmd(lcmd->right);
    break;

  case PIPE:
    pcmd = (struct pipecmd*)cmd;
    if(pipe(p) < 0)
      panic("pipe");
    if(fork1() == 0){
      close(1);
      dup(p[1]);
      close(p[0]);
      close(p[1]);
      runcmd(pcmd->left);
    }
    if(fork1() == 0){
      close(0);
      dup(p[0]);
      close(p[0]);
      close(p[1]);
      runcmd(pcmd->right);
    }
    close(p[0]);
    close(p[1]);
    wait();
    wait();
    break;

  case BACK:
    bcmd = (struct backcmd*)cmd;
    if(fork1() == 0)
      runcmd(bcmd->cmd);
    break;
  }
  exit();
}

int
getcmd(char *buf, int nbuf)
{
  printf(2, "$ ");
  memset(buf, 0, nbuf);
  gets(buf, nbuf);
  if(buf[0] == 0) // EOF
    return -1;
  return 0;
}

int
isblank(char c)
{
  return c == ' ' || c == '\t' || c == '\r' || c == '\n' || c == '\v';
}

// Does c end the first word of a command?
int
endofword(char c)
{
  return c == 0 || isblank(c) || strchr("<|>&;()", c) != 0;
}

int
startswith(char *s, char *prefix)
{
  while(*prefix)
    if(*s++ != *prefix++)
      return 0;
  return 1;
}

int
isnumber(char *s)
{
  if(*s == 0)
    return 0;
  for(; *s; s++)
    if(*s < '0' || *s > '9')
      return 0;
  return 1;
}

// Remove leading and trailing whitespace (including the newline).
void
trim(char *s)
{
  int i, n;

  for(i = 0; isblank(s[i]); i++)
    ;
  n = strlen(s + i);
  memmove(s, s + i, n + 1);
  while(n > 0 && isblank(s[n-1]))
    s[--n] = 0;
}

// Return command number n, or 0 if it is not in the history.
char*
histget(int n)
{
  if(n < 1 || n > histcount || n <= histcount - HISTSIZE)
    return 0;
  return history[(n-1) % HISTSIZE];
}

// Return the most recent command that starts with prefix, or 0.
char*
histfind(char *prefix)
{
  int n;

  for(n = histcount; n >= 1 && n > histcount - HISTSIZE; n--)
    if(startswith(histget(n), prefix))
      return histget(n);
  return 0;
}

void
histadd(char *cmd)
{
  histcount++;
  strcpy(history[(histcount-1) % HISTSIZE], cmd);
}

void
histprint(void)
{
  int n;

  n = histcount - HISTSIZE + 1;
  if(n < 1)
    n = 1;
  for(; n <= histcount; n++)
    printf(1, "%d  %s\n", n, histget(n));
}

// History expansion. If line starts with !!, !n or !prefix, replace
// that word with the matching command; the rest of the line is kept.
// Returns 1 if expanded, 0 if there was nothing to expand, -1 on error.
int
histexpand(char *line)
{
  char word[MAXLINE], tmp[MAXLINE];
  char *rest, *found;
  int i;

  if(line[0] != '!' || endofword(line[1]))
    return 0;

  for(i = 0; !endofword(line[i]); i++)
    word[i] = line[i];
  word[i] = 0;
  rest = line + i;

  if(strcmp(word, "!!") == 0)
    found = histget(histcount);
  else if(isnumber(word + 1))
    found = histget(atoi(word + 1));
  else
    found = histfind(word + 1);

  if(found == 0){
    printf(2, "%s: event not found\n", word);
    return -1;
  }
  if(strlen(found) + strlen(rest) >= MAXLINE){
    printf(2, "%s: command too long\n", word);
    return -1;
  }
  strcpy(tmp, found);
  strcpy(tmp + strlen(tmp), rest);
  strcpy(line, tmp);
  return 1;
}

struct alias*
aliasfind(char *name)
{
  int i;

  for(i = 0; i < naliases; i++)
    if(strcmp(aliases[i].name, name) == 0)
      return &aliases[i];
  return 0;
}

// Builtin: "alias" lists aliases, "alias name=command" defines one.
// Everything after the first '=' is the command.
void
aliascmd(char *arg)
{
  struct alias *a;
  char *eq;
  int i, n;

  while(isblank(*arg))
    arg++;

  if(*arg == 0){
    for(i = 0; i < naliases; i++)
      printf(1, "alias %s=%s\n", aliases[i].name, aliases[i].value);
    return;
  }

  eq = strchr(arg, '=');
  if(eq == 0 || eq == arg){
    printf(2, "usage: alias name=command\n");
    return;
  }
  n = eq - arg;
  for(i = 0; i < n; i++){
    if(endofword(arg[i]) || arg[i] == '!'){
      printf(2, "alias: invalid name\n");
      return;
    }
  }
  if(n >= ALIASNAME){
    printf(2, "alias: name too long\n");
    return;
  }

  *eq = 0;
  if((a = aliasfind(arg)) == 0){
    if(naliases == NALIAS){
      printf(2, "alias: too many aliases\n");
      return;
    }
    a = &aliases[naliases++];
    strcpy(a->name, arg);
  }
  strcpy(a->value, eq + 1);
}

// Alias expansion: if the first word of line is exactly an alias
// name, replace it with the alias value. Done once (not recursive).
void
aliasexpand(char *line, char *out)
{
  char word[MAXLINE];
  struct alias *a;
  int i;

  for(i = 0; !endofword(line[i]); i++)
    word[i] = line[i];
  word[i] = 0;

  if(i > 0 && (a = aliasfind(word)) != 0){
    strcpy(out, a->value);
    strcpy(out + strlen(out), line + i);
  } else
    strcpy(out, line);
}

// Is the first word of cmd exactly name?
int
isbuiltin(char *cmd, char *name)
{
  return startswith(cmd, name) && endofword(cmd[strlen(name)]);
}

int
main(void)
{
  static char buf[MAXLINE];
  static char cmd[MAXEXP];
  int fd, r;

  // Ensure that three file descriptors are open.
  while((fd = open("console", O_RDWR)) >= 0){
    if(fd >= 3){
      close(fd);
      break;
    }
  }

  // Read and run input commands.
  // Order: history expansion, then alias expansion, then run.
  // History and aliases are kept here in the parent so that
  // they survive the child that runs each command.
  while(getcmd(buf, sizeof(buf)) >= 0){
    trim(buf);
    if(buf[0] == 0)
      continue;

    if((r = histexpand(buf)) < 0)
      continue;
    if(r > 0)
      printf(1, "%s\n", buf);   // show the command before running it
    histadd(buf);               // "!!" etc. are never stored themselves

    aliasexpand(buf, cmd);

    if(isbuiltin(cmd, "history")){
      histprint();
      continue;
    }
    if(isbuiltin(cmd, "alias")){
      aliascmd(cmd + 5);
      continue;
    }
    if(cmd[0] == 'c' && cmd[1] == 'd' && cmd[2] == ' '){
      // Chdir must be called by the parent, not the child.
      if(chdir(cmd+3) < 0)
        printf(2, "cannot cd %s\n", cmd+3);
      continue;
    }
    if(fork1() == 0)
      runcmd(parsecmd(cmd));
    wait();
  }
  exit();
}

void
panic(char *s)
{
  printf(2, "%s\n", s);
  exit();
}

int
fork1(void)
{
  int pid;

  pid = fork();
  if(pid == -1)
    panic("fork");
  return pid;
}

//PAGEBREAK!
// Constructors

struct cmd*
execcmd(void)
{
  struct execcmd *cmd;

  cmd = malloc(sizeof(*cmd));
  memset(cmd, 0, sizeof(*cmd));
  cmd->type = EXEC;
  return (struct cmd*)cmd;
}

struct cmd*
redircmd(struct cmd *subcmd, char *file, char *efile, int mode, int fd)
{
  struct redircmd *cmd;

  cmd = malloc(sizeof(*cmd));
  memset(cmd, 0, sizeof(*cmd));
  cmd->type = REDIR;
  cmd->cmd = subcmd;
  cmd->file = file;
  cmd->efile = efile;
  cmd->mode = mode;
  cmd->fd = fd;
  return (struct cmd*)cmd;
}

struct cmd*
pipecmd(struct cmd *left, struct cmd *right)
{
  struct pipecmd *cmd;

  cmd = malloc(sizeof(*cmd));
  memset(cmd, 0, sizeof(*cmd));
  cmd->type = PIPE;
  cmd->left = left;
  cmd->right = right;
  return (struct cmd*)cmd;
}

struct cmd*
listcmd(struct cmd *left, struct cmd *right)
{
  struct listcmd *cmd;

  cmd = malloc(sizeof(*cmd));
  memset(cmd, 0, sizeof(*cmd));
  cmd->type = LIST;
  cmd->left = left;
  cmd->right = right;
  return (struct cmd*)cmd;
}

struct cmd*
backcmd(struct cmd *subcmd)
{
  struct backcmd *cmd;

  cmd = malloc(sizeof(*cmd));
  memset(cmd, 0, sizeof(*cmd));
  cmd->type = BACK;
  cmd->cmd = subcmd;
  return (struct cmd*)cmd;
}
//PAGEBREAK!
// Parsing

char whitespace[] = " \t\r\n\v";
char symbols[] = "<|>&;()";

int
gettoken(char **ps, char *es, char **q, char **eq)
{
  char *s;
  int ret;

  s = *ps;
  while(s < es && strchr(whitespace, *s))
    s++;
  if(q)
    *q = s;
  ret = *s;
  switch(*s){
  case 0:
    break;
  case '|':
  case '(':
  case ')':
  case ';':
  case '&':
  case '<':
    s++;
    break;
  case '>':
    s++;
    if(*s == '>'){
      ret = '+';
      s++;
    }
    break;
  default:
    ret = 'a';
    while(s < es && !strchr(whitespace, *s) && !strchr(symbols, *s))
      s++;
    break;
  }
  if(eq)
    *eq = s;

  while(s < es && strchr(whitespace, *s))
    s++;
  *ps = s;
  return ret;
}

int
peek(char **ps, char *es, char *toks)
{
  char *s;

  s = *ps;
  while(s < es && strchr(whitespace, *s))
    s++;
  *ps = s;
  return *s && strchr(toks, *s);
}

struct cmd *parseline(char**, char*);
struct cmd *parsepipe(char**, char*);
struct cmd *parseexec(char**, char*);
struct cmd *nulterminate(struct cmd*);

struct cmd*
parsecmd(char *s)
{
  char *es;
  struct cmd *cmd;

  es = s + strlen(s);
  cmd = parseline(&s, es);
  peek(&s, es, "");
  if(s != es){
    printf(2, "leftovers: %s\n", s);
    panic("syntax");
  }
  nulterminate(cmd);
  return cmd;
}

struct cmd*
parseline(char **ps, char *es)
{
  struct cmd *cmd;

  cmd = parsepipe(ps, es);
  while(peek(ps, es, "&")){
    gettoken(ps, es, 0, 0);
    cmd = backcmd(cmd);
  }
  if(peek(ps, es, ";")){
    gettoken(ps, es, 0, 0);
    cmd = listcmd(cmd, parseline(ps, es));
  }
  return cmd;
}

struct cmd*
parsepipe(char **ps, char *es)
{
  struct cmd *cmd;

  cmd = parseexec(ps, es);
  if(peek(ps, es, "|")){
    gettoken(ps, es, 0, 0);
    cmd = pipecmd(cmd, parsepipe(ps, es));
  }
  return cmd;
}

struct cmd*
parseredirs(struct cmd *cmd, char **ps, char *es)
{
  int tok;
  char *q, *eq;

  while(peek(ps, es, "<>")){
    tok = gettoken(ps, es, 0, 0);
    if(gettoken(ps, es, &q, &eq) != 'a')
      panic("missing file for redirection");
    switch(tok){
    case '<':
      cmd = redircmd(cmd, q, eq, O_RDONLY, 0);
      break;
    case '>':
      cmd = redircmd(cmd, q, eq, O_WRONLY|O_CREATE, 1);
      break;
    case '+':  // >>
      cmd = redircmd(cmd, q, eq, O_WRONLY|O_CREATE, 1);
      break;
    }
  }
  return cmd;
}

struct cmd*
parseblock(char **ps, char *es)
{
  struct cmd *cmd;

  if(!peek(ps, es, "("))
    panic("parseblock");
  gettoken(ps, es, 0, 0);
  cmd = parseline(ps, es);
  if(!peek(ps, es, ")"))
    panic("syntax - missing )");
  gettoken(ps, es, 0, 0);
  cmd = parseredirs(cmd, ps, es);
  return cmd;
}

struct cmd*
parseexec(char **ps, char *es)
{
  char *q, *eq;
  int tok, argc;
  struct execcmd *cmd;
  struct cmd *ret;

  if(peek(ps, es, "("))
    return parseblock(ps, es);

  ret = execcmd();
  cmd = (struct execcmd*)ret;

  argc = 0;
  ret = parseredirs(ret, ps, es);
  while(!peek(ps, es, "|)&;")){
    if((tok=gettoken(ps, es, &q, &eq)) == 0)
      break;
    if(tok != 'a')
      panic("syntax");
    cmd->argv[argc] = q;
    cmd->eargv[argc] = eq;
    argc++;
    if(argc >= MAXARGS)
      panic("too many args");
    ret = parseredirs(ret, ps, es);
  }
  cmd->argv[argc] = 0;
  cmd->eargv[argc] = 0;
  return ret;
}

// NUL-terminate all the counted strings.
struct cmd*
nulterminate(struct cmd *cmd)
{
  int i;
  struct backcmd *bcmd;
  struct execcmd *ecmd;
  struct listcmd *lcmd;
  struct pipecmd *pcmd;
  struct redircmd *rcmd;

  if(cmd == 0)
    return 0;

  switch(cmd->type){
  case EXEC:
    ecmd = (struct execcmd*)cmd;
    for(i=0; ecmd->argv[i]; i++)
      *ecmd->eargv[i] = 0;
    break;

  case REDIR:
    rcmd = (struct redircmd*)cmd;
    nulterminate(rcmd->cmd);
    *rcmd->efile = 0;
    break;

  case PIPE:
    pcmd = (struct pipecmd*)cmd;
    nulterminate(pcmd->left);
    nulterminate(pcmd->right);
    break;

  case LIST:
    lcmd = (struct listcmd*)cmd;
    nulterminate(lcmd->left);
    nulterminate(lcmd->right);
    break;

  case BACK:
    bcmd = (struct backcmd*)cmd;
    nulterminate(bcmd->cmd);
    break;
  }
  return cmd;
}
