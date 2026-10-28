
_init:     file format elf32-i386


Disassembly of section .text:

00000000 <main>:

char *argv[] = { "sh", 0 };

int
main(void)
{
   0:	8d 4c 24 04          	lea    0x4(%esp),%ecx
   4:	83 e4 f0             	and    $0xfffffff0,%esp
   7:	ff 71 fc             	push   -0x4(%ecx)
   a:	55                   	push   %ebp
   b:	89 e5                	mov    %esp,%ebp
   d:	53                   	push   %ebx
   e:	51                   	push   %ecx
  int pid, wpid;

  if(open("console", O_RDWR) < 0){
   f:	83 ec 08             	sub    $0x8,%esp
  12:	6a 02                	push   $0x2
  14:	68 a8 08 00 00       	push   $0x8a8
  19:	e8 f5 03 00 00       	call   413 <open>
  1e:	83 c4 10             	add    $0x10,%esp
  21:	85 c0                	test   %eax,%eax
  23:	0f 88 ff 00 00 00    	js     128 <main+0x128>
    mknod("console", 1, 1);
    open("console", O_RDWR);
  }
  dup(0);  // stdout
  29:	83 ec 0c             	sub    $0xc,%esp
  2c:	6a 00                	push   $0x0
  2e:	e8 18 04 00 00       	call   44b <dup>
  dup(0);  // stderr
  33:	c7 04 24 00 00 00 00 	movl   $0x0,(%esp)
  3a:	e8 0c 04 00 00       	call   44b <dup>

  printf(1, "\nOperating Systems Project :)))\n");
  3f:	58                   	pop    %eax
  40:	5a                   	pop    %edx
  41:	68 48 09 00 00       	push   $0x948
  46:	6a 01                	push   $0x1
  48:	e8 f3 04 00 00       	call   540 <printf>
  printf(1, "Group Members:\n");
  4d:	59                   	pop    %ecx
  4e:	5b                   	pop    %ebx
  4f:	68 b0 08 00 00       	push   $0x8b0
  54:	6a 01                	push   $0x1
  56:	e8 e5 04 00 00       	call   540 <printf>
  printf(1, "(drum roll!!!!)\n");
  5b:	58                   	pop    %eax
  5c:	5a                   	pop    %edx
  5d:	68 c0 08 00 00       	push   $0x8c0
  62:	6a 01                	push   $0x1
  64:	e8 d7 04 00 00       	call   540 <printf>
  printf(1, "1. Arefe \n");
  69:	59                   	pop    %ecx
  6a:	5b                   	pop    %ebx
  6b:	68 d1 08 00 00       	push   $0x8d1
  70:	6a 01                	push   $0x1
  72:	e8 c9 04 00 00       	call   540 <printf>
  printf(1, "2. Yasaman \n");
  77:	58                   	pop    %eax
  78:	5a                   	pop    %edx
  79:	68 dc 08 00 00       	push   $0x8dc
  7e:	6a 01                	push   $0x1
  80:	e8 bb 04 00 00       	call   540 <printf>
  printf(1, "3. Radin\n");
  85:	59                   	pop    %ecx
  86:	5b                   	pop    %ebx
  87:	68 e9 08 00 00       	push   $0x8e9
  8c:	6a 01                	push   $0x1
  8e:	e8 ad 04 00 00       	call   540 <printf>
  printf(1, "\n\n");
  93:	58                   	pop    %eax
  94:	5a                   	pop    %edx
  95:	68 f3 08 00 00       	push   $0x8f3
  9a:	6a 01                	push   $0x1
  9c:	e8 9f 04 00 00       	call   540 <printf>
  a1:	83 c4 10             	add    $0x10,%esp
  a4:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
  a8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  af:	00 

  for(;;){
    printf(1, "init: starting sh\n");
  b0:	83 ec 08             	sub    $0x8,%esp
  b3:	68 f6 08 00 00       	push   $0x8f6
  b8:	6a 01                	push   $0x1
  ba:	e8 81 04 00 00       	call   540 <printf>
    pid = fork();
  bf:	e8 07 03 00 00       	call   3cb <fork>
    if(pid < 0){
  c4:	83 c4 10             	add    $0x10,%esp
    pid = fork();
  c7:	89 c3                	mov    %eax,%ebx
    if(pid < 0){
  c9:	85 c0                	test   %eax,%eax
  cb:	78 24                	js     f1 <main+0xf1>
      printf(1, "init: fork failed\n");
      exit();
    }
    if(pid == 0){
  cd:	74 35                	je     104 <main+0x104>
  cf:	90                   	nop
      exec("sh", argv);
      printf(1, "init: exec sh failed\n");
      exit();
    }
    while((wpid=wait()) >= 0 && wpid != pid)
  d0:	e8 06 03 00 00       	call   3db <wait>
  d5:	85 c0                	test   %eax,%eax
  d7:	78 d7                	js     b0 <main+0xb0>
  d9:	39 c3                	cmp    %eax,%ebx
  db:	74 d3                	je     b0 <main+0xb0>
      printf(1, "zombie!\n");
  dd:	83 ec 08             	sub    $0x8,%esp
  e0:	68 35 09 00 00       	push   $0x935
  e5:	6a 01                	push   $0x1
  e7:	e8 54 04 00 00       	call   540 <printf>
  ec:	83 c4 10             	add    $0x10,%esp
  ef:	eb df                	jmp    d0 <main+0xd0>
      printf(1, "init: fork failed\n");
  f1:	53                   	push   %ebx
  f2:	53                   	push   %ebx
  f3:	68 09 09 00 00       	push   $0x909
  f8:	6a 01                	push   $0x1
  fa:	e8 41 04 00 00       	call   540 <printf>
      exit();
  ff:	e8 cf 02 00 00       	call   3d3 <exit>
      exec("sh", argv);
 104:	50                   	push   %eax
 105:	50                   	push   %eax
 106:	68 70 0c 00 00       	push   $0xc70
 10b:	68 1c 09 00 00       	push   $0x91c
 110:	e8 f6 02 00 00       	call   40b <exec>
      printf(1, "init: exec sh failed\n");
 115:	5a                   	pop    %edx
 116:	59                   	pop    %ecx
 117:	68 1f 09 00 00       	push   $0x91f
 11c:	6a 01                	push   $0x1
 11e:	e8 1d 04 00 00       	call   540 <printf>
      exit();
 123:	e8 ab 02 00 00       	call   3d3 <exit>
    mknod("console", 1, 1);
 128:	51                   	push   %ecx
 129:	6a 01                	push   $0x1
 12b:	6a 01                	push   $0x1
 12d:	68 a8 08 00 00       	push   $0x8a8
 132:	e8 e4 02 00 00       	call   41b <mknod>
    open("console", O_RDWR);
 137:	5b                   	pop    %ebx
 138:	58                   	pop    %eax
 139:	6a 02                	push   $0x2
 13b:	68 a8 08 00 00       	push   $0x8a8
 140:	e8 ce 02 00 00       	call   413 <open>
 145:	83 c4 10             	add    $0x10,%esp
 148:	e9 dc fe ff ff       	jmp    29 <main+0x29>
 14d:	66 90                	xchg   %ax,%ax
 14f:	66 90                	xchg   %ax,%ax
 151:	66 90                	xchg   %ax,%ax
 153:	66 90                	xchg   %ax,%ax
 155:	66 90                	xchg   %ax,%ax
 157:	66 90                	xchg   %ax,%ax
 159:	66 90                	xchg   %ax,%ax
 15b:	66 90                	xchg   %ax,%ax
 15d:	66 90                	xchg   %ax,%ax
 15f:	90                   	nop

00000160 <strcpy>:
#include "user.h"
#include "x86.h"

char*
strcpy(char *s, const char *t)
{
 160:	55                   	push   %ebp
  char *os;

  os = s;
  while((*s++ = *t++) != 0)
 161:	31 c0                	xor    %eax,%eax
{
 163:	89 e5                	mov    %esp,%ebp
 165:	53                   	push   %ebx
 166:	8b 4d 08             	mov    0x8(%ebp),%ecx
 169:	8b 5d 0c             	mov    0xc(%ebp),%ebx
 16c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
  while((*s++ = *t++) != 0)
 170:	0f b6 14 03          	movzbl (%ebx,%eax,1),%edx
 174:	88 14 01             	mov    %dl,(%ecx,%eax,1)
 177:	83 c0 01             	add    $0x1,%eax
 17a:	84 d2                	test   %dl,%dl
 17c:	75 f2                	jne    170 <strcpy+0x10>
    ;
  return os;
}
 17e:	8b 5d fc             	mov    -0x4(%ebp),%ebx
 181:	89 c8                	mov    %ecx,%eax
 183:	c9                   	leave
 184:	c3                   	ret
 185:	8d 76 00             	lea    0x0(%esi),%esi
 188:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
 18f:	00 

00000190 <strcmp>:

int
strcmp(const char *p, const char *q)
{
 190:	55                   	push   %ebp
 191:	89 e5                	mov    %esp,%ebp
 193:	53                   	push   %ebx
 194:	8b 55 08             	mov    0x8(%ebp),%edx
 197:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  while(*p && *p == *q)
 19a:	0f b6 02             	movzbl (%edx),%eax
 19d:	84 c0                	test   %al,%al
 19f:	75 2d                	jne    1ce <strcmp+0x3e>
 1a1:	eb 4a                	jmp    1ed <strcmp+0x5d>
 1a3:	eb 1b                	jmp    1c0 <strcmp+0x30>
 1a5:	8d 76 00             	lea    0x0(%esi),%esi
 1a8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
 1af:	00 
 1b0:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
 1b7:	00 
 1b8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
 1bf:	00 
 1c0:	0f b6 42 01          	movzbl 0x1(%edx),%eax
    p++, q++;
 1c4:	83 c2 01             	add    $0x1,%edx
  while(*p && *p == *q)
 1c7:	84 c0                	test   %al,%al
 1c9:	74 15                	je     1e0 <strcmp+0x50>
 1cb:	83 c1 01             	add    $0x1,%ecx
 1ce:	0f b6 19             	movzbl (%ecx),%ebx
 1d1:	38 c3                	cmp    %al,%bl
 1d3:	74 eb                	je     1c0 <strcmp+0x30>
  return (uchar)*p - (uchar)*q;
 1d5:	29 d8                	sub    %ebx,%eax
}
 1d7:	8b 5d fc             	mov    -0x4(%ebp),%ebx
 1da:	c9                   	leave
 1db:	c3                   	ret
 1dc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
  return (uchar)*p - (uchar)*q;
 1e0:	0f b6 59 01          	movzbl 0x1(%ecx),%ebx
 1e4:	31 c0                	xor    %eax,%eax
 1e6:	29 d8                	sub    %ebx,%eax
}
 1e8:	8b 5d fc             	mov    -0x4(%ebp),%ebx
 1eb:	c9                   	leave
 1ec:	c3                   	ret
  return (uchar)*p - (uchar)*q;
 1ed:	0f b6 19             	movzbl (%ecx),%ebx
 1f0:	31 c0                	xor    %eax,%eax
 1f2:	eb e1                	jmp    1d5 <strcmp+0x45>
 1f4:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
 1f8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
 1ff:	00 

00000200 <strlen>:

uint
strlen(const char *s)
{
 200:	55                   	push   %ebp
 201:	89 e5                	mov    %esp,%ebp
 203:	8b 55 08             	mov    0x8(%ebp),%edx
  int n;

  for(n = 0; s[n]; n++)
 206:	80 3a 00             	cmpb   $0x0,(%edx)
 209:	74 15                	je     220 <strlen+0x20>
 20b:	31 c0                	xor    %eax,%eax
 20d:	8d 76 00             	lea    0x0(%esi),%esi
 210:	83 c0 01             	add    $0x1,%eax
 213:	89 c1                	mov    %eax,%ecx
 215:	80 3c 02 00          	cmpb   $0x0,(%edx,%eax,1)
 219:	75 f5                	jne    210 <strlen+0x10>
    ;
  return n;
}
 21b:	89 c8                	mov    %ecx,%eax
 21d:	5d                   	pop    %ebp
 21e:	c3                   	ret
 21f:	90                   	nop
  for(n = 0; s[n]; n++)
 220:	31 c9                	xor    %ecx,%ecx
}
 222:	5d                   	pop    %ebp
 223:	89 c8                	mov    %ecx,%eax
 225:	c3                   	ret
 226:	66 90                	xchg   %ax,%ax
 228:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
 22f:	00 

00000230 <memset>:

void*
memset(void *dst, int c, uint n)
{
 230:	55                   	push   %ebp
 231:	89 e5                	mov    %esp,%ebp
 233:	57                   	push   %edi
}

static inline void
stosb(void *addr, int data, int cnt)
{
  asm volatile("cld; rep stosb" :
 234:	8b 4d 10             	mov    0x10(%ebp),%ecx
 237:	8b 45 0c             	mov    0xc(%ebp),%eax
 23a:	8b 7d 08             	mov    0x8(%ebp),%edi
 23d:	fc                   	cld
 23e:	f3 aa                	rep stos %al,%es:(%edi)
  stosb(dst, c, n);
  return dst;
}
 240:	8b 45 08             	mov    0x8(%ebp),%eax
 243:	8b 7d fc             	mov    -0x4(%ebp),%edi
 246:	c9                   	leave
 247:	c3                   	ret
 248:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
 24f:	00 

00000250 <strchr>:

char*
strchr(const char *s, char c)
{
 250:	55                   	push   %ebp
 251:	89 e5                	mov    %esp,%ebp
 253:	8b 45 08             	mov    0x8(%ebp),%eax
 256:	0f b6 4d 0c          	movzbl 0xc(%ebp),%ecx
  for(; *s; s++)
 25a:	0f b6 10             	movzbl (%eax),%edx
 25d:	84 d2                	test   %dl,%dl
 25f:	75 1a                	jne    27b <strchr+0x2b>
 261:	eb 25                	jmp    288 <strchr+0x38>
 263:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
 268:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
 26f:	00 
 270:	0f b6 50 01          	movzbl 0x1(%eax),%edx
 274:	83 c0 01             	add    $0x1,%eax
 277:	84 d2                	test   %dl,%dl
 279:	74 0d                	je     288 <strchr+0x38>
    if(*s == c)
 27b:	38 d1                	cmp    %dl,%cl
 27d:	75 f1                	jne    270 <strchr+0x20>
      return (char*)s;
  return 0;
}
 27f:	5d                   	pop    %ebp
 280:	c3                   	ret
 281:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  return 0;
 288:	31 c0                	xor    %eax,%eax
}
 28a:	5d                   	pop    %ebp
 28b:	c3                   	ret
 28c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

00000290 <gets>:

char*
gets(char *buf, int max)
{
 290:	55                   	push   %ebp
 291:	89 e5                	mov    %esp,%ebp
 293:	57                   	push   %edi
 294:	56                   	push   %esi
  int i, cc;
  char c;

  for(i=0; i+1 < max; ){
    cc = read(0, &c, 1);
 295:	8d 7d e7             	lea    -0x19(%ebp),%edi
{
 298:	53                   	push   %ebx
  for(i=0; i+1 < max; ){
 299:	31 db                	xor    %ebx,%ebx
{
 29b:	83 ec 1c             	sub    $0x1c,%esp
  for(i=0; i+1 < max; ){
 29e:	eb 27                	jmp    2c7 <gets+0x37>
    cc = read(0, &c, 1);
 2a0:	83 ec 04             	sub    $0x4,%esp
 2a3:	6a 01                	push   $0x1
 2a5:	57                   	push   %edi
 2a6:	6a 00                	push   $0x0
 2a8:	e8 3e 01 00 00       	call   3eb <read>
    if(cc < 1)
 2ad:	83 c4 10             	add    $0x10,%esp
 2b0:	85 c0                	test   %eax,%eax
 2b2:	7e 1d                	jle    2d1 <gets+0x41>
      break;
    buf[i++] = c;
 2b4:	0f b6 45 e7          	movzbl -0x19(%ebp),%eax
 2b8:	8b 55 08             	mov    0x8(%ebp),%edx
 2bb:	88 44 1a ff          	mov    %al,-0x1(%edx,%ebx,1)
    if(c == '\n' || c == '\r')
 2bf:	3c 0a                	cmp    $0xa,%al
 2c1:	74 1d                	je     2e0 <gets+0x50>
 2c3:	3c 0d                	cmp    $0xd,%al
 2c5:	74 19                	je     2e0 <gets+0x50>
  for(i=0; i+1 < max; ){
 2c7:	89 de                	mov    %ebx,%esi
 2c9:	83 c3 01             	add    $0x1,%ebx
 2cc:	3b 5d 0c             	cmp    0xc(%ebp),%ebx
 2cf:	7c cf                	jl     2a0 <gets+0x10>
      break;
  }
  buf[i] = '\0';
 2d1:	8b 45 08             	mov    0x8(%ebp),%eax
 2d4:	c6 04 30 00          	movb   $0x0,(%eax,%esi,1)
  return buf;
}
 2d8:	8d 65 f4             	lea    -0xc(%ebp),%esp
 2db:	5b                   	pop    %ebx
 2dc:	5e                   	pop    %esi
 2dd:	5f                   	pop    %edi
 2de:	5d                   	pop    %ebp
 2df:	c3                   	ret
  buf[i] = '\0';
 2e0:	8b 45 08             	mov    0x8(%ebp),%eax
    buf[i++] = c;
 2e3:	89 de                	mov    %ebx,%esi
  buf[i] = '\0';
 2e5:	c6 04 30 00          	movb   $0x0,(%eax,%esi,1)
}
 2e9:	8d 65 f4             	lea    -0xc(%ebp),%esp
 2ec:	5b                   	pop    %ebx
 2ed:	5e                   	pop    %esi
 2ee:	5f                   	pop    %edi
 2ef:	5d                   	pop    %ebp
 2f0:	c3                   	ret
 2f1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
 2f8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
 2ff:	00 

00000300 <stat>:

int
stat(const char *n, struct stat *st)
{
 300:	55                   	push   %ebp
 301:	89 e5                	mov    %esp,%ebp
 303:	56                   	push   %esi
 304:	53                   	push   %ebx
  int fd;
  int r;

  fd = open(n, O_RDONLY);
 305:	83 ec 08             	sub    $0x8,%esp
 308:	6a 00                	push   $0x0
 30a:	ff 75 08             	push   0x8(%ebp)
 30d:	e8 01 01 00 00       	call   413 <open>
  if(fd < 0)
 312:	83 c4 10             	add    $0x10,%esp
 315:	85 c0                	test   %eax,%eax
 317:	78 27                	js     340 <stat+0x40>
    return -1;
  r = fstat(fd, st);
 319:	83 ec 08             	sub    $0x8,%esp
 31c:	ff 75 0c             	push   0xc(%ebp)
 31f:	89 c3                	mov    %eax,%ebx
 321:	50                   	push   %eax
 322:	e8 04 01 00 00       	call   42b <fstat>
  close(fd);
 327:	89 1c 24             	mov    %ebx,(%esp)
  r = fstat(fd, st);
 32a:	89 c6                	mov    %eax,%esi
  close(fd);
 32c:	e8 ca 00 00 00       	call   3fb <close>
  return r;
 331:	83 c4 10             	add    $0x10,%esp
}
 334:	8d 65 f8             	lea    -0x8(%ebp),%esp
 337:	89 f0                	mov    %esi,%eax
 339:	5b                   	pop    %ebx
 33a:	5e                   	pop    %esi
 33b:	5d                   	pop    %ebp
 33c:	c3                   	ret
 33d:	8d 76 00             	lea    0x0(%esi),%esi
    return -1;
 340:	be ff ff ff ff       	mov    $0xffffffff,%esi
 345:	eb ed                	jmp    334 <stat+0x34>
 347:	90                   	nop
 348:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
 34f:	00 

00000350 <atoi>:

int
atoi(const char *s)
{
 350:	55                   	push   %ebp
 351:	89 e5                	mov    %esp,%ebp
 353:	53                   	push   %ebx
 354:	8b 55 08             	mov    0x8(%ebp),%edx
  int n;

  n = 0;
  while('0' <= *s && *s <= '9')
 357:	0f be 02             	movsbl (%edx),%eax
 35a:	8d 48 d0             	lea    -0x30(%eax),%ecx
 35d:	80 f9 09             	cmp    $0x9,%cl
  n = 0;
 360:	b9 00 00 00 00       	mov    $0x0,%ecx
  while('0' <= *s && *s <= '9')
 365:	77 2e                	ja     395 <atoi+0x45>
 367:	eb 17                	jmp    380 <atoi+0x30>
 369:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
 370:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
 377:	00 
 378:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
 37f:	00 
    n = n*10 + *s++ - '0';
 380:	83 c2 01             	add    $0x1,%edx
 383:	8d 0c 89             	lea    (%ecx,%ecx,4),%ecx
 386:	8d 4c 48 d0          	lea    -0x30(%eax,%ecx,2),%ecx
  while('0' <= *s && *s <= '9')
 38a:	0f be 02             	movsbl (%edx),%eax
 38d:	8d 58 d0             	lea    -0x30(%eax),%ebx
 390:	80 fb 09             	cmp    $0x9,%bl
 393:	76 eb                	jbe    380 <atoi+0x30>
  return n;
}
 395:	8b 5d fc             	mov    -0x4(%ebp),%ebx
 398:	89 c8                	mov    %ecx,%eax
 39a:	c9                   	leave
 39b:	c3                   	ret
 39c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

000003a0 <memmove>:

void*
memmove(void *vdst, const void *vsrc, int n)
{
 3a0:	55                   	push   %ebp
 3a1:	89 e5                	mov    %esp,%ebp
 3a3:	57                   	push   %edi
 3a4:	8b 45 10             	mov    0x10(%ebp),%eax
 3a7:	8b 55 08             	mov    0x8(%ebp),%edx
 3aa:	56                   	push   %esi
 3ab:	8b 75 0c             	mov    0xc(%ebp),%esi
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  while(n-- > 0)
 3ae:	85 c0                	test   %eax,%eax
 3b0:	7e 13                	jle    3c5 <memmove+0x25>
 3b2:	01 d0                	add    %edx,%eax
  dst = vdst;
 3b4:	89 d7                	mov    %edx,%edi
 3b6:	66 90                	xchg   %ax,%ax
 3b8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
 3bf:	00 
    *dst++ = *src++;
 3c0:	a4                   	movsb  %ds:(%esi),%es:(%edi)
  while(n-- > 0)
 3c1:	39 f8                	cmp    %edi,%eax
 3c3:	75 fb                	jne    3c0 <memmove+0x20>
  return vdst;
}
 3c5:	5e                   	pop    %esi
 3c6:	89 d0                	mov    %edx,%eax
 3c8:	5f                   	pop    %edi
 3c9:	5d                   	pop    %ebp
 3ca:	c3                   	ret

000003cb <fork>:
  name: \
    movl $SYS_ ## name, %eax; \
    int $T_SYSCALL; \
    ret

SYSCALL(fork)
 3cb:	b8 01 00 00 00       	mov    $0x1,%eax
 3d0:	cd 40                	int    $0x40
 3d2:	c3                   	ret

000003d3 <exit>:
SYSCALL(exit)
 3d3:	b8 02 00 00 00       	mov    $0x2,%eax
 3d8:	cd 40                	int    $0x40
 3da:	c3                   	ret

000003db <wait>:
SYSCALL(wait)
 3db:	b8 03 00 00 00       	mov    $0x3,%eax
 3e0:	cd 40                	int    $0x40
 3e2:	c3                   	ret

000003e3 <pipe>:
SYSCALL(pipe)
 3e3:	b8 04 00 00 00       	mov    $0x4,%eax
 3e8:	cd 40                	int    $0x40
 3ea:	c3                   	ret

000003eb <read>:
SYSCALL(read)
 3eb:	b8 05 00 00 00       	mov    $0x5,%eax
 3f0:	cd 40                	int    $0x40
 3f2:	c3                   	ret

000003f3 <write>:
SYSCALL(write)
 3f3:	b8 10 00 00 00       	mov    $0x10,%eax
 3f8:	cd 40                	int    $0x40
 3fa:	c3                   	ret

000003fb <close>:
SYSCALL(close)
 3fb:	b8 15 00 00 00       	mov    $0x15,%eax
 400:	cd 40                	int    $0x40
 402:	c3                   	ret

00000403 <kill>:
SYSCALL(kill)
 403:	b8 06 00 00 00       	mov    $0x6,%eax
 408:	cd 40                	int    $0x40
 40a:	c3                   	ret

0000040b <exec>:
SYSCALL(exec)
 40b:	b8 07 00 00 00       	mov    $0x7,%eax
 410:	cd 40                	int    $0x40
 412:	c3                   	ret

00000413 <open>:
SYSCALL(open)
 413:	b8 0f 00 00 00       	mov    $0xf,%eax
 418:	cd 40                	int    $0x40
 41a:	c3                   	ret

0000041b <mknod>:
SYSCALL(mknod)
 41b:	b8 11 00 00 00       	mov    $0x11,%eax
 420:	cd 40                	int    $0x40
 422:	c3                   	ret

00000423 <unlink>:
SYSCALL(unlink)
 423:	b8 12 00 00 00       	mov    $0x12,%eax
 428:	cd 40                	int    $0x40
 42a:	c3                   	ret

0000042b <fstat>:
SYSCALL(fstat)
 42b:	b8 08 00 00 00       	mov    $0x8,%eax
 430:	cd 40                	int    $0x40
 432:	c3                   	ret

00000433 <link>:
SYSCALL(link)
 433:	b8 13 00 00 00       	mov    $0x13,%eax
 438:	cd 40                	int    $0x40
 43a:	c3                   	ret

0000043b <mkdir>:
SYSCALL(mkdir)
 43b:	b8 14 00 00 00       	mov    $0x14,%eax
 440:	cd 40                	int    $0x40
 442:	c3                   	ret

00000443 <chdir>:
SYSCALL(chdir)
 443:	b8 09 00 00 00       	mov    $0x9,%eax
 448:	cd 40                	int    $0x40
 44a:	c3                   	ret

0000044b <dup>:
SYSCALL(dup)
 44b:	b8 0a 00 00 00       	mov    $0xa,%eax
 450:	cd 40                	int    $0x40
 452:	c3                   	ret

00000453 <getpid>:
SYSCALL(getpid)
 453:	b8 0b 00 00 00       	mov    $0xb,%eax
 458:	cd 40                	int    $0x40
 45a:	c3                   	ret

0000045b <sbrk>:
SYSCALL(sbrk)
 45b:	b8 0c 00 00 00       	mov    $0xc,%eax
 460:	cd 40                	int    $0x40
 462:	c3                   	ret

00000463 <sleep>:
SYSCALL(sleep)
 463:	b8 0d 00 00 00       	mov    $0xd,%eax
 468:	cd 40                	int    $0x40
 46a:	c3                   	ret

0000046b <uptime>:
SYSCALL(uptime)
 46b:	b8 0e 00 00 00       	mov    $0xe,%eax
 470:	cd 40                	int    $0x40
 472:	c3                   	ret
 473:	66 90                	xchg   %ax,%ax
 475:	66 90                	xchg   %ax,%ax
 477:	66 90                	xchg   %ax,%ax
 479:	66 90                	xchg   %ax,%ax
 47b:	66 90                	xchg   %ax,%ax
 47d:	66 90                	xchg   %ax,%ax
 47f:	90                   	nop

00000480 <printint>:
  write(fd, &c, 1);
}

static void
printint(int fd, int xx, int base, int sgn)
{
 480:	55                   	push   %ebp
 481:	89 e5                	mov    %esp,%ebp
 483:	57                   	push   %edi
 484:	56                   	push   %esi
 485:	53                   	push   %ebx
 486:	89 cb                	mov    %ecx,%ebx
 488:	83 ec 3c             	sub    $0x3c,%esp
 48b:	89 45 c4             	mov    %eax,-0x3c(%ebp)
  char buf[16];
  int i, neg;
  uint x;

  neg = 0;
  if(sgn && xx < 0){
 48e:	85 d2                	test   %edx,%edx
 490:	0f 89 9a 00 00 00    	jns    530 <printint+0xb0>
 496:	f6 45 08 01          	testb  $0x1,0x8(%ebp)
 49a:	0f 84 90 00 00 00    	je     530 <printint+0xb0>
    neg = 1;
    x = -xx;
 4a0:	f7 da                	neg    %edx
    neg = 1;
 4a2:	b8 01 00 00 00       	mov    $0x1,%eax
 4a7:	89 45 c0             	mov    %eax,-0x40(%ebp)
 4aa:	89 d1                	mov    %edx,%ecx
  } else {
    x = xx;
  }

  i = 0;
 4ac:	31 f6                	xor    %esi,%esi
 4ae:	66 90                	xchg   %ax,%ax
 4b0:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
 4b7:	00 
 4b8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
 4bf:	00 
  do{
    buf[i++] = digits[x % base];
 4c0:	89 c8                	mov    %ecx,%eax
 4c2:	31 d2                	xor    %edx,%edx
 4c4:	89 f7                	mov    %esi,%edi
 4c6:	f7 f3                	div    %ebx
 4c8:	8d 76 01             	lea    0x1(%esi),%esi
  }while((x /= base) != 0);
 4cb:	39 d9                	cmp    %ebx,%ecx
    buf[i++] = digits[x % base];
 4cd:	0f b6 92 c4 09 00 00 	movzbl 0x9c4(%edx),%edx
  }while((x /= base) != 0);
 4d4:	89 c1                	mov    %eax,%ecx
    buf[i++] = digits[x % base];
 4d6:	88 54 35 d7          	mov    %dl,-0x29(%ebp,%esi,1)
  }while((x /= base) != 0);
 4da:	73 e4                	jae    4c0 <printint+0x40>
  if(neg)
 4dc:	8b 45 c0             	mov    -0x40(%ebp),%eax
 4df:	85 c0                	test   %eax,%eax
 4e1:	74 07                	je     4ea <printint+0x6a>
    buf[i++] = '-';
 4e3:	c6 44 35 d8 2d       	movb   $0x2d,-0x28(%ebp,%esi,1)
 4e8:	89 f7                	mov    %esi,%edi

  while(--i >= 0)
 4ea:	8d 74 3d d8          	lea    -0x28(%ebp,%edi,1),%esi
 4ee:	8b 7d c4             	mov    -0x3c(%ebp),%edi
 4f1:	8d 5d d7             	lea    -0x29(%ebp),%ebx
 4f4:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
 4f8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
 4ff:	00 
    putc(fd, buf[i]);
 500:	0f b6 06             	movzbl (%esi),%eax
  write(fd, &c, 1);
 503:	83 ec 04             	sub    $0x4,%esp
  while(--i >= 0)
 506:	83 ee 01             	sub    $0x1,%esi
 509:	88 45 d7             	mov    %al,-0x29(%ebp)
  write(fd, &c, 1);
 50c:	8d 45 d7             	lea    -0x29(%ebp),%eax
 50f:	6a 01                	push   $0x1
 511:	50                   	push   %eax
 512:	57                   	push   %edi
 513:	e8 db fe ff ff       	call   3f3 <write>
  while(--i >= 0)
 518:	83 c4 10             	add    $0x10,%esp
 51b:	39 f3                	cmp    %esi,%ebx
 51d:	75 e1                	jne    500 <printint+0x80>
}
 51f:	8d 65 f4             	lea    -0xc(%ebp),%esp
 522:	5b                   	pop    %ebx
 523:	5e                   	pop    %esi
 524:	5f                   	pop    %edi
 525:	5d                   	pop    %ebp
 526:	c3                   	ret
 527:	90                   	nop
 528:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
 52f:	00 
  neg = 0;
 530:	31 c0                	xor    %eax,%eax
 532:	e9 70 ff ff ff       	jmp    4a7 <printint+0x27>
 537:	90                   	nop
 538:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
 53f:	00 

00000540 <printf>:

// Print to the given fd. Only understands %d, %x, %p, %s.
void
printf(int fd, const char *fmt, ...)
{
 540:	55                   	push   %ebp
 541:	89 e5                	mov    %esp,%ebp
 543:	57                   	push   %edi
 544:	56                   	push   %esi
 545:	53                   	push   %ebx
 546:	83 ec 2c             	sub    $0x2c,%esp
  int c, i, state;
  uint *ap;

  state = 0;
  ap = (uint*)(void*)&fmt + 1;
  for(i = 0; fmt[i]; i++){
 549:	8b 5d 0c             	mov    0xc(%ebp),%ebx
{
 54c:	8b 75 08             	mov    0x8(%ebp),%esi
  for(i = 0; fmt[i]; i++){
 54f:	0f b6 13             	movzbl (%ebx),%edx
 552:	83 c3 01             	add    $0x1,%ebx
 555:	84 d2                	test   %dl,%dl
 557:	0f 84 a0 00 00 00    	je     5fd <printf+0xbd>
 55d:	8d 45 10             	lea    0x10(%ebp),%eax
 560:	89 45 d4             	mov    %eax,-0x2c(%ebp)
    c = fmt[i] & 0xff;
 563:	8b 7d d4             	mov    -0x2c(%ebp),%edi
 566:	0f b6 c2             	movzbl %dl,%eax
    if(state == 0){
 569:	eb 28                	jmp    593 <printf+0x53>
 56b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  write(fd, &c, 1);
 570:	83 ec 04             	sub    $0x4,%esp
 573:	8d 45 e7             	lea    -0x19(%ebp),%eax
 576:	88 55 e7             	mov    %dl,-0x19(%ebp)
  for(i = 0; fmt[i]; i++){
 579:	83 c3 01             	add    $0x1,%ebx
  write(fd, &c, 1);
 57c:	6a 01                	push   $0x1
 57e:	50                   	push   %eax
 57f:	56                   	push   %esi
 580:	e8 6e fe ff ff       	call   3f3 <write>
  for(i = 0; fmt[i]; i++){
 585:	0f b6 53 ff          	movzbl -0x1(%ebx),%edx
 589:	83 c4 10             	add    $0x10,%esp
 58c:	84 d2                	test   %dl,%dl
 58e:	74 6d                	je     5fd <printf+0xbd>
    c = fmt[i] & 0xff;
 590:	0f b6 c2             	movzbl %dl,%eax
      if(c == '%'){
 593:	83 f8 25             	cmp    $0x25,%eax
 596:	75 d8                	jne    570 <printf+0x30>
  for(i = 0; fmt[i]; i++){
 598:	0f b6 13             	movzbl (%ebx),%edx
 59b:	84 d2                	test   %dl,%dl
 59d:	74 5e                	je     5fd <printf+0xbd>
    c = fmt[i] & 0xff;
 59f:	0f b6 c2             	movzbl %dl,%eax
        state = '%';
      } else {
        putc(fd, c);
      }
    } else if(state == '%'){
      if(c == 'd'){
 5a2:	80 fa 25             	cmp    $0x25,%dl
 5a5:	0f 84 25 01 00 00    	je     6d0 <printf+0x190>
 5ab:	83 e8 63             	sub    $0x63,%eax
 5ae:	83 f8 15             	cmp    $0x15,%eax
 5b1:	77 0d                	ja     5c0 <printf+0x80>
 5b3:	ff 24 85 6c 09 00 00 	jmp    *0x96c(,%eax,4)
 5ba:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  write(fd, &c, 1);
 5c0:	83 ec 04             	sub    $0x4,%esp
 5c3:	8d 4d e7             	lea    -0x19(%ebp),%ecx
 5c6:	88 55 d0             	mov    %dl,-0x30(%ebp)
        ap++;
      } else if(c == '%'){
        putc(fd, c);
      } else {
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
 5c9:	c6 45 e7 25          	movb   $0x25,-0x19(%ebp)
  write(fd, &c, 1);
 5cd:	6a 01                	push   $0x1
 5cf:	51                   	push   %ecx
 5d0:	89 4d d4             	mov    %ecx,-0x2c(%ebp)
 5d3:	56                   	push   %esi
 5d4:	e8 1a fe ff ff       	call   3f3 <write>
        putc(fd, c);
 5d9:	0f b6 55 d0          	movzbl -0x30(%ebp),%edx
  write(fd, &c, 1);
 5dd:	83 c4 0c             	add    $0xc,%esp
 5e0:	88 55 e7             	mov    %dl,-0x19(%ebp)
 5e3:	6a 01                	push   $0x1
 5e5:	8b 4d d4             	mov    -0x2c(%ebp),%ecx
 5e8:	51                   	push   %ecx
  for(i = 0; fmt[i]; i++){
 5e9:	83 c3 02             	add    $0x2,%ebx
  write(fd, &c, 1);
 5ec:	56                   	push   %esi
 5ed:	e8 01 fe ff ff       	call   3f3 <write>
  for(i = 0; fmt[i]; i++){
 5f2:	0f b6 53 ff          	movzbl -0x1(%ebx),%edx
 5f6:	83 c4 10             	add    $0x10,%esp
 5f9:	84 d2                	test   %dl,%dl
 5fb:	75 93                	jne    590 <printf+0x50>
      }
      state = 0;
    }
  }
}
 5fd:	8d 65 f4             	lea    -0xc(%ebp),%esp
 600:	5b                   	pop    %ebx
 601:	5e                   	pop    %esi
 602:	5f                   	pop    %edi
 603:	5d                   	pop    %ebp
 604:	c3                   	ret
 605:	8d 76 00             	lea    0x0(%esi),%esi
        printint(fd, *ap, 16, 0);
 608:	83 ec 0c             	sub    $0xc,%esp
 60b:	8b 17                	mov    (%edi),%edx
 60d:	b9 10 00 00 00       	mov    $0x10,%ecx
 612:	89 f0                	mov    %esi,%eax
 614:	6a 00                	push   $0x0
 616:	e8 65 fe ff ff       	call   480 <printint>
  for(i = 0; fmt[i]; i++){
 61b:	0f b6 53 01          	movzbl 0x1(%ebx),%edx
 61f:	83 c3 02             	add    $0x2,%ebx
 622:	83 c4 10             	add    $0x10,%esp
 625:	84 d2                	test   %dl,%dl
 627:	74 d4                	je     5fd <printf+0xbd>
        ap++;
 629:	83 c7 04             	add    $0x4,%edi
 62c:	e9 5f ff ff ff       	jmp    590 <printf+0x50>
 631:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
        s = (char*)*ap;
 638:	8b 07                	mov    (%edi),%eax
        ap++;
 63a:	83 c7 04             	add    $0x4,%edi
        if(s == 0)
 63d:	85 c0                	test   %eax,%eax
 63f:	0f 84 9b 00 00 00    	je     6e0 <printf+0x1a0>
        while(*s != 0){
 645:	0f b6 10             	movzbl (%eax),%edx
 648:	84 d2                	test   %dl,%dl
 64a:	0f 84 a2 00 00 00    	je     6f2 <printf+0x1b2>
 650:	89 7d d4             	mov    %edi,-0x2c(%ebp)
 653:	89 c7                	mov    %eax,%edi
 655:	89 d0                	mov    %edx,%eax
 657:	89 5d d0             	mov    %ebx,-0x30(%ebp)
 65a:	89 fb                	mov    %edi,%ebx
 65c:	8d 7d e7             	lea    -0x19(%ebp),%edi
 65f:	90                   	nop
  write(fd, &c, 1);
 660:	83 ec 04             	sub    $0x4,%esp
 663:	88 45 e7             	mov    %al,-0x19(%ebp)
          s++;
 666:	83 c3 01             	add    $0x1,%ebx
  write(fd, &c, 1);
 669:	6a 01                	push   $0x1
 66b:	57                   	push   %edi
 66c:	56                   	push   %esi
 66d:	e8 81 fd ff ff       	call   3f3 <write>
        while(*s != 0){
 672:	0f b6 03             	movzbl (%ebx),%eax
 675:	83 c4 10             	add    $0x10,%esp
 678:	84 c0                	test   %al,%al
 67a:	75 e4                	jne    660 <printf+0x120>
 67c:	8b 5d d0             	mov    -0x30(%ebp),%ebx
  for(i = 0; fmt[i]; i++){
 67f:	0f b6 53 01          	movzbl 0x1(%ebx),%edx
 683:	83 c3 02             	add    $0x2,%ebx
 686:	84 d2                	test   %dl,%dl
 688:	0f 85 d5 fe ff ff    	jne    563 <printf+0x23>
 68e:	e9 6a ff ff ff       	jmp    5fd <printf+0xbd>
 693:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
        printint(fd, *ap, 10, 1);
 698:	83 ec 0c             	sub    $0xc,%esp
 69b:	8b 17                	mov    (%edi),%edx
 69d:	b9 0a 00 00 00       	mov    $0xa,%ecx
 6a2:	89 f0                	mov    %esi,%eax
 6a4:	6a 01                	push   $0x1
 6a6:	e8 d5 fd ff ff       	call   480 <printint>
  for(i = 0; fmt[i]; i++){
 6ab:	e9 6b ff ff ff       	jmp    61b <printf+0xdb>
        putc(fd, *ap);
 6b0:	8b 07                	mov    (%edi),%eax
  write(fd, &c, 1);
 6b2:	83 ec 04             	sub    $0x4,%esp
 6b5:	8d 4d e7             	lea    -0x19(%ebp),%ecx
        putc(fd, *ap);
 6b8:	88 45 e7             	mov    %al,-0x19(%ebp)
  write(fd, &c, 1);
 6bb:	6a 01                	push   $0x1
 6bd:	51                   	push   %ecx
 6be:	56                   	push   %esi
 6bf:	e8 2f fd ff ff       	call   3f3 <write>
 6c4:	e9 52 ff ff ff       	jmp    61b <printf+0xdb>
 6c9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
 6d0:	83 ec 04             	sub    $0x4,%esp
 6d3:	88 55 e7             	mov    %dl,-0x19(%ebp)
 6d6:	8d 4d e7             	lea    -0x19(%ebp),%ecx
 6d9:	6a 01                	push   $0x1
 6db:	e9 08 ff ff ff       	jmp    5e8 <printf+0xa8>
          s = "(null)";
 6e0:	89 7d d4             	mov    %edi,-0x2c(%ebp)
 6e3:	b8 28 00 00 00       	mov    $0x28,%eax
 6e8:	bf 3e 09 00 00       	mov    $0x93e,%edi
 6ed:	e9 65 ff ff ff       	jmp    657 <printf+0x117>
  for(i = 0; fmt[i]; i++){
 6f2:	0f b6 53 01          	movzbl 0x1(%ebx),%edx
 6f6:	83 c3 02             	add    $0x2,%ebx
 6f9:	84 d2                	test   %dl,%dl
 6fb:	0f 85 8f fe ff ff    	jne    590 <printf+0x50>
 701:	e9 f7 fe ff ff       	jmp    5fd <printf+0xbd>
 706:	66 90                	xchg   %ax,%ax
 708:	66 90                	xchg   %ax,%ax
 70a:	66 90                	xchg   %ax,%ax
 70c:	66 90                	xchg   %ax,%ax
 70e:	66 90                	xchg   %ax,%ax
 710:	66 90                	xchg   %ax,%ax
 712:	66 90                	xchg   %ax,%ax
 714:	66 90                	xchg   %ax,%ax
 716:	66 90                	xchg   %ax,%ax
 718:	66 90                	xchg   %ax,%ax
 71a:	66 90                	xchg   %ax,%ax
 71c:	66 90                	xchg   %ax,%ax
 71e:	66 90                	xchg   %ax,%ax

00000720 <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 720:	55                   	push   %ebp
  Header *bp, *p;

  bp = (Header*)ap - 1;
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 721:	a1 78 0c 00 00       	mov    0xc78,%eax
{
 726:	89 e5                	mov    %esp,%ebp
 728:	57                   	push   %edi
 729:	56                   	push   %esi
 72a:	53                   	push   %ebx
 72b:	8b 5d 08             	mov    0x8(%ebp),%ebx
  bp = (Header*)ap - 1;
 72e:	8d 4b f8             	lea    -0x8(%ebx),%ecx
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 731:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
 738:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
 73f:	00 
 740:	89 c2                	mov    %eax,%edx
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 742:	8b 00                	mov    (%eax),%eax
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 744:	39 ca                	cmp    %ecx,%edx
 746:	73 30                	jae    778 <free+0x58>
 748:	39 c1                	cmp    %eax,%ecx
 74a:	72 04                	jb     750 <free+0x30>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 74c:	39 c2                	cmp    %eax,%edx
 74e:	72 f0                	jb     740 <free+0x20>
      break;
  if(bp + bp->s.size == p->s.ptr){
 750:	8b 73 fc             	mov    -0x4(%ebx),%esi
 753:	8d 3c f1             	lea    (%ecx,%esi,8),%edi
 756:	39 f8                	cmp    %edi,%eax
 758:	74 36                	je     790 <free+0x70>
    bp->s.size += p->s.ptr->s.size;
    bp->s.ptr = p->s.ptr->s.ptr;
 75a:	89 43 f8             	mov    %eax,-0x8(%ebx)
  } else
    bp->s.ptr = p->s.ptr;
  if(p + p->s.size == bp){
 75d:	8b 42 04             	mov    0x4(%edx),%eax
 760:	8d 34 c2             	lea    (%edx,%eax,8),%esi
 763:	39 f1                	cmp    %esi,%ecx
 765:	74 40                	je     7a7 <free+0x87>
    p->s.size += bp->s.size;
    p->s.ptr = bp->s.ptr;
 767:	89 0a                	mov    %ecx,(%edx)
  } else
    p->s.ptr = bp;
  freep = p;
}
 769:	5b                   	pop    %ebx
  freep = p;
 76a:	89 15 78 0c 00 00    	mov    %edx,0xc78
}
 770:	5e                   	pop    %esi
 771:	5f                   	pop    %edi
 772:	5d                   	pop    %ebp
 773:	c3                   	ret
 774:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 778:	39 c2                	cmp    %eax,%edx
 77a:	72 c4                	jb     740 <free+0x20>
 77c:	39 c1                	cmp    %eax,%ecx
 77e:	73 c0                	jae    740 <free+0x20>
  if(bp + bp->s.size == p->s.ptr){
 780:	8b 73 fc             	mov    -0x4(%ebx),%esi
 783:	8d 3c f1             	lea    (%ecx,%esi,8),%edi
 786:	39 f8                	cmp    %edi,%eax
 788:	75 d0                	jne    75a <free+0x3a>
 78a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    bp->s.size += p->s.ptr->s.size;
 790:	03 70 04             	add    0x4(%eax),%esi
 793:	89 73 fc             	mov    %esi,-0x4(%ebx)
    bp->s.ptr = p->s.ptr->s.ptr;
 796:	8b 02                	mov    (%edx),%eax
 798:	8b 00                	mov    (%eax),%eax
 79a:	89 43 f8             	mov    %eax,-0x8(%ebx)
  if(p + p->s.size == bp){
 79d:	8b 42 04             	mov    0x4(%edx),%eax
 7a0:	8d 34 c2             	lea    (%edx,%eax,8),%esi
 7a3:	39 f1                	cmp    %esi,%ecx
 7a5:	75 c0                	jne    767 <free+0x47>
    p->s.size += bp->s.size;
 7a7:	03 43 fc             	add    -0x4(%ebx),%eax
  freep = p;
 7aa:	89 15 78 0c 00 00    	mov    %edx,0xc78
    p->s.size += bp->s.size;
 7b0:	89 42 04             	mov    %eax,0x4(%edx)
    p->s.ptr = bp->s.ptr;
 7b3:	8b 4b f8             	mov    -0x8(%ebx),%ecx
 7b6:	89 0a                	mov    %ecx,(%edx)
}
 7b8:	5b                   	pop    %ebx
 7b9:	5e                   	pop    %esi
 7ba:	5f                   	pop    %edi
 7bb:	5d                   	pop    %ebp
 7bc:	c3                   	ret
 7bd:	8d 76 00             	lea    0x0(%esi),%esi

000007c0 <malloc>:
  return freep;
}

void*
malloc(uint nbytes)
{
 7c0:	55                   	push   %ebp
 7c1:	89 e5                	mov    %esp,%ebp
 7c3:	57                   	push   %edi
 7c4:	56                   	push   %esi
 7c5:	53                   	push   %ebx
 7c6:	83 ec 0c             	sub    $0xc,%esp
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1)/sizeof(Header) + 1;
 7c9:	8b 45 08             	mov    0x8(%ebp),%eax
  if((prevp = freep) == 0){
 7cc:	8b 15 78 0c 00 00    	mov    0xc78,%edx
  nunits = (nbytes + sizeof(Header) - 1)/sizeof(Header) + 1;
 7d2:	8d 78 07             	lea    0x7(%eax),%edi
 7d5:	c1 ef 03             	shr    $0x3,%edi
 7d8:	83 c7 01             	add    $0x1,%edi
  if((prevp = freep) == 0){
 7db:	85 d2                	test   %edx,%edx
 7dd:	0f 84 8d 00 00 00    	je     870 <malloc+0xb0>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 7e3:	8b 02                	mov    (%edx),%eax
    if(p->s.size >= nunits){
 7e5:	8b 48 04             	mov    0x4(%eax),%ecx
 7e8:	39 f9                	cmp    %edi,%ecx
 7ea:	73 64                	jae    850 <malloc+0x90>
  if(nu < 4096)
 7ec:	bb 00 10 00 00       	mov    $0x1000,%ebx
 7f1:	39 df                	cmp    %ebx,%edi
 7f3:	0f 43 df             	cmovae %edi,%ebx
  p = sbrk(nu * sizeof(Header));
 7f6:	8d 34 dd 00 00 00 00 	lea    0x0(,%ebx,8),%esi
 7fd:	eb 0a                	jmp    809 <malloc+0x49>
 7ff:	90                   	nop
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 800:	8b 02                	mov    (%edx),%eax
    if(p->s.size >= nunits){
 802:	8b 48 04             	mov    0x4(%eax),%ecx
 805:	39 f9                	cmp    %edi,%ecx
 807:	73 47                	jae    850 <malloc+0x90>
        p->s.size = nunits;
      }
      freep = prevp;
      return (void*)(p + 1);
    }
    if(p == freep)
 809:	89 c2                	mov    %eax,%edx
 80b:	39 05 78 0c 00 00    	cmp    %eax,0xc78
 811:	75 ed                	jne    800 <malloc+0x40>
  p = sbrk(nu * sizeof(Header));
 813:	83 ec 0c             	sub    $0xc,%esp
 816:	56                   	push   %esi
 817:	e8 3f fc ff ff       	call   45b <sbrk>
  if(p == (char*)-1)
 81c:	83 c4 10             	add    $0x10,%esp
 81f:	83 f8 ff             	cmp    $0xffffffff,%eax
 822:	74 1c                	je     840 <malloc+0x80>
  hp->s.size = nu;
 824:	89 58 04             	mov    %ebx,0x4(%eax)
  free((void*)(hp + 1));
 827:	83 ec 0c             	sub    $0xc,%esp
 82a:	83 c0 08             	add    $0x8,%eax
 82d:	50                   	push   %eax
 82e:	e8 ed fe ff ff       	call   720 <free>
  return freep;
 833:	8b 15 78 0c 00 00    	mov    0xc78,%edx
      if((p = morecore(nunits)) == 0)
 839:	83 c4 10             	add    $0x10,%esp
 83c:	85 d2                	test   %edx,%edx
 83e:	75 c0                	jne    800 <malloc+0x40>
        return 0;
  }
}
 840:	8d 65 f4             	lea    -0xc(%ebp),%esp
        return 0;
 843:	31 c0                	xor    %eax,%eax
}
 845:	5b                   	pop    %ebx
 846:	5e                   	pop    %esi
 847:	5f                   	pop    %edi
 848:	5d                   	pop    %ebp
 849:	c3                   	ret
 84a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
      if(p->s.size == nunits)
 850:	39 cf                	cmp    %ecx,%edi
 852:	74 4c                	je     8a0 <malloc+0xe0>
        p->s.size -= nunits;
 854:	29 f9                	sub    %edi,%ecx
 856:	89 48 04             	mov    %ecx,0x4(%eax)
        p += p->s.size;
 859:	8d 04 c8             	lea    (%eax,%ecx,8),%eax
        p->s.size = nunits;
 85c:	89 78 04             	mov    %edi,0x4(%eax)
      freep = prevp;
 85f:	89 15 78 0c 00 00    	mov    %edx,0xc78
}
 865:	8d 65 f4             	lea    -0xc(%ebp),%esp
      return (void*)(p + 1);
 868:	83 c0 08             	add    $0x8,%eax
}
 86b:	5b                   	pop    %ebx
 86c:	5e                   	pop    %esi
 86d:	5f                   	pop    %edi
 86e:	5d                   	pop    %ebp
 86f:	c3                   	ret
    base.s.ptr = freep = prevp = &base;
 870:	c7 05 78 0c 00 00 7c 	movl   $0xc7c,0xc78
 877:	0c 00 00 
    base.s.size = 0;
 87a:	b8 7c 0c 00 00       	mov    $0xc7c,%eax
    base.s.ptr = freep = prevp = &base;
 87f:	c7 05 7c 0c 00 00 7c 	movl   $0xc7c,0xc7c
 886:	0c 00 00 
    base.s.size = 0;
 889:	c7 05 80 0c 00 00 00 	movl   $0x0,0xc80
 890:	00 00 00 
    if(p->s.size >= nunits){
 893:	e9 54 ff ff ff       	jmp    7ec <malloc+0x2c>
 898:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
 89f:	00 
        prevp->s.ptr = p->s.ptr;
 8a0:	8b 08                	mov    (%eax),%ecx
 8a2:	89 0a                	mov    %ecx,(%edx)
 8a4:	eb b9                	jmp    85f <malloc+0x9f>
