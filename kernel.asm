
kernel:     file format elf32-i386


Disassembly of section .text:

80100000 <multiboot_header>:
80100000:	02 b0 ad 1b 00 00    	add    0x1bad(%eax),%dh
80100006:	00 00                	add    %al,(%eax)
80100008:	fe 4f 52             	decb   0x52(%edi)
8010000b:	e4                   	.byte 0xe4

8010000c <entry>:

# Entering xv6 on boot processor, with paging off.
.globl entry
entry:
  # Turn on page size extension for 4Mbyte pages
  movl    %cr4, %eax
8010000c:	0f 20 e0             	mov    %cr4,%eax
  orl     $(CR4_PSE), %eax
8010000f:	83 c8 10             	or     $0x10,%eax
  movl    %eax, %cr4
80100012:	0f 22 e0             	mov    %eax,%cr4
  # Set page directory
  movl    $(V2P_WO(entrypgdir)), %eax
80100015:	b8 00 a0 10 00       	mov    $0x10a000,%eax
  movl    %eax, %cr3
8010001a:	0f 22 d8             	mov    %eax,%cr3
  # Turn on paging.
  movl    %cr0, %eax
8010001d:	0f 20 c0             	mov    %cr0,%eax
  orl     $(CR0_PG|CR0_WP), %eax
80100020:	0d 00 00 01 80       	or     $0x80010000,%eax
  movl    %eax, %cr0
80100025:	0f 22 c0             	mov    %eax,%cr0

  # Set up the stack pointer.
  movl $(stack + KSTACKSIZE), %esp
80100028:	bc d0 64 11 80       	mov    $0x801164d0,%esp

  # Jump to main(), and switch to executing at
  # high addresses. The indirect call is needed because
  # the assembler produces a PC-relative instruction
  # for a direct jump.
  mov $main, %eax
8010002d:	b8 50 37 10 80       	mov    $0x80103750,%eax
  jmp *%eax
80100032:	ff e0                	jmp    *%eax
80100034:	66 90                	xchg   %ax,%ax
80100036:	66 90                	xchg   %ax,%ax
80100038:	66 90                	xchg   %ax,%ax
8010003a:	66 90                	xchg   %ax,%ax
8010003c:	66 90                	xchg   %ax,%ax
8010003e:	66 90                	xchg   %ax,%ax

80100040 <binit>:
  struct buf head;
} bcache;

void
binit(void)
{
80100040:	55                   	push   %ebp
80100041:	89 e5                	mov    %esp,%ebp
80100043:	53                   	push   %ebx

//PAGEBREAK!
  // Create linked list of buffers
  bcache.head.prev = &bcache.head;
  bcache.head.next = &bcache.head;
  for(b = bcache.buf; b < bcache.buf+NBUF; b++){
80100044:	bb 54 b5 10 80       	mov    $0x8010b554,%ebx
{
80100049:	83 ec 0c             	sub    $0xc,%esp
  initlock(&bcache.lock, "bcache");
8010004c:	68 80 79 10 80       	push   $0x80107980
80100051:	68 20 b5 10 80       	push   $0x8010b520
80100056:	e8 c5 4a 00 00       	call   80104b20 <initlock>
  bcache.head.next = &bcache.head;
8010005b:	83 c4 10             	add    $0x10,%esp
8010005e:	b8 1c fc 10 80       	mov    $0x8010fc1c,%eax
  bcache.head.prev = &bcache.head;
80100063:	c7 05 6c fc 10 80 1c 	movl   $0x8010fc1c,0x8010fc6c
8010006a:	fc 10 80 
  bcache.head.next = &bcache.head;
8010006d:	c7 05 70 fc 10 80 1c 	movl   $0x8010fc1c,0x8010fc70
80100074:	fc 10 80 
  for(b = bcache.buf; b < bcache.buf+NBUF; b++){
80100077:	eb 0d                	jmp    80100086 <binit+0x46>
80100079:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
80100080:	81 c3 5c 02 00 00    	add    $0x25c,%ebx
    b->next = bcache.head.next;
80100086:	89 43 54             	mov    %eax,0x54(%ebx)
    b->prev = &bcache.head;
    initsleeplock(&b->lock, "buffer");
80100089:	83 ec 08             	sub    $0x8,%esp
8010008c:	8d 43 0c             	lea    0xc(%ebx),%eax
    b->prev = &bcache.head;
8010008f:	c7 43 50 1c fc 10 80 	movl   $0x8010fc1c,0x50(%ebx)
    initsleeplock(&b->lock, "buffer");
80100096:	68 87 79 10 80       	push   $0x80107987
8010009b:	50                   	push   %eax
8010009c:	e8 4f 49 00 00       	call   801049f0 <initsleeplock>
    bcache.head.next->prev = b;
801000a1:	a1 70 fc 10 80       	mov    0x8010fc70,%eax
  for(b = bcache.buf; b < bcache.buf+NBUF; b++){
801000a6:	83 c4 10             	add    $0x10,%esp
    bcache.head.next->prev = b;
801000a9:	89 58 50             	mov    %ebx,0x50(%eax)
    bcache.head.next = b;
801000ac:	89 d8                	mov    %ebx,%eax
801000ae:	89 1d 70 fc 10 80    	mov    %ebx,0x8010fc70
  for(b = bcache.buf; b < bcache.buf+NBUF; b++){
801000b4:	81 fb c0 f9 10 80    	cmp    $0x8010f9c0,%ebx
801000ba:	75 c4                	jne    80100080 <binit+0x40>
  }
}
801000bc:	8b 5d fc             	mov    -0x4(%ebp),%ebx
801000bf:	c9                   	leave
801000c0:	c3                   	ret
801000c1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
801000c8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801000cf:	00 

801000d0 <bread>:
}

// Return a locked buf with the contents of the indicated block.
struct buf*
bread(uint dev, uint blockno)
{
801000d0:	55                   	push   %ebp
801000d1:	89 e5                	mov    %esp,%ebp
801000d3:	57                   	push   %edi
801000d4:	56                   	push   %esi
801000d5:	53                   	push   %ebx
801000d6:	83 ec 18             	sub    $0x18,%esp
801000d9:	8b 75 08             	mov    0x8(%ebp),%esi
801000dc:	8b 7d 0c             	mov    0xc(%ebp),%edi
  acquire(&bcache.lock);
801000df:	68 20 b5 10 80       	push   $0x8010b520
801000e4:	e8 57 4c 00 00       	call   80104d40 <acquire>
  for(b = bcache.head.next; b != &bcache.head; b = b->next){
801000e9:	8b 1d 70 fc 10 80    	mov    0x8010fc70,%ebx
801000ef:	83 c4 10             	add    $0x10,%esp
801000f2:	81 fb 1c fc 10 80    	cmp    $0x8010fc1c,%ebx
801000f8:	75 11                	jne    8010010b <bread+0x3b>
801000fa:	eb 24                	jmp    80100120 <bread+0x50>
801000fc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
80100100:	8b 5b 54             	mov    0x54(%ebx),%ebx
80100103:	81 fb 1c fc 10 80    	cmp    $0x8010fc1c,%ebx
80100109:	74 15                	je     80100120 <bread+0x50>
    if(b->dev == dev && b->blockno == blockno){
8010010b:	3b 73 04             	cmp    0x4(%ebx),%esi
8010010e:	75 f0                	jne    80100100 <bread+0x30>
80100110:	3b 7b 08             	cmp    0x8(%ebx),%edi
80100113:	75 eb                	jne    80100100 <bread+0x30>
      b->refcnt++;
80100115:	83 43 4c 01          	addl   $0x1,0x4c(%ebx)
      release(&bcache.lock);
80100119:	eb 4f                	jmp    8010016a <bread+0x9a>
8010011b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  for(b = bcache.head.prev; b != &bcache.head; b = b->prev){
80100120:	8b 1d 6c fc 10 80    	mov    0x8010fc6c,%ebx
80100126:	81 fb 1c fc 10 80    	cmp    $0x8010fc1c,%ebx
8010012c:	75 1d                	jne    8010014b <bread+0x7b>
8010012e:	eb 7e                	jmp    801001ae <bread+0xde>
80100130:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80100137:	00 
80100138:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010013f:	00 
80100140:	8b 5b 50             	mov    0x50(%ebx),%ebx
80100143:	81 fb 1c fc 10 80    	cmp    $0x8010fc1c,%ebx
80100149:	74 63                	je     801001ae <bread+0xde>
    if(b->refcnt == 0 && (b->flags & B_DIRTY) == 0) {
8010014b:	8b 43 4c             	mov    0x4c(%ebx),%eax
8010014e:	85 c0                	test   %eax,%eax
80100150:	75 ee                	jne    80100140 <bread+0x70>
80100152:	f6 03 04             	testb  $0x4,(%ebx)
80100155:	75 e9                	jne    80100140 <bread+0x70>
      b->dev = dev;
80100157:	89 73 04             	mov    %esi,0x4(%ebx)
      b->blockno = blockno;
8010015a:	89 7b 08             	mov    %edi,0x8(%ebx)
      b->flags = 0;
8010015d:	c7 03 00 00 00 00    	movl   $0x0,(%ebx)
      b->refcnt = 1;
80100163:	c7 43 4c 01 00 00 00 	movl   $0x1,0x4c(%ebx)
      release(&bcache.lock);
8010016a:	83 ec 0c             	sub    $0xc,%esp
8010016d:	68 20 b5 10 80       	push   $0x8010b520
80100172:	e8 69 4b 00 00       	call   80104ce0 <release>
      acquiresleep(&b->lock);
80100177:	8d 43 0c             	lea    0xc(%ebx),%eax
8010017a:	89 04 24             	mov    %eax,(%esp)
8010017d:	e8 ae 48 00 00       	call   80104a30 <acquiresleep>
      return b;
80100182:	83 c4 10             	add    $0x10,%esp
  struct buf *b;

  b = bget(dev, blockno);
  if((b->flags & B_VALID) == 0) {
80100185:	f6 03 02             	testb  $0x2,(%ebx)
80100188:	74 0e                	je     80100198 <bread+0xc8>
    iderw(b);
  }
  return b;
}
8010018a:	8d 65 f4             	lea    -0xc(%ebp),%esp
8010018d:	89 d8                	mov    %ebx,%eax
8010018f:	5b                   	pop    %ebx
80100190:	5e                   	pop    %esi
80100191:	5f                   	pop    %edi
80100192:	5d                   	pop    %ebp
80100193:	c3                   	ret
80100194:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    iderw(b);
80100198:	83 ec 0c             	sub    $0xc,%esp
8010019b:	53                   	push   %ebx
8010019c:	e8 7f 27 00 00       	call   80102920 <iderw>
801001a1:	83 c4 10             	add    $0x10,%esp
}
801001a4:	8d 65 f4             	lea    -0xc(%ebp),%esp
801001a7:	89 d8                	mov    %ebx,%eax
801001a9:	5b                   	pop    %ebx
801001aa:	5e                   	pop    %esi
801001ab:	5f                   	pop    %edi
801001ac:	5d                   	pop    %ebp
801001ad:	c3                   	ret
  panic("bget: no buffers");
801001ae:	83 ec 0c             	sub    $0xc,%esp
801001b1:	68 8e 79 10 80       	push   $0x8010798e
801001b6:	e8 c5 02 00 00       	call   80100480 <panic>
801001bb:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

801001c0 <bwrite>:

// Write b's contents to disk.  Must be locked.
void
bwrite(struct buf *b)
{
801001c0:	55                   	push   %ebp
801001c1:	89 e5                	mov    %esp,%ebp
801001c3:	53                   	push   %ebx
801001c4:	83 ec 10             	sub    $0x10,%esp
801001c7:	8b 5d 08             	mov    0x8(%ebp),%ebx
  if(!holdingsleep(&b->lock))
801001ca:	8d 43 0c             	lea    0xc(%ebx),%eax
801001cd:	50                   	push   %eax
801001ce:	e8 fd 48 00 00       	call   80104ad0 <holdingsleep>
801001d3:	83 c4 10             	add    $0x10,%esp
801001d6:	85 c0                	test   %eax,%eax
801001d8:	74 0f                	je     801001e9 <bwrite+0x29>
    panic("bwrite");
  b->flags |= B_DIRTY;
801001da:	83 0b 04             	orl    $0x4,(%ebx)
  iderw(b);
801001dd:	89 5d 08             	mov    %ebx,0x8(%ebp)
}
801001e0:	8b 5d fc             	mov    -0x4(%ebp),%ebx
801001e3:	c9                   	leave
  iderw(b);
801001e4:	e9 37 27 00 00       	jmp    80102920 <iderw>
    panic("bwrite");
801001e9:	83 ec 0c             	sub    $0xc,%esp
801001ec:	68 9f 79 10 80       	push   $0x8010799f
801001f1:	e8 8a 02 00 00       	call   80100480 <panic>
801001f6:	66 90                	xchg   %ax,%ax
801001f8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801001ff:	00 

80100200 <brelse>:

// Release a locked buffer.
// Move to the head of the MRU list.
void
brelse(struct buf *b)
{
80100200:	55                   	push   %ebp
80100201:	89 e5                	mov    %esp,%ebp
80100203:	56                   	push   %esi
80100204:	53                   	push   %ebx
80100205:	8b 5d 08             	mov    0x8(%ebp),%ebx
  if(!holdingsleep(&b->lock))
80100208:	8d 73 0c             	lea    0xc(%ebx),%esi
8010020b:	83 ec 0c             	sub    $0xc,%esp
8010020e:	56                   	push   %esi
8010020f:	e8 bc 48 00 00       	call   80104ad0 <holdingsleep>
80100214:	83 c4 10             	add    $0x10,%esp
80100217:	85 c0                	test   %eax,%eax
80100219:	74 63                	je     8010027e <brelse+0x7e>
    panic("brelse");

  releasesleep(&b->lock);
8010021b:	83 ec 0c             	sub    $0xc,%esp
8010021e:	56                   	push   %esi
8010021f:	e8 6c 48 00 00       	call   80104a90 <releasesleep>

  acquire(&bcache.lock);
80100224:	c7 04 24 20 b5 10 80 	movl   $0x8010b520,(%esp)
8010022b:	e8 10 4b 00 00       	call   80104d40 <acquire>
  b->refcnt--;
80100230:	8b 43 4c             	mov    0x4c(%ebx),%eax
  if (b->refcnt == 0) {
80100233:	83 c4 10             	add    $0x10,%esp
  b->refcnt--;
80100236:	83 e8 01             	sub    $0x1,%eax
80100239:	89 43 4c             	mov    %eax,0x4c(%ebx)
  if (b->refcnt == 0) {
8010023c:	85 c0                	test   %eax,%eax
8010023e:	75 2c                	jne    8010026c <brelse+0x6c>
    // no one is waiting for it.
    b->next->prev = b->prev;
80100240:	8b 53 54             	mov    0x54(%ebx),%edx
80100243:	8b 43 50             	mov    0x50(%ebx),%eax
80100246:	89 42 50             	mov    %eax,0x50(%edx)
    b->prev->next = b->next;
80100249:	8b 53 54             	mov    0x54(%ebx),%edx
8010024c:	89 50 54             	mov    %edx,0x54(%eax)
    b->next = bcache.head.next;
8010024f:	a1 70 fc 10 80       	mov    0x8010fc70,%eax
    b->prev = &bcache.head;
80100254:	c7 43 50 1c fc 10 80 	movl   $0x8010fc1c,0x50(%ebx)
    b->next = bcache.head.next;
8010025b:	89 43 54             	mov    %eax,0x54(%ebx)
    bcache.head.next->prev = b;
8010025e:	a1 70 fc 10 80       	mov    0x8010fc70,%eax
80100263:	89 58 50             	mov    %ebx,0x50(%eax)
    bcache.head.next = b;
80100266:	89 1d 70 fc 10 80    	mov    %ebx,0x8010fc70
  }
  
  release(&bcache.lock);
8010026c:	c7 45 08 20 b5 10 80 	movl   $0x8010b520,0x8(%ebp)
}
80100273:	8d 65 f8             	lea    -0x8(%ebp),%esp
80100276:	5b                   	pop    %ebx
80100277:	5e                   	pop    %esi
80100278:	5d                   	pop    %ebp
  release(&bcache.lock);
80100279:	e9 62 4a 00 00       	jmp    80104ce0 <release>
    panic("brelse");
8010027e:	83 ec 0c             	sub    $0xc,%esp
80100281:	68 a6 79 10 80       	push   $0x801079a6
80100286:	e8 f5 01 00 00       	call   80100480 <panic>
8010028b:	66 90                	xchg   %ax,%ax
8010028d:	66 90                	xchg   %ax,%ax
8010028f:	66 90                	xchg   %ax,%ax
80100291:	66 90                	xchg   %ax,%ax
80100293:	66 90                	xchg   %ax,%ax
80100295:	66 90                	xchg   %ax,%ax
80100297:	66 90                	xchg   %ax,%ax
80100299:	66 90                	xchg   %ax,%ax
8010029b:	66 90                	xchg   %ax,%ax
8010029d:	66 90                	xchg   %ax,%ax
8010029f:	90                   	nop

801002a0 <cursorleft>:
#define KEY_RT  0xE5

// Move the hardware cursor left without erasing text.
static void
cursorleft(int n)
{
801002a0:	55                   	push   %ebp
801002a1:	89 e5                	mov    %esp,%ebp
801002a3:	56                   	push   %esi
801002a4:	89 c6                	mov    %eax,%esi
801002a6:	53                   	push   %ebx
  int pos;
  int i;

  for(i = 0; i < n; i++)
801002a7:	85 c0                	test   %eax,%eax
801002a9:	0f 8e 91 00 00 00    	jle    80100340 <cursorleft+0xa0>
801002af:	31 db                	xor    %ebx,%ebx
801002b1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
801002b8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801002bf:	00 
    uartputc('\b');
801002c0:	83 ec 0c             	sub    $0xc,%esp
  for(i = 0; i < n; i++)
801002c3:	83 c3 01             	add    $0x1,%ebx
    uartputc('\b');
801002c6:	6a 08                	push   $0x8
801002c8:	e8 13 62 00 00       	call   801064e0 <uartputc>
  for(i = 0; i < n; i++)
801002cd:	83 c4 10             	add    $0x10,%esp
801002d0:	39 de                	cmp    %ebx,%esi
801002d2:	75 ec                	jne    801002c0 <cursorleft+0x20>
}

static inline void
outb(ushort port, uchar data)
{
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
801002d4:	b8 0e 00 00 00       	mov    $0xe,%eax
801002d9:	ba d4 03 00 00       	mov    $0x3d4,%edx
801002de:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
801002df:	ba d5 03 00 00       	mov    $0x3d5,%edx
801002e4:	ec                   	in     (%dx),%al

  outb(CRTPORT, 14);
  pos = inb(CRTPORT+1) << 8;
801002e5:	0f b6 c8             	movzbl %al,%ecx
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
801002e8:	ba d4 03 00 00       	mov    $0x3d4,%edx
801002ed:	b8 0f 00 00 00       	mov    $0xf,%eax
801002f2:	c1 e1 08             	shl    $0x8,%ecx
801002f5:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
801002f6:	ba d5 03 00 00       	mov    $0x3d5,%edx
801002fb:	ec                   	in     (%dx),%al
  outb(CRTPORT, 15);
  pos |= inb(CRTPORT+1);
801002fc:	0f b6 c0             	movzbl %al,%eax
801002ff:	31 db                	xor    %ebx,%ebx
80100301:	09 c8                	or     %ecx,%eax

  if(pos >= n)
80100303:	31 c9                	xor    %ecx,%ecx
80100305:	39 f0                	cmp    %esi,%eax
80100307:	7d 64                	jge    8010036d <cursorleft+0xcd>
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
80100309:	b8 0e 00 00 00       	mov    $0xe,%eax
8010030e:	ba d4 03 00 00       	mov    $0x3d4,%edx
80100313:	ee                   	out    %al,(%dx)
80100314:	ba d5 03 00 00       	mov    $0x3d5,%edx
80100319:	89 c8                	mov    %ecx,%eax
8010031b:	ee                   	out    %al,(%dx)
8010031c:	b8 0f 00 00 00       	mov    $0xf,%eax
80100321:	ba d4 03 00 00       	mov    $0x3d4,%edx
80100326:	ee                   	out    %al,(%dx)
80100327:	ba d5 03 00 00       	mov    $0x3d5,%edx
8010032c:	89 d8                	mov    %ebx,%eax
8010032e:	ee                   	out    %al,(%dx)

  outb(CRTPORT, 14);
  outb(CRTPORT+1, pos >> 8);
  outb(CRTPORT, 15);
  outb(CRTPORT+1, pos);
}
8010032f:	8d 65 f8             	lea    -0x8(%ebp),%esp
80100332:	5b                   	pop    %ebx
80100333:	5e                   	pop    %esi
80100334:	5d                   	pop    %ebp
80100335:	c3                   	ret
80100336:	66 90                	xchg   %ax,%ax
80100338:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010033f:	00 
80100340:	b8 0e 00 00 00       	mov    $0xe,%eax
80100345:	ba d4 03 00 00       	mov    $0x3d4,%edx
8010034a:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
8010034b:	ba d5 03 00 00       	mov    $0x3d5,%edx
80100350:	ec                   	in     (%dx),%al
  pos = inb(CRTPORT+1) << 8;
80100351:	0f b6 c8             	movzbl %al,%ecx
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
80100354:	ba d4 03 00 00       	mov    $0x3d4,%edx
80100359:	b8 0f 00 00 00       	mov    $0xf,%eax
8010035e:	c1 e1 08             	shl    $0x8,%ecx
80100361:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
80100362:	ba d5 03 00 00       	mov    $0x3d5,%edx
80100367:	ec                   	in     (%dx),%al
  pos |= inb(CRTPORT+1);
80100368:	0f b6 c0             	movzbl %al,%eax
8010036b:	09 c8                	or     %ecx,%eax
    pos -= n;
8010036d:	29 f0                	sub    %esi,%eax
  outb(CRTPORT+1, pos >> 8);
8010036f:	0f b6 cc             	movzbl %ah,%ecx
  outb(CRTPORT+1, pos);
80100372:	89 c3                	mov    %eax,%ebx
80100374:	eb 93                	jmp    80100309 <cursorleft+0x69>
80100376:	66 90                	xchg   %ax,%ax
80100378:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010037f:	00 

80100380 <consoleread>:
    procdump();
}

int
consoleread(struct inode *ip, char *dst, int n)
{
80100380:	55                   	push   %ebp
80100381:	89 e5                	mov    %esp,%ebp
80100383:	57                   	push   %edi
80100384:	56                   	push   %esi
80100385:	53                   	push   %ebx
80100386:	83 ec 18             	sub    $0x18,%esp
80100389:	8b 5d 10             	mov    0x10(%ebp),%ebx
8010038c:	8b 75 0c             	mov    0xc(%ebp),%esi
  uint target;
  int c;

  iunlock(ip);
8010038f:	ff 75 08             	push   0x8(%ebp)
  target = n;
80100392:	89 df                	mov    %ebx,%edi
  iunlock(ip);
80100394:	e8 17 1b 00 00       	call   80101eb0 <iunlock>
  acquire(&cons.lock);
80100399:	c7 04 24 20 ff 10 80 	movl   $0x8010ff20,(%esp)
801003a0:	e8 9b 49 00 00       	call   80104d40 <acquire>
  while(n > 0){
801003a5:	83 c4 10             	add    $0x10,%esp
801003a8:	85 db                	test   %ebx,%ebx
801003aa:	0f 8e 94 00 00 00    	jle    80100444 <consoleread+0xc4>
    while(input.r == input.w){
801003b0:	a1 00 ff 10 80       	mov    0x8010ff00,%eax
801003b5:	39 05 04 ff 10 80    	cmp    %eax,0x8010ff04
801003bb:	74 25                	je     801003e2 <consoleread+0x62>
801003bd:	eb 59                	jmp    80100418 <consoleread+0x98>
801003bf:	90                   	nop
      if(myproc()->killed){
        release(&cons.lock);
        ilock(ip);
        return -1;
      }
      sleep(&input.r, &cons.lock);
801003c0:	83 ec 08             	sub    $0x8,%esp
801003c3:	68 20 ff 10 80       	push   $0x8010ff20
801003c8:	68 00 ff 10 80       	push   $0x8010ff00
801003cd:	e8 ae 43 00 00       	call   80104780 <sleep>
    while(input.r == input.w){
801003d2:	a1 00 ff 10 80       	mov    0x8010ff00,%eax
801003d7:	83 c4 10             	add    $0x10,%esp
801003da:	3b 05 04 ff 10 80    	cmp    0x8010ff04,%eax
801003e0:	75 36                	jne    80100418 <consoleread+0x98>
      if(myproc()->killed){
801003e2:	e8 b9 3c 00 00       	call   801040a0 <myproc>
801003e7:	8b 48 24             	mov    0x24(%eax),%ecx
801003ea:	85 c9                	test   %ecx,%ecx
801003ec:	74 d2                	je     801003c0 <consoleread+0x40>
        release(&cons.lock);
801003ee:	83 ec 0c             	sub    $0xc,%esp
801003f1:	68 20 ff 10 80       	push   $0x8010ff20
801003f6:	e8 e5 48 00 00       	call   80104ce0 <release>
        ilock(ip);
801003fb:	5a                   	pop    %edx
801003fc:	ff 75 08             	push   0x8(%ebp)
801003ff:	e8 cc 19 00 00       	call   80101dd0 <ilock>
        return -1;
80100404:	83 c4 10             	add    $0x10,%esp
  }
  release(&cons.lock);
  ilock(ip);

  return target - n;
}
80100407:	8d 65 f4             	lea    -0xc(%ebp),%esp
        return -1;
8010040a:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
}
8010040f:	5b                   	pop    %ebx
80100410:	5e                   	pop    %esi
80100411:	5f                   	pop    %edi
80100412:	5d                   	pop    %ebp
80100413:	c3                   	ret
80100414:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    c = input.buf[input.r++ % INPUT_BUF];
80100418:	8d 50 01             	lea    0x1(%eax),%edx
8010041b:	89 15 00 ff 10 80    	mov    %edx,0x8010ff00
80100421:	89 c2                	mov    %eax,%edx
80100423:	83 e2 7f             	and    $0x7f,%edx
80100426:	0f be 8a 80 fe 10 80 	movsbl -0x7fef0180(%edx),%ecx
    if(c == C('D')){  // EOF
8010042d:	80 f9 04             	cmp    $0x4,%cl
80100430:	74 37                	je     80100469 <consoleread+0xe9>
    *dst++ = c;
80100432:	83 c6 01             	add    $0x1,%esi
    --n;
80100435:	83 eb 01             	sub    $0x1,%ebx
    *dst++ = c;
80100438:	88 4e ff             	mov    %cl,-0x1(%esi)
    if(c == '\n')
8010043b:	83 f9 0a             	cmp    $0xa,%ecx
8010043e:	0f 85 64 ff ff ff    	jne    801003a8 <consoleread+0x28>
  release(&cons.lock);
80100444:	83 ec 0c             	sub    $0xc,%esp
80100447:	68 20 ff 10 80       	push   $0x8010ff20
8010044c:	e8 8f 48 00 00       	call   80104ce0 <release>
  ilock(ip);
80100451:	58                   	pop    %eax
80100452:	ff 75 08             	push   0x8(%ebp)
80100455:	e8 76 19 00 00       	call   80101dd0 <ilock>
  return target - n;
8010045a:	89 f8                	mov    %edi,%eax
8010045c:	83 c4 10             	add    $0x10,%esp
}
8010045f:	8d 65 f4             	lea    -0xc(%ebp),%esp
  return target - n;
80100462:	29 d8                	sub    %ebx,%eax
}
80100464:	5b                   	pop    %ebx
80100465:	5e                   	pop    %esi
80100466:	5f                   	pop    %edi
80100467:	5d                   	pop    %ebp
80100468:	c3                   	ret
      if(n < target){
80100469:	39 fb                	cmp    %edi,%ebx
8010046b:	73 d7                	jae    80100444 <consoleread+0xc4>
        input.r--;
8010046d:	a3 00 ff 10 80       	mov    %eax,0x8010ff00
80100472:	eb d0                	jmp    80100444 <consoleread+0xc4>
80100474:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
80100478:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010047f:	00 

80100480 <panic>:
{
80100480:	55                   	push   %ebp
80100481:	89 e5                	mov    %esp,%ebp
80100483:	53                   	push   %ebx
80100484:	83 ec 34             	sub    $0x34,%esp
}

static inline void
cli(void)
{
  asm volatile("cli");
80100487:	fa                   	cli
  cons.locking = 0;
80100488:	c7 05 54 ff 10 80 00 	movl   $0x0,0x8010ff54
8010048f:	00 00 00 
  getcallerpcs(&s, pcs);
80100492:	8d 5d d0             	lea    -0x30(%ebp),%ebx
  cprintf("lapicid %d: panic: ", lapicid());
80100495:	e8 e6 2a 00 00       	call   80102f80 <lapicid>
8010049a:	83 ec 08             	sub    $0x8,%esp
8010049d:	50                   	push   %eax
8010049e:	68 ad 79 10 80       	push   $0x801079ad
801004a3:	e8 68 04 00 00       	call   80100910 <cprintf>
  cprintf(s);
801004a8:	58                   	pop    %eax
801004a9:	ff 75 08             	push   0x8(%ebp)
801004ac:	e8 5f 04 00 00       	call   80100910 <cprintf>
  cprintf("\n");
801004b1:	c7 04 24 2f 7e 10 80 	movl   $0x80107e2f,(%esp)
801004b8:	e8 53 04 00 00       	call   80100910 <cprintf>
  getcallerpcs(&s, pcs);
801004bd:	8d 45 08             	lea    0x8(%ebp),%eax
801004c0:	5a                   	pop    %edx
801004c1:	59                   	pop    %ecx
801004c2:	53                   	push   %ebx
801004c3:	50                   	push   %eax
801004c4:	e8 77 46 00 00       	call   80104b40 <getcallerpcs>
  for(i=0; i<10; i++)
801004c9:	83 c4 10             	add    $0x10,%esp
801004cc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    cprintf(" %p", pcs[i]);
801004d0:	83 ec 08             	sub    $0x8,%esp
801004d3:	ff 33                	push   (%ebx)
  for(i=0; i<10; i++)
801004d5:	83 c3 04             	add    $0x4,%ebx
    cprintf(" %p", pcs[i]);
801004d8:	68 c1 79 10 80       	push   $0x801079c1
801004dd:	e8 2e 04 00 00       	call   80100910 <cprintf>
  for(i=0; i<10; i++)
801004e2:	8d 45 f8             	lea    -0x8(%ebp),%eax
801004e5:	83 c4 10             	add    $0x10,%esp
801004e8:	39 c3                	cmp    %eax,%ebx
801004ea:	75 e4                	jne    801004d0 <panic+0x50>
  panicked = 1; // freeze other CPU
801004ec:	c7 05 58 ff 10 80 01 	movl   $0x1,0x8010ff58
801004f3:	00 00 00 
  for(;;)
801004f6:	eb fe                	jmp    801004f6 <panic+0x76>
801004f8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801004ff:	00 

80100500 <consputc.part.0>:
consputc(int c)
80100500:	55                   	push   %ebp
80100501:	89 e5                	mov    %esp,%ebp
80100503:	57                   	push   %edi
80100504:	56                   	push   %esi
80100505:	53                   	push   %ebx
80100506:	83 ec 0c             	sub    $0xc,%esp
  if(c == BACKSPACE){
80100509:	3d 00 01 00 00       	cmp    $0x100,%eax
8010050e:	0f 84 cc 00 00 00    	je     801005e0 <consputc.part.0+0xe0>
    uartputc(c);
80100514:	83 ec 0c             	sub    $0xc,%esp
80100517:	89 c3                	mov    %eax,%ebx
80100519:	50                   	push   %eax
8010051a:	e8 c1 5f 00 00       	call   801064e0 <uartputc>
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
8010051f:	b8 0e 00 00 00       	mov    $0xe,%eax
80100524:	ba d4 03 00 00       	mov    $0x3d4,%edx
80100529:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
8010052a:	ba d5 03 00 00       	mov    $0x3d5,%edx
8010052f:	ec                   	in     (%dx),%al
  pos = inb(CRTPORT+1) << 8;
80100530:	0f b6 c8             	movzbl %al,%ecx
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
80100533:	ba d4 03 00 00       	mov    $0x3d4,%edx
80100538:	b8 0f 00 00 00       	mov    $0xf,%eax
8010053d:	c1 e1 08             	shl    $0x8,%ecx
80100540:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
80100541:	ba d5 03 00 00       	mov    $0x3d5,%edx
80100546:	ec                   	in     (%dx),%al
  pos |= inb(CRTPORT+1);
80100547:	0f b6 c0             	movzbl %al,%eax
  if(c == '\n')
8010054a:	83 c4 10             	add    $0x10,%esp
  pos |= inb(CRTPORT+1);
8010054d:	09 c8                	or     %ecx,%eax
  if(c == '\n')
8010054f:	83 fb 0a             	cmp    $0xa,%ebx
80100552:	75 74                	jne    801005c8 <consputc.part.0+0xc8>
    pos += 80 - pos%80;
80100554:	ba cd cc cc cc       	mov    $0xcccccccd,%edx
80100559:	f7 e2                	mul    %edx
8010055b:	c1 ea 06             	shr    $0x6,%edx
8010055e:	8d 04 92             	lea    (%edx,%edx,4),%eax
80100561:	c1 e0 04             	shl    $0x4,%eax
80100564:	8d 78 50             	lea    0x50(%eax),%edi
  if(pos < 0 || pos > 25*80)
80100567:	81 ff d0 07 00 00    	cmp    $0x7d0,%edi
8010056d:	0f 8f 23 01 00 00    	jg     80100696 <consputc.part.0+0x196>
  if((pos/80) >= 24){  // Scroll up.
80100573:	81 ff 7f 07 00 00    	cmp    $0x77f,%edi
80100579:	0f 8f c1 00 00 00    	jg     80100640 <consputc.part.0+0x140>
  outb(CRTPORT+1, pos>>8);
8010057f:	89 f8                	mov    %edi,%eax
  outb(CRTPORT+1, pos);
80100581:	89 fb                	mov    %edi,%ebx
  crt[pos] = ' ' | 0x0700;
80100583:	8d bc 3f 00 80 0b 80 	lea    -0x7ff48000(%edi,%edi,1),%edi
  outb(CRTPORT+1, pos>>8);
8010058a:	0f b6 f4             	movzbl %ah,%esi
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
8010058d:	b8 0e 00 00 00       	mov    $0xe,%eax
80100592:	ba d4 03 00 00       	mov    $0x3d4,%edx
80100597:	ee                   	out    %al,(%dx)
80100598:	ba d5 03 00 00       	mov    $0x3d5,%edx
8010059d:	89 f0                	mov    %esi,%eax
8010059f:	ee                   	out    %al,(%dx)
801005a0:	b8 0f 00 00 00       	mov    $0xf,%eax
801005a5:	ba d4 03 00 00       	mov    $0x3d4,%edx
801005aa:	ee                   	out    %al,(%dx)
801005ab:	ba d5 03 00 00       	mov    $0x3d5,%edx
801005b0:	89 d8                	mov    %ebx,%eax
801005b2:	ee                   	out    %al,(%dx)
  crt[pos] = ' ' | 0x0700;
801005b3:	b8 20 07 00 00       	mov    $0x720,%eax
801005b8:	66 89 07             	mov    %ax,(%edi)
}
801005bb:	8d 65 f4             	lea    -0xc(%ebp),%esp
801005be:	5b                   	pop    %ebx
801005bf:	5e                   	pop    %esi
801005c0:	5f                   	pop    %edi
801005c1:	5d                   	pop    %ebp
801005c2:	c3                   	ret
801005c3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
    crt[pos++] = (c&0xff) | 0x0700;  // black on white
801005c8:	0f b6 db             	movzbl %bl,%ebx
801005cb:	8d 78 01             	lea    0x1(%eax),%edi
801005ce:	80 cf 07             	or     $0x7,%bh
801005d1:	66 89 9c 00 00 80 0b 	mov    %bx,-0x7ff48000(%eax,%eax,1)
801005d8:	80 
801005d9:	eb 8c                	jmp    80100567 <consputc.part.0+0x67>
801005db:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
    uartputc('\b'); uartputc(' '); uartputc('\b');
801005e0:	83 ec 0c             	sub    $0xc,%esp
801005e3:	6a 08                	push   $0x8
801005e5:	e8 f6 5e 00 00       	call   801064e0 <uartputc>
801005ea:	c7 04 24 20 00 00 00 	movl   $0x20,(%esp)
801005f1:	e8 ea 5e 00 00       	call   801064e0 <uartputc>
801005f6:	c7 04 24 08 00 00 00 	movl   $0x8,(%esp)
801005fd:	e8 de 5e 00 00       	call   801064e0 <uartputc>
80100602:	b8 0e 00 00 00       	mov    $0xe,%eax
80100607:	ba d4 03 00 00       	mov    $0x3d4,%edx
8010060c:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
8010060d:	ba d5 03 00 00       	mov    $0x3d5,%edx
80100612:	ec                   	in     (%dx),%al
  pos = inb(CRTPORT+1) << 8;
80100613:	0f b6 d8             	movzbl %al,%ebx
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
80100616:	ba d4 03 00 00       	mov    $0x3d4,%edx
8010061b:	b8 0f 00 00 00       	mov    $0xf,%eax
80100620:	c1 e3 08             	shl    $0x8,%ebx
80100623:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
80100624:	ba d5 03 00 00       	mov    $0x3d5,%edx
80100629:	ec                   	in     (%dx),%al
  pos |= inb(CRTPORT+1);
8010062a:	0f b6 c8             	movzbl %al,%ecx
    if(pos > 0) --pos;
8010062d:	83 c4 10             	add    $0x10,%esp
80100630:	09 d9                	or     %ebx,%ecx
80100632:	74 54                	je     80100688 <consputc.part.0+0x188>
80100634:	8d 79 ff             	lea    -0x1(%ecx),%edi
80100637:	e9 2b ff ff ff       	jmp    80100567 <consputc.part.0+0x67>
8010063c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    memmove(crt, crt+80, sizeof(crt[0])*23*80);
80100640:	83 ec 04             	sub    $0x4,%esp
    pos -= 80;
80100643:	8d 5f b0             	lea    -0x50(%edi),%ebx
    memset(crt+pos, 0, sizeof(crt[0])*(24*80 - pos));
80100646:	8d bc 3f 60 7f 0b 80 	lea    -0x7ff480a0(%edi,%edi,1),%edi
  outb(CRTPORT+1, pos);
8010064d:	be 07 00 00 00       	mov    $0x7,%esi
    memmove(crt, crt+80, sizeof(crt[0])*23*80);
80100652:	68 60 0e 00 00       	push   $0xe60
80100657:	68 a0 80 0b 80       	push   $0x800b80a0
8010065c:	68 00 80 0b 80       	push   $0x800b8000
80100661:	e8 8a 48 00 00       	call   80104ef0 <memmove>
    memset(crt+pos, 0, sizeof(crt[0])*(24*80 - pos));
80100666:	b8 80 07 00 00       	mov    $0x780,%eax
8010066b:	83 c4 0c             	add    $0xc,%esp
8010066e:	29 d8                	sub    %ebx,%eax
80100670:	01 c0                	add    %eax,%eax
80100672:	50                   	push   %eax
80100673:	6a 00                	push   $0x0
80100675:	57                   	push   %edi
80100676:	e8 e5 47 00 00       	call   80104e60 <memset>
  outb(CRTPORT+1, pos);
8010067b:	83 c4 10             	add    $0x10,%esp
8010067e:	e9 0a ff ff ff       	jmp    8010058d <consputc.part.0+0x8d>
80100683:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
80100688:	bf 00 80 0b 80       	mov    $0x800b8000,%edi
8010068d:	31 db                	xor    %ebx,%ebx
8010068f:	31 f6                	xor    %esi,%esi
80100691:	e9 f7 fe ff ff       	jmp    8010058d <consputc.part.0+0x8d>
    panic("pos under/overflow");
80100696:	83 ec 0c             	sub    $0xc,%esp
80100699:	68 c5 79 10 80       	push   $0x801079c5
8010069e:	e8 dd fd ff ff       	call   80100480 <panic>
801006a3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
801006a8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801006af:	00 

801006b0 <consolewrite>:

int
consolewrite(struct inode *ip, char *buf, int n)
{
801006b0:	55                   	push   %ebp
801006b1:	89 e5                	mov    %esp,%ebp
801006b3:	57                   	push   %edi
801006b4:	56                   	push   %esi
801006b5:	53                   	push   %ebx
801006b6:	83 ec 18             	sub    $0x18,%esp
801006b9:	8b 75 10             	mov    0x10(%ebp),%esi
  int i;

  iunlock(ip);
801006bc:	ff 75 08             	push   0x8(%ebp)
801006bf:	e8 ec 17 00 00       	call   80101eb0 <iunlock>
  acquire(&cons.lock);
801006c4:	c7 04 24 20 ff 10 80 	movl   $0x8010ff20,(%esp)
801006cb:	e8 70 46 00 00       	call   80104d40 <acquire>
  for(i = 0; i < n; i++)
801006d0:	83 c4 10             	add    $0x10,%esp
801006d3:	85 f6                	test   %esi,%esi
801006d5:	7e 28                	jle    801006ff <consolewrite+0x4f>
801006d7:	8b 5d 0c             	mov    0xc(%ebp),%ebx
801006da:	8d 3c 33             	lea    (%ebx,%esi,1),%edi
  if(panicked){
801006dd:	8b 15 58 ff 10 80    	mov    0x8010ff58,%edx
801006e3:	85 d2                	test   %edx,%edx
801006e5:	74 09                	je     801006f0 <consolewrite+0x40>
  asm volatile("cli");
801006e7:	fa                   	cli
    for(;;)
801006e8:	eb fe                	jmp    801006e8 <consolewrite+0x38>
801006ea:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    consputc(buf[i] & 0xff);
801006f0:	0f b6 03             	movzbl (%ebx),%eax
  for(i = 0; i < n; i++)
801006f3:	83 c3 01             	add    $0x1,%ebx
801006f6:	e8 05 fe ff ff       	call   80100500 <consputc.part.0>
801006fb:	39 fb                	cmp    %edi,%ebx
801006fd:	75 de                	jne    801006dd <consolewrite+0x2d>
  release(&cons.lock);
801006ff:	83 ec 0c             	sub    $0xc,%esp
80100702:	68 20 ff 10 80       	push   $0x8010ff20
80100707:	e8 d4 45 00 00       	call   80104ce0 <release>
  ilock(ip);
8010070c:	58                   	pop    %eax
8010070d:	ff 75 08             	push   0x8(%ebp)
80100710:	e8 bb 16 00 00       	call   80101dd0 <ilock>

  return n;
}
80100715:	8d 65 f4             	lea    -0xc(%ebp),%esp
80100718:	89 f0                	mov    %esi,%eax
8010071a:	5b                   	pop    %ebx
8010071b:	5e                   	pop    %esi
8010071c:	5f                   	pop    %edi
8010071d:	5d                   	pop    %ebp
8010071e:	c3                   	ret
8010071f:	90                   	nop

80100720 <printint>:
{
80100720:	55                   	push   %ebp
80100721:	89 e5                	mov    %esp,%ebp
80100723:	57                   	push   %edi
80100724:	56                   	push   %esi
80100725:	53                   	push   %ebx
80100726:	89 d3                	mov    %edx,%ebx
80100728:	83 ec 2c             	sub    $0x2c,%esp
  if(sign && (sign = xx < 0))
8010072b:	85 c0                	test   %eax,%eax
8010072d:	79 05                	jns    80100734 <printint+0x14>
8010072f:	83 e1 01             	and    $0x1,%ecx
80100732:	75 5d                	jne    80100791 <printint+0x71>
80100734:	c7 45 d4 00 00 00 00 	movl   $0x0,-0x2c(%ebp)
8010073b:	89 c1                	mov    %eax,%ecx
  i = 0;
8010073d:	31 f6                	xor    %esi,%esi
8010073f:	90                   	nop
    buf[i++] = digits[x % base];
80100740:	89 c8                	mov    %ecx,%eax
80100742:	31 d2                	xor    %edx,%edx
80100744:	89 f7                	mov    %esi,%edi
80100746:	f7 f3                	div    %ebx
80100748:	8d 76 01             	lea    0x1(%esi),%esi
  }while((x /= base) != 0);
8010074b:	39 d9                	cmp    %ebx,%ecx
    buf[i++] = digits[x % base];
8010074d:	0f b6 92 c4 7e 10 80 	movzbl -0x7fef813c(%edx),%edx
  }while((x /= base) != 0);
80100754:	89 c1                	mov    %eax,%ecx
    buf[i++] = digits[x % base];
80100756:	88 54 35 d7          	mov    %dl,-0x29(%ebp,%esi,1)
  }while((x /= base) != 0);
8010075a:	73 e4                	jae    80100740 <printint+0x20>
  if(sign)
8010075c:	8b 55 d4             	mov    -0x2c(%ebp),%edx
8010075f:	85 d2                	test   %edx,%edx
80100761:	74 07                	je     8010076a <printint+0x4a>
    buf[i++] = '-';
80100763:	c6 44 35 d8 2d       	movb   $0x2d,-0x28(%ebp,%esi,1)
80100768:	89 f7                	mov    %esi,%edi
  while(--i >= 0)
8010076a:	8d 5d d8             	lea    -0x28(%ebp),%ebx
8010076d:	01 df                	add    %ebx,%edi
  if(panicked){
8010076f:	a1 58 ff 10 80       	mov    0x8010ff58,%eax
80100774:	85 c0                	test   %eax,%eax
80100776:	74 08                	je     80100780 <printint+0x60>
80100778:	fa                   	cli
    for(;;)
80100779:	eb fe                	jmp    80100779 <printint+0x59>
8010077b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
    consputc(buf[i]);
80100780:	0f be 07             	movsbl (%edi),%eax
80100783:	e8 78 fd ff ff       	call   80100500 <consputc.part.0>
  while(--i >= 0)
80100788:	39 fb                	cmp    %edi,%ebx
8010078a:	74 10                	je     8010079c <printint+0x7c>
8010078c:	83 ef 01             	sub    $0x1,%edi
8010078f:	eb de                	jmp    8010076f <printint+0x4f>
  if(sign && (sign = xx < 0))
80100791:	c7 45 d4 01 00 00 00 	movl   $0x1,-0x2c(%ebp)
    x = -xx;
80100798:	f7 d8                	neg    %eax
8010079a:	eb 9f                	jmp    8010073b <printint+0x1b>
}
8010079c:	83 c4 2c             	add    $0x2c,%esp
8010079f:	5b                   	pop    %ebx
801007a0:	5e                   	pop    %esi
801007a1:	5f                   	pop    %edi
801007a2:	5d                   	pop    %ebp
801007a3:	c3                   	ret
801007a4:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
801007a8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801007af:	00 

801007b0 <redraw_tail>:
{
801007b0:	55                   	push   %ebp
801007b1:	89 e5                	mov    %esp,%ebp
801007b3:	53                   	push   %ebx
801007b4:	83 ec 04             	sub    $0x4,%esp
  for(i = input.c; i < input.e; i++)
801007b7:	8b 1d 0c ff 10 80    	mov    0x8010ff0c,%ebx
801007bd:	3b 1d 08 ff 10 80    	cmp    0x8010ff08,%ebx
801007c3:	73 2f                	jae    801007f4 <redraw_tail+0x44>
  if(panicked){
801007c5:	8b 15 58 ff 10 80    	mov    0x8010ff58,%edx
801007cb:	85 d2                	test   %edx,%edx
801007cd:	74 09                	je     801007d8 <redraw_tail+0x28>
801007cf:	fa                   	cli
    for(;;)
801007d0:	eb fe                	jmp    801007d0 <redraw_tail+0x20>
801007d2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    consputc(input.buf[i % INPUT_BUF]);
801007d8:	89 d8                	mov    %ebx,%eax
  for(i = input.c; i < input.e; i++)
801007da:	83 c3 01             	add    $0x1,%ebx
    consputc(input.buf[i % INPUT_BUF]);
801007dd:	83 e0 7f             	and    $0x7f,%eax
801007e0:	0f be 80 80 fe 10 80 	movsbl -0x7fef0180(%eax),%eax
801007e7:	e8 14 fd ff ff       	call   80100500 <consputc.part.0>
  for(i = input.c; i < input.e; i++)
801007ec:	3b 1d 08 ff 10 80    	cmp    0x8010ff08,%ebx
801007f2:	72 d1                	jb     801007c5 <redraw_tail+0x15>
  if(panicked){
801007f4:	a1 58 ff 10 80       	mov    0x8010ff58,%eax
801007f9:	85 c0                	test   %eax,%eax
801007fb:	74 03                	je     80100800 <redraw_tail+0x50>
801007fd:	fa                   	cli
    for(;;)
801007fe:	eb fe                	jmp    801007fe <redraw_tail+0x4e>
80100800:	b8 20 00 00 00       	mov    $0x20,%eax
80100805:	e8 f6 fc ff ff       	call   80100500 <consputc.part.0>
  cursorleft(input.e - input.c + 1);
8010080a:	a1 08 ff 10 80       	mov    0x8010ff08,%eax
}
8010080f:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  cursorleft(input.e - input.c + 1);
80100812:	83 c0 01             	add    $0x1,%eax
80100815:	2b 05 0c ff 10 80    	sub    0x8010ff0c,%eax
}
8010081b:	c9                   	leave
  cursorleft(input.e - input.c + 1);
8010081c:	e9 7f fa ff ff       	jmp    801002a0 <cursorleft>
80100821:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
80100828:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010082f:	00 

80100830 <delete_before_cursor>:
{
80100830:	55                   	push   %ebp
80100831:	89 e5                	mov    %esp,%ebp
80100833:	56                   	push   %esi
80100834:	53                   	push   %ebx
  if(input.c <= input.w)
80100835:	8b 35 0c ff 10 80    	mov    0x8010ff0c,%esi
8010083b:	39 35 04 ff 10 80    	cmp    %esi,0x8010ff04
80100841:	0f 83 c1 00 00 00    	jae    80100908 <delete_before_cursor+0xd8>
  for(i = input.c - 1; i < input.e - 1; i++)
80100847:	a1 08 ff 10 80       	mov    0x8010ff08,%eax
8010084c:	83 ee 01             	sub    $0x1,%esi
8010084f:	8d 58 ff             	lea    -0x1(%eax),%ebx
80100852:	39 de                	cmp    %ebx,%esi
80100854:	73 28                	jae    8010087e <delete_before_cursor+0x4e>
80100856:	89 f0                	mov    %esi,%eax
80100858:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010085f:	00 
    input.buf[i % INPUT_BUF] =
80100860:	89 c2                	mov    %eax,%edx
      input.buf[(i + 1) % INPUT_BUF];
80100862:	83 c0 01             	add    $0x1,%eax
80100865:	89 c1                	mov    %eax,%ecx
    input.buf[i % INPUT_BUF] =
80100867:	83 e2 7f             	and    $0x7f,%edx
      input.buf[(i + 1) % INPUT_BUF];
8010086a:	83 e1 7f             	and    $0x7f,%ecx
8010086d:	0f b6 89 80 fe 10 80 	movzbl -0x7fef0180(%ecx),%ecx
    input.buf[i % INPUT_BUF] =
80100874:	88 8a 80 fe 10 80    	mov    %cl,-0x7fef0180(%edx)
  for(i = input.c - 1; i < input.e - 1; i++)
8010087a:	39 d8                	cmp    %ebx,%eax
8010087c:	75 e2                	jne    80100860 <delete_before_cursor+0x30>
    uartputc('\b');
8010087e:	83 ec 0c             	sub    $0xc,%esp
  input.e--;
80100881:	89 1d 08 ff 10 80    	mov    %ebx,0x8010ff08
  input.c--;
80100887:	89 35 0c ff 10 80    	mov    %esi,0x8010ff0c
    uartputc('\b');
8010088d:	6a 08                	push   $0x8
8010088f:	e8 4c 5c 00 00       	call   801064e0 <uartputc>
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
80100894:	b8 0e 00 00 00       	mov    $0xe,%eax
80100899:	ba d4 03 00 00       	mov    $0x3d4,%edx
8010089e:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
8010089f:	ba d5 03 00 00       	mov    $0x3d5,%edx
801008a4:	ec                   	in     (%dx),%al
  pos = inb(CRTPORT+1) << 8;
801008a5:	0f b6 c8             	movzbl %al,%ecx
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
801008a8:	ba d4 03 00 00       	mov    $0x3d4,%edx
801008ad:	b8 0f 00 00 00       	mov    $0xf,%eax
801008b2:	c1 e1 08             	shl    $0x8,%ecx
801008b5:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
801008b6:	ba d5 03 00 00       	mov    $0x3d5,%edx
801008bb:	ec                   	in     (%dx),%al
  pos |= inb(CRTPORT+1);
801008bc:	0f b6 c0             	movzbl %al,%eax
  if(pos >= n)
801008bf:	83 c4 10             	add    $0x10,%esp
801008c2:	31 d2                	xor    %edx,%edx
801008c4:	09 c8                	or     %ecx,%eax
801008c6:	0f 95 c2             	setne  %dl
801008c9:	89 c1                	mov    %eax,%ecx
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
801008cb:	b8 0e 00 00 00       	mov    $0xe,%eax
801008d0:	29 d1                	sub    %edx,%ecx
801008d2:	ba d4 03 00 00       	mov    $0x3d4,%edx
801008d7:	ee                   	out    %al,(%dx)
  outb(CRTPORT+1, pos >> 8);
801008d8:	89 c8                	mov    %ecx,%eax
801008da:	ba d5 03 00 00       	mov    $0x3d5,%edx
801008df:	c1 f8 08             	sar    $0x8,%eax
801008e2:	ee                   	out    %al,(%dx)
801008e3:	b8 0f 00 00 00       	mov    $0xf,%eax
801008e8:	ba d4 03 00 00       	mov    $0x3d4,%edx
801008ed:	ee                   	out    %al,(%dx)
801008ee:	ba d5 03 00 00       	mov    $0x3d5,%edx
801008f3:	89 c8                	mov    %ecx,%eax
801008f5:	ee                   	out    %al,(%dx)
}
801008f6:	8d 65 f8             	lea    -0x8(%ebp),%esp
801008f9:	5b                   	pop    %ebx
801008fa:	5e                   	pop    %esi
801008fb:	5d                   	pop    %ebp
  redraw_tail();
801008fc:	e9 af fe ff ff       	jmp    801007b0 <redraw_tail>
80100901:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
}
80100908:	8d 65 f8             	lea    -0x8(%ebp),%esp
8010090b:	5b                   	pop    %ebx
8010090c:	5e                   	pop    %esi
8010090d:	5d                   	pop    %ebp
8010090e:	c3                   	ret
8010090f:	90                   	nop

80100910 <cprintf>:
{
80100910:	55                   	push   %ebp
80100911:	89 e5                	mov    %esp,%ebp
80100913:	57                   	push   %edi
80100914:	56                   	push   %esi
80100915:	53                   	push   %ebx
80100916:	83 ec 1c             	sub    $0x1c,%esp
  locking = cons.locking;
80100919:	8b 15 54 ff 10 80    	mov    0x8010ff54,%edx
  if (fmt == 0)
8010091f:	8b 75 08             	mov    0x8(%ebp),%esi
  if(locking)
80100922:	85 d2                	test   %edx,%edx
80100924:	0f 85 06 01 00 00    	jne    80100a30 <cprintf+0x120>
  if (fmt == 0)
8010092a:	85 f6                	test   %esi,%esi
8010092c:	0f 84 c2 01 00 00    	je     80100af4 <cprintf+0x1e4>
  for(i = 0; (c = fmt[i] & 0xff) != 0; i++){
80100932:	0f b6 06             	movzbl (%esi),%eax
80100935:	85 c0                	test   %eax,%eax
80100937:	74 57                	je     80100990 <cprintf+0x80>
80100939:	89 55 e4             	mov    %edx,-0x1c(%ebp)
  argp = (uint*)(void*)(&fmt + 1);
8010093c:	8d 7d 0c             	lea    0xc(%ebp),%edi
  for(i = 0; (c = fmt[i] & 0xff) != 0; i++){
8010093f:	31 db                	xor    %ebx,%ebx
    if(c != '%'){
80100941:	83 f8 25             	cmp    $0x25,%eax
80100944:	75 5a                	jne    801009a0 <cprintf+0x90>
    c = fmt[++i] & 0xff;
80100946:	83 c3 01             	add    $0x1,%ebx
80100949:	0f b6 14 1e          	movzbl (%esi,%ebx,1),%edx
    if(c == 0)
8010094d:	85 d2                	test   %edx,%edx
8010094f:	74 34                	je     80100985 <cprintf+0x75>
    switch(c){
80100951:	83 fa 70             	cmp    $0x70,%edx
80100954:	0f 84 b6 00 00 00    	je     80100a10 <cprintf+0x100>
8010095a:	7f 74                	jg     801009d0 <cprintf+0xc0>
8010095c:	83 fa 25             	cmp    $0x25,%edx
8010095f:	74 4f                	je     801009b0 <cprintf+0xa0>
80100961:	83 fa 64             	cmp    $0x64,%edx
80100964:	75 78                	jne    801009de <cprintf+0xce>
      printint(*argp++, 10, 1);
80100966:	8b 07                	mov    (%edi),%eax
80100968:	b9 01 00 00 00       	mov    $0x1,%ecx
8010096d:	ba 0a 00 00 00       	mov    $0xa,%edx
80100972:	83 c7 04             	add    $0x4,%edi
80100975:	e8 a6 fd ff ff       	call   80100720 <printint>
  for(i = 0; (c = fmt[i] & 0xff) != 0; i++){
8010097a:	83 c3 01             	add    $0x1,%ebx
8010097d:	0f b6 04 1e          	movzbl (%esi,%ebx,1),%eax
80100981:	85 c0                	test   %eax,%eax
80100983:	75 bc                	jne    80100941 <cprintf+0x31>
80100985:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  if(locking)
80100988:	85 d2                	test   %edx,%edx
8010098a:	0f 85 c9 00 00 00    	jne    80100a59 <cprintf+0x149>
}
80100990:	8d 65 f4             	lea    -0xc(%ebp),%esp
80100993:	5b                   	pop    %ebx
80100994:	5e                   	pop    %esi
80100995:	5f                   	pop    %edi
80100996:	5d                   	pop    %ebp
80100997:	c3                   	ret
80100998:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010099f:	00 
  if(panicked){
801009a0:	8b 0d 58 ff 10 80    	mov    0x8010ff58,%ecx
801009a6:	85 c9                	test   %ecx,%ecx
801009a8:	74 18                	je     801009c2 <cprintf+0xb2>
  asm volatile("cli");
801009aa:	fa                   	cli
    for(;;)
801009ab:	eb fe                	jmp    801009ab <cprintf+0x9b>
801009ad:	8d 76 00             	lea    0x0(%esi),%esi
  if(panicked){
801009b0:	a1 58 ff 10 80       	mov    0x8010ff58,%eax
801009b5:	85 c0                	test   %eax,%eax
801009b7:	0f 85 1b 01 00 00    	jne    80100ad8 <cprintf+0x1c8>
801009bd:	b8 25 00 00 00       	mov    $0x25,%eax
801009c2:	e8 39 fb ff ff       	call   80100500 <consputc.part.0>
      break;
801009c7:	eb b1                	jmp    8010097a <cprintf+0x6a>
801009c9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    switch(c){
801009d0:	83 fa 73             	cmp    $0x73,%edx
801009d3:	0f 84 95 00 00 00    	je     80100a6e <cprintf+0x15e>
801009d9:	83 fa 78             	cmp    $0x78,%edx
801009dc:	74 32                	je     80100a10 <cprintf+0x100>
  if(panicked){
801009de:	8b 0d 58 ff 10 80    	mov    0x8010ff58,%ecx
801009e4:	85 c9                	test   %ecx,%ecx
801009e6:	0f 85 e5 00 00 00    	jne    80100ad1 <cprintf+0x1c1>
801009ec:	b8 25 00 00 00       	mov    $0x25,%eax
801009f1:	89 55 e0             	mov    %edx,-0x20(%ebp)
801009f4:	e8 07 fb ff ff       	call   80100500 <consputc.part.0>
801009f9:	a1 58 ff 10 80       	mov    0x8010ff58,%eax
801009fe:	85 c0                	test   %eax,%eax
80100a00:	0f 84 da 00 00 00    	je     80100ae0 <cprintf+0x1d0>
80100a06:	fa                   	cli
    for(;;)
80100a07:	eb fe                	jmp    80100a07 <cprintf+0xf7>
80100a09:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
      printint(*argp++, 16, 0);
80100a10:	8b 07                	mov    (%edi),%eax
80100a12:	31 c9                	xor    %ecx,%ecx
80100a14:	ba 10 00 00 00       	mov    $0x10,%edx
80100a19:	83 c7 04             	add    $0x4,%edi
80100a1c:	e8 ff fc ff ff       	call   80100720 <printint>
      break;
80100a21:	e9 54 ff ff ff       	jmp    8010097a <cprintf+0x6a>
80100a26:	66 90                	xchg   %ax,%ax
80100a28:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80100a2f:	00 
    acquire(&cons.lock);
80100a30:	83 ec 0c             	sub    $0xc,%esp
80100a33:	89 55 e4             	mov    %edx,-0x1c(%ebp)
80100a36:	68 20 ff 10 80       	push   $0x8010ff20
80100a3b:	e8 00 43 00 00       	call   80104d40 <acquire>
  if (fmt == 0)
80100a40:	83 c4 10             	add    $0x10,%esp
80100a43:	85 f6                	test   %esi,%esi
80100a45:	0f 84 a9 00 00 00    	je     80100af4 <cprintf+0x1e4>
  for(i = 0; (c = fmt[i] & 0xff) != 0; i++){
80100a4b:	0f b6 06             	movzbl (%esi),%eax
80100a4e:	8b 55 e4             	mov    -0x1c(%ebp),%edx
80100a51:	85 c0                	test   %eax,%eax
80100a53:	0f 85 e0 fe ff ff    	jne    80100939 <cprintf+0x29>
    release(&cons.lock);
80100a59:	83 ec 0c             	sub    $0xc,%esp
80100a5c:	68 20 ff 10 80       	push   $0x8010ff20
80100a61:	e8 7a 42 00 00       	call   80104ce0 <release>
80100a66:	83 c4 10             	add    $0x10,%esp
80100a69:	e9 22 ff ff ff       	jmp    80100990 <cprintf+0x80>
      if((s = (char*)*argp++) == 0)
80100a6e:	8d 57 04             	lea    0x4(%edi),%edx
80100a71:	8b 3f                	mov    (%edi),%edi
80100a73:	85 ff                	test   %edi,%edi
80100a75:	74 21                	je     80100a98 <cprintf+0x188>
      for(; *s; s++)
80100a77:	0f be 07             	movsbl (%edi),%eax
80100a7a:	84 c0                	test   %al,%al
80100a7c:	74 6f                	je     80100aed <cprintf+0x1dd>
80100a7e:	89 5d e0             	mov    %ebx,-0x20(%ebp)
80100a81:	89 fb                	mov    %edi,%ebx
80100a83:	89 f7                	mov    %esi,%edi
80100a85:	89 d6                	mov    %edx,%esi
  if(panicked){
80100a87:	8b 15 58 ff 10 80    	mov    0x8010ff58,%edx
80100a8d:	85 d2                	test   %edx,%edx
80100a8f:	74 22                	je     80100ab3 <cprintf+0x1a3>
80100a91:	fa                   	cli
    for(;;)
80100a92:	eb fe                	jmp    80100a92 <cprintf+0x182>
80100a94:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
        s = "(null)";
80100a98:	89 f7                	mov    %esi,%edi
80100a9a:	89 d6                	mov    %edx,%esi
  if(panicked){
80100a9c:	8b 15 58 ff 10 80    	mov    0x8010ff58,%edx
        s = "(null)";
80100aa2:	89 5d e0             	mov    %ebx,-0x20(%ebp)
80100aa5:	b8 28 00 00 00       	mov    $0x28,%eax
80100aaa:	bb d8 79 10 80       	mov    $0x801079d8,%ebx
  if(panicked){
80100aaf:	85 d2                	test   %edx,%edx
80100ab1:	75 de                	jne    80100a91 <cprintf+0x181>
80100ab3:	e8 48 fa ff ff       	call   80100500 <consputc.part.0>
      for(; *s; s++)
80100ab8:	0f be 43 01          	movsbl 0x1(%ebx),%eax
80100abc:	83 c3 01             	add    $0x1,%ebx
80100abf:	84 c0                	test   %al,%al
80100ac1:	75 c4                	jne    80100a87 <cprintf+0x177>
      if((s = (char*)*argp++) == 0)
80100ac3:	89 f2                	mov    %esi,%edx
80100ac5:	8b 5d e0             	mov    -0x20(%ebp),%ebx
80100ac8:	89 fe                	mov    %edi,%esi
80100aca:	89 d7                	mov    %edx,%edi
80100acc:	e9 a9 fe ff ff       	jmp    8010097a <cprintf+0x6a>
80100ad1:	fa                   	cli
    for(;;)
80100ad2:	eb fe                	jmp    80100ad2 <cprintf+0x1c2>
80100ad4:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
80100ad8:	fa                   	cli
80100ad9:	eb fe                	jmp    80100ad9 <cprintf+0x1c9>
80100adb:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
80100ae0:	8b 45 e0             	mov    -0x20(%ebp),%eax
80100ae3:	e8 18 fa ff ff       	call   80100500 <consputc.part.0>
      break;
80100ae8:	e9 8d fe ff ff       	jmp    8010097a <cprintf+0x6a>
      if((s = (char*)*argp++) == 0)
80100aed:	89 d7                	mov    %edx,%edi
80100aef:	e9 86 fe ff ff       	jmp    8010097a <cprintf+0x6a>
    panic("null fmt");
80100af4:	83 ec 0c             	sub    $0xc,%esp
80100af7:	68 df 79 10 80       	push   $0x801079df
80100afc:	e8 7f f9 ff ff       	call   80100480 <panic>
80100b01:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
80100b08:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80100b0f:	00 

80100b10 <cursorright>:
{
80100b10:	55                   	push   %ebp
80100b11:	89 e5                	mov    %esp,%ebp
80100b13:	57                   	push   %edi
80100b14:	56                   	push   %esi
80100b15:	8b 75 08             	mov    0x8(%ebp),%esi
80100b18:	53                   	push   %ebx
  while(n-- > 0){
80100b19:	85 f6                	test   %esi,%esi
80100b1b:	7e 60                	jle    80100b7d <cursorright+0x6d>
80100b1d:	83 ee 01             	sub    $0x1,%esi
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
80100b20:	b8 0e 00 00 00       	mov    $0xe,%eax
80100b25:	ba d4 03 00 00       	mov    $0x3d4,%edx
80100b2a:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
80100b2b:	ba d5 03 00 00       	mov    $0x3d5,%edx
80100b30:	ec                   	in     (%dx),%al
    pos = inb(CRTPORT + 1) << 8;
80100b31:	89 c1                	mov    %eax,%ecx
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
80100b33:	ba d4 03 00 00       	mov    $0x3d4,%edx
80100b38:	b8 0f 00 00 00       	mov    $0xf,%eax
80100b3d:	c1 e1 08             	shl    $0x8,%ecx
80100b40:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
80100b41:	ba d5 03 00 00       	mov    $0x3d5,%edx
80100b46:	ec                   	in     (%dx),%al
    pos |= inb(CRTPORT + 1);
80100b47:	0f b6 c0             	movzbl %al,%eax
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
80100b4a:	ba d4 03 00 00       	mov    $0x3d4,%edx
80100b4f:	09 c1                	or     %eax,%ecx
80100b51:	b8 0e 00 00 00       	mov    $0xe,%eax
80100b56:	ee                   	out    %al,(%dx)
    outb(CRTPORT + 1, pos >> 8);
80100b57:	8d 41 01             	lea    0x1(%ecx),%eax
80100b5a:	ba d5 03 00 00       	mov    $0x3d5,%edx
80100b5f:	66 c1 e8 08          	shr    $0x8,%ax
80100b63:	ee                   	out    %al,(%dx)
80100b64:	b8 0f 00 00 00       	mov    $0xf,%eax
80100b69:	ba d4 03 00 00       	mov    $0x3d4,%edx
80100b6e:	ee                   	out    %al,(%dx)
80100b6f:	ba d5 03 00 00       	mov    $0x3d5,%edx
80100b74:	8d 41 01             	lea    0x1(%ecx),%eax
80100b77:	ee                   	out    %al,(%dx)
  while(n-- > 0){
80100b78:	83 ee 01             	sub    $0x1,%esi
80100b7b:	73 a3                	jae    80100b20 <cursorright+0x10>
}
80100b7d:	5b                   	pop    %ebx
80100b7e:	5e                   	pop    %esi
80100b7f:	5f                   	pop    %edi
80100b80:	5d                   	pop    %ebp
80100b81:	c3                   	ret
80100b82:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
80100b88:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80100b8f:	00 

80100b90 <consoleintr>:
{
80100b90:	55                   	push   %ebp
80100b91:	89 e5                	mov    %esp,%ebp
80100b93:	57                   	push   %edi
  int c, doprocdump = 0;
80100b94:	31 ff                	xor    %edi,%edi
{
80100b96:	56                   	push   %esi
80100b97:	53                   	push   %ebx
80100b98:	83 ec 28             	sub    $0x28,%esp
80100b9b:	8b 75 08             	mov    0x8(%ebp),%esi
  acquire(&cons.lock);
80100b9e:	68 20 ff 10 80       	push   $0x8010ff20
80100ba3:	e8 98 41 00 00       	call   80104d40 <acquire>
  while((c = getc()) >= 0){
80100ba8:	83 c4 10             	add    $0x10,%esp
80100bab:	ff d6                	call   *%esi
80100bad:	89 c3                	mov    %eax,%ebx
80100baf:	85 c0                	test   %eax,%eax
80100bb1:	0f 88 69 01 00 00    	js     80100d20 <consoleintr+0x190>
    switch(c){
80100bb7:	83 fb 15             	cmp    $0x15,%ebx
80100bba:	7f 24                	jg     80100be0 <consoleintr+0x50>
80100bbc:	83 fb 04             	cmp    $0x4,%ebx
80100bbf:	0f 8e 0b 03 00 00    	jle    80100ed0 <consoleintr+0x340>
80100bc5:	8d 43 fb             	lea    -0x5(%ebx),%eax
80100bc8:	83 f8 10             	cmp    $0x10,%eax
80100bcb:	0f 87 ff 02 00 00    	ja     80100ed0 <consoleintr+0x340>
80100bd1:	ff 24 85 80 7e 10 80 	jmp    *-0x7fef8180(,%eax,4)
80100bd8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80100bdf:	00 
80100be0:	81 fb e4 00 00 00    	cmp    $0xe4,%ebx
80100be6:	0f 84 cc 01 00 00    	je     80100db8 <consoleintr+0x228>
80100bec:	81 fb e5 00 00 00    	cmp    $0xe5,%ebx
80100bf2:	0f 84 a8 00 00 00    	je     80100ca0 <consoleintr+0x110>
80100bf8:	83 fb 7f             	cmp    $0x7f,%ebx
80100bfb:	0f 84 3f 01 00 00    	je     80100d40 <consoleintr+0x1b0>
      if(c != 0 && input.e - input.r < INPUT_BUF){
80100c01:	8b 0d 08 ff 10 80    	mov    0x8010ff08,%ecx
80100c07:	89 c8                	mov    %ecx,%eax
80100c09:	2b 05 00 ff 10 80    	sub    0x8010ff00,%eax
80100c0f:	83 f8 7f             	cmp    $0x7f,%eax
80100c12:	77 97                	ja     80100bab <consoleintr+0x1b>
      while(input.c < input.e){
80100c14:	a1 0c ff 10 80       	mov    0x8010ff0c,%eax
80100c19:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  for(i = input.e; i > input.c; i--)
80100c1c:	8b 55 e4             	mov    -0x1c(%ebp),%edx
80100c1f:	39 ca                	cmp    %ecx,%edx
80100c21:	73 41                	jae    80100c64 <consoleintr+0xd4>
80100c23:	89 4d dc             	mov    %ecx,-0x24(%ebp)
80100c26:	89 c8                	mov    %ecx,%eax
80100c28:	89 7d e0             	mov    %edi,-0x20(%ebp)
80100c2b:	89 d7                	mov    %edx,%edi
80100c2d:	8d 76 00             	lea    0x0(%esi),%esi
80100c30:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80100c37:	00 
80100c38:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80100c3f:	00 
    input.buf[i % INPUT_BUF] =
80100c40:	89 c2                	mov    %eax,%edx
      input.buf[(i - 1) % INPUT_BUF];
80100c42:	83 e8 01             	sub    $0x1,%eax
80100c45:	89 c1                	mov    %eax,%ecx
    input.buf[i % INPUT_BUF] =
80100c47:	83 e2 7f             	and    $0x7f,%edx
      input.buf[(i - 1) % INPUT_BUF];
80100c4a:	83 e1 7f             	and    $0x7f,%ecx
80100c4d:	0f b6 89 80 fe 10 80 	movzbl -0x7fef0180(%ecx),%ecx
    input.buf[i % INPUT_BUF] =
80100c54:	88 8a 80 fe 10 80    	mov    %cl,-0x7fef0180(%edx)
  for(i = input.e; i > input.c; i--)
80100c5a:	39 f8                	cmp    %edi,%eax
80100c5c:	75 e2                	jne    80100c40 <consoleintr+0xb0>
80100c5e:	8b 7d e0             	mov    -0x20(%ebp),%edi
80100c61:	8b 4d dc             	mov    -0x24(%ebp),%ecx
80100c64:	31 d2                	xor    %edx,%edx
  input.buf[input.c % INPUT_BUF] = ch;
80100c66:	8b 45 e4             	mov    -0x1c(%ebp),%eax
80100c69:	83 e0 7f             	and    $0x7f,%eax
80100c6c:	88 98 80 fe 10 80    	mov    %bl,-0x7fef0180(%eax)
  input.e++;
80100c72:	8d 41 01             	lea    0x1(%ecx),%eax
  if(panicked){
80100c75:	8b 0d 58 ff 10 80    	mov    0x8010ff58,%ecx
  input.e++;
80100c7b:	a3 08 ff 10 80       	mov    %eax,0x8010ff08
  input.c++;
80100c80:	8b 45 e4             	mov    -0x1c(%ebp),%eax
80100c83:	83 c0 01             	add    $0x1,%eax
80100c86:	a3 0c ff 10 80       	mov    %eax,0x8010ff0c
  if(panicked){
80100c8b:	85 c9                	test   %ecx,%ecx
80100c8d:	0f 84 a3 02 00 00    	je     80100f36 <consoleintr+0x3a6>
  asm volatile("cli");
80100c93:	fa                   	cli
    for(;;)
80100c94:	eb fe                	jmp    80100c94 <consoleintr+0x104>
80100c96:	66 90                	xchg   %ax,%ax
80100c98:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80100c9f:	00 
      if(input.c < input.e){
80100ca0:	8b 0d 0c ff 10 80    	mov    0x8010ff0c,%ecx
80100ca6:	3b 0d 08 ff 10 80    	cmp    0x8010ff08,%ecx
80100cac:	0f 83 f9 fe ff ff    	jae    80100bab <consoleintr+0x1b>
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
80100cb2:	b8 0e 00 00 00       	mov    $0xe,%eax
80100cb7:	ba d4 03 00 00       	mov    $0x3d4,%edx
80100cbc:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
80100cbd:	ba d5 03 00 00       	mov    $0x3d5,%edx
80100cc2:	ec                   	in     (%dx),%al
    pos = inb(CRTPORT + 1) << 8;
80100cc3:	89 c3                	mov    %eax,%ebx
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
80100cc5:	ba d4 03 00 00       	mov    $0x3d4,%edx
80100cca:	b8 0f 00 00 00       	mov    $0xf,%eax
80100ccf:	c1 e3 08             	shl    $0x8,%ebx
80100cd2:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
80100cd3:	ba d5 03 00 00       	mov    $0x3d5,%edx
80100cd8:	ec                   	in     (%dx),%al
    pos |= inb(CRTPORT + 1);
80100cd9:	0f b6 c0             	movzbl %al,%eax
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
80100cdc:	ba d4 03 00 00       	mov    $0x3d4,%edx
80100ce1:	09 c3                	or     %eax,%ebx
80100ce3:	b8 0e 00 00 00       	mov    $0xe,%eax
80100ce8:	ee                   	out    %al,(%dx)
    outb(CRTPORT + 1, pos >> 8);
80100ce9:	8d 43 01             	lea    0x1(%ebx),%eax
80100cec:	ba d5 03 00 00       	mov    $0x3d5,%edx
80100cf1:	66 c1 e8 08          	shr    $0x8,%ax
80100cf5:	ee                   	out    %al,(%dx)
80100cf6:	b8 0f 00 00 00       	mov    $0xf,%eax
80100cfb:	ba d4 03 00 00       	mov    $0x3d4,%edx
80100d00:	ee                   	out    %al,(%dx)
80100d01:	ba d5 03 00 00       	mov    $0x3d5,%edx
80100d06:	8d 43 01             	lea    0x1(%ebx),%eax
80100d09:	ee                   	out    %al,(%dx)
        input.c++;
80100d0a:	83 c1 01             	add    $0x1,%ecx
80100d0d:	89 0d 0c ff 10 80    	mov    %ecx,0x8010ff0c
  while((c = getc()) >= 0){
80100d13:	ff d6                	call   *%esi
80100d15:	89 c3                	mov    %eax,%ebx
80100d17:	85 c0                	test   %eax,%eax
80100d19:	0f 89 98 fe ff ff    	jns    80100bb7 <consoleintr+0x27>
80100d1f:	90                   	nop
  release(&cons.lock);
80100d20:	83 ec 0c             	sub    $0xc,%esp
80100d23:	68 20 ff 10 80       	push   $0x8010ff20
80100d28:	e8 b3 3f 00 00       	call   80104ce0 <release>
  if(doprocdump)
80100d2d:	83 c4 10             	add    $0x10,%esp
80100d30:	85 ff                	test   %edi,%edi
80100d32:	0f 85 f2 01 00 00    	jne    80100f2a <consoleintr+0x39a>
}
80100d38:	8d 65 f4             	lea    -0xc(%ebp),%esp
80100d3b:	5b                   	pop    %ebx
80100d3c:	5e                   	pop    %esi
80100d3d:	5f                   	pop    %edi
80100d3e:	5d                   	pop    %ebp
80100d3f:	c3                   	ret
      delete_before_cursor();
80100d40:	e8 eb fa ff ff       	call   80100830 <delete_before_cursor>
      break;
80100d45:	e9 61 fe ff ff       	jmp    80100bab <consoleintr+0x1b>
      cursorleft(input.c - input.w);
80100d4a:	a1 0c ff 10 80       	mov    0x8010ff0c,%eax
80100d4f:	2b 05 04 ff 10 80    	sub    0x8010ff04,%eax
80100d55:	e8 46 f5 ff ff       	call   801002a0 <cursorleft>
      input.c = input.w;
80100d5a:	a1 04 ff 10 80       	mov    0x8010ff04,%eax
80100d5f:	a3 0c ff 10 80       	mov    %eax,0x8010ff0c
      break;
80100d64:	e9 42 fe ff ff       	jmp    80100bab <consoleintr+0x1b>
      while(input.c < input.e){
80100d69:	a1 0c ff 10 80       	mov    0x8010ff0c,%eax
80100d6e:	3b 05 08 ff 10 80    	cmp    0x8010ff08,%eax
80100d74:	0f 83 1d 01 00 00    	jae    80100e97 <consoleintr+0x307>
  if(panicked){
80100d7a:	8b 0d 58 ff 10 80    	mov    0x8010ff58,%ecx
80100d80:	85 c9                	test   %ecx,%ecx
80100d82:	0f 84 e7 00 00 00    	je     80100e6f <consoleintr+0x2df>
  asm volatile("cli");
80100d88:	fa                   	cli
    for(;;)
80100d89:	eb fe                	jmp    80100d89 <consoleintr+0x1f9>
80100d8b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
      while(input.c < input.e){
80100d90:	a1 0c ff 10 80       	mov    0x8010ff0c,%eax
80100d95:	3b 05 08 ff 10 80    	cmp    0x8010ff08,%eax
80100d9b:	0f 83 0a fe ff ff    	jae    80100bab <consoleintr+0x1b>
  if(panicked){
80100da1:	8b 1d 58 ff 10 80    	mov    0x8010ff58,%ebx
80100da7:	85 db                	test   %ebx,%ebx
80100da9:	0f 84 93 00 00 00    	je     80100e42 <consoleintr+0x2b2>
80100daf:	fa                   	cli
    for(;;)
80100db0:	eb fe                	jmp    80100db0 <consoleintr+0x220>
80100db2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
      if(input.c > input.w){
80100db8:	a1 0c ff 10 80       	mov    0x8010ff0c,%eax
80100dbd:	39 05 04 ff 10 80    	cmp    %eax,0x8010ff04
80100dc3:	0f 83 e2 fd ff ff    	jae    80100bab <consoleintr+0x1b>
    uartputc('\b');
80100dc9:	83 ec 0c             	sub    $0xc,%esp
80100dcc:	6a 08                	push   $0x8
80100dce:	e8 0d 57 00 00       	call   801064e0 <uartputc>
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
80100dd3:	b8 0e 00 00 00       	mov    $0xe,%eax
80100dd8:	ba d4 03 00 00       	mov    $0x3d4,%edx
80100ddd:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
80100dde:	ba d5 03 00 00       	mov    $0x3d5,%edx
80100de3:	ec                   	in     (%dx),%al
  pos = inb(CRTPORT+1) << 8;
80100de4:	0f b6 c8             	movzbl %al,%ecx
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
80100de7:	ba d4 03 00 00       	mov    $0x3d4,%edx
80100dec:	b8 0f 00 00 00       	mov    $0xf,%eax
80100df1:	c1 e1 08             	shl    $0x8,%ecx
80100df4:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
80100df5:	ba d5 03 00 00       	mov    $0x3d5,%edx
80100dfa:	ec                   	in     (%dx),%al
  pos |= inb(CRTPORT+1);
80100dfb:	0f b6 c0             	movzbl %al,%eax
  if(pos >= n)
80100dfe:	83 c4 10             	add    $0x10,%esp
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
80100e01:	ba d4 03 00 00       	mov    $0x3d4,%edx
80100e06:	09 c1                	or     %eax,%ecx
80100e08:	0f 95 c0             	setne  %al
80100e0b:	0f b6 c0             	movzbl %al,%eax
80100e0e:	29 c1                	sub    %eax,%ecx
80100e10:	b8 0e 00 00 00       	mov    $0xe,%eax
80100e15:	ee                   	out    %al,(%dx)
  outb(CRTPORT+1, pos >> 8);
80100e16:	89 ca                	mov    %ecx,%edx
80100e18:	c1 fa 08             	sar    $0x8,%edx
80100e1b:	89 d0                	mov    %edx,%eax
80100e1d:	ba d5 03 00 00       	mov    $0x3d5,%edx
80100e22:	ee                   	out    %al,(%dx)
80100e23:	b8 0f 00 00 00       	mov    $0xf,%eax
80100e28:	ba d4 03 00 00       	mov    $0x3d4,%edx
80100e2d:	ee                   	out    %al,(%dx)
80100e2e:	ba d5 03 00 00       	mov    $0x3d5,%edx
80100e33:	89 c8                	mov    %ecx,%eax
80100e35:	ee                   	out    %al,(%dx)
        input.c--;
80100e36:	83 2d 0c ff 10 80 01 	subl   $0x1,0x8010ff0c
80100e3d:	e9 69 fd ff ff       	jmp    80100bab <consoleintr+0x1b>
        consputc(input.buf[input.c % INPUT_BUF]);
80100e42:	83 e0 7f             	and    $0x7f,%eax
80100e45:	0f be 80 80 fe 10 80 	movsbl -0x7fef0180(%eax),%eax
80100e4c:	e8 af f6 ff ff       	call   80100500 <consputc.part.0>
        input.c++;
80100e51:	a1 0c ff 10 80       	mov    0x8010ff0c,%eax
80100e56:	83 c0 01             	add    $0x1,%eax
80100e59:	a3 0c ff 10 80       	mov    %eax,0x8010ff0c
      while(input.c < input.e){
80100e5e:	3b 05 08 ff 10 80    	cmp    0x8010ff08,%eax
80100e64:	0f 82 37 ff ff ff    	jb     80100da1 <consoleintr+0x211>
80100e6a:	e9 3c fd ff ff       	jmp    80100bab <consoleintr+0x1b>
        consputc(input.buf[input.c % INPUT_BUF]);
80100e6f:	83 e0 7f             	and    $0x7f,%eax
80100e72:	0f be 80 80 fe 10 80 	movsbl -0x7fef0180(%eax),%eax
80100e79:	e8 82 f6 ff ff       	call   80100500 <consputc.part.0>
        input.c++;
80100e7e:	a1 0c ff 10 80       	mov    0x8010ff0c,%eax
80100e83:	83 c0 01             	add    $0x1,%eax
80100e86:	a3 0c ff 10 80       	mov    %eax,0x8010ff0c
      while(input.c < input.e){
80100e8b:	3b 05 08 ff 10 80    	cmp    0x8010ff08,%eax
80100e91:	0f 82 e3 fe ff ff    	jb     80100d7a <consoleintr+0x1ea>
      while(input.c > input.w)
80100e97:	39 05 04 ff 10 80    	cmp    %eax,0x8010ff04
80100e9d:	0f 83 08 fd ff ff    	jae    80100bab <consoleintr+0x1b>
80100ea3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
80100ea8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80100eaf:	00 
        delete_before_cursor();
80100eb0:	e8 7b f9 ff ff       	call   80100830 <delete_before_cursor>
      while(input.c > input.w)
80100eb5:	a1 0c ff 10 80       	mov    0x8010ff0c,%eax
80100eba:	39 05 04 ff 10 80    	cmp    %eax,0x8010ff04
80100ec0:	72 ee                	jb     80100eb0 <consoleintr+0x320>
80100ec2:	e9 e4 fc ff ff       	jmp    80100bab <consoleintr+0x1b>
80100ec7:	90                   	nop
80100ec8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80100ecf:	00 
      if(c != 0 && input.e - input.r < INPUT_BUF){
80100ed0:	85 db                	test   %ebx,%ebx
80100ed2:	0f 84 d3 fc ff ff    	je     80100bab <consoleintr+0x1b>
80100ed8:	8b 0d 08 ff 10 80    	mov    0x8010ff08,%ecx
80100ede:	89 c8                	mov    %ecx,%eax
80100ee0:	2b 05 00 ff 10 80    	sub    0x8010ff00,%eax
80100ee6:	83 f8 7f             	cmp    $0x7f,%eax
80100ee9:	0f 87 bc fc ff ff    	ja     80100bab <consoleintr+0x1b>
      while(input.c < input.e){
80100eef:	a1 0c ff 10 80       	mov    0x8010ff0c,%eax
80100ef4:	89 45 e4             	mov    %eax,-0x1c(%ebp)
        c = (c == '\r') ? '\n' : c;
80100ef7:	83 fb 0d             	cmp    $0xd,%ebx
80100efa:	0f 85 05 01 00 00    	jne    80101005 <consoleintr+0x475>
80100f00:	bb 0a 00 00 00       	mov    $0xa,%ebx
          while(input.c < input.e){
80100f05:	8b 45 e4             	mov    -0x1c(%ebp),%eax
80100f08:	39 c8                	cmp    %ecx,%eax
80100f0a:	0f 83 be 00 00 00    	jae    80100fce <consoleintr+0x43e>
  if(panicked){
80100f10:	8b 15 58 ff 10 80    	mov    0x8010ff58,%edx
80100f16:	85 d2                	test   %edx,%edx
80100f18:	74 4b                	je     80100f65 <consoleintr+0x3d5>
  asm volatile("cli");
80100f1a:	fa                   	cli
    for(;;)
80100f1b:	eb fe                	jmp    80100f1b <consoleintr+0x38b>
80100f1d:	8d 76 00             	lea    0x0(%esi),%esi
    switch(c){
80100f20:	bf 01 00 00 00       	mov    $0x1,%edi
80100f25:	e9 81 fc ff ff       	jmp    80100bab <consoleintr+0x1b>
}
80100f2a:	8d 65 f4             	lea    -0xc(%ebp),%esp
80100f2d:	5b                   	pop    %ebx
80100f2e:	5e                   	pop    %esi
80100f2f:	5f                   	pop    %edi
80100f30:	5d                   	pop    %ebp
    procdump();
80100f31:	e9 ea 39 00 00       	jmp    80104920 <procdump>
80100f36:	89 d8                	mov    %ebx,%eax
80100f38:	88 55 e4             	mov    %dl,-0x1c(%ebp)
80100f3b:	e8 c0 f5 ff ff       	call   80100500 <consputc.part.0>
  if(ch == '\n' || ch == C('D')){
80100f40:	80 7d e4 00          	cmpb   $0x0,-0x1c(%ebp)
80100f44:	74 52                	je     80100f98 <consoleintr+0x408>
    input.w = input.e;
80100f46:	a1 08 ff 10 80       	mov    0x8010ff08,%eax
    wakeup(&input.r);
80100f4b:	83 ec 0c             	sub    $0xc,%esp
    input.w = input.e;
80100f4e:	a3 04 ff 10 80       	mov    %eax,0x8010ff04
    wakeup(&input.r);
80100f53:	68 00 ff 10 80       	push   $0x8010ff00
80100f58:	e8 e3 38 00 00       	call   80104840 <wakeup>
80100f5d:	83 c4 10             	add    $0x10,%esp
80100f60:	e9 46 fc ff ff       	jmp    80100bab <consoleintr+0x1b>
            consputc(input.buf[input.c % INPUT_BUF]);
80100f65:	83 e0 7f             	and    $0x7f,%eax
80100f68:	0f be 80 80 fe 10 80 	movsbl -0x7fef0180(%eax),%eax
80100f6f:	e8 8c f5 ff ff       	call   80100500 <consputc.part.0>
            input.c++;
80100f74:	a1 0c ff 10 80       	mov    0x8010ff0c,%eax
          while(input.c < input.e){
80100f79:	8b 0d 08 ff 10 80    	mov    0x8010ff08,%ecx
            input.c++;
80100f7f:	83 c0 01             	add    $0x1,%eax
80100f82:	a3 0c ff 10 80       	mov    %eax,0x8010ff0c
          while(input.c < input.e){
80100f87:	39 c8                	cmp    %ecx,%eax
80100f89:	72 85                	jb     80100f10 <consoleintr+0x380>
80100f8b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
80100f8e:	ba 01 00 00 00       	mov    $0x1,%edx
80100f93:	e9 ce fc ff ff       	jmp    80100c66 <consoleintr+0xd6>
    redraw_tail();
80100f98:	e8 13 f8 ff ff       	call   801007b0 <redraw_tail>
    if(input.e == input.r + INPUT_BUF){
80100f9d:	a1 00 ff 10 80       	mov    0x8010ff00,%eax
80100fa2:	8b 15 08 ff 10 80    	mov    0x8010ff08,%edx
80100fa8:	83 e8 80             	sub    $0xffffff80,%eax
80100fab:	39 c2                	cmp    %eax,%edx
80100fad:	0f 85 f8 fb ff ff    	jne    80100bab <consoleintr+0x1b>
      wakeup(&input.r);
80100fb3:	83 ec 0c             	sub    $0xc,%esp
      input.w = input.e;
80100fb6:	89 15 04 ff 10 80    	mov    %edx,0x8010ff04
      wakeup(&input.r);
80100fbc:	68 00 ff 10 80       	push   $0x8010ff00
80100fc1:	e8 7a 38 00 00       	call   80104840 <wakeup>
80100fc6:	83 c4 10             	add    $0x10,%esp
80100fc9:	e9 dd fb ff ff       	jmp    80100bab <consoleintr+0x1b>
  input.buf[input.c % INPUT_BUF] = ch;
80100fce:	8b 55 e4             	mov    -0x1c(%ebp),%edx
80100fd1:	89 d0                	mov    %edx,%eax
80100fd3:	83 e0 7f             	and    $0x7f,%eax
80100fd6:	88 98 80 fe 10 80    	mov    %bl,-0x7fef0180(%eax)
  input.e++;
80100fdc:	8d 41 01             	lea    0x1(%ecx),%eax
80100fdf:	a3 08 ff 10 80       	mov    %eax,0x8010ff08
  input.c++;
80100fe4:	8d 42 01             	lea    0x1(%edx),%eax
80100fe7:	a3 0c ff 10 80       	mov    %eax,0x8010ff0c
  if(panicked){
80100fec:	a1 58 ff 10 80       	mov    0x8010ff58,%eax
80100ff1:	85 c0                	test   %eax,%eax
80100ff3:	0f 85 9a fc ff ff    	jne    80100c93 <consoleintr+0x103>
80100ff9:	89 d8                	mov    %ebx,%eax
80100ffb:	e8 00 f5 ff ff       	call   80100500 <consputc.part.0>
  if(ch == '\n' || ch == C('D')){
80101000:	e9 41 ff ff ff       	jmp    80100f46 <consoleintr+0x3b6>
        if(c == '\n' || c == C('D')){
80101005:	83 fb 0a             	cmp    $0xa,%ebx
80101008:	0f 84 f7 fe ff ff    	je     80100f05 <consoleintr+0x375>
8010100e:	83 fb 04             	cmp    $0x4,%ebx
80101011:	0f 85 05 fc ff ff    	jne    80100c1c <consoleintr+0x8c>
80101017:	e9 e9 fe ff ff       	jmp    80100f05 <consoleintr+0x375>
8010101c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

80101020 <consoleinit>:

void
consoleinit(void)
{
80101020:	55                   	push   %ebp
80101021:	89 e5                	mov    %esp,%ebp
80101023:	83 ec 10             	sub    $0x10,%esp
  initlock(&cons.lock, "console");
80101026:	68 e8 79 10 80       	push   $0x801079e8
8010102b:	68 20 ff 10 80       	push   $0x8010ff20
80101030:	e8 eb 3a 00 00       	call   80104b20 <initlock>

  devsw[CONSOLE].write = consolewrite;
  devsw[CONSOLE].read = consoleread;
  cons.locking = 1;

  ioapicenable(IRQ_KBD, 0);
80101035:	58                   	pop    %eax
80101036:	5a                   	pop    %edx
80101037:	6a 00                	push   $0x0
80101039:	6a 01                	push   $0x1
  devsw[CONSOLE].write = consolewrite;
8010103b:	c7 05 0c 09 11 80 b0 	movl   $0x801006b0,0x8011090c
80101042:	06 10 80 
  devsw[CONSOLE].read = consoleread;
80101045:	c7 05 08 09 11 80 80 	movl   $0x80100380,0x80110908
8010104c:	03 10 80 
  cons.locking = 1;
8010104f:	c7 05 54 ff 10 80 01 	movl   $0x1,0x8010ff54
80101056:	00 00 00 
  ioapicenable(IRQ_KBD, 0);
80101059:	e8 a2 1a 00 00       	call   80102b00 <ioapicenable>
}
8010105e:	83 c4 10             	add    $0x10,%esp
80101061:	c9                   	leave
80101062:	c3                   	ret
80101063:	66 90                	xchg   %ax,%ax
80101065:	66 90                	xchg   %ax,%ax
80101067:	66 90                	xchg   %ax,%ax
80101069:	66 90                	xchg   %ax,%ax
8010106b:	66 90                	xchg   %ax,%ax
8010106d:	66 90                	xchg   %ax,%ax
8010106f:	90                   	nop

80101070 <exec>:
#include "x86.h"
#include "elf.h"

int
exec(char *path, char **argv)
{
80101070:	55                   	push   %ebp
80101071:	89 e5                	mov    %esp,%ebp
80101073:	57                   	push   %edi
80101074:	56                   	push   %esi
80101075:	53                   	push   %ebx
80101076:	81 ec 0c 01 00 00    	sub    $0x10c,%esp
  uint argc, sz, sp, ustack[3+MAXARG+1];
  struct elfhdr elf;
  struct inode *ip;
  struct proghdr ph;
  pde_t *pgdir, *oldpgdir;
  struct proc *curproc = myproc();
8010107c:	e8 1f 30 00 00       	call   801040a0 <myproc>
80101081:	89 85 ec fe ff ff    	mov    %eax,-0x114(%ebp)

  begin_op();
80101087:	e8 d4 23 00 00       	call   80103460 <begin_op>

  if((ip = namei(path)) == 0){
8010108c:	83 ec 0c             	sub    $0xc,%esp
8010108f:	ff 75 08             	push   0x8(%ebp)
80101092:	e8 59 16 00 00       	call   801026f0 <namei>
80101097:	83 c4 10             	add    $0x10,%esp
8010109a:	85 c0                	test   %eax,%eax
8010109c:	0f 84 30 03 00 00    	je     801013d2 <exec+0x362>
    end_op();
    cprintf("exec: fail\n");
    return -1;
  }
  ilock(ip);
801010a2:	83 ec 0c             	sub    $0xc,%esp
801010a5:	89 c7                	mov    %eax,%edi
801010a7:	50                   	push   %eax
801010a8:	e8 23 0d 00 00       	call   80101dd0 <ilock>
  pgdir = 0;

  // Check ELF header
  if(readi(ip, (char*)&elf, 0, sizeof(elf)) != sizeof(elf))
801010ad:	8d 85 24 ff ff ff    	lea    -0xdc(%ebp),%eax
801010b3:	6a 34                	push   $0x34
801010b5:	6a 00                	push   $0x0
801010b7:	50                   	push   %eax
801010b8:	57                   	push   %edi
801010b9:	e8 32 10 00 00       	call   801020f0 <readi>
801010be:	83 c4 20             	add    $0x20,%esp
801010c1:	83 f8 34             	cmp    $0x34,%eax
801010c4:	0f 85 01 01 00 00    	jne    801011cb <exec+0x15b>
    goto bad;
  if(elf.magic != ELF_MAGIC)
801010ca:	81 bd 24 ff ff ff 7f 	cmpl   $0x464c457f,-0xdc(%ebp)
801010d1:	45 4c 46 
801010d4:	0f 85 f1 00 00 00    	jne    801011cb <exec+0x15b>
    goto bad;

  if((pgdir = setupkvm()) == 0)
801010da:	e8 61 65 00 00       	call   80107640 <setupkvm>
801010df:	89 85 f4 fe ff ff    	mov    %eax,-0x10c(%ebp)
801010e5:	85 c0                	test   %eax,%eax
801010e7:	0f 84 de 00 00 00    	je     801011cb <exec+0x15b>
    goto bad;

  // Load program into memory.
  sz = 0;
  for(i=0, off=elf.phoff; i<elf.phnum; i++, off+=sizeof(ph)){
801010ed:	66 83 bd 50 ff ff ff 	cmpw   $0x0,-0xb0(%ebp)
801010f4:	00 
801010f5:	0f 84 a7 02 00 00    	je     801013a2 <exec+0x332>
  sz = 0;
801010fb:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
80101102:	00 00 00 
  for(i=0, off=elf.phoff; i<elf.phnum; i++, off+=sizeof(ph)){
80101105:	8b 9d 40 ff ff ff    	mov    -0xc0(%ebp),%ebx
8010110b:	31 f6                	xor    %esi,%esi
8010110d:	e9 8c 00 00 00       	jmp    8010119e <exec+0x12e>
80101112:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    if(readi(ip, (char*)&ph, off, sizeof(ph)) != sizeof(ph))
      goto bad;
    if(ph.type != ELF_PROG_LOAD)
80101118:	83 bd 04 ff ff ff 01 	cmpl   $0x1,-0xfc(%ebp)
8010111f:	75 6c                	jne    8010118d <exec+0x11d>
      continue;
    if(ph.memsz < ph.filesz)
80101121:	8b 85 18 ff ff ff    	mov    -0xe8(%ebp),%eax
80101127:	3b 85 14 ff ff ff    	cmp    -0xec(%ebp),%eax
8010112d:	0f 82 87 00 00 00    	jb     801011ba <exec+0x14a>
      goto bad;
    if(ph.vaddr + ph.memsz < ph.vaddr)
80101133:	03 85 0c ff ff ff    	add    -0xf4(%ebp),%eax
80101139:	72 7f                	jb     801011ba <exec+0x14a>
      goto bad;
    if((sz = allocuvm(pgdir, sz, ph.vaddr + ph.memsz)) == 0)
8010113b:	83 ec 04             	sub    $0x4,%esp
8010113e:	50                   	push   %eax
8010113f:	ff b5 f0 fe ff ff    	push   -0x110(%ebp)
80101145:	ff b5 f4 fe ff ff    	push   -0x10c(%ebp)
8010114b:	e8 20 63 00 00       	call   80107470 <allocuvm>
80101150:	83 c4 10             	add    $0x10,%esp
80101153:	89 85 f0 fe ff ff    	mov    %eax,-0x110(%ebp)
80101159:	85 c0                	test   %eax,%eax
8010115b:	74 5d                	je     801011ba <exec+0x14a>
      goto bad;
    if(ph.vaddr % PGSIZE != 0)
8010115d:	8b 85 0c ff ff ff    	mov    -0xf4(%ebp),%eax
80101163:	a9 ff 0f 00 00       	test   $0xfff,%eax
80101168:	75 50                	jne    801011ba <exec+0x14a>
      goto bad;
    if(loaduvm(pgdir, (char*)ph.vaddr, ip, ph.off, ph.filesz) < 0)
8010116a:	83 ec 0c             	sub    $0xc,%esp
8010116d:	ff b5 14 ff ff ff    	push   -0xec(%ebp)
80101173:	ff b5 08 ff ff ff    	push   -0xf8(%ebp)
80101179:	57                   	push   %edi
8010117a:	50                   	push   %eax
8010117b:	ff b5 f4 fe ff ff    	push   -0x10c(%ebp)
80101181:	e8 1a 62 00 00       	call   801073a0 <loaduvm>
80101186:	83 c4 20             	add    $0x20,%esp
80101189:	85 c0                	test   %eax,%eax
8010118b:	78 2d                	js     801011ba <exec+0x14a>
  for(i=0, off=elf.phoff; i<elf.phnum; i++, off+=sizeof(ph)){
8010118d:	0f b7 85 50 ff ff ff 	movzwl -0xb0(%ebp),%eax
80101194:	83 c6 01             	add    $0x1,%esi
80101197:	83 c3 20             	add    $0x20,%ebx
8010119a:	39 f0                	cmp    %esi,%eax
8010119c:	7e 52                	jle    801011f0 <exec+0x180>
    if(readi(ip, (char*)&ph, off, sizeof(ph)) != sizeof(ph))
8010119e:	8d 85 04 ff ff ff    	lea    -0xfc(%ebp),%eax
801011a4:	6a 20                	push   $0x20
801011a6:	53                   	push   %ebx
801011a7:	50                   	push   %eax
801011a8:	57                   	push   %edi
801011a9:	e8 42 0f 00 00       	call   801020f0 <readi>
801011ae:	83 c4 10             	add    $0x10,%esp
801011b1:	83 f8 20             	cmp    $0x20,%eax
801011b4:	0f 84 5e ff ff ff    	je     80101118 <exec+0xa8>
  freevm(oldpgdir);
  return 0;

 bad:
  if(pgdir)
    freevm(pgdir);
801011ba:	83 ec 0c             	sub    $0xc,%esp
801011bd:	ff b5 f4 fe ff ff    	push   -0x10c(%ebp)
801011c3:	e8 f8 63 00 00       	call   801075c0 <freevm>
  if(ip){
801011c8:	83 c4 10             	add    $0x10,%esp
    iunlockput(ip);
801011cb:	83 ec 0c             	sub    $0xc,%esp
801011ce:	57                   	push   %edi
801011cf:	e8 9c 0e 00 00       	call   80102070 <iunlockput>
    end_op();
801011d4:	e8 f7 22 00 00       	call   801034d0 <end_op>
801011d9:	83 c4 10             	add    $0x10,%esp
    return -1;
801011dc:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  }
  return -1;
}
801011e1:	8d 65 f4             	lea    -0xc(%ebp),%esp
801011e4:	5b                   	pop    %ebx
801011e5:	5e                   	pop    %esi
801011e6:	5f                   	pop    %edi
801011e7:	5d                   	pop    %ebp
801011e8:	c3                   	ret
801011e9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  sz = PGROUNDUP(sz);
801011f0:	8b b5 f0 fe ff ff    	mov    -0x110(%ebp),%esi
801011f6:	81 c6 ff 0f 00 00    	add    $0xfff,%esi
801011fc:	81 e6 00 f0 ff ff    	and    $0xfffff000,%esi
  if((sz = allocuvm(pgdir, sz, sz + 2*PGSIZE)) == 0)
80101202:	8d 9e 00 20 00 00    	lea    0x2000(%esi),%ebx
  iunlockput(ip);
80101208:	83 ec 0c             	sub    $0xc,%esp
8010120b:	57                   	push   %edi
8010120c:	e8 5f 0e 00 00       	call   80102070 <iunlockput>
  end_op();
80101211:	e8 ba 22 00 00       	call   801034d0 <end_op>
  if((sz = allocuvm(pgdir, sz, sz + 2*PGSIZE)) == 0)
80101216:	83 c4 0c             	add    $0xc,%esp
80101219:	53                   	push   %ebx
8010121a:	56                   	push   %esi
8010121b:	8b b5 f4 fe ff ff    	mov    -0x10c(%ebp),%esi
80101221:	56                   	push   %esi
80101222:	e8 49 62 00 00       	call   80107470 <allocuvm>
80101227:	83 c4 10             	add    $0x10,%esp
8010122a:	89 c7                	mov    %eax,%edi
8010122c:	85 c0                	test   %eax,%eax
8010122e:	0f 84 86 00 00 00    	je     801012ba <exec+0x24a>
  clearpteu(pgdir, (char*)(sz - 2*PGSIZE));
80101234:	83 ec 08             	sub    $0x8,%esp
80101237:	8d 80 00 e0 ff ff    	lea    -0x2000(%eax),%eax
  sp = sz;
8010123d:	89 fb                	mov    %edi,%ebx
  clearpteu(pgdir, (char*)(sz - 2*PGSIZE));
8010123f:	50                   	push   %eax
80101240:	56                   	push   %esi
  for(argc = 0; argv[argc]; argc++) {
80101241:	31 f6                	xor    %esi,%esi
  clearpteu(pgdir, (char*)(sz - 2*PGSIZE));
80101243:	e8 98 64 00 00       	call   801076e0 <clearpteu>
  for(argc = 0; argv[argc]; argc++) {
80101248:	8b 45 0c             	mov    0xc(%ebp),%eax
8010124b:	83 c4 10             	add    $0x10,%esp
8010124e:	8b 10                	mov    (%eax),%edx
80101250:	85 d2                	test   %edx,%edx
80101252:	0f 84 56 01 00 00    	je     801013ae <exec+0x33e>
80101258:	89 bd f0 fe ff ff    	mov    %edi,-0x110(%ebp)
8010125e:	8b 7d 0c             	mov    0xc(%ebp),%edi
80101261:	eb 23                	jmp    80101286 <exec+0x216>
80101263:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
80101268:	8d 46 01             	lea    0x1(%esi),%eax
    ustack[3+argc] = sp;
8010126b:	89 9c b5 64 ff ff ff 	mov    %ebx,-0x9c(%ebp,%esi,4)
80101272:	8d 8d 58 ff ff ff    	lea    -0xa8(%ebp),%ecx
  for(argc = 0; argv[argc]; argc++) {
80101278:	8b 14 87             	mov    (%edi,%eax,4),%edx
8010127b:	85 d2                	test   %edx,%edx
8010127d:	74 51                	je     801012d0 <exec+0x260>
    if(argc >= MAXARG)
8010127f:	83 f8 20             	cmp    $0x20,%eax
80101282:	74 36                	je     801012ba <exec+0x24a>
80101284:	89 c6                	mov    %eax,%esi
    sp = (sp - (strlen(argv[argc]) + 1)) & ~3;
80101286:	83 ec 0c             	sub    $0xc,%esp
80101289:	52                   	push   %edx
8010128a:	e8 d1 3d 00 00       	call   80105060 <strlen>
8010128f:	29 c3                	sub    %eax,%ebx
    if(copyout(pgdir, sp, argv[argc], strlen(argv[argc]) + 1) < 0)
80101291:	58                   	pop    %eax
80101292:	ff 34 b7             	push   (%edi,%esi,4)
    sp = (sp - (strlen(argv[argc]) + 1)) & ~3;
80101295:	83 eb 01             	sub    $0x1,%ebx
80101298:	83 e3 fc             	and    $0xfffffffc,%ebx
    if(copyout(pgdir, sp, argv[argc], strlen(argv[argc]) + 1) < 0)
8010129b:	e8 c0 3d 00 00       	call   80105060 <strlen>
801012a0:	83 c0 01             	add    $0x1,%eax
801012a3:	50                   	push   %eax
801012a4:	ff 34 b7             	push   (%edi,%esi,4)
801012a7:	53                   	push   %ebx
801012a8:	ff b5 f4 fe ff ff    	push   -0x10c(%ebp)
801012ae:	e8 ed 65 00 00       	call   801078a0 <copyout>
801012b3:	83 c4 20             	add    $0x20,%esp
801012b6:	85 c0                	test   %eax,%eax
801012b8:	79 ae                	jns    80101268 <exec+0x1f8>
    freevm(pgdir);
801012ba:	83 ec 0c             	sub    $0xc,%esp
801012bd:	ff b5 f4 fe ff ff    	push   -0x10c(%ebp)
801012c3:	e8 f8 62 00 00       	call   801075c0 <freevm>
801012c8:	83 c4 10             	add    $0x10,%esp
801012cb:	e9 0c ff ff ff       	jmp    801011dc <exec+0x16c>
  ustack[2] = sp - (argc+1)*4;  // argv pointer
801012d0:	8d 14 b5 08 00 00 00 	lea    0x8(,%esi,4),%edx
  ustack[3+argc] = 0;
801012d7:	8b bd f0 fe ff ff    	mov    -0x110(%ebp),%edi
801012dd:	89 85 e8 fe ff ff    	mov    %eax,-0x118(%ebp)
801012e3:	8d 46 04             	lea    0x4(%esi),%eax
  sp -= (3+argc+1) * 4;
801012e6:	8d 72 0c             	lea    0xc(%edx),%esi
  ustack[3+argc] = 0;
801012e9:	c7 84 85 58 ff ff ff 	movl   $0x0,-0xa8(%ebp,%eax,4)
801012f0:	00 00 00 00 
  ustack[1] = argc;
801012f4:	8b 85 e8 fe ff ff    	mov    -0x118(%ebp),%eax
  ustack[0] = 0xffffffff;  // fake return PC
801012fa:	c7 85 58 ff ff ff ff 	movl   $0xffffffff,-0xa8(%ebp)
80101301:	ff ff ff 
  ustack[1] = argc;
80101304:	89 85 5c ff ff ff    	mov    %eax,-0xa4(%ebp)
  ustack[2] = sp - (argc+1)*4;  // argv pointer
8010130a:	89 d8                	mov    %ebx,%eax
  sp -= (3+argc+1) * 4;
8010130c:	29 f3                	sub    %esi,%ebx
  ustack[2] = sp - (argc+1)*4;  // argv pointer
8010130e:	29 d0                	sub    %edx,%eax
80101310:	89 85 60 ff ff ff    	mov    %eax,-0xa0(%ebp)
  if(copyout(pgdir, sp, ustack, (3+argc+1)*4) < 0)
80101316:	56                   	push   %esi
80101317:	51                   	push   %ecx
80101318:	53                   	push   %ebx
80101319:	ff b5 f4 fe ff ff    	push   -0x10c(%ebp)
8010131f:	e8 7c 65 00 00       	call   801078a0 <copyout>
80101324:	83 c4 10             	add    $0x10,%esp
80101327:	85 c0                	test   %eax,%eax
80101329:	78 8f                	js     801012ba <exec+0x24a>
  for(last=s=path; *s; s++)
8010132b:	8b 45 08             	mov    0x8(%ebp),%eax
8010132e:	8b 55 08             	mov    0x8(%ebp),%edx
80101331:	0f b6 00             	movzbl (%eax),%eax
80101334:	84 c0                	test   %al,%al
80101336:	74 17                	je     8010134f <exec+0x2df>
80101338:	89 d1                	mov    %edx,%ecx
8010133a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
      last = s+1;
80101340:	83 c1 01             	add    $0x1,%ecx
80101343:	3c 2f                	cmp    $0x2f,%al
  for(last=s=path; *s; s++)
80101345:	0f b6 01             	movzbl (%ecx),%eax
      last = s+1;
80101348:	0f 44 d1             	cmove  %ecx,%edx
  for(last=s=path; *s; s++)
8010134b:	84 c0                	test   %al,%al
8010134d:	75 f1                	jne    80101340 <exec+0x2d0>
  safestrcpy(curproc->name, last, sizeof(curproc->name));
8010134f:	83 ec 04             	sub    $0x4,%esp
80101352:	6a 10                	push   $0x10
80101354:	52                   	push   %edx
80101355:	8b b5 ec fe ff ff    	mov    -0x114(%ebp),%esi
8010135b:	8d 46 6c             	lea    0x6c(%esi),%eax
8010135e:	50                   	push   %eax
8010135f:	e8 ac 3c 00 00       	call   80105010 <safestrcpy>
  curproc->pgdir = pgdir;
80101364:	8b 8d f4 fe ff ff    	mov    -0x10c(%ebp),%ecx
  oldpgdir = curproc->pgdir;
8010136a:	89 f0                	mov    %esi,%eax
8010136c:	8b 76 04             	mov    0x4(%esi),%esi
  curproc->sz = sz;
8010136f:	89 38                	mov    %edi,(%eax)
  curproc->pgdir = pgdir;
80101371:	89 48 04             	mov    %ecx,0x4(%eax)
  curproc->tf->eip = elf.entry;  // main
80101374:	89 c1                	mov    %eax,%ecx
80101376:	8b 95 3c ff ff ff    	mov    -0xc4(%ebp),%edx
8010137c:	8b 40 18             	mov    0x18(%eax),%eax
8010137f:	89 50 38             	mov    %edx,0x38(%eax)
  curproc->tf->esp = sp;
80101382:	8b 41 18             	mov    0x18(%ecx),%eax
80101385:	89 58 44             	mov    %ebx,0x44(%eax)
  switchuvm(curproc);
80101388:	89 0c 24             	mov    %ecx,(%esp)
8010138b:	e8 80 5e 00 00       	call   80107210 <switchuvm>
  freevm(oldpgdir);
80101390:	89 34 24             	mov    %esi,(%esp)
80101393:	e8 28 62 00 00       	call   801075c0 <freevm>
  return 0;
80101398:	83 c4 10             	add    $0x10,%esp
8010139b:	31 c0                	xor    %eax,%eax
8010139d:	e9 3f fe ff ff       	jmp    801011e1 <exec+0x171>
  for(i=0, off=elf.phoff; i<elf.phnum; i++, off+=sizeof(ph)){
801013a2:	bb 00 20 00 00       	mov    $0x2000,%ebx
801013a7:	31 f6                	xor    %esi,%esi
801013a9:	e9 5a fe ff ff       	jmp    80101208 <exec+0x198>
  for(argc = 0; argv[argc]; argc++) {
801013ae:	be 10 00 00 00       	mov    $0x10,%esi
801013b3:	ba 04 00 00 00       	mov    $0x4,%edx
801013b8:	b8 03 00 00 00       	mov    $0x3,%eax
801013bd:	c7 85 e8 fe ff ff 00 	movl   $0x0,-0x118(%ebp)
801013c4:	00 00 00 
801013c7:	8d 8d 58 ff ff ff    	lea    -0xa8(%ebp),%ecx
801013cd:	e9 17 ff ff ff       	jmp    801012e9 <exec+0x279>
    end_op();
801013d2:	e8 f9 20 00 00       	call   801034d0 <end_op>
    cprintf("exec: fail\n");
801013d7:	83 ec 0c             	sub    $0xc,%esp
801013da:	68 f0 79 10 80       	push   $0x801079f0
801013df:	e8 2c f5 ff ff       	call   80100910 <cprintf>
    return -1;
801013e4:	83 c4 10             	add    $0x10,%esp
801013e7:	e9 f0 fd ff ff       	jmp    801011dc <exec+0x16c>
801013ec:	66 90                	xchg   %ax,%ax
801013ee:	66 90                	xchg   %ax,%ax
801013f0:	66 90                	xchg   %ax,%ax
801013f2:	66 90                	xchg   %ax,%ax
801013f4:	66 90                	xchg   %ax,%ax
801013f6:	66 90                	xchg   %ax,%ax
801013f8:	66 90                	xchg   %ax,%ax
801013fa:	66 90                	xchg   %ax,%ax
801013fc:	66 90                	xchg   %ax,%ax
801013fe:	66 90                	xchg   %ax,%ax

80101400 <fileinit>:
  struct file file[NFILE];
} ftable;

void
fileinit(void)
{
80101400:	55                   	push   %ebp
80101401:	89 e5                	mov    %esp,%ebp
80101403:	83 ec 10             	sub    $0x10,%esp
  initlock(&ftable.lock, "ftable");
80101406:	68 fc 79 10 80       	push   $0x801079fc
8010140b:	68 60 ff 10 80       	push   $0x8010ff60
80101410:	e8 0b 37 00 00       	call   80104b20 <initlock>
}
80101415:	83 c4 10             	add    $0x10,%esp
80101418:	c9                   	leave
80101419:	c3                   	ret
8010141a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

80101420 <filealloc>:

// Allocate a file structure.
struct file*
filealloc(void)
{
80101420:	55                   	push   %ebp
80101421:	89 e5                	mov    %esp,%ebp
80101423:	53                   	push   %ebx
  struct file *f;

  acquire(&ftable.lock);
  for(f = ftable.file; f < ftable.file + NFILE; f++){
80101424:	bb 94 ff 10 80       	mov    $0x8010ff94,%ebx
{
80101429:	83 ec 10             	sub    $0x10,%esp
  acquire(&ftable.lock);
8010142c:	68 60 ff 10 80       	push   $0x8010ff60
80101431:	e8 0a 39 00 00       	call   80104d40 <acquire>
80101436:	83 c4 10             	add    $0x10,%esp
80101439:	eb 10                	jmp    8010144b <filealloc+0x2b>
8010143b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  for(f = ftable.file; f < ftable.file + NFILE; f++){
80101440:	83 c3 18             	add    $0x18,%ebx
80101443:	81 fb f4 08 11 80    	cmp    $0x801108f4,%ebx
80101449:	74 25                	je     80101470 <filealloc+0x50>
    if(f->ref == 0){
8010144b:	8b 43 04             	mov    0x4(%ebx),%eax
8010144e:	85 c0                	test   %eax,%eax
80101450:	75 ee                	jne    80101440 <filealloc+0x20>
      f->ref = 1;
      release(&ftable.lock);
80101452:	83 ec 0c             	sub    $0xc,%esp
      f->ref = 1;
80101455:	c7 43 04 01 00 00 00 	movl   $0x1,0x4(%ebx)
      release(&ftable.lock);
8010145c:	68 60 ff 10 80       	push   $0x8010ff60
80101461:	e8 7a 38 00 00       	call   80104ce0 <release>
      return f;
    }
  }
  release(&ftable.lock);
  return 0;
}
80101466:	89 d8                	mov    %ebx,%eax
      return f;
80101468:	83 c4 10             	add    $0x10,%esp
}
8010146b:	8b 5d fc             	mov    -0x4(%ebp),%ebx
8010146e:	c9                   	leave
8010146f:	c3                   	ret
  release(&ftable.lock);
80101470:	83 ec 0c             	sub    $0xc,%esp
  return 0;
80101473:	31 db                	xor    %ebx,%ebx
  release(&ftable.lock);
80101475:	68 60 ff 10 80       	push   $0x8010ff60
8010147a:	e8 61 38 00 00       	call   80104ce0 <release>
}
8010147f:	89 d8                	mov    %ebx,%eax
  return 0;
80101481:	83 c4 10             	add    $0x10,%esp
}
80101484:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80101487:	c9                   	leave
80101488:	c3                   	ret
80101489:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

80101490 <filedup>:

// Increment ref count for file f.
struct file*
filedup(struct file *f)
{
80101490:	55                   	push   %ebp
80101491:	89 e5                	mov    %esp,%ebp
80101493:	53                   	push   %ebx
80101494:	83 ec 10             	sub    $0x10,%esp
80101497:	8b 5d 08             	mov    0x8(%ebp),%ebx
  acquire(&ftable.lock);
8010149a:	68 60 ff 10 80       	push   $0x8010ff60
8010149f:	e8 9c 38 00 00       	call   80104d40 <acquire>
  if(f->ref < 1)
801014a4:	8b 43 04             	mov    0x4(%ebx),%eax
801014a7:	83 c4 10             	add    $0x10,%esp
801014aa:	85 c0                	test   %eax,%eax
801014ac:	7e 1a                	jle    801014c8 <filedup+0x38>
    panic("filedup");
  f->ref++;
801014ae:	83 c0 01             	add    $0x1,%eax
  release(&ftable.lock);
801014b1:	83 ec 0c             	sub    $0xc,%esp
  f->ref++;
801014b4:	89 43 04             	mov    %eax,0x4(%ebx)
  release(&ftable.lock);
801014b7:	68 60 ff 10 80       	push   $0x8010ff60
801014bc:	e8 1f 38 00 00       	call   80104ce0 <release>
  return f;
}
801014c1:	89 d8                	mov    %ebx,%eax
801014c3:	8b 5d fc             	mov    -0x4(%ebp),%ebx
801014c6:	c9                   	leave
801014c7:	c3                   	ret
    panic("filedup");
801014c8:	83 ec 0c             	sub    $0xc,%esp
801014cb:	68 03 7a 10 80       	push   $0x80107a03
801014d0:	e8 ab ef ff ff       	call   80100480 <panic>
801014d5:	8d 76 00             	lea    0x0(%esi),%esi
801014d8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801014df:	00 

801014e0 <fileclose>:

// Close file f.  (Decrement ref count, close when reaches 0.)
void
fileclose(struct file *f)
{
801014e0:	55                   	push   %ebp
801014e1:	89 e5                	mov    %esp,%ebp
801014e3:	57                   	push   %edi
801014e4:	56                   	push   %esi
801014e5:	53                   	push   %ebx
801014e6:	83 ec 28             	sub    $0x28,%esp
801014e9:	8b 5d 08             	mov    0x8(%ebp),%ebx
  struct file ff;

  acquire(&ftable.lock);
801014ec:	68 60 ff 10 80       	push   $0x8010ff60
801014f1:	e8 4a 38 00 00       	call   80104d40 <acquire>
  if(f->ref < 1)
801014f6:	8b 43 04             	mov    0x4(%ebx),%eax
801014f9:	83 c4 10             	add    $0x10,%esp
801014fc:	85 c0                	test   %eax,%eax
801014fe:	0f 8e a8 00 00 00    	jle    801015ac <fileclose+0xcc>
    panic("fileclose");
  if(--f->ref > 0){
80101504:	83 e8 01             	sub    $0x1,%eax
80101507:	89 43 04             	mov    %eax,0x4(%ebx)
8010150a:	75 44                	jne    80101550 <fileclose+0x70>
    release(&ftable.lock);
    return;
  }
  ff = *f;
8010150c:	8b 43 0c             	mov    0xc(%ebx),%eax
  f->ref = 0;
  f->type = FD_NONE;
  release(&ftable.lock);
8010150f:	83 ec 0c             	sub    $0xc,%esp
  ff = *f;
80101512:	8b 33                	mov    (%ebx),%esi
  f->type = FD_NONE;
80101514:	c7 03 00 00 00 00    	movl   $0x0,(%ebx)
  ff = *f;
8010151a:	0f b6 7b 09          	movzbl 0x9(%ebx),%edi
8010151e:	89 45 e4             	mov    %eax,-0x1c(%ebp)
80101521:	8b 43 10             	mov    0x10(%ebx),%eax
80101524:	89 45 e0             	mov    %eax,-0x20(%ebp)
  release(&ftable.lock);
80101527:	68 60 ff 10 80       	push   $0x8010ff60
8010152c:	e8 af 37 00 00       	call   80104ce0 <release>

  if(ff.type == FD_PIPE)
80101531:	83 c4 10             	add    $0x10,%esp
80101534:	83 fe 01             	cmp    $0x1,%esi
80101537:	74 57                	je     80101590 <fileclose+0xb0>
    pipeclose(ff.pipe, ff.writable);
  else if(ff.type == FD_INODE){
80101539:	83 fe 02             	cmp    $0x2,%esi
8010153c:	74 2a                	je     80101568 <fileclose+0x88>
    begin_op();
    iput(ff.ip);
    end_op();
  }
}
8010153e:	8d 65 f4             	lea    -0xc(%ebp),%esp
80101541:	5b                   	pop    %ebx
80101542:	5e                   	pop    %esi
80101543:	5f                   	pop    %edi
80101544:	5d                   	pop    %ebp
80101545:	c3                   	ret
80101546:	66 90                	xchg   %ax,%ax
80101548:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010154f:	00 
    release(&ftable.lock);
80101550:	c7 45 08 60 ff 10 80 	movl   $0x8010ff60,0x8(%ebp)
}
80101557:	8d 65 f4             	lea    -0xc(%ebp),%esp
8010155a:	5b                   	pop    %ebx
8010155b:	5e                   	pop    %esi
8010155c:	5f                   	pop    %edi
8010155d:	5d                   	pop    %ebp
    release(&ftable.lock);
8010155e:	e9 7d 37 00 00       	jmp    80104ce0 <release>
80101563:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
    begin_op();
80101568:	e8 f3 1e 00 00       	call   80103460 <begin_op>
    iput(ff.ip);
8010156d:	83 ec 0c             	sub    $0xc,%esp
80101570:	ff 75 e0             	push   -0x20(%ebp)
80101573:	e8 88 09 00 00       	call   80101f00 <iput>
    end_op();
80101578:	83 c4 10             	add    $0x10,%esp
}
8010157b:	8d 65 f4             	lea    -0xc(%ebp),%esp
8010157e:	5b                   	pop    %ebx
8010157f:	5e                   	pop    %esi
80101580:	5f                   	pop    %edi
80101581:	5d                   	pop    %ebp
    end_op();
80101582:	e9 49 1f 00 00       	jmp    801034d0 <end_op>
80101587:	90                   	nop
80101588:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010158f:	00 
    pipeclose(ff.pipe, ff.writable);
80101590:	89 f8                	mov    %edi,%eax
80101592:	83 ec 08             	sub    $0x8,%esp
80101595:	0f be c0             	movsbl %al,%eax
80101598:	50                   	push   %eax
80101599:	ff 75 e4             	push   -0x1c(%ebp)
8010159c:	e8 4f 26 00 00       	call   80103bf0 <pipeclose>
801015a1:	83 c4 10             	add    $0x10,%esp
}
801015a4:	8d 65 f4             	lea    -0xc(%ebp),%esp
801015a7:	5b                   	pop    %ebx
801015a8:	5e                   	pop    %esi
801015a9:	5f                   	pop    %edi
801015aa:	5d                   	pop    %ebp
801015ab:	c3                   	ret
    panic("fileclose");
801015ac:	83 ec 0c             	sub    $0xc,%esp
801015af:	68 0b 7a 10 80       	push   $0x80107a0b
801015b4:	e8 c7 ee ff ff       	call   80100480 <panic>
801015b9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

801015c0 <filestat>:

// Get metadata about file f.
int
filestat(struct file *f, struct stat *st)
{
801015c0:	55                   	push   %ebp
801015c1:	89 e5                	mov    %esp,%ebp
801015c3:	53                   	push   %ebx
801015c4:	83 ec 04             	sub    $0x4,%esp
801015c7:	8b 5d 08             	mov    0x8(%ebp),%ebx
  if(f->type == FD_INODE){
801015ca:	83 3b 02             	cmpl   $0x2,(%ebx)
801015cd:	75 31                	jne    80101600 <filestat+0x40>
    ilock(f->ip);
801015cf:	83 ec 0c             	sub    $0xc,%esp
801015d2:	ff 73 10             	push   0x10(%ebx)
801015d5:	e8 f6 07 00 00       	call   80101dd0 <ilock>
    stati(f->ip, st);
801015da:	58                   	pop    %eax
801015db:	5a                   	pop    %edx
801015dc:	ff 75 0c             	push   0xc(%ebp)
801015df:	ff 73 10             	push   0x10(%ebx)
801015e2:	e8 d9 0a 00 00       	call   801020c0 <stati>
    iunlock(f->ip);
801015e7:	59                   	pop    %ecx
801015e8:	ff 73 10             	push   0x10(%ebx)
801015eb:	e8 c0 08 00 00       	call   80101eb0 <iunlock>
    return 0;
  }
  return -1;
}
801015f0:	8b 5d fc             	mov    -0x4(%ebp),%ebx
    return 0;
801015f3:	83 c4 10             	add    $0x10,%esp
801015f6:	31 c0                	xor    %eax,%eax
}
801015f8:	c9                   	leave
801015f9:	c3                   	ret
801015fa:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
80101600:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  return -1;
80101603:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
}
80101608:	c9                   	leave
80101609:	c3                   	ret
8010160a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

80101610 <fileread>:

// Read from file f.
int
fileread(struct file *f, char *addr, int n)
{
80101610:	55                   	push   %ebp
80101611:	89 e5                	mov    %esp,%ebp
80101613:	57                   	push   %edi
80101614:	56                   	push   %esi
80101615:	53                   	push   %ebx
80101616:	83 ec 0c             	sub    $0xc,%esp
80101619:	8b 5d 08             	mov    0x8(%ebp),%ebx
8010161c:	8b 75 0c             	mov    0xc(%ebp),%esi
8010161f:	8b 7d 10             	mov    0x10(%ebp),%edi
  int r;

  if(f->readable == 0)
80101622:	80 7b 08 00          	cmpb   $0x0,0x8(%ebx)
80101626:	74 60                	je     80101688 <fileread+0x78>
    return -1;
  if(f->type == FD_PIPE)
80101628:	8b 03                	mov    (%ebx),%eax
8010162a:	83 f8 01             	cmp    $0x1,%eax
8010162d:	74 41                	je     80101670 <fileread+0x60>
    return piperead(f->pipe, addr, n);
  if(f->type == FD_INODE){
8010162f:	83 f8 02             	cmp    $0x2,%eax
80101632:	75 5b                	jne    8010168f <fileread+0x7f>
    ilock(f->ip);
80101634:	83 ec 0c             	sub    $0xc,%esp
80101637:	ff 73 10             	push   0x10(%ebx)
8010163a:	e8 91 07 00 00       	call   80101dd0 <ilock>
    if((r = readi(f->ip, addr, f->off, n)) > 0)
8010163f:	57                   	push   %edi
80101640:	ff 73 14             	push   0x14(%ebx)
80101643:	56                   	push   %esi
80101644:	ff 73 10             	push   0x10(%ebx)
80101647:	e8 a4 0a 00 00       	call   801020f0 <readi>
8010164c:	83 c4 20             	add    $0x20,%esp
8010164f:	89 c6                	mov    %eax,%esi
80101651:	85 c0                	test   %eax,%eax
80101653:	7e 03                	jle    80101658 <fileread+0x48>
      f->off += r;
80101655:	01 43 14             	add    %eax,0x14(%ebx)
    iunlock(f->ip);
80101658:	83 ec 0c             	sub    $0xc,%esp
8010165b:	ff 73 10             	push   0x10(%ebx)
8010165e:	e8 4d 08 00 00       	call   80101eb0 <iunlock>
    return r;
80101663:	83 c4 10             	add    $0x10,%esp
  }
  panic("fileread");
}
80101666:	8d 65 f4             	lea    -0xc(%ebp),%esp
80101669:	89 f0                	mov    %esi,%eax
8010166b:	5b                   	pop    %ebx
8010166c:	5e                   	pop    %esi
8010166d:	5f                   	pop    %edi
8010166e:	5d                   	pop    %ebp
8010166f:	c3                   	ret
    return piperead(f->pipe, addr, n);
80101670:	8b 43 0c             	mov    0xc(%ebx),%eax
80101673:	89 45 08             	mov    %eax,0x8(%ebp)
}
80101676:	8d 65 f4             	lea    -0xc(%ebp),%esp
80101679:	5b                   	pop    %ebx
8010167a:	5e                   	pop    %esi
8010167b:	5f                   	pop    %edi
8010167c:	5d                   	pop    %ebp
    return piperead(f->pipe, addr, n);
8010167d:	e9 1e 27 00 00       	jmp    80103da0 <piperead>
80101682:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    return -1;
80101688:	be ff ff ff ff       	mov    $0xffffffff,%esi
8010168d:	eb d7                	jmp    80101666 <fileread+0x56>
  panic("fileread");
8010168f:	83 ec 0c             	sub    $0xc,%esp
80101692:	68 15 7a 10 80       	push   $0x80107a15
80101697:	e8 e4 ed ff ff       	call   80100480 <panic>
8010169c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

801016a0 <filewrite>:

//PAGEBREAK!
// Write to file f.
int
filewrite(struct file *f, char *addr, int n)
{
801016a0:	55                   	push   %ebp
801016a1:	89 e5                	mov    %esp,%ebp
801016a3:	57                   	push   %edi
801016a4:	56                   	push   %esi
801016a5:	53                   	push   %ebx
801016a6:	83 ec 1c             	sub    $0x1c,%esp
801016a9:	8b 45 0c             	mov    0xc(%ebp),%eax
801016ac:	8b 7d 08             	mov    0x8(%ebp),%edi
801016af:	89 45 dc             	mov    %eax,-0x24(%ebp)
801016b2:	8b 45 10             	mov    0x10(%ebp),%eax
801016b5:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  int r;

  if(f->writable == 0)
801016b8:	80 7f 09 00          	cmpb   $0x0,0x9(%edi)
801016bc:	0f 84 b3 00 00 00    	je     80101775 <filewrite+0xd5>
    return -1;
  if(f->type == FD_PIPE)
801016c2:	8b 17                	mov    (%edi),%edx
801016c4:	83 fa 01             	cmp    $0x1,%edx
801016c7:	0f 84 b7 00 00 00    	je     80101784 <filewrite+0xe4>
    return pipewrite(f->pipe, addr, n);
  if(f->type == FD_INODE){
801016cd:	83 fa 02             	cmp    $0x2,%edx
801016d0:	0f 85 c0 00 00 00    	jne    80101796 <filewrite+0xf6>
    // and 2 blocks of slop for non-aligned writes.
    // this really belongs lower down, since writei()
    // might be writing a device like the console.
    int max = ((MAXOPBLOCKS-1-1-2) / 2) * 512;
    int i = 0;
    while(i < n){
801016d6:	8b 55 e4             	mov    -0x1c(%ebp),%edx
    int i = 0;
801016d9:	31 f6                	xor    %esi,%esi
    while(i < n){
801016db:	85 d2                	test   %edx,%edx
801016dd:	7f 2e                	jg     8010170d <filewrite+0x6d>
801016df:	e9 8c 00 00 00       	jmp    80101770 <filewrite+0xd0>
801016e4:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
        n1 = max;

      begin_op();
      ilock(f->ip);
      if ((r = writei(f->ip, addr + i, f->off, n1)) > 0)
        f->off += r;
801016e8:	01 47 14             	add    %eax,0x14(%edi)
      iunlock(f->ip);
801016eb:	83 ec 0c             	sub    $0xc,%esp
        f->off += r;
801016ee:	89 45 e0             	mov    %eax,-0x20(%ebp)
      iunlock(f->ip);
801016f1:	51                   	push   %ecx
801016f2:	e8 b9 07 00 00       	call   80101eb0 <iunlock>
      end_op();
801016f7:	e8 d4 1d 00 00       	call   801034d0 <end_op>

      if(r < 0)
        break;
      if(r != n1)
801016fc:	8b 45 e0             	mov    -0x20(%ebp),%eax
801016ff:	83 c4 10             	add    $0x10,%esp
80101702:	39 d8                	cmp    %ebx,%eax
80101704:	75 5d                	jne    80101763 <filewrite+0xc3>
        panic("short filewrite");
      i += r;
80101706:	01 c6                	add    %eax,%esi
    while(i < n){
80101708:	39 75 e4             	cmp    %esi,-0x1c(%ebp)
8010170b:	7e 63                	jle    80101770 <filewrite+0xd0>
      int n1 = n - i;
8010170d:	8b 5d e4             	mov    -0x1c(%ebp),%ebx
      if(n1 > max)
80101710:	b8 00 06 00 00       	mov    $0x600,%eax
      int n1 = n - i;
80101715:	29 f3                	sub    %esi,%ebx
      if(n1 > max)
80101717:	39 c3                	cmp    %eax,%ebx
80101719:	0f 4f d8             	cmovg  %eax,%ebx
      begin_op();
8010171c:	e8 3f 1d 00 00       	call   80103460 <begin_op>
      ilock(f->ip);
80101721:	83 ec 0c             	sub    $0xc,%esp
80101724:	ff 77 10             	push   0x10(%edi)
80101727:	e8 a4 06 00 00       	call   80101dd0 <ilock>
      if ((r = writei(f->ip, addr + i, f->off, n1)) > 0)
8010172c:	53                   	push   %ebx
8010172d:	ff 77 14             	push   0x14(%edi)
80101730:	8b 45 dc             	mov    -0x24(%ebp),%eax
80101733:	01 f0                	add    %esi,%eax
80101735:	50                   	push   %eax
80101736:	ff 77 10             	push   0x10(%edi)
80101739:	e8 b2 0a 00 00       	call   801021f0 <writei>
      iunlock(f->ip);
8010173e:	8b 4f 10             	mov    0x10(%edi),%ecx
      if ((r = writei(f->ip, addr + i, f->off, n1)) > 0)
80101741:	83 c4 20             	add    $0x20,%esp
80101744:	85 c0                	test   %eax,%eax
80101746:	7f a0                	jg     801016e8 <filewrite+0x48>
      iunlock(f->ip);
80101748:	83 ec 0c             	sub    $0xc,%esp
8010174b:	89 45 e0             	mov    %eax,-0x20(%ebp)
8010174e:	51                   	push   %ecx
8010174f:	e8 5c 07 00 00       	call   80101eb0 <iunlock>
      end_op();
80101754:	e8 77 1d 00 00       	call   801034d0 <end_op>
      if(r < 0)
80101759:	8b 45 e0             	mov    -0x20(%ebp),%eax
8010175c:	83 c4 10             	add    $0x10,%esp
8010175f:	85 c0                	test   %eax,%eax
80101761:	75 0d                	jne    80101770 <filewrite+0xd0>
        panic("short filewrite");
80101763:	83 ec 0c             	sub    $0xc,%esp
80101766:	68 1e 7a 10 80       	push   $0x80107a1e
8010176b:	e8 10 ed ff ff       	call   80100480 <panic>
    }
    return i == n ? n : -1;
80101770:	39 75 e4             	cmp    %esi,-0x1c(%ebp)
80101773:	74 05                	je     8010177a <filewrite+0xda>
    return -1;
80101775:	be ff ff ff ff       	mov    $0xffffffff,%esi
  }
  panic("filewrite");
}
8010177a:	8d 65 f4             	lea    -0xc(%ebp),%esp
8010177d:	89 f0                	mov    %esi,%eax
8010177f:	5b                   	pop    %ebx
80101780:	5e                   	pop    %esi
80101781:	5f                   	pop    %edi
80101782:	5d                   	pop    %ebp
80101783:	c3                   	ret
    return pipewrite(f->pipe, addr, n);
80101784:	8b 47 0c             	mov    0xc(%edi),%eax
80101787:	89 45 08             	mov    %eax,0x8(%ebp)
}
8010178a:	8d 65 f4             	lea    -0xc(%ebp),%esp
8010178d:	5b                   	pop    %ebx
8010178e:	5e                   	pop    %esi
8010178f:	5f                   	pop    %edi
80101790:	5d                   	pop    %ebp
    return pipewrite(f->pipe, addr, n);
80101791:	e9 fa 24 00 00       	jmp    80103c90 <pipewrite>
  panic("filewrite");
80101796:	83 ec 0c             	sub    $0xc,%esp
80101799:	68 24 7a 10 80       	push   $0x80107a24
8010179e:	e8 dd ec ff ff       	call   80100480 <panic>
801017a3:	66 90                	xchg   %ax,%ax
801017a5:	66 90                	xchg   %ax,%ax
801017a7:	66 90                	xchg   %ax,%ax
801017a9:	66 90                	xchg   %ax,%ax
801017ab:	66 90                	xchg   %ax,%ax
801017ad:	66 90                	xchg   %ax,%ax
801017af:	90                   	nop

801017b0 <balloc>:
// Blocks.

// Allocate a zeroed disk block.
static uint
balloc(uint dev)
{
801017b0:	55                   	push   %ebp
801017b1:	89 e5                	mov    %esp,%ebp
801017b3:	57                   	push   %edi
801017b4:	56                   	push   %esi
801017b5:	53                   	push   %ebx
801017b6:	83 ec 1c             	sub    $0x1c,%esp
  int b, bi, m;
  struct buf *bp;

  bp = 0;
  for(b = 0; b < sb.size; b += BPB){
801017b9:	8b 0d b4 25 11 80    	mov    0x801125b4,%ecx
{
801017bf:	89 45 dc             	mov    %eax,-0x24(%ebp)
  for(b = 0; b < sb.size; b += BPB){
801017c2:	85 c9                	test   %ecx,%ecx
801017c4:	0f 84 8a 00 00 00    	je     80101854 <balloc+0xa4>
801017ca:	31 ff                	xor    %edi,%edi
    bp = bread(dev, BBLOCK(b, sb));
801017cc:	89 f8                	mov    %edi,%eax
801017ce:	83 ec 08             	sub    $0x8,%esp
801017d1:	89 fe                	mov    %edi,%esi
801017d3:	c1 f8 0c             	sar    $0xc,%eax
801017d6:	03 05 cc 25 11 80    	add    0x801125cc,%eax
801017dc:	50                   	push   %eax
801017dd:	ff 75 dc             	push   -0x24(%ebp)
801017e0:	e8 eb e8 ff ff       	call   801000d0 <bread>
801017e5:	83 c4 10             	add    $0x10,%esp
801017e8:	89 7d d8             	mov    %edi,-0x28(%ebp)
801017eb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
    for(bi = 0; bi < BPB && b + bi < sb.size; bi++){
801017ee:	a1 b4 25 11 80       	mov    0x801125b4,%eax
801017f3:	89 45 e0             	mov    %eax,-0x20(%ebp)
801017f6:	31 c0                	xor    %eax,%eax
801017f8:	eb 32                	jmp    8010182c <balloc+0x7c>
801017fa:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
      m = 1 << (bi % 8);
80101800:	89 c1                	mov    %eax,%ecx
80101802:	bb 01 00 00 00       	mov    $0x1,%ebx
      if((bp->data[bi/8] & m) == 0){  // Is block free?
80101807:	8b 7d e4             	mov    -0x1c(%ebp),%edi
      m = 1 << (bi % 8);
8010180a:	83 e1 07             	and    $0x7,%ecx
8010180d:	d3 e3                	shl    %cl,%ebx
      if((bp->data[bi/8] & m) == 0){  // Is block free?
8010180f:	89 c1                	mov    %eax,%ecx
80101811:	c1 f9 03             	sar    $0x3,%ecx
80101814:	0f b6 7c 0f 5c       	movzbl 0x5c(%edi,%ecx,1),%edi
80101819:	89 fa                	mov    %edi,%edx
8010181b:	85 df                	test   %ebx,%edi
8010181d:	74 49                	je     80101868 <balloc+0xb8>
    for(bi = 0; bi < BPB && b + bi < sb.size; bi++){
8010181f:	83 c0 01             	add    $0x1,%eax
80101822:	83 c6 01             	add    $0x1,%esi
80101825:	3d 00 10 00 00       	cmp    $0x1000,%eax
8010182a:	74 05                	je     80101831 <balloc+0x81>
8010182c:	3b 75 e0             	cmp    -0x20(%ebp),%esi
8010182f:	72 cf                	jb     80101800 <balloc+0x50>
        brelse(bp);
        bzero(dev, b + bi);
        return b + bi;
      }
    }
    brelse(bp);
80101831:	8b 7d d8             	mov    -0x28(%ebp),%edi
80101834:	83 ec 0c             	sub    $0xc,%esp
80101837:	ff 75 e4             	push   -0x1c(%ebp)
  for(b = 0; b < sb.size; b += BPB){
8010183a:	81 c7 00 10 00 00    	add    $0x1000,%edi
    brelse(bp);
80101840:	e8 bb e9 ff ff       	call   80100200 <brelse>
  for(b = 0; b < sb.size; b += BPB){
80101845:	83 c4 10             	add    $0x10,%esp
80101848:	3b 3d b4 25 11 80    	cmp    0x801125b4,%edi
8010184e:	0f 82 78 ff ff ff    	jb     801017cc <balloc+0x1c>
  }
  panic("balloc: out of blocks");
80101854:	83 ec 0c             	sub    $0xc,%esp
80101857:	68 2e 7a 10 80       	push   $0x80107a2e
8010185c:	e8 1f ec ff ff       	call   80100480 <panic>
80101861:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
        bp->data[bi/8] |= m;  // Mark block in use.
80101868:	8b 7d e4             	mov    -0x1c(%ebp),%edi
        log_write(bp);
8010186b:	83 ec 0c             	sub    $0xc,%esp
        bp->data[bi/8] |= m;  // Mark block in use.
8010186e:	09 da                	or     %ebx,%edx
80101870:	88 54 0f 5c          	mov    %dl,0x5c(%edi,%ecx,1)
        log_write(bp);
80101874:	57                   	push   %edi
80101875:	e8 c6 1d 00 00       	call   80103640 <log_write>
        brelse(bp);
8010187a:	89 3c 24             	mov    %edi,(%esp)
8010187d:	e8 7e e9 ff ff       	call   80100200 <brelse>
  bp = bread(dev, bno);
80101882:	58                   	pop    %eax
80101883:	5a                   	pop    %edx
80101884:	56                   	push   %esi
80101885:	ff 75 dc             	push   -0x24(%ebp)
80101888:	e8 43 e8 ff ff       	call   801000d0 <bread>
  memset(bp->data, 0, BSIZE);
8010188d:	83 c4 0c             	add    $0xc,%esp
  bp = bread(dev, bno);
80101890:	89 c3                	mov    %eax,%ebx
  memset(bp->data, 0, BSIZE);
80101892:	8d 40 5c             	lea    0x5c(%eax),%eax
80101895:	68 00 02 00 00       	push   $0x200
8010189a:	6a 00                	push   $0x0
8010189c:	50                   	push   %eax
8010189d:	e8 be 35 00 00       	call   80104e60 <memset>
  log_write(bp);
801018a2:	89 1c 24             	mov    %ebx,(%esp)
801018a5:	e8 96 1d 00 00       	call   80103640 <log_write>
  brelse(bp);
801018aa:	89 1c 24             	mov    %ebx,(%esp)
801018ad:	e8 4e e9 ff ff       	call   80100200 <brelse>
}
801018b2:	8d 65 f4             	lea    -0xc(%ebp),%esp
801018b5:	89 f0                	mov    %esi,%eax
801018b7:	5b                   	pop    %ebx
801018b8:	5e                   	pop    %esi
801018b9:	5f                   	pop    %edi
801018ba:	5d                   	pop    %ebp
801018bb:	c3                   	ret
801018bc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

801018c0 <iget>:
// Find the inode with number inum on device dev
// and return the in-memory copy. Does not lock
// the inode and does not read it from disk.
static struct inode*
iget(uint dev, uint inum)
{
801018c0:	55                   	push   %ebp
801018c1:	89 e5                	mov    %esp,%ebp
801018c3:	57                   	push   %edi
801018c4:	89 d7                	mov    %edx,%edi
801018c6:	56                   	push   %esi
  struct inode *ip, *empty;

  acquire(&icache.lock);

  // Is the inode already cached?
  empty = 0;
801018c7:	31 f6                	xor    %esi,%esi
{
801018c9:	53                   	push   %ebx
801018ca:	89 c3                	mov    %eax,%ebx
801018cc:	83 ec 28             	sub    $0x28,%esp
  acquire(&icache.lock);
801018cf:	68 60 09 11 80       	push   $0x80110960
801018d4:	e8 67 34 00 00       	call   80104d40 <acquire>
801018d9:	83 c4 10             	add    $0x10,%esp
  for(ip = &icache.inode[0]; ip < &icache.inode[NINODE]; ip++){
801018dc:	b8 94 09 11 80       	mov    $0x80110994,%eax
801018e1:	eb 19                	jmp    801018fc <iget+0x3c>
801018e3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
    if(ip->ref > 0 && ip->dev == dev && ip->inum == inum){
801018e8:	39 18                	cmp    %ebx,(%eax)
801018ea:	0f 84 b0 00 00 00    	je     801019a0 <iget+0xe0>
  for(ip = &icache.inode[0]; ip < &icache.inode[NINODE]; ip++){
801018f0:	05 90 00 00 00       	add    $0x90,%eax
801018f5:	3d b4 25 11 80       	cmp    $0x801125b4,%eax
801018fa:	74 24                	je     80101920 <iget+0x60>
    if(ip->ref > 0 && ip->dev == dev && ip->inum == inum){
801018fc:	8b 50 08             	mov    0x8(%eax),%edx
801018ff:	85 d2                	test   %edx,%edx
80101901:	7f e5                	jg     801018e8 <iget+0x28>
      ip->ref++;
      release(&icache.lock);
      return ip;
    }
    if(empty == 0 && ip->ref == 0)    // Remember empty slot.
80101903:	89 c1                	mov    %eax,%ecx
80101905:	85 f6                	test   %esi,%esi
80101907:	75 4f                	jne    80101958 <iget+0x98>
80101909:	85 d2                	test   %edx,%edx
8010190b:	0f 85 be 00 00 00    	jne    801019cf <iget+0x10f>
      empty = ip;
80101911:	89 c6                	mov    %eax,%esi
  for(ip = &icache.inode[0]; ip < &icache.inode[NINODE]; ip++){
80101913:	05 90 00 00 00       	add    $0x90,%eax
80101918:	3d b4 25 11 80       	cmp    $0x801125b4,%eax
8010191d:	75 dd                	jne    801018fc <iget+0x3c>
8010191f:	90                   	nop
  }

  // Recycle an inode cache entry.
  if(empty == 0)
80101920:	85 f6                	test   %esi,%esi
80101922:	0f 84 c3 00 00 00    	je     801019eb <iget+0x12b>
  ip = empty;
  ip->dev = dev;
  ip->inum = inum;
  ip->ref = 1;
  ip->valid = 0;
  release(&icache.lock);
80101928:	83 ec 0c             	sub    $0xc,%esp
  ip->dev = dev;
8010192b:	89 1e                	mov    %ebx,(%esi)
  ip->inum = inum;
8010192d:	89 7e 04             	mov    %edi,0x4(%esi)
  ip->ref = 1;
80101930:	c7 46 08 01 00 00 00 	movl   $0x1,0x8(%esi)
  ip->valid = 0;
80101937:	c7 46 4c 00 00 00 00 	movl   $0x0,0x4c(%esi)
  release(&icache.lock);
8010193e:	68 60 09 11 80       	push   $0x80110960
80101943:	e8 98 33 00 00       	call   80104ce0 <release>

  return ip;
80101948:	83 c4 10             	add    $0x10,%esp
}
8010194b:	8d 65 f4             	lea    -0xc(%ebp),%esp
8010194e:	89 f0                	mov    %esi,%eax
80101950:	5b                   	pop    %ebx
80101951:	5e                   	pop    %esi
80101952:	5f                   	pop    %edi
80101953:	5d                   	pop    %ebp
80101954:	c3                   	ret
80101955:	8d 76 00             	lea    0x0(%esi),%esi
  for(ip = &icache.inode[0]; ip < &icache.inode[NINODE]; ip++){
80101958:	05 90 00 00 00       	add    $0x90,%eax
8010195d:	3d b4 25 11 80       	cmp    $0x801125b4,%eax
80101962:	74 c4                	je     80101928 <iget+0x68>
    if(ip->ref > 0 && ip->dev == dev && ip->inum == inum){
80101964:	8b 50 08             	mov    0x8(%eax),%edx
80101967:	85 d2                	test   %edx,%edx
80101969:	0f 8f 79 ff ff ff    	jg     801018e8 <iget+0x28>
  for(ip = &icache.inode[0]; ip < &icache.inode[NINODE]; ip++){
8010196f:	8d 81 20 01 00 00    	lea    0x120(%ecx),%eax
80101975:	81 f9 94 24 11 80    	cmp    $0x80112494,%ecx
8010197b:	74 a3                	je     80101920 <iget+0x60>
    if(ip->ref > 0 && ip->dev == dev && ip->inum == inum){
8010197d:	8b 50 08             	mov    0x8(%eax),%edx
80101980:	85 d2                	test   %edx,%edx
80101982:	0f 8f 60 ff ff ff    	jg     801018e8 <iget+0x28>
  for(ip = &icache.inode[0]; ip < &icache.inode[NINODE]; ip++){
80101988:	89 c1                	mov    %eax,%ecx
8010198a:	05 90 00 00 00       	add    $0x90,%eax
8010198f:	3d b4 25 11 80       	cmp    $0x801125b4,%eax
80101994:	75 ce                	jne    80101964 <iget+0xa4>
80101996:	eb 90                	jmp    80101928 <iget+0x68>
80101998:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010199f:	00 
    if(ip->ref > 0 && ip->dev == dev && ip->inum == inum){
801019a0:	39 78 04             	cmp    %edi,0x4(%eax)
801019a3:	0f 85 47 ff ff ff    	jne    801018f0 <iget+0x30>
      release(&icache.lock);
801019a9:	83 ec 0c             	sub    $0xc,%esp
      ip->ref++;
801019ac:	83 c2 01             	add    $0x1,%edx
801019af:	89 45 e4             	mov    %eax,-0x1c(%ebp)
801019b2:	89 50 08             	mov    %edx,0x8(%eax)
      release(&icache.lock);
801019b5:	68 60 09 11 80       	push   $0x80110960
801019ba:	e8 21 33 00 00       	call   80104ce0 <release>
      return ip;
801019bf:	8b 75 e4             	mov    -0x1c(%ebp),%esi
801019c2:	83 c4 10             	add    $0x10,%esp
}
801019c5:	8d 65 f4             	lea    -0xc(%ebp),%esp
801019c8:	5b                   	pop    %ebx
801019c9:	89 f0                	mov    %esi,%eax
801019cb:	5e                   	pop    %esi
801019cc:	5f                   	pop    %edi
801019cd:	5d                   	pop    %ebp
801019ce:	c3                   	ret
  for(ip = &icache.inode[0]; ip < &icache.inode[NINODE]; ip++){
801019cf:	05 90 00 00 00       	add    $0x90,%eax
801019d4:	3d b4 25 11 80       	cmp    $0x801125b4,%eax
801019d9:	74 10                	je     801019eb <iget+0x12b>
    if(ip->ref > 0 && ip->dev == dev && ip->inum == inum){
801019db:	8b 50 08             	mov    0x8(%eax),%edx
801019de:	85 d2                	test   %edx,%edx
801019e0:	0f 8f 02 ff ff ff    	jg     801018e8 <iget+0x28>
801019e6:	e9 1e ff ff ff       	jmp    80101909 <iget+0x49>
    panic("iget: no inodes");
801019eb:	83 ec 0c             	sub    $0xc,%esp
801019ee:	68 44 7a 10 80       	push   $0x80107a44
801019f3:	e8 88 ea ff ff       	call   80100480 <panic>
801019f8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801019ff:	00 

80101a00 <bfree>:
{
80101a00:	55                   	push   %ebp
80101a01:	89 c1                	mov    %eax,%ecx
  bp = bread(dev, BBLOCK(b, sb));
80101a03:	89 d0                	mov    %edx,%eax
80101a05:	c1 e8 0c             	shr    $0xc,%eax
{
80101a08:	89 e5                	mov    %esp,%ebp
80101a0a:	56                   	push   %esi
80101a0b:	53                   	push   %ebx
  bp = bread(dev, BBLOCK(b, sb));
80101a0c:	03 05 cc 25 11 80    	add    0x801125cc,%eax
{
80101a12:	89 d3                	mov    %edx,%ebx
  bp = bread(dev, BBLOCK(b, sb));
80101a14:	83 ec 08             	sub    $0x8,%esp
80101a17:	50                   	push   %eax
80101a18:	51                   	push   %ecx
80101a19:	e8 b2 e6 ff ff       	call   801000d0 <bread>
  m = 1 << (bi % 8);
80101a1e:	89 d9                	mov    %ebx,%ecx
  if((bp->data[bi/8] & m) == 0)
80101a20:	c1 fb 03             	sar    $0x3,%ebx
80101a23:	83 c4 10             	add    $0x10,%esp
  bp = bread(dev, BBLOCK(b, sb));
80101a26:	89 c6                	mov    %eax,%esi
  m = 1 << (bi % 8);
80101a28:	83 e1 07             	and    $0x7,%ecx
80101a2b:	b8 01 00 00 00       	mov    $0x1,%eax
  if((bp->data[bi/8] & m) == 0)
80101a30:	81 e3 ff 01 00 00    	and    $0x1ff,%ebx
  m = 1 << (bi % 8);
80101a36:	d3 e0                	shl    %cl,%eax
  if((bp->data[bi/8] & m) == 0)
80101a38:	0f b6 4c 1e 5c       	movzbl 0x5c(%esi,%ebx,1),%ecx
80101a3d:	85 c1                	test   %eax,%ecx
80101a3f:	74 23                	je     80101a64 <bfree+0x64>
  bp->data[bi/8] &= ~m;
80101a41:	f7 d0                	not    %eax
  log_write(bp);
80101a43:	83 ec 0c             	sub    $0xc,%esp
  bp->data[bi/8] &= ~m;
80101a46:	21 c8                	and    %ecx,%eax
80101a48:	88 44 1e 5c          	mov    %al,0x5c(%esi,%ebx,1)
  log_write(bp);
80101a4c:	56                   	push   %esi
80101a4d:	e8 ee 1b 00 00       	call   80103640 <log_write>
  brelse(bp);
80101a52:	89 34 24             	mov    %esi,(%esp)
80101a55:	e8 a6 e7 ff ff       	call   80100200 <brelse>
}
80101a5a:	83 c4 10             	add    $0x10,%esp
80101a5d:	8d 65 f8             	lea    -0x8(%ebp),%esp
80101a60:	5b                   	pop    %ebx
80101a61:	5e                   	pop    %esi
80101a62:	5d                   	pop    %ebp
80101a63:	c3                   	ret
    panic("freeing free block");
80101a64:	83 ec 0c             	sub    $0xc,%esp
80101a67:	68 54 7a 10 80       	push   $0x80107a54
80101a6c:	e8 0f ea ff ff       	call   80100480 <panic>
80101a71:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
80101a78:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80101a7f:	00 

80101a80 <bmap>:

// Return the disk block address of the nth block in inode ip.
// If there is no such block, bmap allocates one.
static uint
bmap(struct inode *ip, uint bn)
{
80101a80:	55                   	push   %ebp
80101a81:	89 e5                	mov    %esp,%ebp
80101a83:	56                   	push   %esi
80101a84:	89 c6                	mov    %eax,%esi
80101a86:	53                   	push   %ebx
80101a87:	83 ec 10             	sub    $0x10,%esp
  uint addr, *a;
  struct buf *bp;

  if(bn < NDIRECT){
80101a8a:	83 fa 0b             	cmp    $0xb,%edx
80101a8d:	0f 86 8d 00 00 00    	jbe    80101b20 <bmap+0xa0>
    if((addr = ip->addrs[bn]) == 0)
      ip->addrs[bn] = addr = balloc(ip->dev);
    return addr;
  }
  bn -= NDIRECT;
80101a93:	8d 5a f4             	lea    -0xc(%edx),%ebx

  if(bn < NINDIRECT){
80101a96:	83 fb 7f             	cmp    $0x7f,%ebx
80101a99:	0f 87 a8 00 00 00    	ja     80101b47 <bmap+0xc7>
    // Load indirect block, allocating if necessary.
    if((addr = ip->addrs[NDIRECT]) == 0)
80101a9f:	8b 80 8c 00 00 00    	mov    0x8c(%eax),%eax
80101aa5:	85 c0                	test   %eax,%eax
80101aa7:	74 67                	je     80101b10 <bmap+0x90>
      ip->addrs[NDIRECT] = addr = balloc(ip->dev);
    bp = bread(ip->dev, addr);
80101aa9:	83 ec 08             	sub    $0x8,%esp
80101aac:	50                   	push   %eax
80101aad:	ff 36                	push   (%esi)
80101aaf:	e8 1c e6 ff ff       	call   801000d0 <bread>
    a = (uint*)bp->data;
    if((addr = a[bn]) == 0){
80101ab4:	83 c4 10             	add    $0x10,%esp
80101ab7:	8d 4c 98 5c          	lea    0x5c(%eax,%ebx,4),%ecx
    bp = bread(ip->dev, addr);
80101abb:	89 c2                	mov    %eax,%edx
    if((addr = a[bn]) == 0){
80101abd:	8b 19                	mov    (%ecx),%ebx
80101abf:	85 db                	test   %ebx,%ebx
80101ac1:	74 1d                	je     80101ae0 <bmap+0x60>
      a[bn] = addr = balloc(ip->dev);
      log_write(bp);
    }
    brelse(bp);
80101ac3:	83 ec 0c             	sub    $0xc,%esp
80101ac6:	52                   	push   %edx
80101ac7:	e8 34 e7 ff ff       	call   80100200 <brelse>
80101acc:	83 c4 10             	add    $0x10,%esp
    return addr;
  }

  panic("bmap: out of range");
}
80101acf:	8d 65 f8             	lea    -0x8(%ebp),%esp
80101ad2:	89 d8                	mov    %ebx,%eax
80101ad4:	5b                   	pop    %ebx
80101ad5:	5e                   	pop    %esi
80101ad6:	5d                   	pop    %ebp
80101ad7:	c3                   	ret
80101ad8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80101adf:	00 
80101ae0:	89 45 f4             	mov    %eax,-0xc(%ebp)
      a[bn] = addr = balloc(ip->dev);
80101ae3:	8b 06                	mov    (%esi),%eax
80101ae5:	89 4d f0             	mov    %ecx,-0x10(%ebp)
80101ae8:	e8 c3 fc ff ff       	call   801017b0 <balloc>
80101aed:	8b 4d f0             	mov    -0x10(%ebp),%ecx
      log_write(bp);
80101af0:	8b 55 f4             	mov    -0xc(%ebp),%edx
80101af3:	83 ec 0c             	sub    $0xc,%esp
      a[bn] = addr = balloc(ip->dev);
80101af6:	89 c3                	mov    %eax,%ebx
80101af8:	89 01                	mov    %eax,(%ecx)
      log_write(bp);
80101afa:	52                   	push   %edx
80101afb:	e8 40 1b 00 00       	call   80103640 <log_write>
80101b00:	8b 55 f4             	mov    -0xc(%ebp),%edx
80101b03:	83 c4 10             	add    $0x10,%esp
80101b06:	eb bb                	jmp    80101ac3 <bmap+0x43>
80101b08:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80101b0f:	00 
      ip->addrs[NDIRECT] = addr = balloc(ip->dev);
80101b10:	8b 06                	mov    (%esi),%eax
80101b12:	e8 99 fc ff ff       	call   801017b0 <balloc>
80101b17:	89 86 8c 00 00 00    	mov    %eax,0x8c(%esi)
80101b1d:	eb 8a                	jmp    80101aa9 <bmap+0x29>
80101b1f:	90                   	nop
    if((addr = ip->addrs[bn]) == 0)
80101b20:	83 c2 14             	add    $0x14,%edx
80101b23:	8b 5c 90 0c          	mov    0xc(%eax,%edx,4),%ebx
80101b27:	85 db                	test   %ebx,%ebx
80101b29:	75 a4                	jne    80101acf <bmap+0x4f>
      ip->addrs[bn] = addr = balloc(ip->dev);
80101b2b:	8b 00                	mov    (%eax),%eax
80101b2d:	89 55 f4             	mov    %edx,-0xc(%ebp)
80101b30:	e8 7b fc ff ff       	call   801017b0 <balloc>
80101b35:	8b 55 f4             	mov    -0xc(%ebp),%edx
80101b38:	89 c3                	mov    %eax,%ebx
80101b3a:	89 44 96 0c          	mov    %eax,0xc(%esi,%edx,4)
}
80101b3e:	8d 65 f8             	lea    -0x8(%ebp),%esp
80101b41:	89 d8                	mov    %ebx,%eax
80101b43:	5b                   	pop    %ebx
80101b44:	5e                   	pop    %esi
80101b45:	5d                   	pop    %ebp
80101b46:	c3                   	ret
  panic("bmap: out of range");
80101b47:	83 ec 0c             	sub    $0xc,%esp
80101b4a:	68 67 7a 10 80       	push   $0x80107a67
80101b4f:	e8 2c e9 ff ff       	call   80100480 <panic>
80101b54:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
80101b58:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80101b5f:	00 

80101b60 <readsb>:
{
80101b60:	55                   	push   %ebp
80101b61:	89 e5                	mov    %esp,%ebp
80101b63:	56                   	push   %esi
80101b64:	53                   	push   %ebx
80101b65:	8b 75 0c             	mov    0xc(%ebp),%esi
  bp = bread(dev, 1);
80101b68:	83 ec 08             	sub    $0x8,%esp
80101b6b:	6a 01                	push   $0x1
80101b6d:	ff 75 08             	push   0x8(%ebp)
80101b70:	e8 5b e5 ff ff       	call   801000d0 <bread>
  memmove(sb, bp->data, sizeof(*sb));
80101b75:	83 c4 0c             	add    $0xc,%esp
  bp = bread(dev, 1);
80101b78:	89 c3                	mov    %eax,%ebx
  memmove(sb, bp->data, sizeof(*sb));
80101b7a:	8d 40 5c             	lea    0x5c(%eax),%eax
80101b7d:	6a 1c                	push   $0x1c
80101b7f:	50                   	push   %eax
80101b80:	56                   	push   %esi
80101b81:	e8 6a 33 00 00       	call   80104ef0 <memmove>
  brelse(bp);
80101b86:	83 c4 10             	add    $0x10,%esp
80101b89:	89 5d 08             	mov    %ebx,0x8(%ebp)
}
80101b8c:	8d 65 f8             	lea    -0x8(%ebp),%esp
80101b8f:	5b                   	pop    %ebx
80101b90:	5e                   	pop    %esi
80101b91:	5d                   	pop    %ebp
  brelse(bp);
80101b92:	e9 69 e6 ff ff       	jmp    80100200 <brelse>
80101b97:	90                   	nop
80101b98:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80101b9f:	00 

80101ba0 <iinit>:
{
80101ba0:	55                   	push   %ebp
80101ba1:	89 e5                	mov    %esp,%ebp
80101ba3:	53                   	push   %ebx
80101ba4:	bb a0 09 11 80       	mov    $0x801109a0,%ebx
80101ba9:	83 ec 0c             	sub    $0xc,%esp
  initlock(&icache.lock, "icache");
80101bac:	68 7a 7a 10 80       	push   $0x80107a7a
80101bb1:	68 60 09 11 80       	push   $0x80110960
80101bb6:	e8 65 2f 00 00       	call   80104b20 <initlock>
  for(i = 0; i < NINODE; i++) {
80101bbb:	83 c4 10             	add    $0x10,%esp
80101bbe:	66 90                	xchg   %ax,%ax
    initsleeplock(&icache.inode[i].lock, "inode");
80101bc0:	83 ec 08             	sub    $0x8,%esp
80101bc3:	68 81 7a 10 80       	push   $0x80107a81
80101bc8:	53                   	push   %ebx
  for(i = 0; i < NINODE; i++) {
80101bc9:	81 c3 90 00 00 00    	add    $0x90,%ebx
    initsleeplock(&icache.inode[i].lock, "inode");
80101bcf:	e8 1c 2e 00 00       	call   801049f0 <initsleeplock>
  for(i = 0; i < NINODE; i++) {
80101bd4:	83 c4 10             	add    $0x10,%esp
80101bd7:	81 fb c0 25 11 80    	cmp    $0x801125c0,%ebx
80101bdd:	75 e1                	jne    80101bc0 <iinit+0x20>
  bp = bread(dev, 1);
80101bdf:	83 ec 08             	sub    $0x8,%esp
80101be2:	6a 01                	push   $0x1
80101be4:	ff 75 08             	push   0x8(%ebp)
80101be7:	e8 e4 e4 ff ff       	call   801000d0 <bread>
  memmove(sb, bp->data, sizeof(*sb));
80101bec:	83 c4 0c             	add    $0xc,%esp
  bp = bread(dev, 1);
80101bef:	89 c3                	mov    %eax,%ebx
  memmove(sb, bp->data, sizeof(*sb));
80101bf1:	8d 40 5c             	lea    0x5c(%eax),%eax
80101bf4:	6a 1c                	push   $0x1c
80101bf6:	50                   	push   %eax
80101bf7:	68 b4 25 11 80       	push   $0x801125b4
80101bfc:	e8 ef 32 00 00       	call   80104ef0 <memmove>
  brelse(bp);
80101c01:	89 1c 24             	mov    %ebx,(%esp)
80101c04:	e8 f7 e5 ff ff       	call   80100200 <brelse>
  cprintf("sb: size %d nblocks %d ninodes %d nlog %d logstart %d\
80101c09:	ff 35 cc 25 11 80    	push   0x801125cc
80101c0f:	ff 35 c8 25 11 80    	push   0x801125c8
80101c15:	ff 35 c4 25 11 80    	push   0x801125c4
80101c1b:	ff 35 c0 25 11 80    	push   0x801125c0
80101c21:	ff 35 bc 25 11 80    	push   0x801125bc
80101c27:	ff 35 b8 25 11 80    	push   0x801125b8
80101c2d:	ff 35 b4 25 11 80    	push   0x801125b4
80101c33:	68 d8 7e 10 80       	push   $0x80107ed8
80101c38:	e8 d3 ec ff ff       	call   80100910 <cprintf>
}
80101c3d:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80101c40:	83 c4 30             	add    $0x30,%esp
80101c43:	c9                   	leave
80101c44:	c3                   	ret
80101c45:	8d 76 00             	lea    0x0(%esi),%esi
80101c48:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80101c4f:	00 

80101c50 <ialloc>:
{
80101c50:	55                   	push   %ebp
80101c51:	89 e5                	mov    %esp,%ebp
80101c53:	57                   	push   %edi
80101c54:	56                   	push   %esi
80101c55:	53                   	push   %ebx
80101c56:	83 ec 1c             	sub    $0x1c,%esp
80101c59:	8b 45 0c             	mov    0xc(%ebp),%eax
80101c5c:	8b 75 08             	mov    0x8(%ebp),%esi
80101c5f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  for(inum = 1; inum < sb.ninodes; inum++){
80101c62:	83 3d bc 25 11 80 01 	cmpl   $0x1,0x801125bc
80101c69:	0f 86 91 00 00 00    	jbe    80101d00 <ialloc+0xb0>
80101c6f:	bf 01 00 00 00       	mov    $0x1,%edi
80101c74:	eb 21                	jmp    80101c97 <ialloc+0x47>
80101c76:	66 90                	xchg   %ax,%ax
80101c78:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80101c7f:	00 
    brelse(bp);
80101c80:	83 ec 0c             	sub    $0xc,%esp
  for(inum = 1; inum < sb.ninodes; inum++){
80101c83:	83 c7 01             	add    $0x1,%edi
    brelse(bp);
80101c86:	53                   	push   %ebx
80101c87:	e8 74 e5 ff ff       	call   80100200 <brelse>
  for(inum = 1; inum < sb.ninodes; inum++){
80101c8c:	83 c4 10             	add    $0x10,%esp
80101c8f:	3b 3d bc 25 11 80    	cmp    0x801125bc,%edi
80101c95:	73 69                	jae    80101d00 <ialloc+0xb0>
    bp = bread(dev, IBLOCK(inum, sb));
80101c97:	89 f8                	mov    %edi,%eax
80101c99:	83 ec 08             	sub    $0x8,%esp
80101c9c:	c1 e8 03             	shr    $0x3,%eax
80101c9f:	03 05 c8 25 11 80    	add    0x801125c8,%eax
80101ca5:	50                   	push   %eax
80101ca6:	56                   	push   %esi
80101ca7:	e8 24 e4 ff ff       	call   801000d0 <bread>
    if(dip->type == 0){  // a free inode
80101cac:	83 c4 10             	add    $0x10,%esp
    bp = bread(dev, IBLOCK(inum, sb));
80101caf:	89 c3                	mov    %eax,%ebx
    dip = (struct dinode*)bp->data + inum%IPB;
80101cb1:	89 f8                	mov    %edi,%eax
80101cb3:	83 e0 07             	and    $0x7,%eax
80101cb6:	c1 e0 06             	shl    $0x6,%eax
80101cb9:	8d 4c 03 5c          	lea    0x5c(%ebx,%eax,1),%ecx
    if(dip->type == 0){  // a free inode
80101cbd:	66 83 39 00          	cmpw   $0x0,(%ecx)
80101cc1:	75 bd                	jne    80101c80 <ialloc+0x30>
      memset(dip, 0, sizeof(*dip));
80101cc3:	83 ec 04             	sub    $0x4,%esp
80101cc6:	6a 40                	push   $0x40
80101cc8:	6a 00                	push   $0x0
80101cca:	51                   	push   %ecx
80101ccb:	89 4d e0             	mov    %ecx,-0x20(%ebp)
80101cce:	e8 8d 31 00 00       	call   80104e60 <memset>
      dip->type = type;
80101cd3:	0f b7 45 e4          	movzwl -0x1c(%ebp),%eax
80101cd7:	8b 4d e0             	mov    -0x20(%ebp),%ecx
80101cda:	66 89 01             	mov    %ax,(%ecx)
      log_write(bp);   // mark it allocated on the disk
80101cdd:	89 1c 24             	mov    %ebx,(%esp)
80101ce0:	e8 5b 19 00 00       	call   80103640 <log_write>
      brelse(bp);
80101ce5:	89 1c 24             	mov    %ebx,(%esp)
80101ce8:	e8 13 e5 ff ff       	call   80100200 <brelse>
      return iget(dev, inum);
80101ced:	83 c4 10             	add    $0x10,%esp
}
80101cf0:	8d 65 f4             	lea    -0xc(%ebp),%esp
      return iget(dev, inum);
80101cf3:	89 fa                	mov    %edi,%edx
}
80101cf5:	5b                   	pop    %ebx
      return iget(dev, inum);
80101cf6:	89 f0                	mov    %esi,%eax
}
80101cf8:	5e                   	pop    %esi
80101cf9:	5f                   	pop    %edi
80101cfa:	5d                   	pop    %ebp
      return iget(dev, inum);
80101cfb:	e9 c0 fb ff ff       	jmp    801018c0 <iget>
  panic("ialloc: no inodes");
80101d00:	83 ec 0c             	sub    $0xc,%esp
80101d03:	68 87 7a 10 80       	push   $0x80107a87
80101d08:	e8 73 e7 ff ff       	call   80100480 <panic>
80101d0d:	8d 76 00             	lea    0x0(%esi),%esi

80101d10 <iupdate>:
{
80101d10:	55                   	push   %ebp
80101d11:	89 e5                	mov    %esp,%ebp
80101d13:	56                   	push   %esi
80101d14:	53                   	push   %ebx
80101d15:	8b 5d 08             	mov    0x8(%ebp),%ebx
  bp = bread(ip->dev, IBLOCK(ip->inum, sb));
80101d18:	8b 43 04             	mov    0x4(%ebx),%eax
  memmove(dip->addrs, ip->addrs, sizeof(ip->addrs));
80101d1b:	83 c3 5c             	add    $0x5c,%ebx
  bp = bread(ip->dev, IBLOCK(ip->inum, sb));
80101d1e:	83 ec 08             	sub    $0x8,%esp
80101d21:	c1 e8 03             	shr    $0x3,%eax
80101d24:	03 05 c8 25 11 80    	add    0x801125c8,%eax
80101d2a:	50                   	push   %eax
80101d2b:	ff 73 a4             	push   -0x5c(%ebx)
80101d2e:	e8 9d e3 ff ff       	call   801000d0 <bread>
  dip->type = ip->type;
80101d33:	0f b7 53 f4          	movzwl -0xc(%ebx),%edx
  memmove(dip->addrs, ip->addrs, sizeof(ip->addrs));
80101d37:	83 c4 0c             	add    $0xc,%esp
  bp = bread(ip->dev, IBLOCK(ip->inum, sb));
80101d3a:	89 c6                	mov    %eax,%esi
  dip = (struct dinode*)bp->data + ip->inum%IPB;
80101d3c:	8b 43 a8             	mov    -0x58(%ebx),%eax
80101d3f:	83 e0 07             	and    $0x7,%eax
80101d42:	c1 e0 06             	shl    $0x6,%eax
  dip->type = ip->type;
80101d45:	66 89 54 06 5c       	mov    %dx,0x5c(%esi,%eax,1)
  dip->major = ip->major;
80101d4a:	0f b7 53 f6          	movzwl -0xa(%ebx),%edx
80101d4e:	66 89 54 06 5e       	mov    %dx,0x5e(%esi,%eax,1)
  dip->minor = ip->minor;
80101d53:	0f b7 53 f8          	movzwl -0x8(%ebx),%edx
80101d57:	66 89 54 06 60       	mov    %dx,0x60(%esi,%eax,1)
  dip->nlink = ip->nlink;
80101d5c:	0f b7 53 fa          	movzwl -0x6(%ebx),%edx
80101d60:	66 89 54 06 62       	mov    %dx,0x62(%esi,%eax,1)
  dip->size = ip->size;
80101d65:	8b 53 fc             	mov    -0x4(%ebx),%edx
80101d68:	89 54 06 64          	mov    %edx,0x64(%esi,%eax,1)
  memmove(dip->addrs, ip->addrs, sizeof(ip->addrs));
80101d6c:	8d 44 06 68          	lea    0x68(%esi,%eax,1),%eax
80101d70:	6a 34                	push   $0x34
80101d72:	53                   	push   %ebx
80101d73:	50                   	push   %eax
80101d74:	e8 77 31 00 00       	call   80104ef0 <memmove>
  log_write(bp);
80101d79:	89 34 24             	mov    %esi,(%esp)
80101d7c:	e8 bf 18 00 00       	call   80103640 <log_write>
  brelse(bp);
80101d81:	83 c4 10             	add    $0x10,%esp
80101d84:	89 75 08             	mov    %esi,0x8(%ebp)
}
80101d87:	8d 65 f8             	lea    -0x8(%ebp),%esp
80101d8a:	5b                   	pop    %ebx
80101d8b:	5e                   	pop    %esi
80101d8c:	5d                   	pop    %ebp
  brelse(bp);
80101d8d:	e9 6e e4 ff ff       	jmp    80100200 <brelse>
80101d92:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
80101d98:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80101d9f:	00 

80101da0 <idup>:
{
80101da0:	55                   	push   %ebp
80101da1:	89 e5                	mov    %esp,%ebp
80101da3:	53                   	push   %ebx
80101da4:	83 ec 10             	sub    $0x10,%esp
80101da7:	8b 5d 08             	mov    0x8(%ebp),%ebx
  acquire(&icache.lock);
80101daa:	68 60 09 11 80       	push   $0x80110960
80101daf:	e8 8c 2f 00 00       	call   80104d40 <acquire>
  ip->ref++;
80101db4:	83 43 08 01          	addl   $0x1,0x8(%ebx)
  release(&icache.lock);
80101db8:	c7 04 24 60 09 11 80 	movl   $0x80110960,(%esp)
80101dbf:	e8 1c 2f 00 00       	call   80104ce0 <release>
}
80101dc4:	89 d8                	mov    %ebx,%eax
80101dc6:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80101dc9:	c9                   	leave
80101dca:	c3                   	ret
80101dcb:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

80101dd0 <ilock>:
{
80101dd0:	55                   	push   %ebp
80101dd1:	89 e5                	mov    %esp,%ebp
80101dd3:	53                   	push   %ebx
80101dd4:	83 ec 14             	sub    $0x14,%esp
80101dd7:	8b 5d 08             	mov    0x8(%ebp),%ebx
  if(ip == 0 || ip->ref < 1)
80101dda:	85 db                	test   %ebx,%ebx
80101ddc:	0f 84 bb 00 00 00    	je     80101e9d <ilock+0xcd>
80101de2:	8b 53 08             	mov    0x8(%ebx),%edx
80101de5:	85 d2                	test   %edx,%edx
80101de7:	0f 8e b0 00 00 00    	jle    80101e9d <ilock+0xcd>
  acquiresleep(&ip->lock);
80101ded:	83 ec 0c             	sub    $0xc,%esp
80101df0:	8d 43 0c             	lea    0xc(%ebx),%eax
80101df3:	50                   	push   %eax
80101df4:	e8 37 2c 00 00       	call   80104a30 <acquiresleep>
  if(ip->valid == 0){
80101df9:	8b 43 4c             	mov    0x4c(%ebx),%eax
80101dfc:	83 c4 10             	add    $0x10,%esp
80101dff:	85 c0                	test   %eax,%eax
80101e01:	74 0d                	je     80101e10 <ilock+0x40>
}
80101e03:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80101e06:	c9                   	leave
80101e07:	c3                   	ret
80101e08:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80101e0f:	00 
    bp = bread(ip->dev, IBLOCK(ip->inum, sb));
80101e10:	8b 43 04             	mov    0x4(%ebx),%eax
80101e13:	83 ec 08             	sub    $0x8,%esp
80101e16:	c1 e8 03             	shr    $0x3,%eax
80101e19:	03 05 c8 25 11 80    	add    0x801125c8,%eax
80101e1f:	50                   	push   %eax
80101e20:	ff 33                	push   (%ebx)
80101e22:	e8 a9 e2 ff ff       	call   801000d0 <bread>
    memmove(ip->addrs, dip->addrs, sizeof(ip->addrs));
80101e27:	83 c4 0c             	add    $0xc,%esp
    bp = bread(ip->dev, IBLOCK(ip->inum, sb));
80101e2a:	89 c2                	mov    %eax,%edx
    dip = (struct dinode*)bp->data + ip->inum%IPB;
80101e2c:	8b 43 04             	mov    0x4(%ebx),%eax
80101e2f:	89 55 f4             	mov    %edx,-0xc(%ebp)
80101e32:	83 e0 07             	and    $0x7,%eax
80101e35:	c1 e0 06             	shl    $0x6,%eax
80101e38:	8d 44 02 5c          	lea    0x5c(%edx,%eax,1),%eax
    ip->type = dip->type;
80101e3c:	0f b7 08             	movzwl (%eax),%ecx
    memmove(ip->addrs, dip->addrs, sizeof(ip->addrs));
80101e3f:	83 c0 0c             	add    $0xc,%eax
    ip->type = dip->type;
80101e42:	66 89 4b 50          	mov    %cx,0x50(%ebx)
    ip->major = dip->major;
80101e46:	0f b7 48 f6          	movzwl -0xa(%eax),%ecx
80101e4a:	66 89 4b 52          	mov    %cx,0x52(%ebx)
    ip->minor = dip->minor;
80101e4e:	0f b7 48 f8          	movzwl -0x8(%eax),%ecx
80101e52:	66 89 4b 54          	mov    %cx,0x54(%ebx)
    ip->nlink = dip->nlink;
80101e56:	0f b7 48 fa          	movzwl -0x6(%eax),%ecx
80101e5a:	66 89 4b 56          	mov    %cx,0x56(%ebx)
    ip->size = dip->size;
80101e5e:	8b 48 fc             	mov    -0x4(%eax),%ecx
80101e61:	89 4b 58             	mov    %ecx,0x58(%ebx)
    memmove(ip->addrs, dip->addrs, sizeof(ip->addrs));
80101e64:	6a 34                	push   $0x34
80101e66:	50                   	push   %eax
80101e67:	8d 43 5c             	lea    0x5c(%ebx),%eax
80101e6a:	50                   	push   %eax
80101e6b:	e8 80 30 00 00       	call   80104ef0 <memmove>
    brelse(bp);
80101e70:	8b 55 f4             	mov    -0xc(%ebp),%edx
80101e73:	89 14 24             	mov    %edx,(%esp)
80101e76:	e8 85 e3 ff ff       	call   80100200 <brelse>
    ip->valid = 1;
80101e7b:	c7 43 4c 01 00 00 00 	movl   $0x1,0x4c(%ebx)
    if(ip->type == 0)
80101e82:	83 c4 10             	add    $0x10,%esp
80101e85:	66 83 7b 50 00       	cmpw   $0x0,0x50(%ebx)
80101e8a:	0f 85 73 ff ff ff    	jne    80101e03 <ilock+0x33>
      panic("ilock: no type");
80101e90:	83 ec 0c             	sub    $0xc,%esp
80101e93:	68 9f 7a 10 80       	push   $0x80107a9f
80101e98:	e8 e3 e5 ff ff       	call   80100480 <panic>
    panic("ilock");
80101e9d:	83 ec 0c             	sub    $0xc,%esp
80101ea0:	68 99 7a 10 80       	push   $0x80107a99
80101ea5:	e8 d6 e5 ff ff       	call   80100480 <panic>
80101eaa:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

80101eb0 <iunlock>:
{
80101eb0:	55                   	push   %ebp
80101eb1:	89 e5                	mov    %esp,%ebp
80101eb3:	56                   	push   %esi
80101eb4:	53                   	push   %ebx
80101eb5:	8b 5d 08             	mov    0x8(%ebp),%ebx
  if(ip == 0 || !holdingsleep(&ip->lock) || ip->ref < 1)
80101eb8:	85 db                	test   %ebx,%ebx
80101eba:	74 28                	je     80101ee4 <iunlock+0x34>
80101ebc:	83 ec 0c             	sub    $0xc,%esp
80101ebf:	8d 73 0c             	lea    0xc(%ebx),%esi
80101ec2:	56                   	push   %esi
80101ec3:	e8 08 2c 00 00       	call   80104ad0 <holdingsleep>
80101ec8:	83 c4 10             	add    $0x10,%esp
80101ecb:	85 c0                	test   %eax,%eax
80101ecd:	74 15                	je     80101ee4 <iunlock+0x34>
80101ecf:	8b 43 08             	mov    0x8(%ebx),%eax
80101ed2:	85 c0                	test   %eax,%eax
80101ed4:	7e 0e                	jle    80101ee4 <iunlock+0x34>
  releasesleep(&ip->lock);
80101ed6:	89 75 08             	mov    %esi,0x8(%ebp)
}
80101ed9:	8d 65 f8             	lea    -0x8(%ebp),%esp
80101edc:	5b                   	pop    %ebx
80101edd:	5e                   	pop    %esi
80101ede:	5d                   	pop    %ebp
  releasesleep(&ip->lock);
80101edf:	e9 ac 2b 00 00       	jmp    80104a90 <releasesleep>
    panic("iunlock");
80101ee4:	83 ec 0c             	sub    $0xc,%esp
80101ee7:	68 ae 7a 10 80       	push   $0x80107aae
80101eec:	e8 8f e5 ff ff       	call   80100480 <panic>
80101ef1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
80101ef8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80101eff:	00 

80101f00 <iput>:
{
80101f00:	55                   	push   %ebp
80101f01:	89 e5                	mov    %esp,%ebp
80101f03:	57                   	push   %edi
80101f04:	56                   	push   %esi
80101f05:	53                   	push   %ebx
80101f06:	83 ec 28             	sub    $0x28,%esp
80101f09:	8b 5d 08             	mov    0x8(%ebp),%ebx
  acquiresleep(&ip->lock);
80101f0c:	8d 73 0c             	lea    0xc(%ebx),%esi
80101f0f:	56                   	push   %esi
80101f10:	e8 1b 2b 00 00       	call   80104a30 <acquiresleep>
  if(ip->valid && ip->nlink == 0){
80101f15:	8b 53 4c             	mov    0x4c(%ebx),%edx
80101f18:	83 c4 10             	add    $0x10,%esp
80101f1b:	85 d2                	test   %edx,%edx
80101f1d:	74 07                	je     80101f26 <iput+0x26>
80101f1f:	66 83 7b 56 00       	cmpw   $0x0,0x56(%ebx)
80101f24:	74 32                	je     80101f58 <iput+0x58>
  releasesleep(&ip->lock);
80101f26:	83 ec 0c             	sub    $0xc,%esp
80101f29:	56                   	push   %esi
80101f2a:	e8 61 2b 00 00       	call   80104a90 <releasesleep>
  acquire(&icache.lock);
80101f2f:	c7 04 24 60 09 11 80 	movl   $0x80110960,(%esp)
80101f36:	e8 05 2e 00 00       	call   80104d40 <acquire>
  ip->ref--;
80101f3b:	83 6b 08 01          	subl   $0x1,0x8(%ebx)
  release(&icache.lock);
80101f3f:	83 c4 10             	add    $0x10,%esp
80101f42:	c7 45 08 60 09 11 80 	movl   $0x80110960,0x8(%ebp)
}
80101f49:	8d 65 f4             	lea    -0xc(%ebp),%esp
80101f4c:	5b                   	pop    %ebx
80101f4d:	5e                   	pop    %esi
80101f4e:	5f                   	pop    %edi
80101f4f:	5d                   	pop    %ebp
  release(&icache.lock);
80101f50:	e9 8b 2d 00 00       	jmp    80104ce0 <release>
80101f55:	8d 76 00             	lea    0x0(%esi),%esi
    acquire(&icache.lock);
80101f58:	83 ec 0c             	sub    $0xc,%esp
80101f5b:	68 60 09 11 80       	push   $0x80110960
80101f60:	e8 db 2d 00 00       	call   80104d40 <acquire>
    int r = ip->ref;
80101f65:	8b 7b 08             	mov    0x8(%ebx),%edi
    release(&icache.lock);
80101f68:	c7 04 24 60 09 11 80 	movl   $0x80110960,(%esp)
80101f6f:	e8 6c 2d 00 00       	call   80104ce0 <release>
    if(r == 1){
80101f74:	83 c4 10             	add    $0x10,%esp
80101f77:	83 ff 01             	cmp    $0x1,%edi
80101f7a:	75 aa                	jne    80101f26 <iput+0x26>
80101f7c:	89 f7                	mov    %esi,%edi
80101f7e:	89 d9                	mov    %ebx,%ecx
80101f80:	8d b3 8c 00 00 00    	lea    0x8c(%ebx),%esi
80101f86:	83 c3 5c             	add    $0x5c,%ebx
80101f89:	eb 0c                	jmp    80101f97 <iput+0x97>
80101f8b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
{
  int i, j;
  struct buf *bp;
  uint *a;

  for(i = 0; i < NDIRECT; i++){
80101f90:	83 c3 04             	add    $0x4,%ebx
80101f93:	39 f3                	cmp    %esi,%ebx
80101f95:	74 21                	je     80101fb8 <iput+0xb8>
    if(ip->addrs[i]){
80101f97:	8b 13                	mov    (%ebx),%edx
80101f99:	85 d2                	test   %edx,%edx
80101f9b:	74 f3                	je     80101f90 <iput+0x90>
      bfree(ip->dev, ip->addrs[i]);
80101f9d:	8b 01                	mov    (%ecx),%eax
80101f9f:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
80101fa2:	e8 59 fa ff ff       	call   80101a00 <bfree>
      ip->addrs[i] = 0;
80101fa7:	c7 03 00 00 00 00    	movl   $0x0,(%ebx)
80101fad:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
80101fb0:	eb de                	jmp    80101f90 <iput+0x90>
80101fb2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    }
  }

  if(ip->addrs[NDIRECT]){
80101fb8:	8b 81 8c 00 00 00    	mov    0x8c(%ecx),%eax
80101fbe:	89 fe                	mov    %edi,%esi
80101fc0:	89 cb                	mov    %ecx,%ebx
80101fc2:	85 c0                	test   %eax,%eax
80101fc4:	75 2d                	jne    80101ff3 <iput+0xf3>
    bfree(ip->dev, ip->addrs[NDIRECT]);
    ip->addrs[NDIRECT] = 0;
  }

  ip->size = 0;
  iupdate(ip);
80101fc6:	83 ec 0c             	sub    $0xc,%esp
  ip->size = 0;
80101fc9:	c7 43 58 00 00 00 00 	movl   $0x0,0x58(%ebx)
  iupdate(ip);
80101fd0:	53                   	push   %ebx
80101fd1:	e8 3a fd ff ff       	call   80101d10 <iupdate>
      ip->type = 0;
80101fd6:	31 c0                	xor    %eax,%eax
80101fd8:	66 89 43 50          	mov    %ax,0x50(%ebx)
      iupdate(ip);
80101fdc:	89 1c 24             	mov    %ebx,(%esp)
80101fdf:	e8 2c fd ff ff       	call   80101d10 <iupdate>
      ip->valid = 0;
80101fe4:	c7 43 4c 00 00 00 00 	movl   $0x0,0x4c(%ebx)
80101feb:	83 c4 10             	add    $0x10,%esp
80101fee:	e9 33 ff ff ff       	jmp    80101f26 <iput+0x26>
    bp = bread(ip->dev, ip->addrs[NDIRECT]);
80101ff3:	83 ec 08             	sub    $0x8,%esp
80101ff6:	50                   	push   %eax
80101ff7:	ff 31                	push   (%ecx)
80101ff9:	e8 d2 e0 ff ff       	call   801000d0 <bread>
    for(j = 0; j < NINDIRECT; j++){
80101ffe:	83 c4 10             	add    $0x10,%esp
80102001:	89 d9                	mov    %ebx,%ecx
80102003:	89 7d e0             	mov    %edi,-0x20(%ebp)
80102006:	89 45 dc             	mov    %eax,-0x24(%ebp)
80102009:	8d 70 5c             	lea    0x5c(%eax),%esi
8010200c:	8d 98 5c 02 00 00    	lea    0x25c(%eax),%ebx
80102012:	eb 13                	jmp    80102027 <iput+0x127>
80102014:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
80102018:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010201f:	00 
80102020:	83 c6 04             	add    $0x4,%esi
80102023:	39 de                	cmp    %ebx,%esi
80102025:	74 15                	je     8010203c <iput+0x13c>
      if(a[j])
80102027:	8b 16                	mov    (%esi),%edx
80102029:	85 d2                	test   %edx,%edx
8010202b:	74 f3                	je     80102020 <iput+0x120>
        bfree(ip->dev, a[j]);
8010202d:	8b 01                	mov    (%ecx),%eax
8010202f:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
80102032:	e8 c9 f9 ff ff       	call   80101a00 <bfree>
80102037:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
8010203a:	eb e4                	jmp    80102020 <iput+0x120>
    brelse(bp);
8010203c:	8b 45 dc             	mov    -0x24(%ebp),%eax
8010203f:	83 ec 0c             	sub    $0xc,%esp
80102042:	8b 75 e0             	mov    -0x20(%ebp),%esi
80102045:	89 cb                	mov    %ecx,%ebx
80102047:	50                   	push   %eax
80102048:	e8 b3 e1 ff ff       	call   80100200 <brelse>
    bfree(ip->dev, ip->addrs[NDIRECT]);
8010204d:	8b 93 8c 00 00 00    	mov    0x8c(%ebx),%edx
80102053:	8b 03                	mov    (%ebx),%eax
80102055:	e8 a6 f9 ff ff       	call   80101a00 <bfree>
    ip->addrs[NDIRECT] = 0;
8010205a:	83 c4 10             	add    $0x10,%esp
8010205d:	c7 83 8c 00 00 00 00 	movl   $0x0,0x8c(%ebx)
80102064:	00 00 00 
80102067:	e9 5a ff ff ff       	jmp    80101fc6 <iput+0xc6>
8010206c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

80102070 <iunlockput>:
{
80102070:	55                   	push   %ebp
80102071:	89 e5                	mov    %esp,%ebp
80102073:	56                   	push   %esi
80102074:	53                   	push   %ebx
80102075:	8b 5d 08             	mov    0x8(%ebp),%ebx
  if(ip == 0 || !holdingsleep(&ip->lock) || ip->ref < 1)
80102078:	85 db                	test   %ebx,%ebx
8010207a:	74 34                	je     801020b0 <iunlockput+0x40>
8010207c:	83 ec 0c             	sub    $0xc,%esp
8010207f:	8d 73 0c             	lea    0xc(%ebx),%esi
80102082:	56                   	push   %esi
80102083:	e8 48 2a 00 00       	call   80104ad0 <holdingsleep>
80102088:	83 c4 10             	add    $0x10,%esp
8010208b:	85 c0                	test   %eax,%eax
8010208d:	74 21                	je     801020b0 <iunlockput+0x40>
8010208f:	8b 43 08             	mov    0x8(%ebx),%eax
80102092:	85 c0                	test   %eax,%eax
80102094:	7e 1a                	jle    801020b0 <iunlockput+0x40>
  releasesleep(&ip->lock);
80102096:	83 ec 0c             	sub    $0xc,%esp
80102099:	56                   	push   %esi
8010209a:	e8 f1 29 00 00       	call   80104a90 <releasesleep>
  iput(ip);
8010209f:	83 c4 10             	add    $0x10,%esp
801020a2:	89 5d 08             	mov    %ebx,0x8(%ebp)
}
801020a5:	8d 65 f8             	lea    -0x8(%ebp),%esp
801020a8:	5b                   	pop    %ebx
801020a9:	5e                   	pop    %esi
801020aa:	5d                   	pop    %ebp
  iput(ip);
801020ab:	e9 50 fe ff ff       	jmp    80101f00 <iput>
    panic("iunlock");
801020b0:	83 ec 0c             	sub    $0xc,%esp
801020b3:	68 ae 7a 10 80       	push   $0x80107aae
801020b8:	e8 c3 e3 ff ff       	call   80100480 <panic>
801020bd:	8d 76 00             	lea    0x0(%esi),%esi

801020c0 <stati>:

// Copy stat information from inode.
// Caller must hold ip->lock.
void
stati(struct inode *ip, struct stat *st)
{
801020c0:	55                   	push   %ebp
801020c1:	89 e5                	mov    %esp,%ebp
801020c3:	8b 55 08             	mov    0x8(%ebp),%edx
801020c6:	8b 45 0c             	mov    0xc(%ebp),%eax
  st->dev = ip->dev;
801020c9:	8b 0a                	mov    (%edx),%ecx
801020cb:	89 48 04             	mov    %ecx,0x4(%eax)
  st->ino = ip->inum;
801020ce:	8b 4a 04             	mov    0x4(%edx),%ecx
801020d1:	89 48 08             	mov    %ecx,0x8(%eax)
  st->type = ip->type;
801020d4:	0f b7 4a 50          	movzwl 0x50(%edx),%ecx
801020d8:	66 89 08             	mov    %cx,(%eax)
  st->nlink = ip->nlink;
801020db:	0f b7 4a 56          	movzwl 0x56(%edx),%ecx
801020df:	66 89 48 0c          	mov    %cx,0xc(%eax)
  st->size = ip->size;
801020e3:	8b 52 58             	mov    0x58(%edx),%edx
801020e6:	89 50 10             	mov    %edx,0x10(%eax)
}
801020e9:	5d                   	pop    %ebp
801020ea:	c3                   	ret
801020eb:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

801020f0 <readi>:
//PAGEBREAK!
// Read data from inode.
// Caller must hold ip->lock.
int
readi(struct inode *ip, char *dst, uint off, uint n)
{
801020f0:	55                   	push   %ebp
801020f1:	89 e5                	mov    %esp,%ebp
801020f3:	57                   	push   %edi
801020f4:	56                   	push   %esi
801020f5:	53                   	push   %ebx
801020f6:	83 ec 1c             	sub    $0x1c,%esp
801020f9:	8b 45 0c             	mov    0xc(%ebp),%eax
801020fc:	8b 75 08             	mov    0x8(%ebp),%esi
801020ff:	8b 7d 10             	mov    0x10(%ebp),%edi
80102102:	89 45 e0             	mov    %eax,-0x20(%ebp)
80102105:	8b 45 14             	mov    0x14(%ebp),%eax
80102108:	89 75 d8             	mov    %esi,-0x28(%ebp)
  uint tot, m;
  struct buf *bp;

  if(ip->type == T_DEV){
8010210b:	66 83 7e 50 03       	cmpw   $0x3,0x50(%esi)
80102110:	0f 84 aa 00 00 00    	je     801021c0 <readi+0xd0>
    if(ip->major < 0 || ip->major >= NDEV || !devsw[ip->major].read)
      return -1;
    return devsw[ip->major].read(ip, dst, n);
  }

  if(off > ip->size || off + n < off)
80102116:	8b 75 d8             	mov    -0x28(%ebp),%esi
80102119:	8b 56 58             	mov    0x58(%esi),%edx
8010211c:	39 fa                	cmp    %edi,%edx
8010211e:	0f 82 bd 00 00 00    	jb     801021e1 <readi+0xf1>
80102124:	89 f9                	mov    %edi,%ecx
80102126:	31 db                	xor    %ebx,%ebx
80102128:	01 c1                	add    %eax,%ecx
8010212a:	0f 92 c3             	setb   %bl
8010212d:	89 5d e4             	mov    %ebx,-0x1c(%ebp)
80102130:	0f 82 ab 00 00 00    	jb     801021e1 <readi+0xf1>
    return -1;
  if(off + n > ip->size)
    n = ip->size - off;
80102136:	89 d3                	mov    %edx,%ebx
80102138:	29 fb                	sub    %edi,%ebx
8010213a:	39 ca                	cmp    %ecx,%edx
8010213c:	0f 42 c3             	cmovb  %ebx,%eax

  for(tot=0; tot<n; tot+=m, off+=m, dst+=m){
8010213f:	85 c0                	test   %eax,%eax
80102141:	74 73                	je     801021b6 <readi+0xc6>
    bp = bread(ip->dev, bmap(ip, off/BSIZE));
    m = min(n - tot, BSIZE - off%BSIZE);
80102143:	8b 75 e4             	mov    -0x1c(%ebp),%esi
80102146:	89 45 e4             	mov    %eax,-0x1c(%ebp)
80102149:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    bp = bread(ip->dev, bmap(ip, off/BSIZE));
80102150:	8b 5d d8             	mov    -0x28(%ebp),%ebx
80102153:	89 fa                	mov    %edi,%edx
80102155:	c1 ea 09             	shr    $0x9,%edx
80102158:	89 d8                	mov    %ebx,%eax
8010215a:	e8 21 f9 ff ff       	call   80101a80 <bmap>
8010215f:	83 ec 08             	sub    $0x8,%esp
80102162:	50                   	push   %eax
80102163:	ff 33                	push   (%ebx)
80102165:	e8 66 df ff ff       	call   801000d0 <bread>
    m = min(n - tot, BSIZE - off%BSIZE);
8010216a:	8b 5d e4             	mov    -0x1c(%ebp),%ebx
8010216d:	b9 00 02 00 00       	mov    $0x200,%ecx
    bp = bread(ip->dev, bmap(ip, off/BSIZE));
80102172:	89 c2                	mov    %eax,%edx
    m = min(n - tot, BSIZE - off%BSIZE);
80102174:	89 f8                	mov    %edi,%eax
80102176:	25 ff 01 00 00       	and    $0x1ff,%eax
8010217b:	29 f3                	sub    %esi,%ebx
8010217d:	29 c1                	sub    %eax,%ecx
    memmove(dst, bp->data + off%BSIZE, m);
8010217f:	8d 44 02 5c          	lea    0x5c(%edx,%eax,1),%eax
    m = min(n - tot, BSIZE - off%BSIZE);
80102183:	39 d9                	cmp    %ebx,%ecx
80102185:	0f 46 d9             	cmovbe %ecx,%ebx
    memmove(dst, bp->data + off%BSIZE, m);
80102188:	83 c4 0c             	add    $0xc,%esp
8010218b:	53                   	push   %ebx
  for(tot=0; tot<n; tot+=m, off+=m, dst+=m){
8010218c:	01 de                	add    %ebx,%esi
8010218e:	01 df                	add    %ebx,%edi
    memmove(dst, bp->data + off%BSIZE, m);
80102190:	89 55 dc             	mov    %edx,-0x24(%ebp)
80102193:	50                   	push   %eax
80102194:	ff 75 e0             	push   -0x20(%ebp)
80102197:	e8 54 2d 00 00       	call   80104ef0 <memmove>
    brelse(bp);
8010219c:	8b 55 dc             	mov    -0x24(%ebp),%edx
8010219f:	89 14 24             	mov    %edx,(%esp)
801021a2:	e8 59 e0 ff ff       	call   80100200 <brelse>
  for(tot=0; tot<n; tot+=m, off+=m, dst+=m){
801021a7:	01 5d e0             	add    %ebx,-0x20(%ebp)
801021aa:	8b 5d e4             	mov    -0x1c(%ebp),%ebx
801021ad:	83 c4 10             	add    $0x10,%esp
801021b0:	39 de                	cmp    %ebx,%esi
801021b2:	72 9c                	jb     80102150 <readi+0x60>
801021b4:	89 d8                	mov    %ebx,%eax
  }
  return n;
}
801021b6:	8d 65 f4             	lea    -0xc(%ebp),%esp
801021b9:	5b                   	pop    %ebx
801021ba:	5e                   	pop    %esi
801021bb:	5f                   	pop    %edi
801021bc:	5d                   	pop    %ebp
801021bd:	c3                   	ret
801021be:	66 90                	xchg   %ax,%ax
    if(ip->major < 0 || ip->major >= NDEV || !devsw[ip->major].read)
801021c0:	0f bf 56 52          	movswl 0x52(%esi),%edx
801021c4:	66 83 fa 09          	cmp    $0x9,%dx
801021c8:	77 17                	ja     801021e1 <readi+0xf1>
801021ca:	8b 14 d5 00 09 11 80 	mov    -0x7feef700(,%edx,8),%edx
801021d1:	85 d2                	test   %edx,%edx
801021d3:	74 0c                	je     801021e1 <readi+0xf1>
    return devsw[ip->major].read(ip, dst, n);
801021d5:	89 45 10             	mov    %eax,0x10(%ebp)
}
801021d8:	8d 65 f4             	lea    -0xc(%ebp),%esp
801021db:	5b                   	pop    %ebx
801021dc:	5e                   	pop    %esi
801021dd:	5f                   	pop    %edi
801021de:	5d                   	pop    %ebp
    return devsw[ip->major].read(ip, dst, n);
801021df:	ff e2                	jmp    *%edx
      return -1;
801021e1:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
801021e6:	eb ce                	jmp    801021b6 <readi+0xc6>
801021e8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801021ef:	00 

801021f0 <writei>:
// PAGEBREAK!
// Write data to inode.
// Caller must hold ip->lock.
int
writei(struct inode *ip, char *src, uint off, uint n)
{
801021f0:	55                   	push   %ebp
801021f1:	89 e5                	mov    %esp,%ebp
801021f3:	57                   	push   %edi
801021f4:	56                   	push   %esi
801021f5:	53                   	push   %ebx
801021f6:	83 ec 1c             	sub    $0x1c,%esp
801021f9:	8b 7d 0c             	mov    0xc(%ebp),%edi
801021fc:	8b 75 14             	mov    0x14(%ebp),%esi
801021ff:	8b 45 08             	mov    0x8(%ebp),%eax
80102202:	89 7d dc             	mov    %edi,-0x24(%ebp)
80102205:	8b 7d 10             	mov    0x10(%ebp),%edi
80102208:	89 75 e0             	mov    %esi,-0x20(%ebp)
  uint tot, m;
  struct buf *bp;

  if(ip->type == T_DEV){
8010220b:	66 83 78 50 03       	cmpw   $0x3,0x50(%eax)
80102210:	0f 84 ba 00 00 00    	je     801022d0 <writei+0xe0>
    if(ip->major < 0 || ip->major >= NDEV || !devsw[ip->major].write)
      return -1;
    return devsw[ip->major].write(ip, src, n);
  }

  if(off > ip->size || off + n < off)
80102216:	39 78 58             	cmp    %edi,0x58(%eax)
80102219:	0f 82 ea 00 00 00    	jb     80102309 <writei+0x119>
    return -1;
  if(off + n > MAXFILE*BSIZE)
8010221f:	8b 75 e0             	mov    -0x20(%ebp),%esi
80102222:	89 f2                	mov    %esi,%edx
80102224:	01 fa                	add    %edi,%edx
80102226:	0f 82 dd 00 00 00    	jb     80102309 <writei+0x119>
8010222c:	81 fa 00 18 01 00    	cmp    $0x11800,%edx
80102232:	0f 87 d1 00 00 00    	ja     80102309 <writei+0x119>
    return -1;

  for(tot=0; tot<n; tot+=m, off+=m, src+=m){
80102238:	85 f6                	test   %esi,%esi
8010223a:	0f 84 81 00 00 00    	je     801022c1 <writei+0xd1>
80102240:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
    bp = bread(ip->dev, bmap(ip, off/BSIZE));
    m = min(n - tot, BSIZE - off%BSIZE);
80102247:	89 45 d8             	mov    %eax,-0x28(%ebp)
8010224a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    bp = bread(ip->dev, bmap(ip, off/BSIZE));
80102250:	8b 75 d8             	mov    -0x28(%ebp),%esi
80102253:	89 fa                	mov    %edi,%edx
80102255:	c1 ea 09             	shr    $0x9,%edx
80102258:	89 f0                	mov    %esi,%eax
8010225a:	e8 21 f8 ff ff       	call   80101a80 <bmap>
8010225f:	83 ec 08             	sub    $0x8,%esp
80102262:	50                   	push   %eax
80102263:	ff 36                	push   (%esi)
80102265:	e8 66 de ff ff       	call   801000d0 <bread>
    m = min(n - tot, BSIZE - off%BSIZE);
8010226a:	b9 00 02 00 00       	mov    $0x200,%ecx
8010226f:	8b 5d e0             	mov    -0x20(%ebp),%ebx
80102272:	2b 5d e4             	sub    -0x1c(%ebp),%ebx
    bp = bread(ip->dev, bmap(ip, off/BSIZE));
80102275:	89 c6                	mov    %eax,%esi
    m = min(n - tot, BSIZE - off%BSIZE);
80102277:	89 f8                	mov    %edi,%eax
80102279:	25 ff 01 00 00       	and    $0x1ff,%eax
8010227e:	29 c1                	sub    %eax,%ecx
    memmove(bp->data + off%BSIZE, src, m);
80102280:	8d 44 06 5c          	lea    0x5c(%esi,%eax,1),%eax
    m = min(n - tot, BSIZE - off%BSIZE);
80102284:	39 d9                	cmp    %ebx,%ecx
80102286:	0f 46 d9             	cmovbe %ecx,%ebx
    memmove(bp->data + off%BSIZE, src, m);
80102289:	83 c4 0c             	add    $0xc,%esp
8010228c:	53                   	push   %ebx
  for(tot=0; tot<n; tot+=m, off+=m, src+=m){
8010228d:	01 df                	add    %ebx,%edi
    memmove(bp->data + off%BSIZE, src, m);
8010228f:	ff 75 dc             	push   -0x24(%ebp)
80102292:	50                   	push   %eax
80102293:	e8 58 2c 00 00       	call   80104ef0 <memmove>
    log_write(bp);
80102298:	89 34 24             	mov    %esi,(%esp)
8010229b:	e8 a0 13 00 00       	call   80103640 <log_write>
    brelse(bp);
801022a0:	89 34 24             	mov    %esi,(%esp)
801022a3:	e8 58 df ff ff       	call   80100200 <brelse>
  for(tot=0; tot<n; tot+=m, off+=m, src+=m){
801022a8:	01 5d e4             	add    %ebx,-0x1c(%ebp)
801022ab:	83 c4 10             	add    $0x10,%esp
801022ae:	8b 45 e4             	mov    -0x1c(%ebp),%eax
801022b1:	01 5d dc             	add    %ebx,-0x24(%ebp)
801022b4:	3b 45 e0             	cmp    -0x20(%ebp),%eax
801022b7:	72 97                	jb     80102250 <writei+0x60>
  }

  if(n > 0 && off > ip->size){
801022b9:	8b 45 d8             	mov    -0x28(%ebp),%eax
801022bc:	39 78 58             	cmp    %edi,0x58(%eax)
801022bf:	72 37                	jb     801022f8 <writei+0x108>
    ip->size = off;
    iupdate(ip);
  }
  return n;
801022c1:	8b 45 e0             	mov    -0x20(%ebp),%eax
}
801022c4:	8d 65 f4             	lea    -0xc(%ebp),%esp
801022c7:	5b                   	pop    %ebx
801022c8:	5e                   	pop    %esi
801022c9:	5f                   	pop    %edi
801022ca:	5d                   	pop    %ebp
801022cb:	c3                   	ret
801022cc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    if(ip->major < 0 || ip->major >= NDEV || !devsw[ip->major].write)
801022d0:	0f bf 40 52          	movswl 0x52(%eax),%eax
801022d4:	66 83 f8 09          	cmp    $0x9,%ax
801022d8:	77 2f                	ja     80102309 <writei+0x119>
801022da:	8b 04 c5 04 09 11 80 	mov    -0x7feef6fc(,%eax,8),%eax
801022e1:	85 c0                	test   %eax,%eax
801022e3:	74 24                	je     80102309 <writei+0x119>
    return devsw[ip->major].write(ip, src, n);
801022e5:	89 75 10             	mov    %esi,0x10(%ebp)
}
801022e8:	8d 65 f4             	lea    -0xc(%ebp),%esp
801022eb:	5b                   	pop    %ebx
801022ec:	5e                   	pop    %esi
801022ed:	5f                   	pop    %edi
801022ee:	5d                   	pop    %ebp
    return devsw[ip->major].write(ip, src, n);
801022ef:	ff e0                	jmp    *%eax
801022f1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    iupdate(ip);
801022f8:	83 ec 0c             	sub    $0xc,%esp
    ip->size = off;
801022fb:	89 78 58             	mov    %edi,0x58(%eax)
    iupdate(ip);
801022fe:	50                   	push   %eax
801022ff:	e8 0c fa ff ff       	call   80101d10 <iupdate>
80102304:	83 c4 10             	add    $0x10,%esp
80102307:	eb b8                	jmp    801022c1 <writei+0xd1>
      return -1;
80102309:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
8010230e:	eb b4                	jmp    801022c4 <writei+0xd4>

80102310 <namecmp>:
//PAGEBREAK!
// Directories

int
namecmp(const char *s, const char *t)
{
80102310:	55                   	push   %ebp
80102311:	89 e5                	mov    %esp,%ebp
80102313:	83 ec 0c             	sub    $0xc,%esp
  return strncmp(s, t, DIRSIZ);
80102316:	6a 0e                	push   $0xe
80102318:	ff 75 0c             	push   0xc(%ebp)
8010231b:	ff 75 08             	push   0x8(%ebp)
8010231e:	e8 3d 2c 00 00       	call   80104f60 <strncmp>
}
80102323:	c9                   	leave
80102324:	c3                   	ret
80102325:	8d 76 00             	lea    0x0(%esi),%esi
80102328:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010232f:	00 

80102330 <dirlookup>:

// Look for a directory entry in a directory.
// If found, set *poff to byte offset of entry.
struct inode*
dirlookup(struct inode *dp, char *name, uint *poff)
{
80102330:	55                   	push   %ebp
80102331:	89 e5                	mov    %esp,%ebp
80102333:	57                   	push   %edi
80102334:	56                   	push   %esi
80102335:	53                   	push   %ebx
80102336:	83 ec 1c             	sub    $0x1c,%esp
80102339:	8b 5d 08             	mov    0x8(%ebp),%ebx
  uint off, inum;
  struct dirent de;

  if(dp->type != T_DIR)
8010233c:	66 83 7b 50 01       	cmpw   $0x1,0x50(%ebx)
80102341:	0f 85 8d 00 00 00    	jne    801023d4 <dirlookup+0xa4>
    panic("dirlookup not DIR");

  for(off = 0; off < dp->size; off += sizeof(de)){
80102347:	8b 53 58             	mov    0x58(%ebx),%edx
8010234a:	31 ff                	xor    %edi,%edi
8010234c:	8d 75 d8             	lea    -0x28(%ebp),%esi
8010234f:	85 d2                	test   %edx,%edx
80102351:	74 46                	je     80102399 <dirlookup+0x69>
80102353:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
80102358:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010235f:	00 
    if(readi(dp, (char*)&de, off, sizeof(de)) != sizeof(de))
80102360:	6a 10                	push   $0x10
80102362:	57                   	push   %edi
80102363:	56                   	push   %esi
80102364:	53                   	push   %ebx
80102365:	e8 86 fd ff ff       	call   801020f0 <readi>
8010236a:	83 c4 10             	add    $0x10,%esp
8010236d:	83 f8 10             	cmp    $0x10,%eax
80102370:	75 55                	jne    801023c7 <dirlookup+0x97>
      panic("dirlookup read");
    if(de.inum == 0)
80102372:	66 83 7d d8 00       	cmpw   $0x0,-0x28(%ebp)
80102377:	74 18                	je     80102391 <dirlookup+0x61>
  return strncmp(s, t, DIRSIZ);
80102379:	83 ec 04             	sub    $0x4,%esp
8010237c:	8d 45 da             	lea    -0x26(%ebp),%eax
8010237f:	6a 0e                	push   $0xe
80102381:	50                   	push   %eax
80102382:	ff 75 0c             	push   0xc(%ebp)
80102385:	e8 d6 2b 00 00       	call   80104f60 <strncmp>
      continue;
    if(namecmp(name, de.name) == 0){
8010238a:	83 c4 10             	add    $0x10,%esp
8010238d:	85 c0                	test   %eax,%eax
8010238f:	74 17                	je     801023a8 <dirlookup+0x78>
  for(off = 0; off < dp->size; off += sizeof(de)){
80102391:	83 c7 10             	add    $0x10,%edi
80102394:	3b 7b 58             	cmp    0x58(%ebx),%edi
80102397:	72 c7                	jb     80102360 <dirlookup+0x30>
      return iget(dp->dev, inum);
    }
  }

  return 0;
}
80102399:	8d 65 f4             	lea    -0xc(%ebp),%esp
  return 0;
8010239c:	31 c0                	xor    %eax,%eax
}
8010239e:	5b                   	pop    %ebx
8010239f:	5e                   	pop    %esi
801023a0:	5f                   	pop    %edi
801023a1:	5d                   	pop    %ebp
801023a2:	c3                   	ret
801023a3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
      if(poff)
801023a8:	8b 45 10             	mov    0x10(%ebp),%eax
801023ab:	85 c0                	test   %eax,%eax
801023ad:	74 05                	je     801023b4 <dirlookup+0x84>
        *poff = off;
801023af:	8b 45 10             	mov    0x10(%ebp),%eax
801023b2:	89 38                	mov    %edi,(%eax)
      inum = de.inum;
801023b4:	0f b7 55 d8          	movzwl -0x28(%ebp),%edx
      return iget(dp->dev, inum);
801023b8:	8b 03                	mov    (%ebx),%eax
801023ba:	e8 01 f5 ff ff       	call   801018c0 <iget>
}
801023bf:	8d 65 f4             	lea    -0xc(%ebp),%esp
801023c2:	5b                   	pop    %ebx
801023c3:	5e                   	pop    %esi
801023c4:	5f                   	pop    %edi
801023c5:	5d                   	pop    %ebp
801023c6:	c3                   	ret
      panic("dirlookup read");
801023c7:	83 ec 0c             	sub    $0xc,%esp
801023ca:	68 c8 7a 10 80       	push   $0x80107ac8
801023cf:	e8 ac e0 ff ff       	call   80100480 <panic>
    panic("dirlookup not DIR");
801023d4:	83 ec 0c             	sub    $0xc,%esp
801023d7:	68 b6 7a 10 80       	push   $0x80107ab6
801023dc:	e8 9f e0 ff ff       	call   80100480 <panic>
801023e1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
801023e8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801023ef:	00 

801023f0 <namex>:
// If parent != 0, return the inode for the parent and copy the final
// path element into name, which must have room for DIRSIZ bytes.
// Must be called inside a transaction since it calls iput().
static struct inode*
namex(char *path, int nameiparent, char *name)
{
801023f0:	55                   	push   %ebp
801023f1:	89 e5                	mov    %esp,%ebp
801023f3:	57                   	push   %edi
801023f4:	56                   	push   %esi
801023f5:	53                   	push   %ebx
801023f6:	89 c3                	mov    %eax,%ebx
801023f8:	83 ec 1c             	sub    $0x1c,%esp
801023fb:	89 55 dc             	mov    %edx,-0x24(%ebp)
801023fe:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
  struct inode *ip, *next;

  if(*path == '/')
80102401:	80 38 2f             	cmpb   $0x2f,(%eax)
80102404:	0f 84 bc 01 00 00    	je     801025c6 <namex+0x1d6>
    ip = iget(ROOTDEV, ROOTINO);
  else
    ip = idup(myproc()->cwd);
8010240a:	e8 91 1c 00 00       	call   801040a0 <myproc>
  acquire(&icache.lock);
8010240f:	83 ec 0c             	sub    $0xc,%esp
    ip = idup(myproc()->cwd);
80102412:	8b 70 68             	mov    0x68(%eax),%esi
  acquire(&icache.lock);
80102415:	68 60 09 11 80       	push   $0x80110960
8010241a:	e8 21 29 00 00       	call   80104d40 <acquire>
  ip->ref++;
8010241f:	83 46 08 01          	addl   $0x1,0x8(%esi)
  release(&icache.lock);
80102423:	c7 04 24 60 09 11 80 	movl   $0x80110960,(%esp)
8010242a:	e8 b1 28 00 00       	call   80104ce0 <release>
8010242f:	83 c4 10             	add    $0x10,%esp
80102432:	eb 0f                	jmp    80102443 <namex+0x53>
80102434:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
80102438:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010243f:	00 
    path++;
80102440:	83 c3 01             	add    $0x1,%ebx
  while(*path == '/')
80102443:	0f b6 03             	movzbl (%ebx),%eax
80102446:	3c 2f                	cmp    $0x2f,%al
80102448:	74 f6                	je     80102440 <namex+0x50>
  if(*path == 0)
8010244a:	84 c0                	test   %al,%al
8010244c:	0f 84 16 01 00 00    	je     80102568 <namex+0x178>
  while(*path != '/' && *path != 0)
80102452:	0f b6 03             	movzbl (%ebx),%eax
80102455:	84 c0                	test   %al,%al
80102457:	0f 84 23 01 00 00    	je     80102580 <namex+0x190>
8010245d:	89 df                	mov    %ebx,%edi
8010245f:	3c 2f                	cmp    $0x2f,%al
80102461:	0f 84 19 01 00 00    	je     80102580 <namex+0x190>
80102467:	90                   	nop
80102468:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010246f:	00 
80102470:	0f b6 47 01          	movzbl 0x1(%edi),%eax
    path++;
80102474:	83 c7 01             	add    $0x1,%edi
  while(*path != '/' && *path != 0)
80102477:	3c 2f                	cmp    $0x2f,%al
80102479:	74 04                	je     8010247f <namex+0x8f>
8010247b:	84 c0                	test   %al,%al
8010247d:	75 f1                	jne    80102470 <namex+0x80>
  len = path - s;
8010247f:	89 f8                	mov    %edi,%eax
80102481:	29 d8                	sub    %ebx,%eax
  if(len >= DIRSIZ)
80102483:	83 f8 0d             	cmp    $0xd,%eax
80102486:	0f 8e b4 00 00 00    	jle    80102540 <namex+0x150>
    memmove(name, s, DIRSIZ);
8010248c:	83 ec 04             	sub    $0x4,%esp
8010248f:	6a 0e                	push   $0xe
80102491:	53                   	push   %ebx
80102492:	89 fb                	mov    %edi,%ebx
80102494:	ff 75 e4             	push   -0x1c(%ebp)
80102497:	e8 54 2a 00 00       	call   80104ef0 <memmove>
8010249c:	83 c4 10             	add    $0x10,%esp
  while(*path == '/')
8010249f:	80 3f 2f             	cmpb   $0x2f,(%edi)
801024a2:	75 14                	jne    801024b8 <namex+0xc8>
801024a4:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
801024a8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801024af:	00 
    path++;
801024b0:	83 c3 01             	add    $0x1,%ebx
  while(*path == '/')
801024b3:	80 3b 2f             	cmpb   $0x2f,(%ebx)
801024b6:	74 f8                	je     801024b0 <namex+0xc0>

  while((path = skipelem(path, name)) != 0){
    ilock(ip);
801024b8:	83 ec 0c             	sub    $0xc,%esp
801024bb:	56                   	push   %esi
801024bc:	e8 0f f9 ff ff       	call   80101dd0 <ilock>
    if(ip->type != T_DIR){
801024c1:	83 c4 10             	add    $0x10,%esp
801024c4:	66 83 7e 50 01       	cmpw   $0x1,0x50(%esi)
801024c9:	0f 85 bd 00 00 00    	jne    8010258c <namex+0x19c>
      iunlockput(ip);
      return 0;
    }
    if(nameiparent && *path == '\0'){
801024cf:	8b 45 dc             	mov    -0x24(%ebp),%eax
801024d2:	85 c0                	test   %eax,%eax
801024d4:	74 09                	je     801024df <namex+0xef>
801024d6:	80 3b 00             	cmpb   $0x0,(%ebx)
801024d9:	0f 84 fd 00 00 00    	je     801025dc <namex+0x1ec>
      // Stop one level early.
      iunlock(ip);
      return ip;
    }
    if((next = dirlookup(ip, name, 0)) == 0){
801024df:	83 ec 04             	sub    $0x4,%esp
801024e2:	6a 00                	push   $0x0
801024e4:	ff 75 e4             	push   -0x1c(%ebp)
801024e7:	56                   	push   %esi
801024e8:	e8 43 fe ff ff       	call   80102330 <dirlookup>
801024ed:	83 c4 10             	add    $0x10,%esp
801024f0:	89 c7                	mov    %eax,%edi
801024f2:	85 c0                	test   %eax,%eax
801024f4:	0f 84 92 00 00 00    	je     8010258c <namex+0x19c>
  if(ip == 0 || !holdingsleep(&ip->lock) || ip->ref < 1)
801024fa:	83 ec 0c             	sub    $0xc,%esp
801024fd:	8d 4e 0c             	lea    0xc(%esi),%ecx
80102500:	51                   	push   %ecx
80102501:	89 4d e0             	mov    %ecx,-0x20(%ebp)
80102504:	e8 c7 25 00 00       	call   80104ad0 <holdingsleep>
80102509:	83 c4 10             	add    $0x10,%esp
8010250c:	85 c0                	test   %eax,%eax
8010250e:	0f 84 08 01 00 00    	je     8010261c <namex+0x22c>
80102514:	8b 56 08             	mov    0x8(%esi),%edx
80102517:	85 d2                	test   %edx,%edx
80102519:	0f 8e fd 00 00 00    	jle    8010261c <namex+0x22c>
  releasesleep(&ip->lock);
8010251f:	8b 4d e0             	mov    -0x20(%ebp),%ecx
80102522:	83 ec 0c             	sub    $0xc,%esp
80102525:	51                   	push   %ecx
80102526:	e8 65 25 00 00       	call   80104a90 <releasesleep>
  iput(ip);
8010252b:	89 34 24             	mov    %esi,(%esp)
      iunlockput(ip);
      return 0;
    }
    iunlockput(ip);
    ip = next;
8010252e:	89 fe                	mov    %edi,%esi
  iput(ip);
80102530:	e8 cb f9 ff ff       	call   80101f00 <iput>
80102535:	83 c4 10             	add    $0x10,%esp
  while(*path == '/')
80102538:	e9 06 ff ff ff       	jmp    80102443 <namex+0x53>
8010253d:	8d 76 00             	lea    0x0(%esi),%esi
    name[len] = 0;
80102540:	8b 55 e4             	mov    -0x1c(%ebp),%edx
80102543:	01 c2                	add    %eax,%edx
80102545:	89 55 e0             	mov    %edx,-0x20(%ebp)
    memmove(name, s, len);
80102548:	83 ec 04             	sub    $0x4,%esp
8010254b:	50                   	push   %eax
8010254c:	53                   	push   %ebx
    name[len] = 0;
8010254d:	89 fb                	mov    %edi,%ebx
    memmove(name, s, len);
8010254f:	ff 75 e4             	push   -0x1c(%ebp)
80102552:	e8 99 29 00 00       	call   80104ef0 <memmove>
    name[len] = 0;
80102557:	8b 45 e0             	mov    -0x20(%ebp),%eax
8010255a:	83 c4 10             	add    $0x10,%esp
8010255d:	c6 00 00             	movb   $0x0,(%eax)
80102560:	e9 3a ff ff ff       	jmp    8010249f <namex+0xaf>
80102565:	8d 76 00             	lea    0x0(%esi),%esi
  }
  if(nameiparent){
80102568:	8b 45 dc             	mov    -0x24(%ebp),%eax
8010256b:	85 c0                	test   %eax,%eax
8010256d:	0f 85 99 00 00 00    	jne    8010260c <namex+0x21c>
    iput(ip);
    return 0;
  }
  return ip;
}
80102573:	8d 65 f4             	lea    -0xc(%ebp),%esp
80102576:	89 f0                	mov    %esi,%eax
80102578:	5b                   	pop    %ebx
80102579:	5e                   	pop    %esi
8010257a:	5f                   	pop    %edi
8010257b:	5d                   	pop    %ebp
8010257c:	c3                   	ret
8010257d:	8d 76 00             	lea    0x0(%esi),%esi
  while(*path != '/' && *path != 0)
80102580:	8b 45 e4             	mov    -0x1c(%ebp),%eax
80102583:	89 df                	mov    %ebx,%edi
80102585:	89 45 e0             	mov    %eax,-0x20(%ebp)
80102588:	31 c0                	xor    %eax,%eax
8010258a:	eb bc                	jmp    80102548 <namex+0x158>
  if(ip == 0 || !holdingsleep(&ip->lock) || ip->ref < 1)
8010258c:	83 ec 0c             	sub    $0xc,%esp
8010258f:	8d 5e 0c             	lea    0xc(%esi),%ebx
80102592:	53                   	push   %ebx
80102593:	e8 38 25 00 00       	call   80104ad0 <holdingsleep>
80102598:	83 c4 10             	add    $0x10,%esp
8010259b:	85 c0                	test   %eax,%eax
8010259d:	74 7d                	je     8010261c <namex+0x22c>
8010259f:	8b 4e 08             	mov    0x8(%esi),%ecx
801025a2:	85 c9                	test   %ecx,%ecx
801025a4:	7e 76                	jle    8010261c <namex+0x22c>
  releasesleep(&ip->lock);
801025a6:	83 ec 0c             	sub    $0xc,%esp
801025a9:	53                   	push   %ebx
801025aa:	e8 e1 24 00 00       	call   80104a90 <releasesleep>
  iput(ip);
801025af:	89 34 24             	mov    %esi,(%esp)
      return 0;
801025b2:	31 f6                	xor    %esi,%esi
  iput(ip);
801025b4:	e8 47 f9 ff ff       	call   80101f00 <iput>
      return 0;
801025b9:	83 c4 10             	add    $0x10,%esp
}
801025bc:	8d 65 f4             	lea    -0xc(%ebp),%esp
801025bf:	89 f0                	mov    %esi,%eax
801025c1:	5b                   	pop    %ebx
801025c2:	5e                   	pop    %esi
801025c3:	5f                   	pop    %edi
801025c4:	5d                   	pop    %ebp
801025c5:	c3                   	ret
    ip = iget(ROOTDEV, ROOTINO);
801025c6:	ba 01 00 00 00       	mov    $0x1,%edx
801025cb:	b8 01 00 00 00       	mov    $0x1,%eax
801025d0:	e8 eb f2 ff ff       	call   801018c0 <iget>
801025d5:	89 c6                	mov    %eax,%esi
801025d7:	e9 67 fe ff ff       	jmp    80102443 <namex+0x53>
  if(ip == 0 || !holdingsleep(&ip->lock) || ip->ref < 1)
801025dc:	83 ec 0c             	sub    $0xc,%esp
801025df:	8d 5e 0c             	lea    0xc(%esi),%ebx
801025e2:	53                   	push   %ebx
801025e3:	e8 e8 24 00 00       	call   80104ad0 <holdingsleep>
801025e8:	83 c4 10             	add    $0x10,%esp
801025eb:	85 c0                	test   %eax,%eax
801025ed:	74 2d                	je     8010261c <namex+0x22c>
801025ef:	8b 7e 08             	mov    0x8(%esi),%edi
801025f2:	85 ff                	test   %edi,%edi
801025f4:	7e 26                	jle    8010261c <namex+0x22c>
  releasesleep(&ip->lock);
801025f6:	83 ec 0c             	sub    $0xc,%esp
801025f9:	53                   	push   %ebx
801025fa:	e8 91 24 00 00       	call   80104a90 <releasesleep>
}
801025ff:	83 c4 10             	add    $0x10,%esp
}
80102602:	8d 65 f4             	lea    -0xc(%ebp),%esp
80102605:	89 f0                	mov    %esi,%eax
80102607:	5b                   	pop    %ebx
80102608:	5e                   	pop    %esi
80102609:	5f                   	pop    %edi
8010260a:	5d                   	pop    %ebp
8010260b:	c3                   	ret
    iput(ip);
8010260c:	83 ec 0c             	sub    $0xc,%esp
8010260f:	56                   	push   %esi
      return 0;
80102610:	31 f6                	xor    %esi,%esi
    iput(ip);
80102612:	e8 e9 f8 ff ff       	call   80101f00 <iput>
    return 0;
80102617:	83 c4 10             	add    $0x10,%esp
8010261a:	eb a0                	jmp    801025bc <namex+0x1cc>
    panic("iunlock");
8010261c:	83 ec 0c             	sub    $0xc,%esp
8010261f:	68 ae 7a 10 80       	push   $0x80107aae
80102624:	e8 57 de ff ff       	call   80100480 <panic>
80102629:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

80102630 <dirlink>:
{
80102630:	55                   	push   %ebp
80102631:	89 e5                	mov    %esp,%ebp
80102633:	57                   	push   %edi
80102634:	56                   	push   %esi
80102635:	53                   	push   %ebx
80102636:	83 ec 20             	sub    $0x20,%esp
80102639:	8b 5d 08             	mov    0x8(%ebp),%ebx
  if((ip = dirlookup(dp, name, 0)) != 0){
8010263c:	6a 00                	push   $0x0
8010263e:	ff 75 0c             	push   0xc(%ebp)
80102641:	53                   	push   %ebx
80102642:	e8 e9 fc ff ff       	call   80102330 <dirlookup>
80102647:	83 c4 10             	add    $0x10,%esp
8010264a:	85 c0                	test   %eax,%eax
8010264c:	75 67                	jne    801026b5 <dirlink+0x85>
  for(off = 0; off < dp->size; off += sizeof(de)){
8010264e:	8b 7b 58             	mov    0x58(%ebx),%edi
80102651:	8d 75 d8             	lea    -0x28(%ebp),%esi
80102654:	85 ff                	test   %edi,%edi
80102656:	74 29                	je     80102681 <dirlink+0x51>
80102658:	31 ff                	xor    %edi,%edi
8010265a:	8d 75 d8             	lea    -0x28(%ebp),%esi
8010265d:	eb 09                	jmp    80102668 <dirlink+0x38>
8010265f:	90                   	nop
80102660:	83 c7 10             	add    $0x10,%edi
80102663:	3b 7b 58             	cmp    0x58(%ebx),%edi
80102666:	73 19                	jae    80102681 <dirlink+0x51>
    if(readi(dp, (char*)&de, off, sizeof(de)) != sizeof(de))
80102668:	6a 10                	push   $0x10
8010266a:	57                   	push   %edi
8010266b:	56                   	push   %esi
8010266c:	53                   	push   %ebx
8010266d:	e8 7e fa ff ff       	call   801020f0 <readi>
80102672:	83 c4 10             	add    $0x10,%esp
80102675:	83 f8 10             	cmp    $0x10,%eax
80102678:	75 4e                	jne    801026c8 <dirlink+0x98>
    if(de.inum == 0)
8010267a:	66 83 7d d8 00       	cmpw   $0x0,-0x28(%ebp)
8010267f:	75 df                	jne    80102660 <dirlink+0x30>
  strncpy(de.name, name, DIRSIZ);
80102681:	83 ec 04             	sub    $0x4,%esp
80102684:	8d 45 da             	lea    -0x26(%ebp),%eax
80102687:	6a 0e                	push   $0xe
80102689:	ff 75 0c             	push   0xc(%ebp)
8010268c:	50                   	push   %eax
8010268d:	e8 1e 29 00 00       	call   80104fb0 <strncpy>
  de.inum = inum;
80102692:	8b 45 10             	mov    0x10(%ebp),%eax
80102695:	66 89 45 d8          	mov    %ax,-0x28(%ebp)
  if(writei(dp, (char*)&de, off, sizeof(de)) != sizeof(de))
80102699:	6a 10                	push   $0x10
8010269b:	57                   	push   %edi
8010269c:	56                   	push   %esi
8010269d:	53                   	push   %ebx
8010269e:	e8 4d fb ff ff       	call   801021f0 <writei>
801026a3:	83 c4 20             	add    $0x20,%esp
801026a6:	83 f8 10             	cmp    $0x10,%eax
801026a9:	75 2a                	jne    801026d5 <dirlink+0xa5>
  return 0;
801026ab:	31 c0                	xor    %eax,%eax
}
801026ad:	8d 65 f4             	lea    -0xc(%ebp),%esp
801026b0:	5b                   	pop    %ebx
801026b1:	5e                   	pop    %esi
801026b2:	5f                   	pop    %edi
801026b3:	5d                   	pop    %ebp
801026b4:	c3                   	ret
    iput(ip);
801026b5:	83 ec 0c             	sub    $0xc,%esp
801026b8:	50                   	push   %eax
801026b9:	e8 42 f8 ff ff       	call   80101f00 <iput>
    return -1;
801026be:	83 c4 10             	add    $0x10,%esp
801026c1:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
801026c6:	eb e5                	jmp    801026ad <dirlink+0x7d>
      panic("dirlink read");
801026c8:	83 ec 0c             	sub    $0xc,%esp
801026cb:	68 d7 7a 10 80       	push   $0x80107ad7
801026d0:	e8 ab dd ff ff       	call   80100480 <panic>
    panic("dirlink");
801026d5:	83 ec 0c             	sub    $0xc,%esp
801026d8:	68 33 7d 10 80       	push   $0x80107d33
801026dd:	e8 9e dd ff ff       	call   80100480 <panic>
801026e2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
801026e8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801026ef:	00 

801026f0 <namei>:

struct inode*
namei(char *path)
{
801026f0:	55                   	push   %ebp
  char name[DIRSIZ];
  return namex(path, 0, name);
801026f1:	31 d2                	xor    %edx,%edx
{
801026f3:	89 e5                	mov    %esp,%ebp
801026f5:	83 ec 18             	sub    $0x18,%esp
  return namex(path, 0, name);
801026f8:	8b 45 08             	mov    0x8(%ebp),%eax
801026fb:	8d 4d ea             	lea    -0x16(%ebp),%ecx
801026fe:	e8 ed fc ff ff       	call   801023f0 <namex>
}
80102703:	c9                   	leave
80102704:	c3                   	ret
80102705:	8d 76 00             	lea    0x0(%esi),%esi
80102708:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010270f:	00 

80102710 <nameiparent>:

struct inode*
nameiparent(char *path, char *name)
{
80102710:	55                   	push   %ebp
  return namex(path, 1, name);
80102711:	ba 01 00 00 00       	mov    $0x1,%edx
{
80102716:	89 e5                	mov    %esp,%ebp
  return namex(path, 1, name);
80102718:	8b 4d 0c             	mov    0xc(%ebp),%ecx
8010271b:	8b 45 08             	mov    0x8(%ebp),%eax
}
8010271e:	5d                   	pop    %ebp
  return namex(path, 1, name);
8010271f:	e9 cc fc ff ff       	jmp    801023f0 <namex>
80102724:	66 90                	xchg   %ax,%ax
80102726:	66 90                	xchg   %ax,%ax
80102728:	66 90                	xchg   %ax,%ax
8010272a:	66 90                	xchg   %ax,%ax
8010272c:	66 90                	xchg   %ax,%ax
8010272e:	66 90                	xchg   %ax,%ax

80102730 <idestart>:
}

// Start the request for b.  Caller must hold idelock.
static void
idestart(struct buf *b)
{
80102730:	55                   	push   %ebp
80102731:	89 e5                	mov    %esp,%ebp
80102733:	57                   	push   %edi
80102734:	56                   	push   %esi
80102735:	53                   	push   %ebx
80102736:	83 ec 0c             	sub    $0xc,%esp
  if(b == 0)
80102739:	85 c0                	test   %eax,%eax
8010273b:	0f 84 ac 00 00 00    	je     801027ed <idestart+0xbd>
    panic("idestart");
  if(b->blockno >= FSSIZE)
80102741:	8b 70 08             	mov    0x8(%eax),%esi
80102744:	89 c3                	mov    %eax,%ebx
80102746:	81 fe e7 03 00 00    	cmp    $0x3e7,%esi
8010274c:	0f 87 8e 00 00 00    	ja     801027e0 <idestart+0xb0>
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
80102752:	b9 f7 01 00 00       	mov    $0x1f7,%ecx
80102757:	90                   	nop
80102758:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010275f:	00 
80102760:	89 ca                	mov    %ecx,%edx
80102762:	ec                   	in     (%dx),%al
  while(((r = inb(0x1f7)) & (IDE_BSY|IDE_DRDY)) != IDE_DRDY)
80102763:	83 e0 c0             	and    $0xffffffc0,%eax
80102766:	3c 40                	cmp    $0x40,%al
80102768:	75 f6                	jne    80102760 <idestart+0x30>
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
8010276a:	ba f6 03 00 00       	mov    $0x3f6,%edx
8010276f:	31 c0                	xor    %eax,%eax
80102771:	ee                   	out    %al,(%dx)
80102772:	b8 01 00 00 00       	mov    $0x1,%eax
80102777:	ba f2 01 00 00       	mov    $0x1f2,%edx
8010277c:	ee                   	out    %al,(%dx)
8010277d:	ba f3 01 00 00       	mov    $0x1f3,%edx
80102782:	89 f0                	mov    %esi,%eax
80102784:	ee                   	out    %al,(%dx)

  idewait(0);
  outb(0x3f6, 0);  // generate interrupt
  outb(0x1f2, sector_per_block);  // number of sectors
  outb(0x1f3, sector & 0xff);
  outb(0x1f4, (sector >> 8) & 0xff);
80102785:	89 f0                	mov    %esi,%eax
80102787:	ba f4 01 00 00       	mov    $0x1f4,%edx
8010278c:	c1 f8 08             	sar    $0x8,%eax
8010278f:	ee                   	out    %al,(%dx)
80102790:	ba f5 01 00 00       	mov    $0x1f5,%edx
80102795:	31 c0                	xor    %eax,%eax
80102797:	ee                   	out    %al,(%dx)
  outb(0x1f5, (sector >> 16) & 0xff);
  outb(0x1f6, 0xe0 | ((b->dev&1)<<4) | ((sector>>24)&0x0f));
80102798:	0f b6 43 04          	movzbl 0x4(%ebx),%eax
8010279c:	ba f6 01 00 00       	mov    $0x1f6,%edx
801027a1:	c1 e0 04             	shl    $0x4,%eax
801027a4:	83 e0 10             	and    $0x10,%eax
801027a7:	83 c8 e0             	or     $0xffffffe0,%eax
801027aa:	ee                   	out    %al,(%dx)
  if(b->flags & B_DIRTY){
801027ab:	f6 03 04             	testb  $0x4,(%ebx)
801027ae:	75 10                	jne    801027c0 <idestart+0x90>
801027b0:	b8 20 00 00 00       	mov    $0x20,%eax
801027b5:	89 ca                	mov    %ecx,%edx
801027b7:	ee                   	out    %al,(%dx)
    outb(0x1f7, write_cmd);
    outsl(0x1f0, b->data, BSIZE/4);
  } else {
    outb(0x1f7, read_cmd);
  }
}
801027b8:	8d 65 f4             	lea    -0xc(%ebp),%esp
801027bb:	5b                   	pop    %ebx
801027bc:	5e                   	pop    %esi
801027bd:	5f                   	pop    %edi
801027be:	5d                   	pop    %ebp
801027bf:	c3                   	ret
801027c0:	b8 30 00 00 00       	mov    $0x30,%eax
801027c5:	89 ca                	mov    %ecx,%edx
801027c7:	ee                   	out    %al,(%dx)
  asm volatile("cld; rep outsl" :
801027c8:	b9 80 00 00 00       	mov    $0x80,%ecx
    outsl(0x1f0, b->data, BSIZE/4);
801027cd:	8d 73 5c             	lea    0x5c(%ebx),%esi
801027d0:	ba f0 01 00 00       	mov    $0x1f0,%edx
801027d5:	fc                   	cld
801027d6:	f3 6f                	rep outsl %ds:(%esi),(%dx)
}
801027d8:	8d 65 f4             	lea    -0xc(%ebp),%esp
801027db:	5b                   	pop    %ebx
801027dc:	5e                   	pop    %esi
801027dd:	5f                   	pop    %edi
801027de:	5d                   	pop    %ebp
801027df:	c3                   	ret
    panic("incorrect blockno");
801027e0:	83 ec 0c             	sub    $0xc,%esp
801027e3:	68 ed 7a 10 80       	push   $0x80107aed
801027e8:	e8 93 dc ff ff       	call   80100480 <panic>
    panic("idestart");
801027ed:	83 ec 0c             	sub    $0xc,%esp
801027f0:	68 e4 7a 10 80       	push   $0x80107ae4
801027f5:	e8 86 dc ff ff       	call   80100480 <panic>
801027fa:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

80102800 <ideinit>:
{
80102800:	55                   	push   %ebp
80102801:	89 e5                	mov    %esp,%ebp
80102803:	83 ec 10             	sub    $0x10,%esp
  initlock(&idelock, "ide");
80102806:	68 ff 7a 10 80       	push   $0x80107aff
8010280b:	68 00 26 11 80       	push   $0x80112600
80102810:	e8 0b 23 00 00       	call   80104b20 <initlock>
  ioapicenable(IRQ_IDE, ncpu - 1);
80102815:	58                   	pop    %eax
80102816:	a1 84 27 11 80       	mov    0x80112784,%eax
8010281b:	5a                   	pop    %edx
8010281c:	83 e8 01             	sub    $0x1,%eax
8010281f:	50                   	push   %eax
80102820:	6a 0e                	push   $0xe
80102822:	e8 d9 02 00 00       	call   80102b00 <ioapicenable>
  while(((r = inb(0x1f7)) & (IDE_BSY|IDE_DRDY)) != IDE_DRDY)
80102827:	83 c4 10             	add    $0x10,%esp
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
8010282a:	ba f7 01 00 00       	mov    $0x1f7,%edx
8010282f:	90                   	nop
80102830:	ec                   	in     (%dx),%al
80102831:	83 e0 c0             	and    $0xffffffc0,%eax
80102834:	3c 40                	cmp    $0x40,%al
80102836:	75 f8                	jne    80102830 <ideinit+0x30>
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
80102838:	b8 f0 ff ff ff       	mov    $0xfffffff0,%eax
8010283d:	ba f6 01 00 00       	mov    $0x1f6,%edx
80102842:	ee                   	out    %al,(%dx)
80102843:	b9 e8 03 00 00       	mov    $0x3e8,%ecx
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
80102848:	ba f7 01 00 00       	mov    $0x1f7,%edx
8010284d:	eb 06                	jmp    80102855 <ideinit+0x55>
8010284f:	90                   	nop
  for(i=0; i<1000; i++){
80102850:	83 e9 01             	sub    $0x1,%ecx
80102853:	74 0f                	je     80102864 <ideinit+0x64>
80102855:	ec                   	in     (%dx),%al
    if(inb(0x1f7) != 0){
80102856:	84 c0                	test   %al,%al
80102858:	74 f6                	je     80102850 <ideinit+0x50>
      havedisk1 = 1;
8010285a:	c7 05 e0 25 11 80 01 	movl   $0x1,0x801125e0
80102861:	00 00 00 
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
80102864:	b8 e0 ff ff ff       	mov    $0xffffffe0,%eax
80102869:	ba f6 01 00 00       	mov    $0x1f6,%edx
8010286e:	ee                   	out    %al,(%dx)
}
8010286f:	c9                   	leave
80102870:	c3                   	ret
80102871:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
80102878:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010287f:	00 

80102880 <ideintr>:

// Interrupt handler.
void
ideintr(void)
{
80102880:	55                   	push   %ebp
80102881:	89 e5                	mov    %esp,%ebp
80102883:	57                   	push   %edi
80102884:	56                   	push   %esi
80102885:	53                   	push   %ebx
80102886:	83 ec 18             	sub    $0x18,%esp
  struct buf *b;

  // First queued buffer is the active request.
  acquire(&idelock);
80102889:	68 00 26 11 80       	push   $0x80112600
8010288e:	e8 ad 24 00 00       	call   80104d40 <acquire>

  if((b = idequeue) == 0){
80102893:	8b 1d e4 25 11 80    	mov    0x801125e4,%ebx
80102899:	83 c4 10             	add    $0x10,%esp
8010289c:	85 db                	test   %ebx,%ebx
8010289e:	74 63                	je     80102903 <ideintr+0x83>
    release(&idelock);
    return;
  }
  idequeue = b->qnext;
801028a0:	8b 43 58             	mov    0x58(%ebx),%eax
801028a3:	a3 e4 25 11 80       	mov    %eax,0x801125e4

  // Read data if needed.
  if(!(b->flags & B_DIRTY) && idewait(1) >= 0)
801028a8:	8b 33                	mov    (%ebx),%esi
801028aa:	f7 c6 04 00 00 00    	test   $0x4,%esi
801028b0:	75 2f                	jne    801028e1 <ideintr+0x61>
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
801028b2:	ba f7 01 00 00       	mov    $0x1f7,%edx
801028b7:	90                   	nop
801028b8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801028bf:	00 
801028c0:	ec                   	in     (%dx),%al
  while(((r = inb(0x1f7)) & (IDE_BSY|IDE_DRDY)) != IDE_DRDY)
801028c1:	89 c1                	mov    %eax,%ecx
801028c3:	83 e1 c0             	and    $0xffffffc0,%ecx
801028c6:	80 f9 40             	cmp    $0x40,%cl
801028c9:	75 f5                	jne    801028c0 <ideintr+0x40>
  if(checkerr && (r & (IDE_DF|IDE_ERR)) != 0)
801028cb:	a8 21                	test   $0x21,%al
801028cd:	75 12                	jne    801028e1 <ideintr+0x61>
  asm volatile("cld; rep insl" :
801028cf:	b9 80 00 00 00       	mov    $0x80,%ecx
801028d4:	ba f0 01 00 00       	mov    $0x1f0,%edx
801028d9:	8d 7b 5c             	lea    0x5c(%ebx),%edi
801028dc:	fc                   	cld
801028dd:	f3 6d                	rep insl (%dx),%es:(%edi)
    insl(0x1f0, b->data, BSIZE/4);

  // Wake process waiting for this buf.
  b->flags |= B_VALID;
801028df:	8b 33                	mov    (%ebx),%esi
  b->flags &= ~B_DIRTY;
801028e1:	83 e6 fb             	and    $0xfffffffb,%esi
  wakeup(b);
801028e4:	83 ec 0c             	sub    $0xc,%esp
  b->flags &= ~B_DIRTY;
801028e7:	83 ce 02             	or     $0x2,%esi
801028ea:	89 33                	mov    %esi,(%ebx)
  wakeup(b);
801028ec:	53                   	push   %ebx
801028ed:	e8 4e 1f 00 00       	call   80104840 <wakeup>

  // Start disk on next buf in queue.
  if(idequeue != 0)
801028f2:	a1 e4 25 11 80       	mov    0x801125e4,%eax
801028f7:	83 c4 10             	add    $0x10,%esp
801028fa:	85 c0                	test   %eax,%eax
801028fc:	74 05                	je     80102903 <ideintr+0x83>
    idestart(idequeue);
801028fe:	e8 2d fe ff ff       	call   80102730 <idestart>
    release(&idelock);
80102903:	83 ec 0c             	sub    $0xc,%esp
80102906:	68 00 26 11 80       	push   $0x80112600
8010290b:	e8 d0 23 00 00       	call   80104ce0 <release>

  release(&idelock);
}
80102910:	8d 65 f4             	lea    -0xc(%ebp),%esp
80102913:	5b                   	pop    %ebx
80102914:	5e                   	pop    %esi
80102915:	5f                   	pop    %edi
80102916:	5d                   	pop    %ebp
80102917:	c3                   	ret
80102918:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010291f:	00 

80102920 <iderw>:
// Sync buf with disk.
// If B_DIRTY is set, write buf to disk, clear B_DIRTY, set B_VALID.
// Else if B_VALID is not set, read buf from disk, set B_VALID.
void
iderw(struct buf *b)
{
80102920:	55                   	push   %ebp
80102921:	89 e5                	mov    %esp,%ebp
80102923:	53                   	push   %ebx
80102924:	83 ec 10             	sub    $0x10,%esp
80102927:	8b 5d 08             	mov    0x8(%ebp),%ebx
  struct buf **pp;

  if(!holdingsleep(&b->lock))
8010292a:	8d 43 0c             	lea    0xc(%ebx),%eax
8010292d:	50                   	push   %eax
8010292e:	e8 9d 21 00 00       	call   80104ad0 <holdingsleep>
80102933:	83 c4 10             	add    $0x10,%esp
80102936:	85 c0                	test   %eax,%eax
80102938:	0f 84 c3 00 00 00    	je     80102a01 <iderw+0xe1>
    panic("iderw: buf not locked");
  if((b->flags & (B_VALID|B_DIRTY)) == B_VALID)
8010293e:	8b 03                	mov    (%ebx),%eax
80102940:	83 e0 06             	and    $0x6,%eax
80102943:	83 f8 02             	cmp    $0x2,%eax
80102946:	0f 84 a8 00 00 00    	je     801029f4 <iderw+0xd4>
    panic("iderw: nothing to do");
  if(b->dev != 0 && !havedisk1)
8010294c:	8b 53 04             	mov    0x4(%ebx),%edx
8010294f:	85 d2                	test   %edx,%edx
80102951:	74 0d                	je     80102960 <iderw+0x40>
80102953:	a1 e0 25 11 80       	mov    0x801125e0,%eax
80102958:	85 c0                	test   %eax,%eax
8010295a:	0f 84 87 00 00 00    	je     801029e7 <iderw+0xc7>
    panic("iderw: ide disk 1 not present");

  acquire(&idelock);  //DOC:acquire-lock
80102960:	83 ec 0c             	sub    $0xc,%esp
80102963:	68 00 26 11 80       	push   $0x80112600
80102968:	e8 d3 23 00 00       	call   80104d40 <acquire>

  // Append b to idequeue.
  b->qnext = 0;
  for(pp=&idequeue; *pp; pp=&(*pp)->qnext)  //DOC:insert-queue
8010296d:	a1 e4 25 11 80       	mov    0x801125e4,%eax
  b->qnext = 0;
80102972:	c7 43 58 00 00 00 00 	movl   $0x0,0x58(%ebx)
  for(pp=&idequeue; *pp; pp=&(*pp)->qnext)  //DOC:insert-queue
80102979:	83 c4 10             	add    $0x10,%esp
8010297c:	85 c0                	test   %eax,%eax
8010297e:	74 60                	je     801029e0 <iderw+0xc0>
80102980:	89 c2                	mov    %eax,%edx
80102982:	8b 40 58             	mov    0x58(%eax),%eax
80102985:	85 c0                	test   %eax,%eax
80102987:	75 f7                	jne    80102980 <iderw+0x60>
80102989:	83 c2 58             	add    $0x58,%edx
    ;
  *pp = b;
8010298c:	89 1a                	mov    %ebx,(%edx)

  // Start disk if necessary.
  if(idequeue == b)
8010298e:	39 1d e4 25 11 80    	cmp    %ebx,0x801125e4
80102994:	74 3a                	je     801029d0 <iderw+0xb0>
    idestart(b);

  // Wait for request to finish.
  while((b->flags & (B_VALID|B_DIRTY)) != B_VALID){
80102996:	8b 03                	mov    (%ebx),%eax
80102998:	83 e0 06             	and    $0x6,%eax
8010299b:	83 f8 02             	cmp    $0x2,%eax
8010299e:	74 1b                	je     801029bb <iderw+0x9b>
    sleep(b, &idelock);
801029a0:	83 ec 08             	sub    $0x8,%esp
801029a3:	68 00 26 11 80       	push   $0x80112600
801029a8:	53                   	push   %ebx
801029a9:	e8 d2 1d 00 00       	call   80104780 <sleep>
  while((b->flags & (B_VALID|B_DIRTY)) != B_VALID){
801029ae:	8b 03                	mov    (%ebx),%eax
801029b0:	83 c4 10             	add    $0x10,%esp
801029b3:	83 e0 06             	and    $0x6,%eax
801029b6:	83 f8 02             	cmp    $0x2,%eax
801029b9:	75 e5                	jne    801029a0 <iderw+0x80>
  }


  release(&idelock);
801029bb:	c7 45 08 00 26 11 80 	movl   $0x80112600,0x8(%ebp)
}
801029c2:	8b 5d fc             	mov    -0x4(%ebp),%ebx
801029c5:	c9                   	leave
  release(&idelock);
801029c6:	e9 15 23 00 00       	jmp    80104ce0 <release>
801029cb:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
    idestart(b);
801029d0:	89 d8                	mov    %ebx,%eax
801029d2:	e8 59 fd ff ff       	call   80102730 <idestart>
801029d7:	eb bd                	jmp    80102996 <iderw+0x76>
801029d9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  for(pp=&idequeue; *pp; pp=&(*pp)->qnext)  //DOC:insert-queue
801029e0:	ba e4 25 11 80       	mov    $0x801125e4,%edx
801029e5:	eb a5                	jmp    8010298c <iderw+0x6c>
    panic("iderw: ide disk 1 not present");
801029e7:	83 ec 0c             	sub    $0xc,%esp
801029ea:	68 2e 7b 10 80       	push   $0x80107b2e
801029ef:	e8 8c da ff ff       	call   80100480 <panic>
    panic("iderw: nothing to do");
801029f4:	83 ec 0c             	sub    $0xc,%esp
801029f7:	68 19 7b 10 80       	push   $0x80107b19
801029fc:	e8 7f da ff ff       	call   80100480 <panic>
    panic("iderw: buf not locked");
80102a01:	83 ec 0c             	sub    $0xc,%esp
80102a04:	68 03 7b 10 80       	push   $0x80107b03
80102a09:	e8 72 da ff ff       	call   80100480 <panic>
80102a0e:	66 90                	xchg   %ax,%ax
80102a10:	66 90                	xchg   %ax,%ax
80102a12:	66 90                	xchg   %ax,%ax
80102a14:	66 90                	xchg   %ax,%ax
80102a16:	66 90                	xchg   %ax,%ax
80102a18:	66 90                	xchg   %ax,%ax
80102a1a:	66 90                	xchg   %ax,%ax
80102a1c:	66 90                	xchg   %ax,%ax
80102a1e:	66 90                	xchg   %ax,%ax
80102a20:	66 90                	xchg   %ax,%ax
80102a22:	66 90                	xchg   %ax,%ax
80102a24:	66 90                	xchg   %ax,%ax
80102a26:	66 90                	xchg   %ax,%ax
80102a28:	66 90                	xchg   %ax,%ax
80102a2a:	66 90                	xchg   %ax,%ax
80102a2c:	66 90                	xchg   %ax,%ax
80102a2e:	66 90                	xchg   %ax,%ax
80102a30:	66 90                	xchg   %ax,%ax
80102a32:	66 90                	xchg   %ax,%ax
80102a34:	66 90                	xchg   %ax,%ax
80102a36:	66 90                	xchg   %ax,%ax
80102a38:	66 90                	xchg   %ax,%ax
80102a3a:	66 90                	xchg   %ax,%ax
80102a3c:	66 90                	xchg   %ax,%ax
80102a3e:	66 90                	xchg   %ax,%ax

80102a40 <ioapicinit>:
  ioapic->data = data;
}

void
ioapicinit(void)
{
80102a40:	55                   	push   %ebp
80102a41:	89 e5                	mov    %esp,%ebp
80102a43:	56                   	push   %esi
80102a44:	53                   	push   %ebx
  int i, id, maxintr;

  ioapic = (volatile struct ioapic*)IOAPIC;
80102a45:	c7 05 34 26 11 80 00 	movl   $0xfec00000,0x80112634
80102a4c:	00 c0 fe 
  ioapic->reg = reg;
80102a4f:	c7 05 00 00 c0 fe 01 	movl   $0x1,0xfec00000
80102a56:	00 00 00 
  return ioapic->data;
80102a59:	8b 15 34 26 11 80    	mov    0x80112634,%edx
80102a5f:	8b 72 10             	mov    0x10(%edx),%esi
  ioapic->reg = reg;
80102a62:	c7 02 00 00 00 00    	movl   $0x0,(%edx)
  return ioapic->data;
80102a68:	8b 1d 34 26 11 80    	mov    0x80112634,%ebx
  maxintr = (ioapicread(REG_VER) >> 16) & 0xFF;
  id = ioapicread(REG_ID) >> 24;
  if(id != ioapicid)
80102a6e:	0f b6 15 80 27 11 80 	movzbl 0x80112780,%edx
  maxintr = (ioapicread(REG_VER) >> 16) & 0xFF;
80102a75:	c1 ee 10             	shr    $0x10,%esi
80102a78:	89 f0                	mov    %esi,%eax
80102a7a:	0f b6 f0             	movzbl %al,%esi
  return ioapic->data;
80102a7d:	8b 43 10             	mov    0x10(%ebx),%eax
  id = ioapicread(REG_ID) >> 24;
80102a80:	c1 e8 18             	shr    $0x18,%eax
  if(id != ioapicid)
80102a83:	39 c2                	cmp    %eax,%edx
80102a85:	74 16                	je     80102a9d <ioapicinit+0x5d>
    cprintf("ioapicinit: id isn't equal to ioapicid; not a MP\n");
80102a87:	83 ec 0c             	sub    $0xc,%esp
80102a8a:	68 2c 7f 10 80       	push   $0x80107f2c
80102a8f:	e8 7c de ff ff       	call   80100910 <cprintf>
  ioapic->reg = reg;
80102a94:	8b 1d 34 26 11 80    	mov    0x80112634,%ebx
80102a9a:	83 c4 10             	add    $0x10,%esp
{
80102a9d:	ba 10 00 00 00       	mov    $0x10,%edx
80102aa2:	31 c0                	xor    %eax,%eax
80102aa4:	eb 1a                	jmp    80102ac0 <ioapicinit+0x80>
80102aa6:	66 90                	xchg   %ax,%ax
80102aa8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80102aaf:	00 
80102ab0:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80102ab7:	00 
80102ab8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80102abf:	00 
  ioapic->reg = reg;
80102ac0:	89 13                	mov    %edx,(%ebx)
80102ac2:	8d 48 20             	lea    0x20(%eax),%ecx
  ioapic->data = data;
80102ac5:	8b 1d 34 26 11 80    	mov    0x80112634,%ebx

  // Mark all interrupts edge-triggered, active high, disabled,
  // and not routed to any CPUs.
  for(i = 0; i <= maxintr; i++){
80102acb:	83 c0 01             	add    $0x1,%eax
80102ace:	81 c9 00 00 01 00    	or     $0x10000,%ecx
  ioapic->data = data;
80102ad4:	89 4b 10             	mov    %ecx,0x10(%ebx)
  ioapic->reg = reg;
80102ad7:	8d 4a 01             	lea    0x1(%edx),%ecx
  for(i = 0; i <= maxintr; i++){
80102ada:	83 c2 02             	add    $0x2,%edx
  ioapic->reg = reg;
80102add:	89 0b                	mov    %ecx,(%ebx)
  ioapic->data = data;
80102adf:	8b 1d 34 26 11 80    	mov    0x80112634,%ebx
80102ae5:	c7 43 10 00 00 00 00 	movl   $0x0,0x10(%ebx)
  for(i = 0; i <= maxintr; i++){
80102aec:	39 c6                	cmp    %eax,%esi
80102aee:	7d d0                	jge    80102ac0 <ioapicinit+0x80>
    ioapicwrite(REG_TABLE+2*i, INT_DISABLED | (T_IRQ0 + i));
    ioapicwrite(REG_TABLE+2*i+1, 0);
  }
}
80102af0:	8d 65 f8             	lea    -0x8(%ebp),%esp
80102af3:	5b                   	pop    %ebx
80102af4:	5e                   	pop    %esi
80102af5:	5d                   	pop    %ebp
80102af6:	c3                   	ret
80102af7:	90                   	nop
80102af8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80102aff:	00 

80102b00 <ioapicenable>:

void
ioapicenable(int irq, int cpunum)
{
80102b00:	55                   	push   %ebp
  ioapic->reg = reg;
80102b01:	8b 0d 34 26 11 80    	mov    0x80112634,%ecx
{
80102b07:	89 e5                	mov    %esp,%ebp
80102b09:	8b 45 08             	mov    0x8(%ebp),%eax
  // Mark interrupt edge-triggered, active high,
  // enabled, and routed to the given cpunum,
  // which happens to be that cpu's APIC ID.
  ioapicwrite(REG_TABLE+2*irq, T_IRQ0 + irq);
80102b0c:	8d 50 20             	lea    0x20(%eax),%edx
80102b0f:	8d 44 00 10          	lea    0x10(%eax,%eax,1),%eax
  ioapic->reg = reg;
80102b13:	89 01                	mov    %eax,(%ecx)
  ioapic->data = data;
80102b15:	8b 0d 34 26 11 80    	mov    0x80112634,%ecx
  ioapicwrite(REG_TABLE+2*irq+1, cpunum << 24);
80102b1b:	83 c0 01             	add    $0x1,%eax
  ioapic->data = data;
80102b1e:	89 51 10             	mov    %edx,0x10(%ecx)
  ioapicwrite(REG_TABLE+2*irq+1, cpunum << 24);
80102b21:	8b 55 0c             	mov    0xc(%ebp),%edx
  ioapic->reg = reg;
80102b24:	89 01                	mov    %eax,(%ecx)
  ioapic->data = data;
80102b26:	a1 34 26 11 80       	mov    0x80112634,%eax
  ioapicwrite(REG_TABLE+2*irq+1, cpunum << 24);
80102b2b:	c1 e2 18             	shl    $0x18,%edx
  ioapic->data = data;
80102b2e:	89 50 10             	mov    %edx,0x10(%eax)
}
80102b31:	5d                   	pop    %ebp
80102b32:	c3                   	ret
80102b33:	66 90                	xchg   %ax,%ax
80102b35:	66 90                	xchg   %ax,%ax
80102b37:	66 90                	xchg   %ax,%ax
80102b39:	66 90                	xchg   %ax,%ax
80102b3b:	66 90                	xchg   %ax,%ax
80102b3d:	66 90                	xchg   %ax,%ax
80102b3f:	90                   	nop

80102b40 <kfree>:
// which normally should have been returned by a
// call to kalloc().  (The exception is when
// initializing the allocator; see kinit above.)
void
kfree(char *v)
{
80102b40:	55                   	push   %ebp
80102b41:	89 e5                	mov    %esp,%ebp
80102b43:	53                   	push   %ebx
80102b44:	83 ec 04             	sub    $0x4,%esp
80102b47:	8b 5d 08             	mov    0x8(%ebp),%ebx
  struct run *r;

  if((uint)v % PGSIZE || v < end || V2P(v) >= PHYSTOP)
80102b4a:	f7 c3 ff 0f 00 00    	test   $0xfff,%ebx
80102b50:	75 76                	jne    80102bc8 <kfree+0x88>
80102b52:	81 fb d0 64 11 80    	cmp    $0x801164d0,%ebx
80102b58:	72 6e                	jb     80102bc8 <kfree+0x88>
80102b5a:	8d 83 00 00 00 80    	lea    -0x80000000(%ebx),%eax
80102b60:	3d ff ff ff 0d       	cmp    $0xdffffff,%eax
80102b65:	77 61                	ja     80102bc8 <kfree+0x88>
    panic("kfree");

  // Fill with junk to catch dangling refs.
  memset(v, 1, PGSIZE);
80102b67:	83 ec 04             	sub    $0x4,%esp
80102b6a:	68 00 10 00 00       	push   $0x1000
80102b6f:	6a 01                	push   $0x1
80102b71:	53                   	push   %ebx
80102b72:	e8 e9 22 00 00       	call   80104e60 <memset>

  if(kmem.use_lock)
80102b77:	8b 15 74 26 11 80    	mov    0x80112674,%edx
80102b7d:	83 c4 10             	add    $0x10,%esp
80102b80:	85 d2                	test   %edx,%edx
80102b82:	75 1c                	jne    80102ba0 <kfree+0x60>
    acquire(&kmem.lock);
  r = (struct run*)v;
  r->next = kmem.freelist;
80102b84:	a1 78 26 11 80       	mov    0x80112678,%eax
80102b89:	89 03                	mov    %eax,(%ebx)
  kmem.freelist = r;
  if(kmem.use_lock)
80102b8b:	a1 74 26 11 80       	mov    0x80112674,%eax
  kmem.freelist = r;
80102b90:	89 1d 78 26 11 80    	mov    %ebx,0x80112678
  if(kmem.use_lock)
80102b96:	85 c0                	test   %eax,%eax
80102b98:	75 1e                	jne    80102bb8 <kfree+0x78>
    release(&kmem.lock);
}
80102b9a:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80102b9d:	c9                   	leave
80102b9e:	c3                   	ret
80102b9f:	90                   	nop
    acquire(&kmem.lock);
80102ba0:	83 ec 0c             	sub    $0xc,%esp
80102ba3:	68 40 26 11 80       	push   $0x80112640
80102ba8:	e8 93 21 00 00       	call   80104d40 <acquire>
80102bad:	83 c4 10             	add    $0x10,%esp
80102bb0:	eb d2                	jmp    80102b84 <kfree+0x44>
80102bb2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    release(&kmem.lock);
80102bb8:	c7 45 08 40 26 11 80 	movl   $0x80112640,0x8(%ebp)
}
80102bbf:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80102bc2:	c9                   	leave
    release(&kmem.lock);
80102bc3:	e9 18 21 00 00       	jmp    80104ce0 <release>
    panic("kfree");
80102bc8:	83 ec 0c             	sub    $0xc,%esp
80102bcb:	68 4c 7b 10 80       	push   $0x80107b4c
80102bd0:	e8 ab d8 ff ff       	call   80100480 <panic>
80102bd5:	8d 76 00             	lea    0x0(%esi),%esi
80102bd8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80102bdf:	00 

80102be0 <freerange>:
{
80102be0:	55                   	push   %ebp
80102be1:	89 e5                	mov    %esp,%ebp
80102be3:	56                   	push   %esi
80102be4:	53                   	push   %ebx
  p = (char*)PGROUNDUP((uint)vstart);
80102be5:	8b 45 08             	mov    0x8(%ebp),%eax
{
80102be8:	8b 75 0c             	mov    0xc(%ebp),%esi
  p = (char*)PGROUNDUP((uint)vstart);
80102beb:	8d 98 ff 0f 00 00    	lea    0xfff(%eax),%ebx
80102bf1:	81 e3 00 f0 ff ff    	and    $0xfffff000,%ebx
  for(; p + PGSIZE <= (char*)vend; p += PGSIZE)
80102bf7:	81 c3 00 10 00 00    	add    $0x1000,%ebx
80102bfd:	39 de                	cmp    %ebx,%esi
80102bff:	72 2b                	jb     80102c2c <freerange+0x4c>
80102c01:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
80102c08:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80102c0f:	00 
    kfree(p);
80102c10:	83 ec 0c             	sub    $0xc,%esp
80102c13:	8d 83 00 f0 ff ff    	lea    -0x1000(%ebx),%eax
  for(; p + PGSIZE <= (char*)vend; p += PGSIZE)
80102c19:	81 c3 00 10 00 00    	add    $0x1000,%ebx
    kfree(p);
80102c1f:	50                   	push   %eax
80102c20:	e8 1b ff ff ff       	call   80102b40 <kfree>
  for(; p + PGSIZE <= (char*)vend; p += PGSIZE)
80102c25:	83 c4 10             	add    $0x10,%esp
80102c28:	39 de                	cmp    %ebx,%esi
80102c2a:	73 e4                	jae    80102c10 <freerange+0x30>
}
80102c2c:	8d 65 f8             	lea    -0x8(%ebp),%esp
80102c2f:	5b                   	pop    %ebx
80102c30:	5e                   	pop    %esi
80102c31:	5d                   	pop    %ebp
80102c32:	c3                   	ret
80102c33:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
80102c38:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80102c3f:	00 

80102c40 <kinit2>:
{
80102c40:	55                   	push   %ebp
80102c41:	89 e5                	mov    %esp,%ebp
80102c43:	56                   	push   %esi
80102c44:	53                   	push   %ebx
  p = (char*)PGROUNDUP((uint)vstart);
80102c45:	8b 45 08             	mov    0x8(%ebp),%eax
{
80102c48:	8b 75 0c             	mov    0xc(%ebp),%esi
  p = (char*)PGROUNDUP((uint)vstart);
80102c4b:	8d 98 ff 0f 00 00    	lea    0xfff(%eax),%ebx
80102c51:	81 e3 00 f0 ff ff    	and    $0xfffff000,%ebx
  for(; p + PGSIZE <= (char*)vend; p += PGSIZE)
80102c57:	81 c3 00 10 00 00    	add    $0x1000,%ebx
80102c5d:	39 de                	cmp    %ebx,%esi
80102c5f:	72 2b                	jb     80102c8c <kinit2+0x4c>
80102c61:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
80102c68:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80102c6f:	00 
    kfree(p);
80102c70:	83 ec 0c             	sub    $0xc,%esp
80102c73:	8d 83 00 f0 ff ff    	lea    -0x1000(%ebx),%eax
  for(; p + PGSIZE <= (char*)vend; p += PGSIZE)
80102c79:	81 c3 00 10 00 00    	add    $0x1000,%ebx
    kfree(p);
80102c7f:	50                   	push   %eax
80102c80:	e8 bb fe ff ff       	call   80102b40 <kfree>
  for(; p + PGSIZE <= (char*)vend; p += PGSIZE)
80102c85:	83 c4 10             	add    $0x10,%esp
80102c88:	39 de                	cmp    %ebx,%esi
80102c8a:	73 e4                	jae    80102c70 <kinit2+0x30>
  kmem.use_lock = 1;
80102c8c:	c7 05 74 26 11 80 01 	movl   $0x1,0x80112674
80102c93:	00 00 00 
}
80102c96:	8d 65 f8             	lea    -0x8(%ebp),%esp
80102c99:	5b                   	pop    %ebx
80102c9a:	5e                   	pop    %esi
80102c9b:	5d                   	pop    %ebp
80102c9c:	c3                   	ret
80102c9d:	8d 76 00             	lea    0x0(%esi),%esi

80102ca0 <kinit1>:
{
80102ca0:	55                   	push   %ebp
80102ca1:	89 e5                	mov    %esp,%ebp
80102ca3:	56                   	push   %esi
80102ca4:	53                   	push   %ebx
80102ca5:	8b 75 0c             	mov    0xc(%ebp),%esi
  initlock(&kmem.lock, "kmem");
80102ca8:	83 ec 08             	sub    $0x8,%esp
80102cab:	68 52 7b 10 80       	push   $0x80107b52
80102cb0:	68 40 26 11 80       	push   $0x80112640
80102cb5:	e8 66 1e 00 00       	call   80104b20 <initlock>
  p = (char*)PGROUNDUP((uint)vstart);
80102cba:	8b 45 08             	mov    0x8(%ebp),%eax
  for(; p + PGSIZE <= (char*)vend; p += PGSIZE)
80102cbd:	83 c4 10             	add    $0x10,%esp
  kmem.use_lock = 0;
80102cc0:	c7 05 74 26 11 80 00 	movl   $0x0,0x80112674
80102cc7:	00 00 00 
  p = (char*)PGROUNDUP((uint)vstart);
80102cca:	8d 98 ff 0f 00 00    	lea    0xfff(%eax),%ebx
80102cd0:	81 e3 00 f0 ff ff    	and    $0xfffff000,%ebx
  for(; p + PGSIZE <= (char*)vend; p += PGSIZE)
80102cd6:	81 c3 00 10 00 00    	add    $0x1000,%ebx
80102cdc:	39 de                	cmp    %ebx,%esi
80102cde:	72 1c                	jb     80102cfc <kinit1+0x5c>
    kfree(p);
80102ce0:	83 ec 0c             	sub    $0xc,%esp
80102ce3:	8d 83 00 f0 ff ff    	lea    -0x1000(%ebx),%eax
  for(; p + PGSIZE <= (char*)vend; p += PGSIZE)
80102ce9:	81 c3 00 10 00 00    	add    $0x1000,%ebx
    kfree(p);
80102cef:	50                   	push   %eax
80102cf0:	e8 4b fe ff ff       	call   80102b40 <kfree>
  for(; p + PGSIZE <= (char*)vend; p += PGSIZE)
80102cf5:	83 c4 10             	add    $0x10,%esp
80102cf8:	39 de                	cmp    %ebx,%esi
80102cfa:	73 e4                	jae    80102ce0 <kinit1+0x40>
}
80102cfc:	8d 65 f8             	lea    -0x8(%ebp),%esp
80102cff:	5b                   	pop    %ebx
80102d00:	5e                   	pop    %esi
80102d01:	5d                   	pop    %ebp
80102d02:	c3                   	ret
80102d03:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
80102d08:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80102d0f:	00 

80102d10 <kalloc>:
char*
kalloc(void)
{
  struct run *r;

  if(kmem.use_lock)
80102d10:	a1 74 26 11 80       	mov    0x80112674,%eax
80102d15:	85 c0                	test   %eax,%eax
80102d17:	75 1f                	jne    80102d38 <kalloc+0x28>
    acquire(&kmem.lock);
  r = kmem.freelist;
80102d19:	a1 78 26 11 80       	mov    0x80112678,%eax
  if(r)
80102d1e:	85 c0                	test   %eax,%eax
80102d20:	74 0e                	je     80102d30 <kalloc+0x20>
    kmem.freelist = r->next;
80102d22:	8b 10                	mov    (%eax),%edx
80102d24:	89 15 78 26 11 80    	mov    %edx,0x80112678
  if(kmem.use_lock)
80102d2a:	c3                   	ret
80102d2b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
    release(&kmem.lock);
  return (char*)r;
}
80102d30:	c3                   	ret
80102d31:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
{
80102d38:	55                   	push   %ebp
80102d39:	89 e5                	mov    %esp,%ebp
80102d3b:	83 ec 24             	sub    $0x24,%esp
    acquire(&kmem.lock);
80102d3e:	68 40 26 11 80       	push   $0x80112640
80102d43:	e8 f8 1f 00 00       	call   80104d40 <acquire>
  r = kmem.freelist;
80102d48:	a1 78 26 11 80       	mov    0x80112678,%eax
  if(kmem.use_lock)
80102d4d:	8b 15 74 26 11 80    	mov    0x80112674,%edx
  if(r)
80102d53:	83 c4 10             	add    $0x10,%esp
80102d56:	85 c0                	test   %eax,%eax
80102d58:	74 08                	je     80102d62 <kalloc+0x52>
    kmem.freelist = r->next;
80102d5a:	8b 08                	mov    (%eax),%ecx
80102d5c:	89 0d 78 26 11 80    	mov    %ecx,0x80112678
  if(kmem.use_lock)
80102d62:	85 d2                	test   %edx,%edx
80102d64:	74 16                	je     80102d7c <kalloc+0x6c>
    release(&kmem.lock);
80102d66:	83 ec 0c             	sub    $0xc,%esp
80102d69:	89 45 f4             	mov    %eax,-0xc(%ebp)
80102d6c:	68 40 26 11 80       	push   $0x80112640
80102d71:	e8 6a 1f 00 00       	call   80104ce0 <release>
80102d76:	8b 45 f4             	mov    -0xc(%ebp),%eax
80102d79:	83 c4 10             	add    $0x10,%esp
}
80102d7c:	c9                   	leave
80102d7d:	c3                   	ret
80102d7e:	66 90                	xchg   %ax,%ax

80102d80 <kbdgetc>:
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
80102d80:	ba 64 00 00 00       	mov    $0x64,%edx
80102d85:	ec                   	in     (%dx),%al
    normalmap, shiftmap, ctlmap, ctlmap
  };
  uint st, data, c;

  st = inb(KBSTATP);
  if((st & KBS_DIB) == 0)
80102d86:	a8 01                	test   $0x1,%al
80102d88:	0f 84 c2 00 00 00    	je     80102e50 <kbdgetc+0xd0>
{
80102d8e:	55                   	push   %ebp
80102d8f:	ba 60 00 00 00       	mov    $0x60,%edx
80102d94:	89 e5                	mov    %esp,%ebp
80102d96:	53                   	push   %ebx
80102d97:	ec                   	in     (%dx),%al
    return -1;
  data = inb(KBDATAP);

  if(data == 0xE0){
    shift |= E0ESC;
80102d98:	8b 1d 7c 26 11 80    	mov    0x8011267c,%ebx
  data = inb(KBDATAP);
80102d9e:	0f b6 c8             	movzbl %al,%ecx
  if(data == 0xE0){
80102da1:	3c e0                	cmp    $0xe0,%al
80102da3:	74 53                	je     80102df8 <kbdgetc+0x78>
    return 0;
  } else if(data & 0x80){
80102da5:	84 c0                	test   %al,%al
80102da7:	78 67                	js     80102e10 <kbdgetc+0x90>
    // Key released
    data = (shift & E0ESC ? data : data & 0x7F);
    shift &= ~(shiftcode[data] | E0ESC);
    return 0;
  } else if(shift & E0ESC){
80102da9:	f6 c3 40             	test   $0x40,%bl
80102dac:	74 09                	je     80102db7 <kbdgetc+0x37>
    // Last character was an E0 escape; or with 0x80
    data |= 0x80;
80102dae:	83 c8 80             	or     $0xffffff80,%eax
    shift &= ~E0ESC;
80102db1:	83 e3 bf             	and    $0xffffffbf,%ebx
    data |= 0x80;
80102db4:	0f b6 c8             	movzbl %al,%ecx
  }

  shift |= shiftcode[data];
80102db7:	0f b6 91 80 81 10 80 	movzbl -0x7fef7e80(%ecx),%edx
  shift ^= togglecode[data];
80102dbe:	0f b6 81 80 80 10 80 	movzbl -0x7fef7f80(%ecx),%eax
  shift |= shiftcode[data];
80102dc5:	09 da                	or     %ebx,%edx
  shift ^= togglecode[data];
80102dc7:	31 c2                	xor    %eax,%edx
  c = charcode[shift & (CTL | SHIFT)][data];
80102dc9:	89 d0                	mov    %edx,%eax
  shift ^= togglecode[data];
80102dcb:	89 15 7c 26 11 80    	mov    %edx,0x8011267c
  c = charcode[shift & (CTL | SHIFT)][data];
80102dd1:	83 e0 03             	and    $0x3,%eax
  if(shift & CAPSLOCK){
80102dd4:	83 e2 08             	and    $0x8,%edx
  c = charcode[shift & (CTL | SHIFT)][data];
80102dd7:	8b 04 85 60 80 10 80 	mov    -0x7fef7fa0(,%eax,4),%eax
80102dde:	0f b6 04 08          	movzbl (%eax,%ecx,1),%eax
  if(shift & CAPSLOCK){
80102de2:	74 0b                	je     80102def <kbdgetc+0x6f>
    if('a' <= c && c <= 'z')
80102de4:	8d 50 9f             	lea    -0x61(%eax),%edx
80102de7:	83 fa 19             	cmp    $0x19,%edx
80102dea:	77 4c                	ja     80102e38 <kbdgetc+0xb8>
      c += 'A' - 'a';
80102dec:	83 e8 20             	sub    $0x20,%eax
    else if('A' <= c && c <= 'Z')
      c += 'a' - 'A';
  }
  return c;
}
80102def:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80102df2:	c9                   	leave
80102df3:	c3                   	ret
80102df4:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    shift |= E0ESC;
80102df8:	83 cb 40             	or     $0x40,%ebx
    return 0;
80102dfb:	31 c0                	xor    %eax,%eax
    shift |= E0ESC;
80102dfd:	89 1d 7c 26 11 80    	mov    %ebx,0x8011267c
}
80102e03:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80102e06:	c9                   	leave
80102e07:	c3                   	ret
80102e08:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80102e0f:	00 
    data = (shift & E0ESC ? data : data & 0x7F);
80102e10:	83 e0 7f             	and    $0x7f,%eax
80102e13:	f6 c3 40             	test   $0x40,%bl
80102e16:	0f 44 c8             	cmove  %eax,%ecx
    shift &= ~(shiftcode[data] | E0ESC);
80102e19:	0f b6 81 80 81 10 80 	movzbl -0x7fef7e80(%ecx),%eax
80102e20:	83 c8 40             	or     $0x40,%eax
80102e23:	0f b6 c0             	movzbl %al,%eax
80102e26:	f7 d0                	not    %eax
80102e28:	21 d8                	and    %ebx,%eax
80102e2a:	a3 7c 26 11 80       	mov    %eax,0x8011267c
    return 0;
80102e2f:	31 c0                	xor    %eax,%eax
80102e31:	eb d0                	jmp    80102e03 <kbdgetc+0x83>
80102e33:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
    else if('A' <= c && c <= 'Z')
80102e38:	8d 48 bf             	lea    -0x41(%eax),%ecx
      c += 'a' - 'A';
80102e3b:	8d 50 20             	lea    0x20(%eax),%edx
}
80102e3e:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80102e41:	c9                   	leave
      c += 'a' - 'A';
80102e42:	83 f9 1a             	cmp    $0x1a,%ecx
80102e45:	0f 42 c2             	cmovb  %edx,%eax
}
80102e48:	c3                   	ret
80102e49:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    return -1;
80102e50:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
}
80102e55:	c3                   	ret
80102e56:	66 90                	xchg   %ax,%ax
80102e58:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80102e5f:	00 

80102e60 <kbdintr>:

void
kbdintr(void)
{
80102e60:	55                   	push   %ebp
80102e61:	89 e5                	mov    %esp,%ebp
80102e63:	83 ec 14             	sub    $0x14,%esp
  consoleintr(kbdgetc);
80102e66:	68 80 2d 10 80       	push   $0x80102d80
80102e6b:	e8 20 dd ff ff       	call   80100b90 <consoleintr>
}
80102e70:	83 c4 10             	add    $0x10,%esp
80102e73:	c9                   	leave
80102e74:	c3                   	ret
80102e75:	66 90                	xchg   %ax,%ax
80102e77:	66 90                	xchg   %ax,%ax
80102e79:	66 90                	xchg   %ax,%ax
80102e7b:	66 90                	xchg   %ax,%ax
80102e7d:	66 90                	xchg   %ax,%ax
80102e7f:	90                   	nop

80102e80 <lapicinit>:
}

void
lapicinit(void)
{
  if(!lapic)
80102e80:	a1 80 26 11 80       	mov    0x80112680,%eax
80102e85:	85 c0                	test   %eax,%eax
80102e87:	0f 84 cb 00 00 00    	je     80102f58 <lapicinit+0xd8>
  lapic[index] = value;
80102e8d:	c7 80 f0 00 00 00 3f 	movl   $0x13f,0xf0(%eax)
80102e94:	01 00 00 
  lapic[ID];  // wait for write to finish, by reading
80102e97:	8b 50 20             	mov    0x20(%eax),%edx
  lapic[index] = value;
80102e9a:	c7 80 e0 03 00 00 0b 	movl   $0xb,0x3e0(%eax)
80102ea1:	00 00 00 
  lapic[ID];  // wait for write to finish, by reading
80102ea4:	8b 50 20             	mov    0x20(%eax),%edx
  lapic[index] = value;
80102ea7:	c7 80 20 03 00 00 20 	movl   $0x20020,0x320(%eax)
80102eae:	00 02 00 
  lapic[ID];  // wait for write to finish, by reading
80102eb1:	8b 50 20             	mov    0x20(%eax),%edx
  lapic[index] = value;
80102eb4:	c7 80 80 03 00 00 80 	movl   $0x989680,0x380(%eax)
80102ebb:	96 98 00 
  lapic[ID];  // wait for write to finish, by reading
80102ebe:	8b 50 20             	mov    0x20(%eax),%edx
  lapic[index] = value;
80102ec1:	c7 80 50 03 00 00 00 	movl   $0x10000,0x350(%eax)
80102ec8:	00 01 00 
  lapic[ID];  // wait for write to finish, by reading
80102ecb:	8b 50 20             	mov    0x20(%eax),%edx
  lapic[index] = value;
80102ece:	c7 80 60 03 00 00 00 	movl   $0x10000,0x360(%eax)
80102ed5:	00 01 00 
  lapic[ID];  // wait for write to finish, by reading
80102ed8:	8b 50 20             	mov    0x20(%eax),%edx
  lapicw(LINT0, MASKED);
  lapicw(LINT1, MASKED);

  // Disable performance counter overflow interrupts
  // on machines that provide that interrupt entry.
  if(((lapic[VER]>>16) & 0xFF) >= 4)
80102edb:	8b 50 30             	mov    0x30(%eax),%edx
80102ede:	81 e2 00 00 fc 00    	and    $0xfc0000,%edx
80102ee4:	75 7a                	jne    80102f60 <lapicinit+0xe0>
  lapic[index] = value;
80102ee6:	c7 80 70 03 00 00 33 	movl   $0x33,0x370(%eax)
80102eed:	00 00 00 
  lapic[ID];  // wait for write to finish, by reading
80102ef0:	8b 50 20             	mov    0x20(%eax),%edx
  lapic[index] = value;
80102ef3:	c7 80 80 02 00 00 00 	movl   $0x0,0x280(%eax)
80102efa:	00 00 00 
  lapic[ID];  // wait for write to finish, by reading
80102efd:	8b 50 20             	mov    0x20(%eax),%edx
  lapic[index] = value;
80102f00:	c7 80 80 02 00 00 00 	movl   $0x0,0x280(%eax)
80102f07:	00 00 00 
  lapic[ID];  // wait for write to finish, by reading
80102f0a:	8b 50 20             	mov    0x20(%eax),%edx
  lapic[index] = value;
80102f0d:	c7 80 b0 00 00 00 00 	movl   $0x0,0xb0(%eax)
80102f14:	00 00 00 
  lapic[ID];  // wait for write to finish, by reading
80102f17:	8b 50 20             	mov    0x20(%eax),%edx
  lapic[index] = value;
80102f1a:	c7 80 10 03 00 00 00 	movl   $0x0,0x310(%eax)
80102f21:	00 00 00 
  lapic[ID];  // wait for write to finish, by reading
80102f24:	8b 50 20             	mov    0x20(%eax),%edx
  lapic[index] = value;
80102f27:	c7 80 00 03 00 00 00 	movl   $0x88500,0x300(%eax)
80102f2e:	85 08 00 
  lapic[ID];  // wait for write to finish, by reading
80102f31:	8b 50 20             	mov    0x20(%eax),%edx
  lapicw(EOI, 0);

  // Send an Init Level De-Assert to synchronise arbitration ID's.
  lapicw(ICRHI, 0);
  lapicw(ICRLO, BCAST | INIT | LEVEL);
  while(lapic[ICRLO] & DELIVS)
80102f34:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
80102f38:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80102f3f:	00 
80102f40:	8b 90 00 03 00 00    	mov    0x300(%eax),%edx
80102f46:	80 e6 10             	and    $0x10,%dh
80102f49:	75 f5                	jne    80102f40 <lapicinit+0xc0>
  lapic[index] = value;
80102f4b:	c7 80 80 00 00 00 00 	movl   $0x0,0x80(%eax)
80102f52:	00 00 00 
  lapic[ID];  // wait for write to finish, by reading
80102f55:	8b 40 20             	mov    0x20(%eax),%eax
    ;

  // Enable interrupts on the APIC (but not on the processor).
  lapicw(TPR, 0);
}
80102f58:	c3                   	ret
80102f59:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  lapic[index] = value;
80102f60:	c7 80 40 03 00 00 00 	movl   $0x10000,0x340(%eax)
80102f67:	00 01 00 
  lapic[ID];  // wait for write to finish, by reading
80102f6a:	8b 50 20             	mov    0x20(%eax),%edx
}
80102f6d:	e9 74 ff ff ff       	jmp    80102ee6 <lapicinit+0x66>
80102f72:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
80102f78:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80102f7f:	00 

80102f80 <lapicid>:

int
lapicid(void)
{
  if (!lapic)
80102f80:	a1 80 26 11 80       	mov    0x80112680,%eax
80102f85:	85 c0                	test   %eax,%eax
80102f87:	74 07                	je     80102f90 <lapicid+0x10>
    return 0;
  return lapic[ID] >> 24;
80102f89:	8b 40 20             	mov    0x20(%eax),%eax
80102f8c:	c1 e8 18             	shr    $0x18,%eax
80102f8f:	c3                   	ret
80102f90:	31 c0                	xor    %eax,%eax
}
80102f92:	c3                   	ret
80102f93:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
80102f98:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80102f9f:	00 

80102fa0 <lapiceoi>:

// Acknowledge interrupt.
void
lapiceoi(void)
{
  if(lapic)
80102fa0:	a1 80 26 11 80       	mov    0x80112680,%eax
80102fa5:	85 c0                	test   %eax,%eax
80102fa7:	74 0d                	je     80102fb6 <lapiceoi+0x16>
  lapic[index] = value;
80102fa9:	c7 80 b0 00 00 00 00 	movl   $0x0,0xb0(%eax)
80102fb0:	00 00 00 
  lapic[ID];  // wait for write to finish, by reading
80102fb3:	8b 40 20             	mov    0x20(%eax),%eax
    lapicw(EOI, 0);
}
80102fb6:	c3                   	ret
80102fb7:	90                   	nop
80102fb8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80102fbf:	00 

80102fc0 <microdelay>:
// Spin for a given number of microseconds.
// On real hardware would want to tune this dynamically.
void
microdelay(int us)
{
}
80102fc0:	c3                   	ret
80102fc1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
80102fc8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80102fcf:	00 

80102fd0 <lapicstartap>:

// Start additional processor running entry code at addr.
// See Appendix B of MultiProcessor Specification.
void
lapicstartap(uchar apicid, uint addr)
{
80102fd0:	55                   	push   %ebp
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
80102fd1:	b8 0f 00 00 00       	mov    $0xf,%eax
80102fd6:	ba 70 00 00 00       	mov    $0x70,%edx
80102fdb:	89 e5                	mov    %esp,%ebp
80102fdd:	56                   	push   %esi
80102fde:	8b 4d 0c             	mov    0xc(%ebp),%ecx
80102fe1:	53                   	push   %ebx
80102fe2:	8b 5d 08             	mov    0x8(%ebp),%ebx
80102fe5:	ee                   	out    %al,(%dx)
80102fe6:	b8 0a 00 00 00       	mov    $0xa,%eax
80102feb:	ba 71 00 00 00       	mov    $0x71,%edx
80102ff0:	ee                   	out    %al,(%dx)
  // and the warm reset vector (DWORD based at 40:67) to point at
  // the AP startup code prior to the [universal startup algorithm]."
  outb(CMOS_PORT, 0xF);  // offset 0xF is shutdown code
  outb(CMOS_PORT+1, 0x0A);
  wrv = (ushort*)P2V((0x40<<4 | 0x67));  // Warm reset vector
  wrv[0] = 0;
80102ff1:	31 c0                	xor    %eax,%eax
  lapic[index] = value;
80102ff3:	c1 e3 18             	shl    $0x18,%ebx
  wrv[0] = 0;
80102ff6:	66 a3 67 04 00 80    	mov    %ax,0x80000467
  wrv[1] = addr >> 4;
80102ffc:	89 c8                	mov    %ecx,%eax
  // when it is in the halted state due to an INIT.  So the second
  // should be ignored, but it is part of the official Intel algorithm.
  // Bochs complains about the second one.  Too bad for Bochs.
  for(i = 0; i < 2; i++){
    lapicw(ICRHI, apicid<<24);
    lapicw(ICRLO, STARTUP | (addr>>12));
80102ffe:	c1 e9 0c             	shr    $0xc,%ecx
  wrv[1] = addr >> 4;
80103001:	c1 e8 04             	shr    $0x4,%eax
    lapicw(ICRLO, STARTUP | (addr>>12));
80103004:	80 cd 06             	or     $0x6,%ch
  wrv[1] = addr >> 4;
80103007:	66 a3 69 04 00 80    	mov    %ax,0x80000469
  lapic[index] = value;
8010300d:	a1 80 26 11 80       	mov    0x80112680,%eax
80103012:	89 98 10 03 00 00    	mov    %ebx,0x310(%eax)
  lapic[ID];  // wait for write to finish, by reading
80103018:	8b 50 20             	mov    0x20(%eax),%edx
  lapic[index] = value;
8010301b:	c7 80 00 03 00 00 00 	movl   $0xc500,0x300(%eax)
80103022:	c5 00 00 
  lapic[ID];  // wait for write to finish, by reading
80103025:	8b 50 20             	mov    0x20(%eax),%edx
  lapic[index] = value;
80103028:	c7 80 00 03 00 00 00 	movl   $0x8500,0x300(%eax)
8010302f:	85 00 00 
  lapic[ID];  // wait for write to finish, by reading
80103032:	8b 50 20             	mov    0x20(%eax),%edx
    lapicw(ICRLO, STARTUP | (addr>>12));
80103035:	ba 02 00 00 00       	mov    $0x2,%edx
  lapic[index] = value;
8010303a:	89 98 10 03 00 00    	mov    %ebx,0x310(%eax)
  lapic[ID];  // wait for write to finish, by reading
80103040:	8b 70 20             	mov    0x20(%eax),%esi
  lapic[index] = value;
80103043:	89 88 00 03 00 00    	mov    %ecx,0x300(%eax)
  lapic[ID];  // wait for write to finish, by reading
80103049:	8b 70 20             	mov    0x20(%eax),%esi
  for(i = 0; i < 2; i++){
8010304c:	83 fa 01             	cmp    $0x1,%edx
8010304f:	75 07                	jne    80103058 <lapicstartap+0x88>
    microdelay(200);
  }
}
80103051:	5b                   	pop    %ebx
80103052:	5e                   	pop    %esi
80103053:	5d                   	pop    %ebp
80103054:	c3                   	ret
80103055:	8d 76 00             	lea    0x0(%esi),%esi
80103058:	ba 01 00 00 00       	mov    $0x1,%edx
8010305d:	eb db                	jmp    8010303a <lapicstartap+0x6a>
8010305f:	90                   	nop

80103060 <cmostime>:
}

// qemu seems to use 24-hour GWT and the values are BCD encoded
void
cmostime(struct rtcdate *r)
{
80103060:	55                   	push   %ebp
80103061:	b8 0b 00 00 00       	mov    $0xb,%eax
80103066:	ba 70 00 00 00       	mov    $0x70,%edx
8010306b:	89 e5                	mov    %esp,%ebp
8010306d:	57                   	push   %edi
8010306e:	56                   	push   %esi
8010306f:	53                   	push   %ebx
80103070:	83 ec 4c             	sub    $0x4c,%esp
80103073:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
80103074:	ba 71 00 00 00       	mov    $0x71,%edx
80103079:	ec                   	in     (%dx),%al
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
8010307a:	88 45 b4             	mov    %al,-0x4c(%ebp)
8010307d:	8d 76 00             	lea    0x0(%esi),%esi
80103080:	31 c0                	xor    %eax,%eax
80103082:	ba 70 00 00 00       	mov    $0x70,%edx
80103087:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
80103088:	ba 71 00 00 00       	mov    $0x71,%edx
8010308d:	ec                   	in     (%dx),%al
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
8010308e:	ba 70 00 00 00       	mov    $0x70,%edx
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
80103093:	88 45 b7             	mov    %al,-0x49(%ebp)
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
80103096:	b8 02 00 00 00       	mov    $0x2,%eax
8010309b:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
8010309c:	ba 71 00 00 00       	mov    $0x71,%edx
801030a1:	ec                   	in     (%dx),%al
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
801030a2:	ba 70 00 00 00       	mov    $0x70,%edx
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
801030a7:	88 45 b6             	mov    %al,-0x4a(%ebp)
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
801030aa:	b8 04 00 00 00       	mov    $0x4,%eax
801030af:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
801030b0:	ba 71 00 00 00       	mov    $0x71,%edx
801030b5:	ec                   	in     (%dx),%al
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
801030b6:	ba 70 00 00 00       	mov    $0x70,%edx
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
801030bb:	88 45 b5             	mov    %al,-0x4b(%ebp)
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
801030be:	b8 07 00 00 00       	mov    $0x7,%eax
801030c3:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
801030c4:	ba 71 00 00 00       	mov    $0x71,%edx
801030c9:	ec                   	in     (%dx),%al
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
801030ca:	ba 70 00 00 00       	mov    $0x70,%edx
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
801030cf:	89 c7                	mov    %eax,%edi
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
801030d1:	b8 08 00 00 00       	mov    $0x8,%eax
801030d6:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
801030d7:	ba 71 00 00 00       	mov    $0x71,%edx
801030dc:	ec                   	in     (%dx),%al
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
801030dd:	ba 70 00 00 00       	mov    $0x70,%edx
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
801030e2:	89 c6                	mov    %eax,%esi
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
801030e4:	b8 09 00 00 00       	mov    $0x9,%eax
801030e9:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
801030ea:	ba 71 00 00 00       	mov    $0x71,%edx
801030ef:	ec                   	in     (%dx),%al
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
801030f0:	ba 70 00 00 00       	mov    $0x70,%edx
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
801030f5:	0f b6 d8             	movzbl %al,%ebx
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
801030f8:	b8 0a 00 00 00       	mov    $0xa,%eax
801030fd:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
801030fe:	ba 71 00 00 00       	mov    $0x71,%edx
80103103:	ec                   	in     (%dx),%al
  bcd = (sb & (1 << 2)) == 0;

  // make sure CMOS doesn't modify time while we read it
  for(;;) {
    fill_rtcdate(&t1);
    if(cmos_read(CMOS_STATA) & CMOS_UIP)
80103104:	84 c0                	test   %al,%al
80103106:	0f 88 74 ff ff ff    	js     80103080 <cmostime+0x20>
  return inb(CMOS_RETURN);
8010310c:	0f b6 45 b7          	movzbl -0x49(%ebp),%eax
80103110:	89 fa                	mov    %edi,%edx
80103112:	89 5d cc             	mov    %ebx,-0x34(%ebp)
80103115:	0f b6 fa             	movzbl %dl,%edi
80103118:	89 f2                	mov    %esi,%edx
8010311a:	89 45 b8             	mov    %eax,-0x48(%ebp)
8010311d:	0f b6 45 b6          	movzbl -0x4a(%ebp),%eax
80103121:	0f b6 f2             	movzbl %dl,%esi
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
80103124:	ba 70 00 00 00       	mov    $0x70,%edx
80103129:	89 7d c4             	mov    %edi,-0x3c(%ebp)
8010312c:	89 45 bc             	mov    %eax,-0x44(%ebp)
8010312f:	0f b6 45 b5          	movzbl -0x4b(%ebp),%eax
80103133:	89 75 c8             	mov    %esi,-0x38(%ebp)
80103136:	89 45 c0             	mov    %eax,-0x40(%ebp)
80103139:	31 c0                	xor    %eax,%eax
8010313b:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
8010313c:	ba 71 00 00 00       	mov    $0x71,%edx
80103141:	ec                   	in     (%dx),%al
80103142:	0f b6 c0             	movzbl %al,%eax
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
80103145:	ba 70 00 00 00       	mov    $0x70,%edx
8010314a:	89 45 d0             	mov    %eax,-0x30(%ebp)
8010314d:	b8 02 00 00 00       	mov    $0x2,%eax
80103152:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
80103153:	ba 71 00 00 00       	mov    $0x71,%edx
80103158:	ec                   	in     (%dx),%al
80103159:	0f b6 c0             	movzbl %al,%eax
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
8010315c:	ba 70 00 00 00       	mov    $0x70,%edx
80103161:	89 45 d4             	mov    %eax,-0x2c(%ebp)
80103164:	b8 04 00 00 00       	mov    $0x4,%eax
80103169:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
8010316a:	ba 71 00 00 00       	mov    $0x71,%edx
8010316f:	ec                   	in     (%dx),%al
80103170:	0f b6 c0             	movzbl %al,%eax
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
80103173:	ba 70 00 00 00       	mov    $0x70,%edx
80103178:	89 45 d8             	mov    %eax,-0x28(%ebp)
8010317b:	b8 07 00 00 00       	mov    $0x7,%eax
80103180:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
80103181:	ba 71 00 00 00       	mov    $0x71,%edx
80103186:	ec                   	in     (%dx),%al
80103187:	0f b6 c0             	movzbl %al,%eax
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
8010318a:	ba 70 00 00 00       	mov    $0x70,%edx
8010318f:	89 45 dc             	mov    %eax,-0x24(%ebp)
80103192:	b8 08 00 00 00       	mov    $0x8,%eax
80103197:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
80103198:	ba 71 00 00 00       	mov    $0x71,%edx
8010319d:	ec                   	in     (%dx),%al
8010319e:	0f b6 c0             	movzbl %al,%eax
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
801031a1:	ba 70 00 00 00       	mov    $0x70,%edx
801031a6:	89 45 e0             	mov    %eax,-0x20(%ebp)
801031a9:	b8 09 00 00 00       	mov    $0x9,%eax
801031ae:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
801031af:	ba 71 00 00 00       	mov    $0x71,%edx
801031b4:	ec                   	in     (%dx),%al
801031b5:	0f b6 c0             	movzbl %al,%eax
        continue;
    fill_rtcdate(&t2);
    if(memcmp(&t1, &t2, sizeof(t1)) == 0)
801031b8:	83 ec 04             	sub    $0x4,%esp
  return inb(CMOS_RETURN);
801031bb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
    if(memcmp(&t1, &t2, sizeof(t1)) == 0)
801031be:	8d 45 d0             	lea    -0x30(%ebp),%eax
801031c1:	6a 18                	push   $0x18
801031c3:	50                   	push   %eax
801031c4:	8d 45 b8             	lea    -0x48(%ebp),%eax
801031c7:	50                   	push   %eax
801031c8:	e8 d3 1c 00 00       	call   80104ea0 <memcmp>
801031cd:	83 c4 10             	add    $0x10,%esp
801031d0:	85 c0                	test   %eax,%eax
801031d2:	0f 85 a8 fe ff ff    	jne    80103080 <cmostime+0x20>
      break;
  }

  // convert
  if(bcd) {
801031d8:	8b 5d 08             	mov    0x8(%ebp),%ebx
801031db:	f6 45 b4 04          	testb  $0x4,-0x4c(%ebp)
801031df:	75 78                	jne    80103259 <cmostime+0x1f9>
#define    CONV(x)     (t1.x = ((t1.x >> 4) * 10) + (t1.x & 0xf))
    CONV(second);
801031e1:	8b 45 b8             	mov    -0x48(%ebp),%eax
801031e4:	89 c2                	mov    %eax,%edx
801031e6:	83 e0 0f             	and    $0xf,%eax
801031e9:	c1 ea 04             	shr    $0x4,%edx
801031ec:	8d 14 92             	lea    (%edx,%edx,4),%edx
801031ef:	8d 04 50             	lea    (%eax,%edx,2),%eax
801031f2:	89 45 b8             	mov    %eax,-0x48(%ebp)
    CONV(minute);
801031f5:	8b 45 bc             	mov    -0x44(%ebp),%eax
801031f8:	89 c2                	mov    %eax,%edx
801031fa:	83 e0 0f             	and    $0xf,%eax
801031fd:	c1 ea 04             	shr    $0x4,%edx
80103200:	8d 14 92             	lea    (%edx,%edx,4),%edx
80103203:	8d 04 50             	lea    (%eax,%edx,2),%eax
80103206:	89 45 bc             	mov    %eax,-0x44(%ebp)
    CONV(hour  );
80103209:	8b 45 c0             	mov    -0x40(%ebp),%eax
8010320c:	89 c2                	mov    %eax,%edx
8010320e:	83 e0 0f             	and    $0xf,%eax
80103211:	c1 ea 04             	shr    $0x4,%edx
80103214:	8d 14 92             	lea    (%edx,%edx,4),%edx
80103217:	8d 04 50             	lea    (%eax,%edx,2),%eax
8010321a:	89 45 c0             	mov    %eax,-0x40(%ebp)
    CONV(day   );
8010321d:	8b 45 c4             	mov    -0x3c(%ebp),%eax
80103220:	89 c2                	mov    %eax,%edx
80103222:	83 e0 0f             	and    $0xf,%eax
80103225:	c1 ea 04             	shr    $0x4,%edx
80103228:	8d 14 92             	lea    (%edx,%edx,4),%edx
8010322b:	8d 04 50             	lea    (%eax,%edx,2),%eax
8010322e:	89 45 c4             	mov    %eax,-0x3c(%ebp)
    CONV(month );
80103231:	8b 45 c8             	mov    -0x38(%ebp),%eax
80103234:	89 c2                	mov    %eax,%edx
80103236:	83 e0 0f             	and    $0xf,%eax
80103239:	c1 ea 04             	shr    $0x4,%edx
8010323c:	8d 14 92             	lea    (%edx,%edx,4),%edx
8010323f:	8d 04 50             	lea    (%eax,%edx,2),%eax
80103242:	89 45 c8             	mov    %eax,-0x38(%ebp)
    CONV(year  );
80103245:	8b 45 cc             	mov    -0x34(%ebp),%eax
80103248:	89 c2                	mov    %eax,%edx
8010324a:	83 e0 0f             	and    $0xf,%eax
8010324d:	c1 ea 04             	shr    $0x4,%edx
80103250:	8d 14 92             	lea    (%edx,%edx,4),%edx
80103253:	8d 04 50             	lea    (%eax,%edx,2),%eax
80103256:	89 45 cc             	mov    %eax,-0x34(%ebp)
#undef     CONV
  }

  *r = t1;
80103259:	8b 45 b8             	mov    -0x48(%ebp),%eax
8010325c:	89 03                	mov    %eax,(%ebx)
8010325e:	8b 45 bc             	mov    -0x44(%ebp),%eax
80103261:	89 43 04             	mov    %eax,0x4(%ebx)
80103264:	8b 45 c0             	mov    -0x40(%ebp),%eax
80103267:	89 43 08             	mov    %eax,0x8(%ebx)
8010326a:	8b 45 c4             	mov    -0x3c(%ebp),%eax
8010326d:	89 43 0c             	mov    %eax,0xc(%ebx)
80103270:	8b 45 c8             	mov    -0x38(%ebp),%eax
80103273:	89 43 10             	mov    %eax,0x10(%ebx)
80103276:	8b 45 cc             	mov    -0x34(%ebp),%eax
80103279:	89 43 14             	mov    %eax,0x14(%ebx)
  r->year += 2000;
8010327c:	81 43 14 d0 07 00 00 	addl   $0x7d0,0x14(%ebx)
}
80103283:	8d 65 f4             	lea    -0xc(%ebp),%esp
80103286:	5b                   	pop    %ebx
80103287:	5e                   	pop    %esi
80103288:	5f                   	pop    %edi
80103289:	5d                   	pop    %ebp
8010328a:	c3                   	ret
8010328b:	66 90                	xchg   %ax,%ax
8010328d:	66 90                	xchg   %ax,%ax
8010328f:	66 90                	xchg   %ax,%ax
80103291:	66 90                	xchg   %ax,%ax
80103293:	66 90                	xchg   %ax,%ax
80103295:	66 90                	xchg   %ax,%ax
80103297:	66 90                	xchg   %ax,%ax
80103299:	66 90                	xchg   %ax,%ax
8010329b:	66 90                	xchg   %ax,%ax
8010329d:	66 90                	xchg   %ax,%ax
8010329f:	90                   	nop

801032a0 <install_trans>:
static void
install_trans(void)
{
  int tail;

  for (tail = 0; tail < log.lh.n; tail++) {
801032a0:	8b 0d e8 26 11 80    	mov    0x801126e8,%ecx
801032a6:	85 c9                	test   %ecx,%ecx
801032a8:	0f 8e 8a 00 00 00    	jle    80103338 <install_trans+0x98>
{
801032ae:	55                   	push   %ebp
801032af:	89 e5                	mov    %esp,%ebp
801032b1:	57                   	push   %edi
  for (tail = 0; tail < log.lh.n; tail++) {
801032b2:	31 ff                	xor    %edi,%edi
{
801032b4:	56                   	push   %esi
801032b5:	53                   	push   %ebx
801032b6:	83 ec 0c             	sub    $0xc,%esp
801032b9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    struct buf *lbuf = bread(log.dev, log.start+tail+1); // read log block
801032c0:	a1 d4 26 11 80       	mov    0x801126d4,%eax
801032c5:	83 ec 08             	sub    $0x8,%esp
801032c8:	8d 44 38 01          	lea    0x1(%eax,%edi,1),%eax
801032cc:	50                   	push   %eax
801032cd:	ff 35 e4 26 11 80    	push   0x801126e4
801032d3:	e8 f8 cd ff ff       	call   801000d0 <bread>
801032d8:	89 c6                	mov    %eax,%esi
    struct buf *dbuf = bread(log.dev, log.lh.block[tail]); // read dst
801032da:	58                   	pop    %eax
801032db:	5a                   	pop    %edx
801032dc:	ff 34 bd ec 26 11 80 	push   -0x7feed914(,%edi,4)
801032e3:	ff 35 e4 26 11 80    	push   0x801126e4
  for (tail = 0; tail < log.lh.n; tail++) {
801032e9:	83 c7 01             	add    $0x1,%edi
    struct buf *dbuf = bread(log.dev, log.lh.block[tail]); // read dst
801032ec:	e8 df cd ff ff       	call   801000d0 <bread>
    memmove(dbuf->data, lbuf->data, BSIZE);  // copy block to dst
801032f1:	83 c4 0c             	add    $0xc,%esp
    struct buf *dbuf = bread(log.dev, log.lh.block[tail]); // read dst
801032f4:	89 c3                	mov    %eax,%ebx
    memmove(dbuf->data, lbuf->data, BSIZE);  // copy block to dst
801032f6:	8d 46 5c             	lea    0x5c(%esi),%eax
801032f9:	68 00 02 00 00       	push   $0x200
801032fe:	50                   	push   %eax
801032ff:	8d 43 5c             	lea    0x5c(%ebx),%eax
80103302:	50                   	push   %eax
80103303:	e8 e8 1b 00 00       	call   80104ef0 <memmove>
    bwrite(dbuf);  // write dst to disk
80103308:	89 1c 24             	mov    %ebx,(%esp)
8010330b:	e8 b0 ce ff ff       	call   801001c0 <bwrite>
    brelse(lbuf);
80103310:	89 34 24             	mov    %esi,(%esp)
80103313:	e8 e8 ce ff ff       	call   80100200 <brelse>
    brelse(dbuf);
80103318:	89 1c 24             	mov    %ebx,(%esp)
8010331b:	e8 e0 ce ff ff       	call   80100200 <brelse>
  for (tail = 0; tail < log.lh.n; tail++) {
80103320:	83 c4 10             	add    $0x10,%esp
80103323:	39 3d e8 26 11 80    	cmp    %edi,0x801126e8
80103329:	7f 95                	jg     801032c0 <install_trans+0x20>
  }
}
8010332b:	8d 65 f4             	lea    -0xc(%ebp),%esp
8010332e:	5b                   	pop    %ebx
8010332f:	5e                   	pop    %esi
80103330:	5f                   	pop    %edi
80103331:	5d                   	pop    %ebp
80103332:	c3                   	ret
80103333:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
80103338:	c3                   	ret
80103339:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

80103340 <write_head>:
// Write in-memory log header to disk.
// This is the true point at which the
// current transaction commits.
static void
write_head(void)
{
80103340:	55                   	push   %ebp
80103341:	89 e5                	mov    %esp,%ebp
80103343:	53                   	push   %ebx
80103344:	83 ec 0c             	sub    $0xc,%esp
  struct buf *buf = bread(log.dev, log.start);
80103347:	ff 35 d4 26 11 80    	push   0x801126d4
8010334d:	ff 35 e4 26 11 80    	push   0x801126e4
80103353:	e8 78 cd ff ff       	call   801000d0 <bread>
  struct logheader *hb = (struct logheader *) (buf->data);
  int i;
  hb->n = log.lh.n;
  for (i = 0; i < log.lh.n; i++) {
80103358:	83 c4 10             	add    $0x10,%esp
  struct buf *buf = bread(log.dev, log.start);
8010335b:	89 c3                	mov    %eax,%ebx
  hb->n = log.lh.n;
8010335d:	a1 e8 26 11 80       	mov    0x801126e8,%eax
80103362:	89 43 5c             	mov    %eax,0x5c(%ebx)
  for (i = 0; i < log.lh.n; i++) {
80103365:	85 c0                	test   %eax,%eax
80103367:	7e 29                	jle    80103392 <write_head+0x52>
80103369:	31 d2                	xor    %edx,%edx
8010336b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
80103370:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80103377:	00 
80103378:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010337f:	00 
    hb->block[i] = log.lh.block[i];
80103380:	8b 0c 95 ec 26 11 80 	mov    -0x7feed914(,%edx,4),%ecx
80103387:	89 4c 93 60          	mov    %ecx,0x60(%ebx,%edx,4)
  for (i = 0; i < log.lh.n; i++) {
8010338b:	83 c2 01             	add    $0x1,%edx
8010338e:	39 d0                	cmp    %edx,%eax
80103390:	75 ee                	jne    80103380 <write_head+0x40>
  }
  bwrite(buf);
80103392:	83 ec 0c             	sub    $0xc,%esp
80103395:	53                   	push   %ebx
80103396:	e8 25 ce ff ff       	call   801001c0 <bwrite>
  brelse(buf);
8010339b:	89 1c 24             	mov    %ebx,(%esp)
8010339e:	e8 5d ce ff ff       	call   80100200 <brelse>
}
801033a3:	8b 5d fc             	mov    -0x4(%ebp),%ebx
801033a6:	83 c4 10             	add    $0x10,%esp
801033a9:	c9                   	leave
801033aa:	c3                   	ret
801033ab:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

801033b0 <initlog>:
{
801033b0:	55                   	push   %ebp
801033b1:	89 e5                	mov    %esp,%ebp
801033b3:	53                   	push   %ebx
801033b4:	83 ec 2c             	sub    $0x2c,%esp
801033b7:	8b 5d 08             	mov    0x8(%ebp),%ebx
  initlock(&log.lock, "log");
801033ba:	68 57 7b 10 80       	push   $0x80107b57
801033bf:	68 a0 26 11 80       	push   $0x801126a0
801033c4:	e8 57 17 00 00       	call   80104b20 <initlock>
  readsb(dev, &sb);
801033c9:	58                   	pop    %eax
801033ca:	8d 45 dc             	lea    -0x24(%ebp),%eax
801033cd:	5a                   	pop    %edx
801033ce:	50                   	push   %eax
801033cf:	53                   	push   %ebx
801033d0:	e8 8b e7 ff ff       	call   80101b60 <readsb>
  log.start = sb.logstart;
801033d5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  struct buf *buf = bread(log.dev, log.start);
801033d8:	59                   	pop    %ecx
  log.dev = dev;
801033d9:	89 1d e4 26 11 80    	mov    %ebx,0x801126e4
  log.size = sb.nlog;
801033df:	8b 55 e8             	mov    -0x18(%ebp),%edx
  log.start = sb.logstart;
801033e2:	a3 d4 26 11 80       	mov    %eax,0x801126d4
  log.size = sb.nlog;
801033e7:	89 15 d8 26 11 80    	mov    %edx,0x801126d8
  struct buf *buf = bread(log.dev, log.start);
801033ed:	5a                   	pop    %edx
801033ee:	50                   	push   %eax
801033ef:	53                   	push   %ebx
801033f0:	e8 db cc ff ff       	call   801000d0 <bread>
  for (i = 0; i < log.lh.n; i++) {
801033f5:	83 c4 10             	add    $0x10,%esp
  log.lh.n = lh->n;
801033f8:	8b 58 5c             	mov    0x5c(%eax),%ebx
801033fb:	89 1d e8 26 11 80    	mov    %ebx,0x801126e8
  for (i = 0; i < log.lh.n; i++) {
80103401:	85 db                	test   %ebx,%ebx
80103403:	7e 2d                	jle    80103432 <initlog+0x82>
80103405:	31 d2                	xor    %edx,%edx
80103407:	eb 17                	jmp    80103420 <initlog+0x70>
80103409:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
80103410:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80103417:	00 
80103418:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010341f:	00 
    log.lh.block[i] = lh->block[i];
80103420:	8b 4c 90 60          	mov    0x60(%eax,%edx,4),%ecx
80103424:	89 0c 95 ec 26 11 80 	mov    %ecx,-0x7feed914(,%edx,4)
  for (i = 0; i < log.lh.n; i++) {
8010342b:	83 c2 01             	add    $0x1,%edx
8010342e:	39 d3                	cmp    %edx,%ebx
80103430:	75 ee                	jne    80103420 <initlog+0x70>
  brelse(buf);
80103432:	83 ec 0c             	sub    $0xc,%esp
80103435:	50                   	push   %eax
80103436:	e8 c5 cd ff ff       	call   80100200 <brelse>

static void
recover_from_log(void)
{
  read_head();
  install_trans(); // if committed, copy from log to disk
8010343b:	e8 60 fe ff ff       	call   801032a0 <install_trans>
  log.lh.n = 0;
80103440:	c7 05 e8 26 11 80 00 	movl   $0x0,0x801126e8
80103447:	00 00 00 
  write_head(); // clear the log
8010344a:	e8 f1 fe ff ff       	call   80103340 <write_head>
}
8010344f:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80103452:	83 c4 10             	add    $0x10,%esp
80103455:	c9                   	leave
80103456:	c3                   	ret
80103457:	90                   	nop
80103458:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010345f:	00 

80103460 <begin_op>:
}

// called at the start of each FS system call.
void
begin_op(void)
{
80103460:	55                   	push   %ebp
80103461:	89 e5                	mov    %esp,%ebp
80103463:	83 ec 14             	sub    $0x14,%esp
  acquire(&log.lock);
80103466:	68 a0 26 11 80       	push   $0x801126a0
8010346b:	e8 d0 18 00 00       	call   80104d40 <acquire>
80103470:	83 c4 10             	add    $0x10,%esp
80103473:	eb 18                	jmp    8010348d <begin_op+0x2d>
80103475:	8d 76 00             	lea    0x0(%esi),%esi
  while(1){
    if(log.committing){
      sleep(&log, &log.lock);
80103478:	83 ec 08             	sub    $0x8,%esp
8010347b:	68 a0 26 11 80       	push   $0x801126a0
80103480:	68 a0 26 11 80       	push   $0x801126a0
80103485:	e8 f6 12 00 00       	call   80104780 <sleep>
8010348a:	83 c4 10             	add    $0x10,%esp
    if(log.committing){
8010348d:	a1 e0 26 11 80       	mov    0x801126e0,%eax
80103492:	85 c0                	test   %eax,%eax
80103494:	75 e2                	jne    80103478 <begin_op+0x18>
    } else if(log.lh.n + (log.outstanding+1)*MAXOPBLOCKS > LOGSIZE){
80103496:	a1 dc 26 11 80       	mov    0x801126dc,%eax
8010349b:	8b 15 e8 26 11 80    	mov    0x801126e8,%edx
801034a1:	83 c0 01             	add    $0x1,%eax
801034a4:	8d 0c 80             	lea    (%eax,%eax,4),%ecx
801034a7:	8d 14 4a             	lea    (%edx,%ecx,2),%edx
801034aa:	83 fa 1e             	cmp    $0x1e,%edx
801034ad:	7f c9                	jg     80103478 <begin_op+0x18>
      // this op might exhaust log space; wait for commit.
      sleep(&log, &log.lock);
    } else {
      log.outstanding += 1;
      release(&log.lock);
801034af:	83 ec 0c             	sub    $0xc,%esp
      log.outstanding += 1;
801034b2:	a3 dc 26 11 80       	mov    %eax,0x801126dc
      release(&log.lock);
801034b7:	68 a0 26 11 80       	push   $0x801126a0
801034bc:	e8 1f 18 00 00       	call   80104ce0 <release>
      break;
    }
  }
}
801034c1:	83 c4 10             	add    $0x10,%esp
801034c4:	c9                   	leave
801034c5:	c3                   	ret
801034c6:	66 90                	xchg   %ax,%ax
801034c8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801034cf:	00 

801034d0 <end_op>:

// called at the end of each FS system call.
// commits if this was the last outstanding operation.
void
end_op(void)
{
801034d0:	55                   	push   %ebp
801034d1:	89 e5                	mov    %esp,%ebp
801034d3:	57                   	push   %edi
801034d4:	56                   	push   %esi
801034d5:	53                   	push   %ebx
801034d6:	83 ec 18             	sub    $0x18,%esp
  int do_commit = 0;

  acquire(&log.lock);
801034d9:	68 a0 26 11 80       	push   $0x801126a0
801034de:	e8 5d 18 00 00       	call   80104d40 <acquire>
  log.outstanding -= 1;
801034e3:	a1 dc 26 11 80       	mov    0x801126dc,%eax
  if(log.committing)
801034e8:	8b 35 e0 26 11 80    	mov    0x801126e0,%esi
801034ee:	83 c4 10             	add    $0x10,%esp
  log.outstanding -= 1;
801034f1:	8d 58 ff             	lea    -0x1(%eax),%ebx
801034f4:	89 1d dc 26 11 80    	mov    %ebx,0x801126dc
  if(log.committing)
801034fa:	85 f6                	test   %esi,%esi
801034fc:	0f 85 22 01 00 00    	jne    80103624 <end_op+0x154>
    panic("log.committing");
  if(log.outstanding == 0){
80103502:	85 db                	test   %ebx,%ebx
80103504:	0f 85 f6 00 00 00    	jne    80103600 <end_op+0x130>
    do_commit = 1;
    log.committing = 1;
8010350a:	c7 05 e0 26 11 80 01 	movl   $0x1,0x801126e0
80103511:	00 00 00 
    // begin_op() may be waiting for log space,
    // and decrementing log.outstanding has decreased
    // the amount of reserved space.
    wakeup(&log);
  }
  release(&log.lock);
80103514:	83 ec 0c             	sub    $0xc,%esp
80103517:	68 a0 26 11 80       	push   $0x801126a0
8010351c:	e8 bf 17 00 00       	call   80104ce0 <release>
}

static void
commit()
{
  if (log.lh.n > 0) {
80103521:	8b 0d e8 26 11 80    	mov    0x801126e8,%ecx
80103527:	83 c4 10             	add    $0x10,%esp
8010352a:	85 c9                	test   %ecx,%ecx
8010352c:	7f 42                	jg     80103570 <end_op+0xa0>
    acquire(&log.lock);
8010352e:	83 ec 0c             	sub    $0xc,%esp
80103531:	68 a0 26 11 80       	push   $0x801126a0
80103536:	e8 05 18 00 00       	call   80104d40 <acquire>
    log.committing = 0;
8010353b:	c7 05 e0 26 11 80 00 	movl   $0x0,0x801126e0
80103542:	00 00 00 
    wakeup(&log);
80103545:	c7 04 24 a0 26 11 80 	movl   $0x801126a0,(%esp)
8010354c:	e8 ef 12 00 00       	call   80104840 <wakeup>
    release(&log.lock);
80103551:	c7 04 24 a0 26 11 80 	movl   $0x801126a0,(%esp)
80103558:	e8 83 17 00 00       	call   80104ce0 <release>
8010355d:	83 c4 10             	add    $0x10,%esp
}
80103560:	8d 65 f4             	lea    -0xc(%ebp),%esp
80103563:	5b                   	pop    %ebx
80103564:	5e                   	pop    %esi
80103565:	5f                   	pop    %edi
80103566:	5d                   	pop    %ebp
80103567:	c3                   	ret
80103568:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010356f:	00 
    struct buf *to = bread(log.dev, log.start+tail+1); // log block
80103570:	a1 d4 26 11 80       	mov    0x801126d4,%eax
80103575:	83 ec 08             	sub    $0x8,%esp
80103578:	8d 44 18 01          	lea    0x1(%eax,%ebx,1),%eax
8010357c:	50                   	push   %eax
8010357d:	ff 35 e4 26 11 80    	push   0x801126e4
80103583:	e8 48 cb ff ff       	call   801000d0 <bread>
80103588:	89 c6                	mov    %eax,%esi
    struct buf *from = bread(log.dev, log.lh.block[tail]); // cache block
8010358a:	58                   	pop    %eax
8010358b:	5a                   	pop    %edx
8010358c:	ff 34 9d ec 26 11 80 	push   -0x7feed914(,%ebx,4)
80103593:	ff 35 e4 26 11 80    	push   0x801126e4
  for (tail = 0; tail < log.lh.n; tail++) {
80103599:	83 c3 01             	add    $0x1,%ebx
    struct buf *from = bread(log.dev, log.lh.block[tail]); // cache block
8010359c:	e8 2f cb ff ff       	call   801000d0 <bread>
    memmove(to->data, from->data, BSIZE);
801035a1:	83 c4 0c             	add    $0xc,%esp
    struct buf *from = bread(log.dev, log.lh.block[tail]); // cache block
801035a4:	89 c7                	mov    %eax,%edi
    memmove(to->data, from->data, BSIZE);
801035a6:	8d 40 5c             	lea    0x5c(%eax),%eax
801035a9:	68 00 02 00 00       	push   $0x200
801035ae:	50                   	push   %eax
801035af:	8d 46 5c             	lea    0x5c(%esi),%eax
801035b2:	50                   	push   %eax
801035b3:	e8 38 19 00 00       	call   80104ef0 <memmove>
    bwrite(to);  // write the log
801035b8:	89 34 24             	mov    %esi,(%esp)
801035bb:	e8 00 cc ff ff       	call   801001c0 <bwrite>
    brelse(from);
801035c0:	89 3c 24             	mov    %edi,(%esp)
801035c3:	e8 38 cc ff ff       	call   80100200 <brelse>
    brelse(to);
801035c8:	89 34 24             	mov    %esi,(%esp)
801035cb:	e8 30 cc ff ff       	call   80100200 <brelse>
  for (tail = 0; tail < log.lh.n; tail++) {
801035d0:	83 c4 10             	add    $0x10,%esp
801035d3:	3b 1d e8 26 11 80    	cmp    0x801126e8,%ebx
801035d9:	7c 95                	jl     80103570 <end_op+0xa0>
    write_log();     // Write modified blocks from cache to log
    write_head();    // Write header to disk -- the real commit
801035db:	e8 60 fd ff ff       	call   80103340 <write_head>
    install_trans(); // Now install writes to home locations
801035e0:	e8 bb fc ff ff       	call   801032a0 <install_trans>
    log.lh.n = 0;
801035e5:	c7 05 e8 26 11 80 00 	movl   $0x0,0x801126e8
801035ec:	00 00 00 
    write_head();    // Erase the transaction from the log
801035ef:	e8 4c fd ff ff       	call   80103340 <write_head>
801035f4:	e9 35 ff ff ff       	jmp    8010352e <end_op+0x5e>
801035f9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    wakeup(&log);
80103600:	83 ec 0c             	sub    $0xc,%esp
80103603:	68 a0 26 11 80       	push   $0x801126a0
80103608:	e8 33 12 00 00       	call   80104840 <wakeup>
  release(&log.lock);
8010360d:	c7 04 24 a0 26 11 80 	movl   $0x801126a0,(%esp)
80103614:	e8 c7 16 00 00       	call   80104ce0 <release>
80103619:	83 c4 10             	add    $0x10,%esp
}
8010361c:	8d 65 f4             	lea    -0xc(%ebp),%esp
8010361f:	5b                   	pop    %ebx
80103620:	5e                   	pop    %esi
80103621:	5f                   	pop    %edi
80103622:	5d                   	pop    %ebp
80103623:	c3                   	ret
    panic("log.committing");
80103624:	83 ec 0c             	sub    $0xc,%esp
80103627:	68 5b 7b 10 80       	push   $0x80107b5b
8010362c:	e8 4f ce ff ff       	call   80100480 <panic>
80103631:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
80103638:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010363f:	00 

80103640 <log_write>:
//   modify bp->data[]
//   log_write(bp)
//   brelse(bp)
void
log_write(struct buf *b)
{
80103640:	55                   	push   %ebp
80103641:	89 e5                	mov    %esp,%ebp
80103643:	53                   	push   %ebx
80103644:	83 ec 04             	sub    $0x4,%esp
  int i;

  if (log.lh.n >= LOGSIZE || log.lh.n >= log.size - 1)
80103647:	8b 15 e8 26 11 80    	mov    0x801126e8,%edx
{
8010364d:	8b 5d 08             	mov    0x8(%ebp),%ebx
  if (log.lh.n >= LOGSIZE || log.lh.n >= log.size - 1)
80103650:	83 fa 1d             	cmp    $0x1d,%edx
80103653:	7f 7d                	jg     801036d2 <log_write+0x92>
80103655:	a1 d8 26 11 80       	mov    0x801126d8,%eax
8010365a:	83 e8 01             	sub    $0x1,%eax
8010365d:	39 c2                	cmp    %eax,%edx
8010365f:	7d 71                	jge    801036d2 <log_write+0x92>
    panic("too big a transaction");
  if (log.outstanding < 1)
80103661:	a1 dc 26 11 80       	mov    0x801126dc,%eax
80103666:	85 c0                	test   %eax,%eax
80103668:	7e 75                	jle    801036df <log_write+0x9f>
    panic("log_write outside of trans");

  acquire(&log.lock);
8010366a:	83 ec 0c             	sub    $0xc,%esp
8010366d:	68 a0 26 11 80       	push   $0x801126a0
80103672:	e8 c9 16 00 00       	call   80104d40 <acquire>
  for (i = 0; i < log.lh.n; i++) {
    if (log.lh.block[i] == b->blockno)   // log absorbtion
      break;
  }
  log.lh.block[i] = b->blockno;
80103677:	8b 4b 08             	mov    0x8(%ebx),%ecx
  for (i = 0; i < log.lh.n; i++) {
8010367a:	83 c4 10             	add    $0x10,%esp
8010367d:	31 c0                	xor    %eax,%eax
8010367f:	8b 15 e8 26 11 80    	mov    0x801126e8,%edx
80103685:	85 d2                	test   %edx,%edx
80103687:	7f 0e                	jg     80103697 <log_write+0x57>
80103689:	eb 15                	jmp    801036a0 <log_write+0x60>
8010368b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
80103690:	83 c0 01             	add    $0x1,%eax
80103693:	39 d0                	cmp    %edx,%eax
80103695:	74 29                	je     801036c0 <log_write+0x80>
    if (log.lh.block[i] == b->blockno)   // log absorbtion
80103697:	39 0c 85 ec 26 11 80 	cmp    %ecx,-0x7feed914(,%eax,4)
8010369e:	75 f0                	jne    80103690 <log_write+0x50>
  log.lh.block[i] = b->blockno;
801036a0:	89 0c 85 ec 26 11 80 	mov    %ecx,-0x7feed914(,%eax,4)
  if (i == log.lh.n)
801036a7:	39 c2                	cmp    %eax,%edx
801036a9:	74 1c                	je     801036c7 <log_write+0x87>
    log.lh.n++;
  b->flags |= B_DIRTY; // prevent eviction
801036ab:	83 0b 04             	orl    $0x4,(%ebx)
  release(&log.lock);
}
801036ae:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  release(&log.lock);
801036b1:	c7 45 08 a0 26 11 80 	movl   $0x801126a0,0x8(%ebp)
}
801036b8:	c9                   	leave
  release(&log.lock);
801036b9:	e9 22 16 00 00       	jmp    80104ce0 <release>
801036be:	66 90                	xchg   %ax,%ax
  log.lh.block[i] = b->blockno;
801036c0:	89 0c 95 ec 26 11 80 	mov    %ecx,-0x7feed914(,%edx,4)
    log.lh.n++;
801036c7:	83 c2 01             	add    $0x1,%edx
801036ca:	89 15 e8 26 11 80    	mov    %edx,0x801126e8
801036d0:	eb d9                	jmp    801036ab <log_write+0x6b>
    panic("too big a transaction");
801036d2:	83 ec 0c             	sub    $0xc,%esp
801036d5:	68 6a 7b 10 80       	push   $0x80107b6a
801036da:	e8 a1 cd ff ff       	call   80100480 <panic>
    panic("log_write outside of trans");
801036df:	83 ec 0c             	sub    $0xc,%esp
801036e2:	68 80 7b 10 80       	push   $0x80107b80
801036e7:	e8 94 cd ff ff       	call   80100480 <panic>
801036ec:	66 90                	xchg   %ax,%ax
801036ee:	66 90                	xchg   %ax,%ax

801036f0 <mpmain>:
}

// Common CPU setup code.
static void
mpmain(void)
{
801036f0:	55                   	push   %ebp
801036f1:	89 e5                	mov    %esp,%ebp
801036f3:	53                   	push   %ebx
801036f4:	83 ec 04             	sub    $0x4,%esp
  cprintf("cpu%d: starting %d\n", cpuid(), cpuid());
801036f7:	e8 84 09 00 00       	call   80104080 <cpuid>
801036fc:	89 c3                	mov    %eax,%ebx
801036fe:	e8 7d 09 00 00       	call   80104080 <cpuid>
80103703:	83 ec 04             	sub    $0x4,%esp
80103706:	53                   	push   %ebx
80103707:	50                   	push   %eax
80103708:	68 9b 7b 10 80       	push   $0x80107b9b
8010370d:	e8 fe d1 ff ff       	call   80100910 <cprintf>
  idtinit();       // load idt register
80103712:	e8 d9 29 00 00       	call   801060f0 <idtinit>
  xchg(&(mycpu()->started), 1); // tell startothers() we're up
80103717:	e8 e4 08 00 00       	call   80104000 <mycpu>
8010371c:	89 c2                	mov    %eax,%edx
xchg(volatile uint *addr, uint newval)
{
  uint result;

  // The + in "+m" denotes a read-modify-write operand.
  asm volatile("lock; xchgl %0, %1" :
8010371e:	b8 01 00 00 00       	mov    $0x1,%eax
80103723:	f0 87 82 a0 00 00 00 	lock xchg %eax,0xa0(%edx)
  scheduler();     // start running processes
8010372a:	e8 21 0c 00 00       	call   80104350 <scheduler>
8010372f:	90                   	nop

80103730 <mpenter>:
{
80103730:	55                   	push   %ebp
80103731:	89 e5                	mov    %esp,%ebp
80103733:	83 ec 08             	sub    $0x8,%esp
  switchkvm();
80103736:	e8 c5 3a 00 00       	call   80107200 <switchkvm>
  seginit();
8010373b:	e8 30 3a 00 00       	call   80107170 <seginit>
  lapicinit();
80103740:	e8 3b f7 ff ff       	call   80102e80 <lapicinit>
  mpmain();
80103745:	e8 a6 ff ff ff       	call   801036f0 <mpmain>
8010374a:	66 90                	xchg   %ax,%ax
8010374c:	66 90                	xchg   %ax,%ax
8010374e:	66 90                	xchg   %ax,%ax

80103750 <main>:
{
80103750:	8d 4c 24 04          	lea    0x4(%esp),%ecx
80103754:	83 e4 f0             	and    $0xfffffff0,%esp
80103757:	ff 71 fc             	push   -0x4(%ecx)
8010375a:	55                   	push   %ebp
8010375b:	89 e5                	mov    %esp,%ebp
8010375d:	53                   	push   %ebx
8010375e:	51                   	push   %ecx
  kinit1(end, P2V(4*1024*1024)); // phys page allocator
8010375f:	83 ec 08             	sub    $0x8,%esp
80103762:	68 00 00 40 80       	push   $0x80400000
80103767:	68 d0 64 11 80       	push   $0x801164d0
8010376c:	e8 2f f5 ff ff       	call   80102ca0 <kinit1>
  kvmalloc();      // kernel page table
80103771:	e8 4a 3f 00 00       	call   801076c0 <kvmalloc>
  mpinit();        // detect other processors
80103776:	e8 85 01 00 00       	call   80103900 <mpinit>
  lapicinit();     // interrupt controller
8010377b:	e8 00 f7 ff ff       	call   80102e80 <lapicinit>
  seginit();       // segment descriptors
80103780:	e8 eb 39 00 00       	call   80107170 <seginit>
  picinit();       // disable pic
80103785:	e8 56 03 00 00       	call   80103ae0 <picinit>
  ioapicinit();    // another interrupt controller
8010378a:	e8 b1 f2 ff ff       	call   80102a40 <ioapicinit>
  consoleinit();   // console hardware
8010378f:	e8 8c d8 ff ff       	call   80101020 <consoleinit>
  uartinit();      // serial port
80103794:	e8 57 2c 00 00       	call   801063f0 <uartinit>
  pinit();         // process table
80103799:	e8 42 08 00 00       	call   80103fe0 <pinit>
  tvinit();        // trap vectors
8010379e:	e8 9d 28 00 00       	call   80106040 <tvinit>
  binit();         // buffer cache
801037a3:	e8 98 c8 ff ff       	call   80100040 <binit>
  fileinit();      // file table
801037a8:	e8 53 dc ff ff       	call   80101400 <fileinit>
  ideinit();       // disk 
801037ad:	e8 4e f0 ff ff       	call   80102800 <ideinit>

  // Write entry code to unused memory at 0x7000.
  // The linker has placed the image of entryother.S in
  // _binary_entryother_start.
  code = P2V(0x7000);
  memmove(code, _binary_entryother_start, (uint)_binary_entryother_size);
801037b2:	83 c4 0c             	add    $0xc,%esp
801037b5:	68 8a 00 00 00       	push   $0x8a
801037ba:	68 8c b4 10 80       	push   $0x8010b48c
801037bf:	68 00 70 00 80       	push   $0x80007000
801037c4:	e8 27 17 00 00       	call   80104ef0 <memmove>

  for(c = cpus; c < cpus+ncpu; c++){
801037c9:	83 c4 10             	add    $0x10,%esp
801037cc:	69 05 84 27 11 80 b0 	imul   $0xb0,0x80112784,%eax
801037d3:	00 00 00 
801037d6:	05 a0 27 11 80       	add    $0x801127a0,%eax
801037db:	3d a0 27 11 80       	cmp    $0x801127a0,%eax
801037e0:	76 7e                	jbe    80103860 <main+0x110>
801037e2:	bb a0 27 11 80       	mov    $0x801127a0,%ebx
801037e7:	eb 20                	jmp    80103809 <main+0xb9>
801037e9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
801037f0:	69 05 84 27 11 80 b0 	imul   $0xb0,0x80112784,%eax
801037f7:	00 00 00 
801037fa:	81 c3 b0 00 00 00    	add    $0xb0,%ebx
80103800:	05 a0 27 11 80       	add    $0x801127a0,%eax
80103805:	39 c3                	cmp    %eax,%ebx
80103807:	73 57                	jae    80103860 <main+0x110>
    if(c == mycpu())  // We've started already.
80103809:	e8 f2 07 00 00       	call   80104000 <mycpu>
8010380e:	39 d8                	cmp    %ebx,%eax
80103810:	74 de                	je     801037f0 <main+0xa0>
      continue;

    // Tell entryother.S what stack to use, where to enter, and what
    // pgdir to use. We cannot use kpgdir yet, because the AP processor
    // is running in low  memory, so we use entrypgdir for the APs too.
    stack = kalloc();
80103812:	e8 f9 f4 ff ff       	call   80102d10 <kalloc>
    *(void**)(code-4) = stack + KSTACKSIZE;
    *(void(**)(void))(code-8) = mpenter;
    *(int**)(code-12) = (void *) V2P(entrypgdir);

    lapicstartap(c->apicid, V2P(code));
80103817:	83 ec 08             	sub    $0x8,%esp
    *(void(**)(void))(code-8) = mpenter;
8010381a:	c7 05 f8 6f 00 80 30 	movl   $0x80103730,0x80006ff8
80103821:	37 10 80 
    *(int**)(code-12) = (void *) V2P(entrypgdir);
80103824:	c7 05 f4 6f 00 80 00 	movl   $0x10a000,0x80006ff4
8010382b:	a0 10 00 
    *(void**)(code-4) = stack + KSTACKSIZE;
8010382e:	05 00 10 00 00       	add    $0x1000,%eax
80103833:	a3 fc 6f 00 80       	mov    %eax,0x80006ffc
    lapicstartap(c->apicid, V2P(code));
80103838:	0f b6 03             	movzbl (%ebx),%eax
8010383b:	68 00 70 00 00       	push   $0x7000
80103840:	50                   	push   %eax
80103841:	e8 8a f7 ff ff       	call   80102fd0 <lapicstartap>

    // wait for cpu to finish mpmain()
    while(c->started == 0)
80103846:	83 c4 10             	add    $0x10,%esp
80103849:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
80103850:	8b 83 a0 00 00 00    	mov    0xa0(%ebx),%eax
80103856:	85 c0                	test   %eax,%eax
80103858:	74 f6                	je     80103850 <main+0x100>
8010385a:	eb 94                	jmp    801037f0 <main+0xa0>
8010385c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
  kinit2(P2V(4*1024*1024), P2V(PHYSTOP)); // must come after startothers()
80103860:	83 ec 08             	sub    $0x8,%esp
80103863:	68 00 00 00 8e       	push   $0x8e000000
80103868:	68 00 00 40 80       	push   $0x80400000
8010386d:	e8 ce f3 ff ff       	call   80102c40 <kinit2>
  userinit();      // first user process
80103872:	e8 59 08 00 00       	call   801040d0 <userinit>
  mpmain();        // finish this processor's setup
80103877:	e8 74 fe ff ff       	call   801036f0 <mpmain>
8010387c:	66 90                	xchg   %ax,%ax
8010387e:	66 90                	xchg   %ax,%ax

80103880 <mpsearch1>:
}

// Look for an MP structure in the len bytes at addr.
static struct mp*
mpsearch1(uint a, int len)
{
80103880:	55                   	push   %ebp
80103881:	89 e5                	mov    %esp,%ebp
80103883:	57                   	push   %edi
80103884:	56                   	push   %esi
  uchar *e, *p, *addr;

  addr = P2V(a);
80103885:	8d b0 00 00 00 80    	lea    -0x80000000(%eax),%esi
{
8010388b:	53                   	push   %ebx
  e = addr+len;
8010388c:	8d 1c 16             	lea    (%esi,%edx,1),%ebx
{
8010388f:	83 ec 0c             	sub    $0xc,%esp
  for(p = addr; p < e; p += sizeof(struct mp))
80103892:	39 de                	cmp    %ebx,%esi
80103894:	72 10                	jb     801038a6 <mpsearch1+0x26>
80103896:	eb 58                	jmp    801038f0 <mpsearch1+0x70>
80103898:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010389f:	00 
801038a0:	89 fe                	mov    %edi,%esi
801038a2:	39 df                	cmp    %ebx,%edi
801038a4:	73 4a                	jae    801038f0 <mpsearch1+0x70>
    if(memcmp(p, "_MP_", 4) == 0 && sum(p, sizeof(struct mp)) == 0)
801038a6:	83 ec 04             	sub    $0x4,%esp
801038a9:	8d 7e 10             	lea    0x10(%esi),%edi
801038ac:	6a 04                	push   $0x4
801038ae:	68 af 7b 10 80       	push   $0x80107baf
801038b3:	56                   	push   %esi
801038b4:	e8 e7 15 00 00       	call   80104ea0 <memcmp>
801038b9:	83 c4 10             	add    $0x10,%esp
801038bc:	85 c0                	test   %eax,%eax
801038be:	75 e0                	jne    801038a0 <mpsearch1+0x20>
801038c0:	89 f2                	mov    %esi,%edx
801038c2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
801038c8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801038cf:	00 
    sum += addr[i];
801038d0:	0f b6 0a             	movzbl (%edx),%ecx
  for(i=0; i<len; i++)
801038d3:	83 c2 01             	add    $0x1,%edx
    sum += addr[i];
801038d6:	01 c8                	add    %ecx,%eax
  for(i=0; i<len; i++)
801038d8:	39 fa                	cmp    %edi,%edx
801038da:	75 f4                	jne    801038d0 <mpsearch1+0x50>
    if(memcmp(p, "_MP_", 4) == 0 && sum(p, sizeof(struct mp)) == 0)
801038dc:	84 c0                	test   %al,%al
801038de:	75 c0                	jne    801038a0 <mpsearch1+0x20>
      return (struct mp*)p;
  return 0;
}
801038e0:	8d 65 f4             	lea    -0xc(%ebp),%esp
801038e3:	89 f0                	mov    %esi,%eax
801038e5:	5b                   	pop    %ebx
801038e6:	5e                   	pop    %esi
801038e7:	5f                   	pop    %edi
801038e8:	5d                   	pop    %ebp
801038e9:	c3                   	ret
801038ea:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
801038f0:	8d 65 f4             	lea    -0xc(%ebp),%esp
  return 0;
801038f3:	31 f6                	xor    %esi,%esi
}
801038f5:	5b                   	pop    %ebx
801038f6:	89 f0                	mov    %esi,%eax
801038f8:	5e                   	pop    %esi
801038f9:	5f                   	pop    %edi
801038fa:	5d                   	pop    %ebp
801038fb:	c3                   	ret
801038fc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

80103900 <mpinit>:
  return conf;
}

void
mpinit(void)
{
80103900:	55                   	push   %ebp
80103901:	89 e5                	mov    %esp,%ebp
80103903:	57                   	push   %edi
80103904:	56                   	push   %esi
80103905:	53                   	push   %ebx
80103906:	83 ec 1c             	sub    $0x1c,%esp
  if((p = ((bda[0x0F]<<8)| bda[0x0E]) << 4)){
80103909:	0f b6 05 0f 04 00 80 	movzbl 0x8000040f,%eax
80103910:	0f b6 15 0e 04 00 80 	movzbl 0x8000040e,%edx
80103917:	c1 e0 08             	shl    $0x8,%eax
8010391a:	09 d0                	or     %edx,%eax
8010391c:	c1 e0 04             	shl    $0x4,%eax
8010391f:	75 1b                	jne    8010393c <mpinit+0x3c>
    p = ((bda[0x14]<<8)|bda[0x13])*1024;
80103921:	0f b6 05 14 04 00 80 	movzbl 0x80000414,%eax
80103928:	0f b6 15 13 04 00 80 	movzbl 0x80000413,%edx
8010392f:	c1 e0 08             	shl    $0x8,%eax
80103932:	09 d0                	or     %edx,%eax
80103934:	c1 e0 0a             	shl    $0xa,%eax
    if((mp = mpsearch1(p-1024, 1024)))
80103937:	2d 00 04 00 00       	sub    $0x400,%eax
    if((mp = mpsearch1(p, 1024)))
8010393c:	ba 00 04 00 00       	mov    $0x400,%edx
80103941:	e8 3a ff ff ff       	call   80103880 <mpsearch1>
80103946:	89 c3                	mov    %eax,%ebx
80103948:	85 c0                	test   %eax,%eax
8010394a:	0f 84 38 01 00 00    	je     80103a88 <mpinit+0x188>
  if((mp = mpsearch()) == 0 || mp->physaddr == 0)
80103950:	8b 73 04             	mov    0x4(%ebx),%esi
80103953:	85 f6                	test   %esi,%esi
80103955:	0f 84 1d 01 00 00    	je     80103a78 <mpinit+0x178>
  if(memcmp(conf, "PCMP", 4) != 0)
8010395b:	83 ec 04             	sub    $0x4,%esp
  conf = (struct mpconf*) P2V((uint) mp->physaddr);
8010395e:	8d 86 00 00 00 80    	lea    -0x80000000(%esi),%eax
80103964:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  if(memcmp(conf, "PCMP", 4) != 0)
80103967:	6a 04                	push   $0x4
80103969:	68 b4 7b 10 80       	push   $0x80107bb4
8010396e:	50                   	push   %eax
8010396f:	e8 2c 15 00 00       	call   80104ea0 <memcmp>
80103974:	83 c4 10             	add    $0x10,%esp
80103977:	89 c2                	mov    %eax,%edx
80103979:	85 c0                	test   %eax,%eax
8010397b:	0f 85 f7 00 00 00    	jne    80103a78 <mpinit+0x178>
  if(conf->version != 1 && conf->version != 4)
80103981:	0f b6 86 06 00 00 80 	movzbl -0x7ffffffa(%esi),%eax
80103988:	3c 01                	cmp    $0x1,%al
8010398a:	74 08                	je     80103994 <mpinit+0x94>
8010398c:	3c 04                	cmp    $0x4,%al
8010398e:	0f 85 e4 00 00 00    	jne    80103a78 <mpinit+0x178>
  if(sum((uchar*)conf, conf->length) != 0)
80103994:	0f b7 8e 04 00 00 80 	movzwl -0x7ffffffc(%esi),%ecx
  for(i=0; i<len; i++)
8010399b:	66 85 c9             	test   %cx,%cx
8010399e:	74 28                	je     801039c8 <mpinit+0xc8>
801039a0:	89 f0                	mov    %esi,%eax
801039a2:	8d 3c 31             	lea    (%ecx,%esi,1),%edi
801039a5:	8d 76 00             	lea    0x0(%esi),%esi
801039a8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801039af:	00 
    sum += addr[i];
801039b0:	0f b6 88 00 00 00 80 	movzbl -0x80000000(%eax),%ecx
  for(i=0; i<len; i++)
801039b7:	83 c0 01             	add    $0x1,%eax
    sum += addr[i];
801039ba:	01 ca                	add    %ecx,%edx
  for(i=0; i<len; i++)
801039bc:	39 c7                	cmp    %eax,%edi
801039be:	75 f0                	jne    801039b0 <mpinit+0xb0>
  if(sum((uchar*)conf, conf->length) != 0)
801039c0:	84 d2                	test   %dl,%dl
801039c2:	0f 85 b0 00 00 00    	jne    80103a78 <mpinit+0x178>
  struct mpioapic *ioapic;

  if((conf = mpconfig(&mp)) == 0)
    panic("Expect to run on an SMP");
  ismp = 1;
  lapic = (uint*)conf->lapicaddr;
801039c8:	8b 86 24 00 00 80    	mov    -0x7fffffdc(%esi),%eax
  for(p=(uchar*)(conf+1), e=(uchar*)conf+conf->length; p<e; ){
801039ce:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  lapic = (uint*)conf->lapicaddr;
801039d1:	a3 80 26 11 80       	mov    %eax,0x80112680
  for(p=(uchar*)(conf+1), e=(uchar*)conf+conf->length; p<e; ){
801039d6:	0f b7 8e 04 00 00 80 	movzwl -0x7ffffffc(%esi),%ecx
801039dd:	8d 86 2c 00 00 80    	lea    -0x7fffffd4(%esi),%eax
801039e3:	01 f9                	add    %edi,%ecx
801039e5:	39 c8                	cmp    %ecx,%eax
801039e7:	72 12                	jb     801039fb <mpinit+0xfb>
801039e9:	eb 36                	jmp    80103a21 <mpinit+0x121>
801039eb:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
    switch(*p){
801039f0:	84 d2                	test   %dl,%dl
801039f2:	74 54                	je     80103a48 <mpinit+0x148>
      p += sizeof(struct mpioapic);
      continue;
    case MPBUS:
    case MPIOINTR:
    case MPLINTR:
      p += 8;
801039f4:	83 c0 08             	add    $0x8,%eax
  for(p=(uchar*)(conf+1), e=(uchar*)conf+conf->length; p<e; ){
801039f7:	39 c8                	cmp    %ecx,%eax
801039f9:	73 26                	jae    80103a21 <mpinit+0x121>
    switch(*p){
801039fb:	0f b6 10             	movzbl (%eax),%edx
801039fe:	80 fa 02             	cmp    $0x2,%dl
80103a01:	74 0d                	je     80103a10 <mpinit+0x110>
80103a03:	76 eb                	jbe    801039f0 <mpinit+0xf0>
80103a05:	83 ea 03             	sub    $0x3,%edx
80103a08:	80 fa 01             	cmp    $0x1,%dl
80103a0b:	76 e7                	jbe    801039f4 <mpinit+0xf4>
80103a0d:	eb fe                	jmp    80103a0d <mpinit+0x10d>
80103a0f:	90                   	nop
      ioapicid = ioapic->apicno;
80103a10:	0f b6 50 01          	movzbl 0x1(%eax),%edx
      p += sizeof(struct mpioapic);
80103a14:	83 c0 08             	add    $0x8,%eax
      ioapicid = ioapic->apicno;
80103a17:	88 15 80 27 11 80    	mov    %dl,0x80112780
  for(p=(uchar*)(conf+1), e=(uchar*)conf+conf->length; p<e; ){
80103a1d:	39 c8                	cmp    %ecx,%eax
80103a1f:	72 da                	jb     801039fb <mpinit+0xfb>
    }
  }
  if(!ismp)
    panic("Didn't find a suitable machine");

  if(mp->imcrp){
80103a21:	80 7b 0c 00          	cmpb   $0x0,0xc(%ebx)
80103a25:	74 15                	je     80103a3c <mpinit+0x13c>
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
80103a27:	b8 70 00 00 00       	mov    $0x70,%eax
80103a2c:	ba 22 00 00 00       	mov    $0x22,%edx
80103a31:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
80103a32:	ba 23 00 00 00       	mov    $0x23,%edx
80103a37:	ec                   	in     (%dx),%al
    // Bochs doesn't support IMCR, so this doesn't run on Bochs.
    // But it would on real hardware.
    outb(0x22, 0x70);   // Select IMCR
    outb(0x23, inb(0x23) | 1);  // Mask external interrupts.
80103a38:	83 c8 01             	or     $0x1,%eax
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
80103a3b:	ee                   	out    %al,(%dx)
  }
}
80103a3c:	8d 65 f4             	lea    -0xc(%ebp),%esp
80103a3f:	5b                   	pop    %ebx
80103a40:	5e                   	pop    %esi
80103a41:	5f                   	pop    %edi
80103a42:	5d                   	pop    %ebp
80103a43:	c3                   	ret
80103a44:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
      if(ncpu < NCPU) {
80103a48:	8b 35 84 27 11 80    	mov    0x80112784,%esi
80103a4e:	83 fe 07             	cmp    $0x7,%esi
80103a51:	7f 19                	jg     80103a6c <mpinit+0x16c>
        cpus[ncpu].apicid = proc->apicid;  // apicid may differ from ncpu
80103a53:	69 fe b0 00 00 00    	imul   $0xb0,%esi,%edi
80103a59:	0f b6 50 01          	movzbl 0x1(%eax),%edx
        ncpu++;
80103a5d:	83 c6 01             	add    $0x1,%esi
80103a60:	89 35 84 27 11 80    	mov    %esi,0x80112784
        cpus[ncpu].apicid = proc->apicid;  // apicid may differ from ncpu
80103a66:	88 97 a0 27 11 80    	mov    %dl,-0x7feed860(%edi)
      p += sizeof(struct mpproc);
80103a6c:	83 c0 14             	add    $0x14,%eax
      continue;
80103a6f:	eb 86                	jmp    801039f7 <mpinit+0xf7>
80103a71:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    panic("Expect to run on an SMP");
80103a78:	83 ec 0c             	sub    $0xc,%esp
80103a7b:	68 b9 7b 10 80       	push   $0x80107bb9
80103a80:	e8 fb c9 ff ff       	call   80100480 <panic>
80103a85:	8d 76 00             	lea    0x0(%esi),%esi
{
80103a88:	bb 00 00 0f 80       	mov    $0x800f0000,%ebx
80103a8d:	eb 0b                	jmp    80103a9a <mpinit+0x19a>
80103a8f:	90                   	nop
  for(p = addr; p < e; p += sizeof(struct mp))
80103a90:	89 f3                	mov    %esi,%ebx
80103a92:	81 fe 00 00 10 80    	cmp    $0x80100000,%esi
80103a98:	74 de                	je     80103a78 <mpinit+0x178>
    if(memcmp(p, "_MP_", 4) == 0 && sum(p, sizeof(struct mp)) == 0)
80103a9a:	83 ec 04             	sub    $0x4,%esp
80103a9d:	8d 73 10             	lea    0x10(%ebx),%esi
80103aa0:	6a 04                	push   $0x4
80103aa2:	68 af 7b 10 80       	push   $0x80107baf
80103aa7:	53                   	push   %ebx
80103aa8:	e8 f3 13 00 00       	call   80104ea0 <memcmp>
80103aad:	83 c4 10             	add    $0x10,%esp
80103ab0:	85 c0                	test   %eax,%eax
80103ab2:	75 dc                	jne    80103a90 <mpinit+0x190>
80103ab4:	89 da                	mov    %ebx,%edx
80103ab6:	66 90                	xchg   %ax,%ax
80103ab8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80103abf:	00 
    sum += addr[i];
80103ac0:	0f b6 0a             	movzbl (%edx),%ecx
  for(i=0; i<len; i++)
80103ac3:	83 c2 01             	add    $0x1,%edx
    sum += addr[i];
80103ac6:	01 c8                	add    %ecx,%eax
  for(i=0; i<len; i++)
80103ac8:	39 d6                	cmp    %edx,%esi
80103aca:	75 f4                	jne    80103ac0 <mpinit+0x1c0>
    if(memcmp(p, "_MP_", 4) == 0 && sum(p, sizeof(struct mp)) == 0)
80103acc:	84 c0                	test   %al,%al
80103ace:	75 c0                	jne    80103a90 <mpinit+0x190>
80103ad0:	e9 7b fe ff ff       	jmp    80103950 <mpinit+0x50>
80103ad5:	66 90                	xchg   %ax,%ax
80103ad7:	66 90                	xchg   %ax,%ax
80103ad9:	66 90                	xchg   %ax,%ax
80103adb:	66 90                	xchg   %ax,%ax
80103add:	66 90                	xchg   %ax,%ax
80103adf:	90                   	nop

80103ae0 <picinit>:
80103ae0:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
80103ae5:	ba 21 00 00 00       	mov    $0x21,%edx
80103aea:	ee                   	out    %al,(%dx)
80103aeb:	ba a1 00 00 00       	mov    $0xa1,%edx
80103af0:	ee                   	out    %al,(%dx)
picinit(void)
{
  // mask all interrupts
  outb(IO_PIC1+1, 0xFF);
  outb(IO_PIC2+1, 0xFF);
}
80103af1:	c3                   	ret
80103af2:	66 90                	xchg   %ax,%ax
80103af4:	66 90                	xchg   %ax,%ax
80103af6:	66 90                	xchg   %ax,%ax
80103af8:	66 90                	xchg   %ax,%ax
80103afa:	66 90                	xchg   %ax,%ax
80103afc:	66 90                	xchg   %ax,%ax
80103afe:	66 90                	xchg   %ax,%ax

80103b00 <pipealloc>:
  int writeopen;  // write fd is still open
};

int
pipealloc(struct file **f0, struct file **f1)
{
80103b00:	55                   	push   %ebp
80103b01:	89 e5                	mov    %esp,%ebp
80103b03:	57                   	push   %edi
80103b04:	56                   	push   %esi
80103b05:	53                   	push   %ebx
80103b06:	83 ec 0c             	sub    $0xc,%esp
80103b09:	8b 75 08             	mov    0x8(%ebp),%esi
80103b0c:	8b 7d 0c             	mov    0xc(%ebp),%edi
  struct pipe *p;

  p = 0;
  *f0 = *f1 = 0;
80103b0f:	c7 07 00 00 00 00    	movl   $0x0,(%edi)
80103b15:	c7 06 00 00 00 00    	movl   $0x0,(%esi)
  if((*f0 = filealloc()) == 0 || (*f1 = filealloc()) == 0)
80103b1b:	e8 00 d9 ff ff       	call   80101420 <filealloc>
80103b20:	89 06                	mov    %eax,(%esi)
80103b22:	85 c0                	test   %eax,%eax
80103b24:	0f 84 a5 00 00 00    	je     80103bcf <pipealloc+0xcf>
80103b2a:	e8 f1 d8 ff ff       	call   80101420 <filealloc>
80103b2f:	89 07                	mov    %eax,(%edi)
80103b31:	85 c0                	test   %eax,%eax
80103b33:	0f 84 84 00 00 00    	je     80103bbd <pipealloc+0xbd>
    goto bad;
  if((p = (struct pipe*)kalloc()) == 0)
80103b39:	e8 d2 f1 ff ff       	call   80102d10 <kalloc>
80103b3e:	89 c3                	mov    %eax,%ebx
80103b40:	85 c0                	test   %eax,%eax
80103b42:	0f 84 a0 00 00 00    	je     80103be8 <pipealloc+0xe8>
    goto bad;
  p->readopen = 1;
80103b48:	c7 80 3c 02 00 00 01 	movl   $0x1,0x23c(%eax)
80103b4f:	00 00 00 
  p->writeopen = 1;
  p->nwrite = 0;
  p->nread = 0;
  initlock(&p->lock, "pipe");
80103b52:	83 ec 08             	sub    $0x8,%esp
  p->writeopen = 1;
80103b55:	c7 80 40 02 00 00 01 	movl   $0x1,0x240(%eax)
80103b5c:	00 00 00 
  p->nwrite = 0;
80103b5f:	c7 80 38 02 00 00 00 	movl   $0x0,0x238(%eax)
80103b66:	00 00 00 
  p->nread = 0;
80103b69:	c7 80 34 02 00 00 00 	movl   $0x0,0x234(%eax)
80103b70:	00 00 00 
  initlock(&p->lock, "pipe");
80103b73:	68 d1 7b 10 80       	push   $0x80107bd1
80103b78:	50                   	push   %eax
80103b79:	e8 a2 0f 00 00       	call   80104b20 <initlock>
  (*f0)->type = FD_PIPE;
80103b7e:	8b 06                	mov    (%esi),%eax
  (*f0)->pipe = p;
  (*f1)->type = FD_PIPE;
  (*f1)->readable = 0;
  (*f1)->writable = 1;
  (*f1)->pipe = p;
  return 0;
80103b80:	83 c4 10             	add    $0x10,%esp
  (*f0)->type = FD_PIPE;
80103b83:	c7 00 01 00 00 00    	movl   $0x1,(%eax)
  (*f0)->readable = 1;
80103b89:	8b 06                	mov    (%esi),%eax
80103b8b:	c6 40 08 01          	movb   $0x1,0x8(%eax)
  (*f0)->writable = 0;
80103b8f:	8b 06                	mov    (%esi),%eax
80103b91:	c6 40 09 00          	movb   $0x0,0x9(%eax)
  (*f0)->pipe = p;
80103b95:	8b 06                	mov    (%esi),%eax
80103b97:	89 58 0c             	mov    %ebx,0xc(%eax)
  (*f1)->type = FD_PIPE;
80103b9a:	8b 07                	mov    (%edi),%eax
80103b9c:	c7 00 01 00 00 00    	movl   $0x1,(%eax)
  (*f1)->readable = 0;
80103ba2:	8b 07                	mov    (%edi),%eax
80103ba4:	c6 40 08 00          	movb   $0x0,0x8(%eax)
  (*f1)->writable = 1;
80103ba8:	8b 07                	mov    (%edi),%eax
80103baa:	c6 40 09 01          	movb   $0x1,0x9(%eax)
  (*f1)->pipe = p;
80103bae:	8b 07                	mov    (%edi),%eax
80103bb0:	89 58 0c             	mov    %ebx,0xc(%eax)
  return 0;
80103bb3:	31 c0                	xor    %eax,%eax
  if(*f0)
    fileclose(*f0);
  if(*f1)
    fileclose(*f1);
  return -1;
}
80103bb5:	8d 65 f4             	lea    -0xc(%ebp),%esp
80103bb8:	5b                   	pop    %ebx
80103bb9:	5e                   	pop    %esi
80103bba:	5f                   	pop    %edi
80103bbb:	5d                   	pop    %ebp
80103bbc:	c3                   	ret
  if(*f0)
80103bbd:	8b 06                	mov    (%esi),%eax
80103bbf:	85 c0                	test   %eax,%eax
80103bc1:	74 1e                	je     80103be1 <pipealloc+0xe1>
    fileclose(*f0);
80103bc3:	83 ec 0c             	sub    $0xc,%esp
80103bc6:	50                   	push   %eax
80103bc7:	e8 14 d9 ff ff       	call   801014e0 <fileclose>
80103bcc:	83 c4 10             	add    $0x10,%esp
  if(*f1)
80103bcf:	8b 07                	mov    (%edi),%eax
80103bd1:	85 c0                	test   %eax,%eax
80103bd3:	74 0c                	je     80103be1 <pipealloc+0xe1>
    fileclose(*f1);
80103bd5:	83 ec 0c             	sub    $0xc,%esp
80103bd8:	50                   	push   %eax
80103bd9:	e8 02 d9 ff ff       	call   801014e0 <fileclose>
80103bde:	83 c4 10             	add    $0x10,%esp
  return -1;
80103be1:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
80103be6:	eb cd                	jmp    80103bb5 <pipealloc+0xb5>
  if(*f0)
80103be8:	8b 06                	mov    (%esi),%eax
80103bea:	85 c0                	test   %eax,%eax
80103bec:	75 d5                	jne    80103bc3 <pipealloc+0xc3>
80103bee:	eb df                	jmp    80103bcf <pipealloc+0xcf>

80103bf0 <pipeclose>:

void
pipeclose(struct pipe *p, int writable)
{
80103bf0:	55                   	push   %ebp
80103bf1:	89 e5                	mov    %esp,%ebp
80103bf3:	56                   	push   %esi
80103bf4:	53                   	push   %ebx
80103bf5:	8b 5d 08             	mov    0x8(%ebp),%ebx
80103bf8:	8b 75 0c             	mov    0xc(%ebp),%esi
  acquire(&p->lock);
80103bfb:	83 ec 0c             	sub    $0xc,%esp
80103bfe:	53                   	push   %ebx
80103bff:	e8 3c 11 00 00       	call   80104d40 <acquire>
  if(writable){
80103c04:	83 c4 10             	add    $0x10,%esp
80103c07:	85 f6                	test   %esi,%esi
80103c09:	74 45                	je     80103c50 <pipeclose+0x60>
    p->writeopen = 0;
    wakeup(&p->nread);
80103c0b:	83 ec 0c             	sub    $0xc,%esp
80103c0e:	8d 83 34 02 00 00    	lea    0x234(%ebx),%eax
    p->writeopen = 0;
80103c14:	c7 83 40 02 00 00 00 	movl   $0x0,0x240(%ebx)
80103c1b:	00 00 00 
    wakeup(&p->nread);
80103c1e:	50                   	push   %eax
80103c1f:	e8 1c 0c 00 00       	call   80104840 <wakeup>
80103c24:	83 c4 10             	add    $0x10,%esp
  } else {
    p->readopen = 0;
    wakeup(&p->nwrite);
  }
  if(p->readopen == 0 && p->writeopen == 0){
80103c27:	8b 93 3c 02 00 00    	mov    0x23c(%ebx),%edx
80103c2d:	85 d2                	test   %edx,%edx
80103c2f:	75 0a                	jne    80103c3b <pipeclose+0x4b>
80103c31:	8b 83 40 02 00 00    	mov    0x240(%ebx),%eax
80103c37:	85 c0                	test   %eax,%eax
80103c39:	74 35                	je     80103c70 <pipeclose+0x80>
    release(&p->lock);
    kfree((char*)p);
  } else
    release(&p->lock);
80103c3b:	89 5d 08             	mov    %ebx,0x8(%ebp)
}
80103c3e:	8d 65 f8             	lea    -0x8(%ebp),%esp
80103c41:	5b                   	pop    %ebx
80103c42:	5e                   	pop    %esi
80103c43:	5d                   	pop    %ebp
    release(&p->lock);
80103c44:	e9 97 10 00 00       	jmp    80104ce0 <release>
80103c49:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    wakeup(&p->nwrite);
80103c50:	83 ec 0c             	sub    $0xc,%esp
80103c53:	8d 83 38 02 00 00    	lea    0x238(%ebx),%eax
    p->readopen = 0;
80103c59:	c7 83 3c 02 00 00 00 	movl   $0x0,0x23c(%ebx)
80103c60:	00 00 00 
    wakeup(&p->nwrite);
80103c63:	50                   	push   %eax
80103c64:	e8 d7 0b 00 00       	call   80104840 <wakeup>
80103c69:	83 c4 10             	add    $0x10,%esp
80103c6c:	eb b9                	jmp    80103c27 <pipeclose+0x37>
80103c6e:	66 90                	xchg   %ax,%ax
    release(&p->lock);
80103c70:	83 ec 0c             	sub    $0xc,%esp
80103c73:	53                   	push   %ebx
80103c74:	e8 67 10 00 00       	call   80104ce0 <release>
    kfree((char*)p);
80103c79:	83 c4 10             	add    $0x10,%esp
80103c7c:	89 5d 08             	mov    %ebx,0x8(%ebp)
}
80103c7f:	8d 65 f8             	lea    -0x8(%ebp),%esp
80103c82:	5b                   	pop    %ebx
80103c83:	5e                   	pop    %esi
80103c84:	5d                   	pop    %ebp
    kfree((char*)p);
80103c85:	e9 b6 ee ff ff       	jmp    80102b40 <kfree>
80103c8a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

80103c90 <pipewrite>:

//PAGEBREAK: 40
int
pipewrite(struct pipe *p, char *addr, int n)
{
80103c90:	55                   	push   %ebp
80103c91:	89 e5                	mov    %esp,%ebp
80103c93:	57                   	push   %edi
80103c94:	56                   	push   %esi
80103c95:	53                   	push   %ebx
80103c96:	83 ec 28             	sub    $0x28,%esp
80103c99:	8b 5d 08             	mov    0x8(%ebp),%ebx
80103c9c:	8b 7d 10             	mov    0x10(%ebp),%edi
  int i;

  acquire(&p->lock);
80103c9f:	53                   	push   %ebx
80103ca0:	e8 9b 10 00 00       	call   80104d40 <acquire>
  for(i = 0; i < n; i++){
80103ca5:	83 c4 10             	add    $0x10,%esp
80103ca8:	85 ff                	test   %edi,%edi
80103caa:	0f 8e cc 00 00 00    	jle    80103d7c <pipewrite+0xec>
    while(p->nwrite == p->nread + PIPESIZE){  //DOC: pipewrite-full
80103cb0:	8b 83 38 02 00 00    	mov    0x238(%ebx),%eax
80103cb6:	8b 4d 0c             	mov    0xc(%ebp),%ecx
80103cb9:	89 7d 10             	mov    %edi,0x10(%ebp)
80103cbc:	89 45 e4             	mov    %eax,-0x1c(%ebp)
80103cbf:	8d 34 39             	lea    (%ecx,%edi,1),%esi
80103cc2:	89 75 e0             	mov    %esi,-0x20(%ebp)
      if(p->readopen == 0 || myproc()->killed){
        release(&p->lock);
        return -1;
      }
      wakeup(&p->nread);
80103cc5:	8d b3 34 02 00 00    	lea    0x234(%ebx),%esi
    while(p->nwrite == p->nread + PIPESIZE){  //DOC: pipewrite-full
80103ccb:	8b 83 34 02 00 00    	mov    0x234(%ebx),%eax
      sleep(&p->nwrite, &p->lock);  //DOC: pipewrite-sleep
80103cd1:	8d bb 38 02 00 00    	lea    0x238(%ebx),%edi
    while(p->nwrite == p->nread + PIPESIZE){  //DOC: pipewrite-full
80103cd7:	8d 90 00 02 00 00    	lea    0x200(%eax),%edx
80103cdd:	39 55 e4             	cmp    %edx,-0x1c(%ebp)
80103ce0:	0f 85 b4 00 00 00    	jne    80103d9a <pipewrite+0x10a>
80103ce6:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
80103ce9:	eb 3b                	jmp    80103d26 <pipewrite+0x96>
80103ceb:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
      if(p->readopen == 0 || myproc()->killed){
80103cf0:	e8 ab 03 00 00       	call   801040a0 <myproc>
80103cf5:	8b 48 24             	mov    0x24(%eax),%ecx
80103cf8:	85 c9                	test   %ecx,%ecx
80103cfa:	75 34                	jne    80103d30 <pipewrite+0xa0>
      wakeup(&p->nread);
80103cfc:	83 ec 0c             	sub    $0xc,%esp
80103cff:	56                   	push   %esi
80103d00:	e8 3b 0b 00 00       	call   80104840 <wakeup>
      sleep(&p->nwrite, &p->lock);  //DOC: pipewrite-sleep
80103d05:	58                   	pop    %eax
80103d06:	5a                   	pop    %edx
80103d07:	53                   	push   %ebx
80103d08:	57                   	push   %edi
80103d09:	e8 72 0a 00 00       	call   80104780 <sleep>
    while(p->nwrite == p->nread + PIPESIZE){  //DOC: pipewrite-full
80103d0e:	8b 83 34 02 00 00    	mov    0x234(%ebx),%eax
80103d14:	8b 93 38 02 00 00    	mov    0x238(%ebx),%edx
80103d1a:	83 c4 10             	add    $0x10,%esp
80103d1d:	05 00 02 00 00       	add    $0x200,%eax
80103d22:	39 c2                	cmp    %eax,%edx
80103d24:	75 2a                	jne    80103d50 <pipewrite+0xc0>
      if(p->readopen == 0 || myproc()->killed){
80103d26:	8b 83 3c 02 00 00    	mov    0x23c(%ebx),%eax
80103d2c:	85 c0                	test   %eax,%eax
80103d2e:	75 c0                	jne    80103cf0 <pipewrite+0x60>
        release(&p->lock);
80103d30:	83 ec 0c             	sub    $0xc,%esp
80103d33:	53                   	push   %ebx
80103d34:	e8 a7 0f 00 00       	call   80104ce0 <release>
        return -1;
80103d39:	83 c4 10             	add    $0x10,%esp
80103d3c:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
    p->data[p->nwrite++ % PIPESIZE] = addr[i];
  }
  wakeup(&p->nread);  //DOC: pipewrite-wakeup1
  release(&p->lock);
  return n;
}
80103d41:	8d 65 f4             	lea    -0xc(%ebp),%esp
80103d44:	5b                   	pop    %ebx
80103d45:	5e                   	pop    %esi
80103d46:	5f                   	pop    %edi
80103d47:	5d                   	pop    %ebp
80103d48:	c3                   	ret
80103d49:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
80103d50:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
    p->data[p->nwrite++ % PIPESIZE] = addr[i];
80103d53:	8d 42 01             	lea    0x1(%edx),%eax
80103d56:	81 e2 ff 01 00 00    	and    $0x1ff,%edx
  for(i = 0; i < n; i++){
80103d5c:	83 c1 01             	add    $0x1,%ecx
    p->data[p->nwrite++ % PIPESIZE] = addr[i];
80103d5f:	89 83 38 02 00 00    	mov    %eax,0x238(%ebx)
80103d65:	89 45 e4             	mov    %eax,-0x1c(%ebp)
80103d68:	0f b6 41 ff          	movzbl -0x1(%ecx),%eax
80103d6c:	88 44 13 34          	mov    %al,0x34(%ebx,%edx,1)
  for(i = 0; i < n; i++){
80103d70:	3b 4d e0             	cmp    -0x20(%ebp),%ecx
80103d73:	0f 85 52 ff ff ff    	jne    80103ccb <pipewrite+0x3b>
80103d79:	8b 7d 10             	mov    0x10(%ebp),%edi
  wakeup(&p->nread);  //DOC: pipewrite-wakeup1
80103d7c:	83 ec 0c             	sub    $0xc,%esp
80103d7f:	8d 83 34 02 00 00    	lea    0x234(%ebx),%eax
80103d85:	50                   	push   %eax
80103d86:	e8 b5 0a 00 00       	call   80104840 <wakeup>
  release(&p->lock);
80103d8b:	89 1c 24             	mov    %ebx,(%esp)
80103d8e:	e8 4d 0f 00 00       	call   80104ce0 <release>
  return n;
80103d93:	83 c4 10             	add    $0x10,%esp
80103d96:	89 f8                	mov    %edi,%eax
80103d98:	eb a7                	jmp    80103d41 <pipewrite+0xb1>
    while(p->nwrite == p->nread + PIPESIZE){  //DOC: pipewrite-full
80103d9a:	8b 55 e4             	mov    -0x1c(%ebp),%edx
80103d9d:	eb b4                	jmp    80103d53 <pipewrite+0xc3>
80103d9f:	90                   	nop

80103da0 <piperead>:

int
piperead(struct pipe *p, char *addr, int n)
{
80103da0:	55                   	push   %ebp
80103da1:	89 e5                	mov    %esp,%ebp
80103da3:	57                   	push   %edi
80103da4:	56                   	push   %esi
80103da5:	53                   	push   %ebx
80103da6:	83 ec 18             	sub    $0x18,%esp
80103da9:	8b 75 08             	mov    0x8(%ebp),%esi
80103dac:	8b 7d 0c             	mov    0xc(%ebp),%edi
  int i;

  acquire(&p->lock);
80103daf:	56                   	push   %esi
80103db0:	8d 9e 34 02 00 00    	lea    0x234(%esi),%ebx
80103db6:	e8 85 0f 00 00       	call   80104d40 <acquire>
  while(p->nread == p->nwrite && p->writeopen){  //DOC: pipe-empty
80103dbb:	8b 86 34 02 00 00    	mov    0x234(%esi),%eax
80103dc1:	83 c4 10             	add    $0x10,%esp
80103dc4:	3b 86 38 02 00 00    	cmp    0x238(%esi),%eax
80103dca:	74 2f                	je     80103dfb <piperead+0x5b>
80103dcc:	eb 37                	jmp    80103e05 <piperead+0x65>
80103dce:	66 90                	xchg   %ax,%ax
    if(myproc()->killed){
80103dd0:	e8 cb 02 00 00       	call   801040a0 <myproc>
80103dd5:	8b 40 24             	mov    0x24(%eax),%eax
80103dd8:	85 c0                	test   %eax,%eax
80103dda:	0f 85 b0 00 00 00    	jne    80103e90 <piperead+0xf0>
      release(&p->lock);
      return -1;
    }
    sleep(&p->nread, &p->lock); //DOC: piperead-sleep
80103de0:	83 ec 08             	sub    $0x8,%esp
80103de3:	56                   	push   %esi
80103de4:	53                   	push   %ebx
80103de5:	e8 96 09 00 00       	call   80104780 <sleep>
  while(p->nread == p->nwrite && p->writeopen){  //DOC: pipe-empty
80103dea:	8b 86 34 02 00 00    	mov    0x234(%esi),%eax
80103df0:	83 c4 10             	add    $0x10,%esp
80103df3:	3b 86 38 02 00 00    	cmp    0x238(%esi),%eax
80103df9:	75 0a                	jne    80103e05 <piperead+0x65>
80103dfb:	8b 96 40 02 00 00    	mov    0x240(%esi),%edx
80103e01:	85 d2                	test   %edx,%edx
80103e03:	75 cb                	jne    80103dd0 <piperead+0x30>
  }
  for(i = 0; i < n; i++){  //DOC: piperead-copy
80103e05:	8b 4d 10             	mov    0x10(%ebp),%ecx
80103e08:	31 db                	xor    %ebx,%ebx
80103e0a:	85 c9                	test   %ecx,%ecx
80103e0c:	7f 56                	jg     80103e64 <piperead+0xc4>
80103e0e:	eb 5c                	jmp    80103e6c <piperead+0xcc>
80103e10:	eb 2e                	jmp    80103e40 <piperead+0xa0>
80103e12:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
80103e18:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80103e1f:	00 
80103e20:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80103e27:	00 
80103e28:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80103e2f:	00 
80103e30:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80103e37:	00 
80103e38:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80103e3f:	00 
    if(p->nread == p->nwrite)
      break;
    addr[i] = p->data[p->nread++ % PIPESIZE];
80103e40:	8d 48 01             	lea    0x1(%eax),%ecx
80103e43:	25 ff 01 00 00       	and    $0x1ff,%eax
80103e48:	89 8e 34 02 00 00    	mov    %ecx,0x234(%esi)
80103e4e:	0f b6 44 06 34       	movzbl 0x34(%esi,%eax,1),%eax
80103e53:	88 04 1f             	mov    %al,(%edi,%ebx,1)
  for(i = 0; i < n; i++){  //DOC: piperead-copy
80103e56:	83 c3 01             	add    $0x1,%ebx
80103e59:	39 5d 10             	cmp    %ebx,0x10(%ebp)
80103e5c:	74 0e                	je     80103e6c <piperead+0xcc>
80103e5e:	8b 86 34 02 00 00    	mov    0x234(%esi),%eax
    if(p->nread == p->nwrite)
80103e64:	3b 86 38 02 00 00    	cmp    0x238(%esi),%eax
80103e6a:	75 d4                	jne    80103e40 <piperead+0xa0>
  }
  wakeup(&p->nwrite);  //DOC: piperead-wakeup
80103e6c:	83 ec 0c             	sub    $0xc,%esp
80103e6f:	8d 86 38 02 00 00    	lea    0x238(%esi),%eax
80103e75:	50                   	push   %eax
80103e76:	e8 c5 09 00 00       	call   80104840 <wakeup>
  release(&p->lock);
80103e7b:	89 34 24             	mov    %esi,(%esp)
80103e7e:	e8 5d 0e 00 00       	call   80104ce0 <release>
  return i;
80103e83:	83 c4 10             	add    $0x10,%esp
}
80103e86:	8d 65 f4             	lea    -0xc(%ebp),%esp
80103e89:	89 d8                	mov    %ebx,%eax
80103e8b:	5b                   	pop    %ebx
80103e8c:	5e                   	pop    %esi
80103e8d:	5f                   	pop    %edi
80103e8e:	5d                   	pop    %ebp
80103e8f:	c3                   	ret
      release(&p->lock);
80103e90:	83 ec 0c             	sub    $0xc,%esp
      return -1;
80103e93:	bb ff ff ff ff       	mov    $0xffffffff,%ebx
      release(&p->lock);
80103e98:	56                   	push   %esi
80103e99:	e8 42 0e 00 00       	call   80104ce0 <release>
      return -1;
80103e9e:	83 c4 10             	add    $0x10,%esp
}
80103ea1:	8d 65 f4             	lea    -0xc(%ebp),%esp
80103ea4:	89 d8                	mov    %ebx,%eax
80103ea6:	5b                   	pop    %ebx
80103ea7:	5e                   	pop    %esi
80103ea8:	5f                   	pop    %edi
80103ea9:	5d                   	pop    %ebp
80103eaa:	c3                   	ret
80103eab:	66 90                	xchg   %ax,%ax
80103ead:	66 90                	xchg   %ax,%ax
80103eaf:	66 90                	xchg   %ax,%ax
80103eb1:	66 90                	xchg   %ax,%ax
80103eb3:	66 90                	xchg   %ax,%ax
80103eb5:	66 90                	xchg   %ax,%ax
80103eb7:	66 90                	xchg   %ax,%ax
80103eb9:	66 90                	xchg   %ax,%ax
80103ebb:	66 90                	xchg   %ax,%ax
80103ebd:	66 90                	xchg   %ax,%ax
80103ebf:	90                   	nop

80103ec0 <allocproc>:
// If found, change state to EMBRYO and initialize
// state required to run in the kernel.
// Otherwise return 0.
static struct proc*
allocproc(void)
{
80103ec0:	55                   	push   %ebp
80103ec1:	89 e5                	mov    %esp,%ebp
80103ec3:	53                   	push   %ebx
  struct proc *p;
  char *sp;

  acquire(&ptable.lock);

  for(p = ptable.proc; p < &ptable.proc[NPROC]; p++)
80103ec4:	bb 54 2d 11 80       	mov    $0x80112d54,%ebx
{
80103ec9:	83 ec 10             	sub    $0x10,%esp
  acquire(&ptable.lock);
80103ecc:	68 20 2d 11 80       	push   $0x80112d20
80103ed1:	e8 6a 0e 00 00       	call   80104d40 <acquire>
80103ed6:	83 c4 10             	add    $0x10,%esp
80103ed9:	eb 10                	jmp    80103eeb <allocproc+0x2b>
80103edb:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  for(p = ptable.proc; p < &ptable.proc[NPROC]; p++)
80103ee0:	83 c3 7c             	add    $0x7c,%ebx
80103ee3:	81 fb 54 4c 11 80    	cmp    $0x80114c54,%ebx
80103ee9:	74 75                	je     80103f60 <allocproc+0xa0>
    if(p->state == UNUSED)
80103eeb:	8b 43 0c             	mov    0xc(%ebx),%eax
80103eee:	85 c0                	test   %eax,%eax
80103ef0:	75 ee                	jne    80103ee0 <allocproc+0x20>
  release(&ptable.lock);
  return 0;

found:
  p->state = EMBRYO;
  p->pid = nextpid++;
80103ef2:	a1 04 b0 10 80       	mov    0x8010b004,%eax

  release(&ptable.lock);
80103ef7:	83 ec 0c             	sub    $0xc,%esp
  p->state = EMBRYO;
80103efa:	c7 43 0c 01 00 00 00 	movl   $0x1,0xc(%ebx)
  p->pid = nextpid++;
80103f01:	89 43 10             	mov    %eax,0x10(%ebx)
80103f04:	8d 50 01             	lea    0x1(%eax),%edx
  release(&ptable.lock);
80103f07:	68 20 2d 11 80       	push   $0x80112d20
  p->pid = nextpid++;
80103f0c:	89 15 04 b0 10 80    	mov    %edx,0x8010b004
  release(&ptable.lock);
80103f12:	e8 c9 0d 00 00       	call   80104ce0 <release>

  // Allocate kernel stack.
  if((p->kstack = kalloc()) == 0){
80103f17:	e8 f4 ed ff ff       	call   80102d10 <kalloc>
80103f1c:	83 c4 10             	add    $0x10,%esp
80103f1f:	89 43 08             	mov    %eax,0x8(%ebx)
80103f22:	85 c0                	test   %eax,%eax
80103f24:	74 53                	je     80103f79 <allocproc+0xb9>
    return 0;
  }
  sp = p->kstack + KSTACKSIZE;

  // Leave room for trap frame.
  sp -= sizeof *p->tf;
80103f26:	8d 90 b4 0f 00 00    	lea    0xfb4(%eax),%edx
  sp -= 4;
  *(uint*)sp = (uint)trapret;

  sp -= sizeof *p->context;
  p->context = (struct context*)sp;
  memset(p->context, 0, sizeof *p->context);
80103f2c:	83 ec 04             	sub    $0x4,%esp
  sp -= sizeof *p->context;
80103f2f:	05 9c 0f 00 00       	add    $0xf9c,%eax
  sp -= sizeof *p->tf;
80103f34:	89 53 18             	mov    %edx,0x18(%ebx)
  *(uint*)sp = (uint)trapret;
80103f37:	c7 40 14 22 60 10 80 	movl   $0x80106022,0x14(%eax)
  p->context = (struct context*)sp;
80103f3e:	89 43 1c             	mov    %eax,0x1c(%ebx)
  memset(p->context, 0, sizeof *p->context);
80103f41:	6a 14                	push   $0x14
80103f43:	6a 00                	push   $0x0
80103f45:	50                   	push   %eax
80103f46:	e8 15 0f 00 00       	call   80104e60 <memset>
  p->context->eip = (uint)forkret;
80103f4b:	8b 43 1c             	mov    0x1c(%ebx),%eax

  return p;
80103f4e:	83 c4 10             	add    $0x10,%esp
  p->context->eip = (uint)forkret;
80103f51:	c7 40 10 90 3f 10 80 	movl   $0x80103f90,0x10(%eax)
}
80103f58:	89 d8                	mov    %ebx,%eax
80103f5a:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80103f5d:	c9                   	leave
80103f5e:	c3                   	ret
80103f5f:	90                   	nop
  release(&ptable.lock);
80103f60:	83 ec 0c             	sub    $0xc,%esp
  return 0;
80103f63:	31 db                	xor    %ebx,%ebx
  release(&ptable.lock);
80103f65:	68 20 2d 11 80       	push   $0x80112d20
80103f6a:	e8 71 0d 00 00       	call   80104ce0 <release>
  return 0;
80103f6f:	83 c4 10             	add    $0x10,%esp
}
80103f72:	89 d8                	mov    %ebx,%eax
80103f74:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80103f77:	c9                   	leave
80103f78:	c3                   	ret
    p->state = UNUSED;
80103f79:	c7 43 0c 00 00 00 00 	movl   $0x0,0xc(%ebx)
  return 0;
80103f80:	31 db                	xor    %ebx,%ebx
80103f82:	eb ee                	jmp    80103f72 <allocproc+0xb2>
80103f84:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
80103f88:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80103f8f:	00 

80103f90 <forkret>:

// A fork child's very first scheduling by scheduler()
// will swtch here.  "Return" to user space.
void
forkret(void)
{
80103f90:	55                   	push   %ebp
80103f91:	89 e5                	mov    %esp,%ebp
80103f93:	83 ec 14             	sub    $0x14,%esp
  static int first = 1;
  // Still holding ptable.lock from scheduler.
  release(&ptable.lock);
80103f96:	68 20 2d 11 80       	push   $0x80112d20
80103f9b:	e8 40 0d 00 00       	call   80104ce0 <release>

  if (first) {
80103fa0:	a1 00 b0 10 80       	mov    0x8010b000,%eax
80103fa5:	83 c4 10             	add    $0x10,%esp
80103fa8:	85 c0                	test   %eax,%eax
80103faa:	75 04                	jne    80103fb0 <forkret+0x20>
    iinit(ROOTDEV);
    initlog(ROOTDEV);
  }

  // Return to "caller", actually trapret (see allocproc).
}
80103fac:	c9                   	leave
80103fad:	c3                   	ret
80103fae:	66 90                	xchg   %ax,%ax
    first = 0;
80103fb0:	c7 05 00 b0 10 80 00 	movl   $0x0,0x8010b000
80103fb7:	00 00 00 
    iinit(ROOTDEV);
80103fba:	83 ec 0c             	sub    $0xc,%esp
80103fbd:	6a 01                	push   $0x1
80103fbf:	e8 dc db ff ff       	call   80101ba0 <iinit>
    initlog(ROOTDEV);
80103fc4:	c7 04 24 01 00 00 00 	movl   $0x1,(%esp)
80103fcb:	e8 e0 f3 ff ff       	call   801033b0 <initlog>
}
80103fd0:	83 c4 10             	add    $0x10,%esp
80103fd3:	c9                   	leave
80103fd4:	c3                   	ret
80103fd5:	8d 76 00             	lea    0x0(%esi),%esi
80103fd8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80103fdf:	00 

80103fe0 <pinit>:
{
80103fe0:	55                   	push   %ebp
80103fe1:	89 e5                	mov    %esp,%ebp
80103fe3:	83 ec 10             	sub    $0x10,%esp
  initlock(&ptable.lock, "ptable");
80103fe6:	68 d6 7b 10 80       	push   $0x80107bd6
80103feb:	68 20 2d 11 80       	push   $0x80112d20
80103ff0:	e8 2b 0b 00 00       	call   80104b20 <initlock>
}
80103ff5:	83 c4 10             	add    $0x10,%esp
80103ff8:	c9                   	leave
80103ff9:	c3                   	ret
80103ffa:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

80104000 <mycpu>:
{
80104000:	55                   	push   %ebp
80104001:	89 e5                	mov    %esp,%ebp
80104003:	56                   	push   %esi
80104004:	53                   	push   %ebx
  asm volatile("pushfl; popl %0" : "=r" (eflags));
80104005:	9c                   	pushf
80104006:	58                   	pop    %eax
  if(readeflags()&FL_IF)
80104007:	f6 c4 02             	test   $0x2,%ah
8010400a:	75 65                	jne    80104071 <mycpu+0x71>
  apicid = lapicid();
8010400c:	e8 6f ef ff ff       	call   80102f80 <lapicid>
  for (i = 0; i < ncpu; ++i) {
80104011:	8b 1d 84 27 11 80    	mov    0x80112784,%ebx
  apicid = lapicid();
80104017:	89 c6                	mov    %eax,%esi
  for (i = 0; i < ncpu; ++i) {
80104019:	85 db                	test   %ebx,%ebx
8010401b:	7e 47                	jle    80104064 <mycpu+0x64>
8010401d:	31 d2                	xor    %edx,%edx
8010401f:	eb 26                	jmp    80104047 <mycpu+0x47>
80104021:	eb 1d                	jmp    80104040 <mycpu+0x40>
80104023:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
80104028:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010402f:	00 
80104030:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80104037:	00 
80104038:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010403f:	00 
80104040:	83 c2 01             	add    $0x1,%edx
80104043:	39 da                	cmp    %ebx,%edx
80104045:	74 1d                	je     80104064 <mycpu+0x64>
    if (cpus[i].apicid == apicid)
80104047:	69 c2 b0 00 00 00    	imul   $0xb0,%edx,%eax
8010404d:	0f b6 88 a0 27 11 80 	movzbl -0x7feed860(%eax),%ecx
80104054:	39 f1                	cmp    %esi,%ecx
80104056:	75 e8                	jne    80104040 <mycpu+0x40>
}
80104058:	8d 65 f8             	lea    -0x8(%ebp),%esp
      return &cpus[i];
8010405b:	05 a0 27 11 80       	add    $0x801127a0,%eax
}
80104060:	5b                   	pop    %ebx
80104061:	5e                   	pop    %esi
80104062:	5d                   	pop    %ebp
80104063:	c3                   	ret
  panic("unknown apicid\n");
80104064:	83 ec 0c             	sub    $0xc,%esp
80104067:	68 dd 7b 10 80       	push   $0x80107bdd
8010406c:	e8 0f c4 ff ff       	call   80100480 <panic>
    panic("mycpu called with interrupts enabled\n");
80104071:	83 ec 0c             	sub    $0xc,%esp
80104074:	68 60 7f 10 80       	push   $0x80107f60
80104079:	e8 02 c4 ff ff       	call   80100480 <panic>
8010407e:	66 90                	xchg   %ax,%ax

80104080 <cpuid>:
cpuid() {
80104080:	55                   	push   %ebp
80104081:	89 e5                	mov    %esp,%ebp
80104083:	83 ec 08             	sub    $0x8,%esp
  return mycpu()-cpus;
80104086:	e8 75 ff ff ff       	call   80104000 <mycpu>
}
8010408b:	c9                   	leave
  return mycpu()-cpus;
8010408c:	2d a0 27 11 80       	sub    $0x801127a0,%eax
80104091:	c1 f8 04             	sar    $0x4,%eax
80104094:	69 c0 a3 8b 2e ba    	imul   $0xba2e8ba3,%eax,%eax
}
8010409a:	c3                   	ret
8010409b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

801040a0 <myproc>:
myproc(void) {
801040a0:	55                   	push   %ebp
801040a1:	89 e5                	mov    %esp,%ebp
801040a3:	53                   	push   %ebx
801040a4:	83 ec 04             	sub    $0x4,%esp
  pushcli();
801040a7:	e8 34 0b 00 00       	call   80104be0 <pushcli>
  c = mycpu();
801040ac:	e8 4f ff ff ff       	call   80104000 <mycpu>
  p = c->proc;
801040b1:	8b 98 ac 00 00 00    	mov    0xac(%eax),%ebx
  popcli();
801040b7:	e8 74 0b 00 00       	call   80104c30 <popcli>
}
801040bc:	89 d8                	mov    %ebx,%eax
801040be:	8b 5d fc             	mov    -0x4(%ebp),%ebx
801040c1:	c9                   	leave
801040c2:	c3                   	ret
801040c3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
801040c8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801040cf:	00 

801040d0 <userinit>:
{
801040d0:	55                   	push   %ebp
801040d1:	89 e5                	mov    %esp,%ebp
801040d3:	53                   	push   %ebx
801040d4:	83 ec 04             	sub    $0x4,%esp
  p = allocproc();
801040d7:	e8 e4 fd ff ff       	call   80103ec0 <allocproc>
801040dc:	89 c3                	mov    %eax,%ebx
  initproc = p;
801040de:	a3 54 4c 11 80       	mov    %eax,0x80114c54
  if((p->pgdir = setupkvm()) == 0)
801040e3:	e8 58 35 00 00       	call   80107640 <setupkvm>
801040e8:	89 43 04             	mov    %eax,0x4(%ebx)
801040eb:	85 c0                	test   %eax,%eax
801040ed:	0f 84 bd 00 00 00    	je     801041b0 <userinit+0xe0>
  inituvm(p->pgdir, _binary_initcode_start, (int)_binary_initcode_size);
801040f3:	83 ec 04             	sub    $0x4,%esp
801040f6:	68 2c 00 00 00       	push   $0x2c
801040fb:	68 60 b4 10 80       	push   $0x8010b460
80104100:	50                   	push   %eax
80104101:	e8 1a 32 00 00       	call   80107320 <inituvm>
  memset(p->tf, 0, sizeof(*p->tf));
80104106:	83 c4 0c             	add    $0xc,%esp
  p->sz = PGSIZE;
80104109:	c7 03 00 10 00 00    	movl   $0x1000,(%ebx)
  memset(p->tf, 0, sizeof(*p->tf));
8010410f:	6a 4c                	push   $0x4c
80104111:	6a 00                	push   $0x0
80104113:	ff 73 18             	push   0x18(%ebx)
80104116:	e8 45 0d 00 00       	call   80104e60 <memset>
  p->tf->cs = (SEG_UCODE << 3) | DPL_USER;
8010411b:	8b 43 18             	mov    0x18(%ebx),%eax
8010411e:	ba 1b 00 00 00       	mov    $0x1b,%edx
  safestrcpy(p->name, "initcode", sizeof(p->name));
80104123:	83 c4 0c             	add    $0xc,%esp
  p->tf->ds = (SEG_UDATA << 3) | DPL_USER;
80104126:	b9 23 00 00 00       	mov    $0x23,%ecx
  p->tf->cs = (SEG_UCODE << 3) | DPL_USER;
8010412b:	66 89 50 3c          	mov    %dx,0x3c(%eax)
  p->tf->ds = (SEG_UDATA << 3) | DPL_USER;
8010412f:	8b 43 18             	mov    0x18(%ebx),%eax
80104132:	66 89 48 2c          	mov    %cx,0x2c(%eax)
  p->tf->es = p->tf->ds;
80104136:	8b 43 18             	mov    0x18(%ebx),%eax
80104139:	0f b7 50 2c          	movzwl 0x2c(%eax),%edx
8010413d:	66 89 50 28          	mov    %dx,0x28(%eax)
  p->tf->ss = p->tf->ds;
80104141:	8b 43 18             	mov    0x18(%ebx),%eax
80104144:	0f b7 50 2c          	movzwl 0x2c(%eax),%edx
80104148:	66 89 50 48          	mov    %dx,0x48(%eax)
  p->tf->eflags = FL_IF;
8010414c:	8b 43 18             	mov    0x18(%ebx),%eax
8010414f:	c7 40 40 00 02 00 00 	movl   $0x200,0x40(%eax)
  p->tf->esp = PGSIZE;
80104156:	8b 43 18             	mov    0x18(%ebx),%eax
80104159:	c7 40 44 00 10 00 00 	movl   $0x1000,0x44(%eax)
  p->tf->eip = 0;  // beginning of initcode.S
80104160:	8b 43 18             	mov    0x18(%ebx),%eax
80104163:	c7 40 38 00 00 00 00 	movl   $0x0,0x38(%eax)
  safestrcpy(p->name, "initcode", sizeof(p->name));
8010416a:	8d 43 6c             	lea    0x6c(%ebx),%eax
8010416d:	6a 10                	push   $0x10
8010416f:	68 06 7c 10 80       	push   $0x80107c06
80104174:	50                   	push   %eax
80104175:	e8 96 0e 00 00       	call   80105010 <safestrcpy>
  p->cwd = namei("/");
8010417a:	c7 04 24 0f 7c 10 80 	movl   $0x80107c0f,(%esp)
80104181:	e8 6a e5 ff ff       	call   801026f0 <namei>
80104186:	89 43 68             	mov    %eax,0x68(%ebx)
  acquire(&ptable.lock);
80104189:	c7 04 24 20 2d 11 80 	movl   $0x80112d20,(%esp)
80104190:	e8 ab 0b 00 00       	call   80104d40 <acquire>
  p->state = RUNNABLE;
80104195:	c7 43 0c 03 00 00 00 	movl   $0x3,0xc(%ebx)
  release(&ptable.lock);
8010419c:	c7 04 24 20 2d 11 80 	movl   $0x80112d20,(%esp)
801041a3:	e8 38 0b 00 00       	call   80104ce0 <release>
}
801041a8:	8b 5d fc             	mov    -0x4(%ebp),%ebx
801041ab:	83 c4 10             	add    $0x10,%esp
801041ae:	c9                   	leave
801041af:	c3                   	ret
    panic("userinit: out of memory?");
801041b0:	83 ec 0c             	sub    $0xc,%esp
801041b3:	68 ed 7b 10 80       	push   $0x80107bed
801041b8:	e8 c3 c2 ff ff       	call   80100480 <panic>
801041bd:	8d 76 00             	lea    0x0(%esi),%esi

801041c0 <growproc>:
{
801041c0:	55                   	push   %ebp
801041c1:	89 e5                	mov    %esp,%ebp
801041c3:	53                   	push   %ebx
801041c4:	83 ec 04             	sub    $0x4,%esp
  pushcli();
801041c7:	e8 14 0a 00 00       	call   80104be0 <pushcli>
  c = mycpu();
801041cc:	e8 2f fe ff ff       	call   80104000 <mycpu>
  p = c->proc;
801041d1:	8b 98 ac 00 00 00    	mov    0xac(%eax),%ebx
  popcli();
801041d7:	e8 54 0a 00 00       	call   80104c30 <popcli>
  if(n > 0){
801041dc:	8b 55 08             	mov    0x8(%ebp),%edx
  sz = curproc->sz;
801041df:	8b 03                	mov    (%ebx),%eax
  if(n > 0){
801041e1:	85 d2                	test   %edx,%edx
801041e3:	7f 1b                	jg     80104200 <growproc+0x40>
  } else if(n < 0){
801041e5:	75 39                	jne    80104220 <growproc+0x60>
  switchuvm(curproc);
801041e7:	83 ec 0c             	sub    $0xc,%esp
  curproc->sz = sz;
801041ea:	89 03                	mov    %eax,(%ebx)
  switchuvm(curproc);
801041ec:	53                   	push   %ebx
801041ed:	e8 1e 30 00 00       	call   80107210 <switchuvm>
  return 0;
801041f2:	83 c4 10             	add    $0x10,%esp
801041f5:	31 c0                	xor    %eax,%eax
}
801041f7:	8b 5d fc             	mov    -0x4(%ebp),%ebx
801041fa:	c9                   	leave
801041fb:	c3                   	ret
801041fc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    if((sz = allocuvm(curproc->pgdir, sz, sz + n)) == 0)
80104200:	8b 55 08             	mov    0x8(%ebp),%edx
80104203:	83 ec 04             	sub    $0x4,%esp
80104206:	01 c2                	add    %eax,%edx
80104208:	52                   	push   %edx
80104209:	50                   	push   %eax
8010420a:	ff 73 04             	push   0x4(%ebx)
8010420d:	e8 5e 32 00 00       	call   80107470 <allocuvm>
80104212:	83 c4 10             	add    $0x10,%esp
80104215:	85 c0                	test   %eax,%eax
80104217:	75 ce                	jne    801041e7 <growproc+0x27>
      return -1;
80104219:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
8010421e:	eb d7                	jmp    801041f7 <growproc+0x37>
    if((sz = deallocuvm(curproc->pgdir, sz, sz + n)) == 0)
80104220:	8b 55 08             	mov    0x8(%ebp),%edx
80104223:	83 ec 04             	sub    $0x4,%esp
80104226:	01 c2                	add    %eax,%edx
80104228:	52                   	push   %edx
80104229:	50                   	push   %eax
8010422a:	ff 73 04             	push   0x4(%ebx)
8010422d:	e8 5e 33 00 00       	call   80107590 <deallocuvm>
80104232:	83 c4 10             	add    $0x10,%esp
80104235:	85 c0                	test   %eax,%eax
80104237:	75 ae                	jne    801041e7 <growproc+0x27>
80104239:	eb de                	jmp    80104219 <growproc+0x59>
8010423b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

80104240 <fork>:
{
80104240:	55                   	push   %ebp
80104241:	89 e5                	mov    %esp,%ebp
80104243:	57                   	push   %edi
80104244:	56                   	push   %esi
80104245:	53                   	push   %ebx
80104246:	83 ec 1c             	sub    $0x1c,%esp
  pushcli();
80104249:	e8 92 09 00 00       	call   80104be0 <pushcli>
  c = mycpu();
8010424e:	e8 ad fd ff ff       	call   80104000 <mycpu>
  p = c->proc;
80104253:	8b 98 ac 00 00 00    	mov    0xac(%eax),%ebx
  popcli();
80104259:	e8 d2 09 00 00       	call   80104c30 <popcli>
  if((np = allocproc()) == 0){
8010425e:	e8 5d fc ff ff       	call   80103ec0 <allocproc>
80104263:	89 45 e4             	mov    %eax,-0x1c(%ebp)
80104266:	85 c0                	test   %eax,%eax
80104268:	0f 84 d6 00 00 00    	je     80104344 <fork+0x104>
  if((np->pgdir = copyuvm(curproc->pgdir, curproc->sz)) == 0){
8010426e:	83 ec 08             	sub    $0x8,%esp
80104271:	ff 33                	push   (%ebx)
80104273:	89 c7                	mov    %eax,%edi
80104275:	ff 73 04             	push   0x4(%ebx)
80104278:	e8 b3 34 00 00       	call   80107730 <copyuvm>
8010427d:	83 c4 10             	add    $0x10,%esp
80104280:	89 47 04             	mov    %eax,0x4(%edi)
80104283:	85 c0                	test   %eax,%eax
80104285:	0f 84 9a 00 00 00    	je     80104325 <fork+0xe5>
  np->sz = curproc->sz;
8010428b:	8b 03                	mov    (%ebx),%eax
8010428d:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
80104290:	89 01                	mov    %eax,(%ecx)
  *np->tf = *curproc->tf;
80104292:	8b 79 18             	mov    0x18(%ecx),%edi
  np->parent = curproc;
80104295:	89 c8                	mov    %ecx,%eax
80104297:	89 59 14             	mov    %ebx,0x14(%ecx)
  *np->tf = *curproc->tf;
8010429a:	b9 13 00 00 00       	mov    $0x13,%ecx
8010429f:	8b 73 18             	mov    0x18(%ebx),%esi
801042a2:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  for(i = 0; i < NOFILE; i++)
801042a4:	31 f6                	xor    %esi,%esi
  np->tf->eax = 0;
801042a6:	8b 40 18             	mov    0x18(%eax),%eax
801042a9:	c7 40 1c 00 00 00 00 	movl   $0x0,0x1c(%eax)
    if(curproc->ofile[i])
801042b0:	8b 44 b3 28          	mov    0x28(%ebx,%esi,4),%eax
801042b4:	85 c0                	test   %eax,%eax
801042b6:	74 13                	je     801042cb <fork+0x8b>
      np->ofile[i] = filedup(curproc->ofile[i]);
801042b8:	83 ec 0c             	sub    $0xc,%esp
801042bb:	50                   	push   %eax
801042bc:	e8 cf d1 ff ff       	call   80101490 <filedup>
801042c1:	8b 55 e4             	mov    -0x1c(%ebp),%edx
801042c4:	83 c4 10             	add    $0x10,%esp
801042c7:	89 44 b2 28          	mov    %eax,0x28(%edx,%esi,4)
  for(i = 0; i < NOFILE; i++)
801042cb:	83 c6 01             	add    $0x1,%esi
801042ce:	83 fe 10             	cmp    $0x10,%esi
801042d1:	75 dd                	jne    801042b0 <fork+0x70>
  np->cwd = idup(curproc->cwd);
801042d3:	83 ec 0c             	sub    $0xc,%esp
801042d6:	ff 73 68             	push   0x68(%ebx)
  safestrcpy(np->name, curproc->name, sizeof(curproc->name));
801042d9:	83 c3 6c             	add    $0x6c,%ebx
  np->cwd = idup(curproc->cwd);
801042dc:	e8 bf da ff ff       	call   80101da0 <idup>
801042e1:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  safestrcpy(np->name, curproc->name, sizeof(curproc->name));
801042e4:	83 c4 0c             	add    $0xc,%esp
  np->cwd = idup(curproc->cwd);
801042e7:	89 47 68             	mov    %eax,0x68(%edi)
  safestrcpy(np->name, curproc->name, sizeof(curproc->name));
801042ea:	8d 47 6c             	lea    0x6c(%edi),%eax
801042ed:	6a 10                	push   $0x10
801042ef:	53                   	push   %ebx
801042f0:	50                   	push   %eax
801042f1:	e8 1a 0d 00 00       	call   80105010 <safestrcpy>
  pid = np->pid;
801042f6:	8b 5f 10             	mov    0x10(%edi),%ebx
  acquire(&ptable.lock);
801042f9:	c7 04 24 20 2d 11 80 	movl   $0x80112d20,(%esp)
80104300:	e8 3b 0a 00 00       	call   80104d40 <acquire>
  np->state = RUNNABLE;
80104305:	c7 47 0c 03 00 00 00 	movl   $0x3,0xc(%edi)
  release(&ptable.lock);
8010430c:	c7 04 24 20 2d 11 80 	movl   $0x80112d20,(%esp)
80104313:	e8 c8 09 00 00       	call   80104ce0 <release>
  return pid;
80104318:	83 c4 10             	add    $0x10,%esp
}
8010431b:	8d 65 f4             	lea    -0xc(%ebp),%esp
8010431e:	89 d8                	mov    %ebx,%eax
80104320:	5b                   	pop    %ebx
80104321:	5e                   	pop    %esi
80104322:	5f                   	pop    %edi
80104323:	5d                   	pop    %ebp
80104324:	c3                   	ret
    kfree(np->kstack);
80104325:	8b 5d e4             	mov    -0x1c(%ebp),%ebx
80104328:	83 ec 0c             	sub    $0xc,%esp
8010432b:	ff 73 08             	push   0x8(%ebx)
8010432e:	e8 0d e8 ff ff       	call   80102b40 <kfree>
    np->kstack = 0;
80104333:	c7 43 08 00 00 00 00 	movl   $0x0,0x8(%ebx)
    return -1;
8010433a:	83 c4 10             	add    $0x10,%esp
    np->state = UNUSED;
8010433d:	c7 43 0c 00 00 00 00 	movl   $0x0,0xc(%ebx)
    return -1;
80104344:	bb ff ff ff ff       	mov    $0xffffffff,%ebx
80104349:	eb d0                	jmp    8010431b <fork+0xdb>
8010434b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

80104350 <scheduler>:
{
80104350:	55                   	push   %ebp
80104351:	89 e5                	mov    %esp,%ebp
80104353:	57                   	push   %edi
80104354:	56                   	push   %esi
80104355:	53                   	push   %ebx
80104356:	83 ec 0c             	sub    $0xc,%esp
  struct cpu *c = mycpu();
80104359:	e8 a2 fc ff ff       	call   80104000 <mycpu>
  c->proc = 0;
8010435e:	c7 80 ac 00 00 00 00 	movl   $0x0,0xac(%eax)
80104365:	00 00 00 
  struct cpu *c = mycpu();
80104368:	89 c6                	mov    %eax,%esi
  c->proc = 0;
8010436a:	8d 78 04             	lea    0x4(%eax),%edi
8010436d:	8d 76 00             	lea    0x0(%esi),%esi
  asm volatile("sti");
80104370:	fb                   	sti
    acquire(&ptable.lock);
80104371:	83 ec 0c             	sub    $0xc,%esp
    for(p = ptable.proc; p < &ptable.proc[NPROC]; p++){
80104374:	bb 54 2d 11 80       	mov    $0x80112d54,%ebx
    acquire(&ptable.lock);
80104379:	68 20 2d 11 80       	push   $0x80112d20
8010437e:	e8 bd 09 00 00       	call   80104d40 <acquire>
80104383:	83 c4 10             	add    $0x10,%esp
80104386:	66 90                	xchg   %ax,%ax
80104388:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010438f:	00 
      if(p->state != RUNNABLE)
80104390:	83 7b 0c 03          	cmpl   $0x3,0xc(%ebx)
80104394:	75 33                	jne    801043c9 <scheduler+0x79>
      switchuvm(p);
80104396:	83 ec 0c             	sub    $0xc,%esp
      c->proc = p;
80104399:	89 9e ac 00 00 00    	mov    %ebx,0xac(%esi)
      switchuvm(p);
8010439f:	53                   	push   %ebx
801043a0:	e8 6b 2e 00 00       	call   80107210 <switchuvm>
      swtch(&(c->scheduler), p->context);
801043a5:	58                   	pop    %eax
801043a6:	5a                   	pop    %edx
801043a7:	ff 73 1c             	push   0x1c(%ebx)
801043aa:	57                   	push   %edi
      p->state = RUNNING;
801043ab:	c7 43 0c 04 00 00 00 	movl   $0x4,0xc(%ebx)
      swtch(&(c->scheduler), p->context);
801043b2:	e8 c4 0c 00 00       	call   8010507b <swtch>
      switchkvm();
801043b7:	e8 44 2e 00 00       	call   80107200 <switchkvm>
      c->proc = 0;
801043bc:	83 c4 10             	add    $0x10,%esp
801043bf:	c7 86 ac 00 00 00 00 	movl   $0x0,0xac(%esi)
801043c6:	00 00 00 
    for(p = ptable.proc; p < &ptable.proc[NPROC]; p++){
801043c9:	83 c3 7c             	add    $0x7c,%ebx
801043cc:	81 fb 54 4c 11 80    	cmp    $0x80114c54,%ebx
801043d2:	75 bc                	jne    80104390 <scheduler+0x40>
    release(&ptable.lock);
801043d4:	83 ec 0c             	sub    $0xc,%esp
801043d7:	68 20 2d 11 80       	push   $0x80112d20
801043dc:	e8 ff 08 00 00       	call   80104ce0 <release>
    sti();
801043e1:	83 c4 10             	add    $0x10,%esp
801043e4:	eb 8a                	jmp    80104370 <scheduler+0x20>
801043e6:	66 90                	xchg   %ax,%ax
801043e8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801043ef:	00 

801043f0 <sched>:
{
801043f0:	55                   	push   %ebp
801043f1:	89 e5                	mov    %esp,%ebp
801043f3:	56                   	push   %esi
801043f4:	53                   	push   %ebx
  pushcli();
801043f5:	e8 e6 07 00 00       	call   80104be0 <pushcli>
  c = mycpu();
801043fa:	e8 01 fc ff ff       	call   80104000 <mycpu>
  p = c->proc;
801043ff:	8b 98 ac 00 00 00    	mov    0xac(%eax),%ebx
  popcli();
80104405:	e8 26 08 00 00       	call   80104c30 <popcli>
  if(!holding(&ptable.lock))
8010440a:	83 ec 0c             	sub    $0xc,%esp
8010440d:	68 20 2d 11 80       	push   $0x80112d20
80104412:	e8 79 08 00 00       	call   80104c90 <holding>
80104417:	83 c4 10             	add    $0x10,%esp
8010441a:	85 c0                	test   %eax,%eax
8010441c:	74 4f                	je     8010446d <sched+0x7d>
  if(mycpu()->ncli != 1)
8010441e:	e8 dd fb ff ff       	call   80104000 <mycpu>
80104423:	83 b8 a4 00 00 00 01 	cmpl   $0x1,0xa4(%eax)
8010442a:	75 68                	jne    80104494 <sched+0xa4>
  if(p->state == RUNNING)
8010442c:	83 7b 0c 04          	cmpl   $0x4,0xc(%ebx)
80104430:	74 55                	je     80104487 <sched+0x97>
  asm volatile("pushfl; popl %0" : "=r" (eflags));
80104432:	9c                   	pushf
80104433:	58                   	pop    %eax
  if(readeflags()&FL_IF)
80104434:	f6 c4 02             	test   $0x2,%ah
80104437:	75 41                	jne    8010447a <sched+0x8a>
  intena = mycpu()->intena;
80104439:	e8 c2 fb ff ff       	call   80104000 <mycpu>
  swtch(&p->context, mycpu()->scheduler);
8010443e:	83 c3 1c             	add    $0x1c,%ebx
  intena = mycpu()->intena;
80104441:	8b b0 a8 00 00 00    	mov    0xa8(%eax),%esi
  swtch(&p->context, mycpu()->scheduler);
80104447:	e8 b4 fb ff ff       	call   80104000 <mycpu>
8010444c:	83 ec 08             	sub    $0x8,%esp
8010444f:	ff 70 04             	push   0x4(%eax)
80104452:	53                   	push   %ebx
80104453:	e8 23 0c 00 00       	call   8010507b <swtch>
  mycpu()->intena = intena;
80104458:	e8 a3 fb ff ff       	call   80104000 <mycpu>
}
8010445d:	83 c4 10             	add    $0x10,%esp
  mycpu()->intena = intena;
80104460:	89 b0 a8 00 00 00    	mov    %esi,0xa8(%eax)
}
80104466:	8d 65 f8             	lea    -0x8(%ebp),%esp
80104469:	5b                   	pop    %ebx
8010446a:	5e                   	pop    %esi
8010446b:	5d                   	pop    %ebp
8010446c:	c3                   	ret
    panic("sched ptable.lock");
8010446d:	83 ec 0c             	sub    $0xc,%esp
80104470:	68 11 7c 10 80       	push   $0x80107c11
80104475:	e8 06 c0 ff ff       	call   80100480 <panic>
    panic("sched interruptible");
8010447a:	83 ec 0c             	sub    $0xc,%esp
8010447d:	68 3d 7c 10 80       	push   $0x80107c3d
80104482:	e8 f9 bf ff ff       	call   80100480 <panic>
    panic("sched running");
80104487:	83 ec 0c             	sub    $0xc,%esp
8010448a:	68 2f 7c 10 80       	push   $0x80107c2f
8010448f:	e8 ec bf ff ff       	call   80100480 <panic>
    panic("sched locks");
80104494:	83 ec 0c             	sub    $0xc,%esp
80104497:	68 23 7c 10 80       	push   $0x80107c23
8010449c:	e8 df bf ff ff       	call   80100480 <panic>
801044a1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
801044a8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801044af:	00 

801044b0 <exit>:
{
801044b0:	55                   	push   %ebp
801044b1:	89 e5                	mov    %esp,%ebp
801044b3:	57                   	push   %edi
801044b4:	56                   	push   %esi
801044b5:	53                   	push   %ebx
801044b6:	83 ec 0c             	sub    $0xc,%esp
  struct proc *curproc = myproc();
801044b9:	e8 e2 fb ff ff       	call   801040a0 <myproc>
  if(curproc == initproc)
801044be:	39 05 54 4c 11 80    	cmp    %eax,0x80114c54
801044c4:	0f 84 0d 01 00 00    	je     801045d7 <exit+0x127>
801044ca:	89 c3                	mov    %eax,%ebx
801044cc:	8d 70 28             	lea    0x28(%eax),%esi
801044cf:	8d 78 68             	lea    0x68(%eax),%edi
801044d2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
801044d8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801044df:	00 
    if(curproc->ofile[fd]){
801044e0:	8b 06                	mov    (%esi),%eax
801044e2:	85 c0                	test   %eax,%eax
801044e4:	74 12                	je     801044f8 <exit+0x48>
      fileclose(curproc->ofile[fd]);
801044e6:	83 ec 0c             	sub    $0xc,%esp
801044e9:	50                   	push   %eax
801044ea:	e8 f1 cf ff ff       	call   801014e0 <fileclose>
      curproc->ofile[fd] = 0;
801044ef:	c7 06 00 00 00 00    	movl   $0x0,(%esi)
801044f5:	83 c4 10             	add    $0x10,%esp
  for(fd = 0; fd < NOFILE; fd++){
801044f8:	83 c6 04             	add    $0x4,%esi
801044fb:	39 f7                	cmp    %esi,%edi
801044fd:	75 e1                	jne    801044e0 <exit+0x30>
  begin_op();
801044ff:	e8 5c ef ff ff       	call   80103460 <begin_op>
  iput(curproc->cwd);
80104504:	83 ec 0c             	sub    $0xc,%esp
80104507:	ff 73 68             	push   0x68(%ebx)
8010450a:	e8 f1 d9 ff ff       	call   80101f00 <iput>
  end_op();
8010450f:	e8 bc ef ff ff       	call   801034d0 <end_op>
  curproc->cwd = 0;
80104514:	c7 43 68 00 00 00 00 	movl   $0x0,0x68(%ebx)
  acquire(&ptable.lock);
8010451b:	c7 04 24 20 2d 11 80 	movl   $0x80112d20,(%esp)
80104522:	e8 19 08 00 00       	call   80104d40 <acquire>
  wakeup1(curproc->parent);
80104527:	8b 53 14             	mov    0x14(%ebx),%edx
8010452a:	83 c4 10             	add    $0x10,%esp
static void
wakeup1(void *chan)
{
  struct proc *p;

  for(p = ptable.proc; p < &ptable.proc[NPROC]; p++)
8010452d:	b8 54 2d 11 80       	mov    $0x80112d54,%eax
80104532:	eb 16                	jmp    8010454a <exit+0x9a>
80104534:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
80104538:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010453f:	00 
80104540:	83 c0 7c             	add    $0x7c,%eax
80104543:	3d 54 4c 11 80       	cmp    $0x80114c54,%eax
80104548:	74 1c                	je     80104566 <exit+0xb6>
    if(p->state == SLEEPING && p->chan == chan)
8010454a:	83 78 0c 02          	cmpl   $0x2,0xc(%eax)
8010454e:	75 f0                	jne    80104540 <exit+0x90>
80104550:	3b 50 20             	cmp    0x20(%eax),%edx
80104553:	75 eb                	jne    80104540 <exit+0x90>
      p->state = RUNNABLE;
80104555:	c7 40 0c 03 00 00 00 	movl   $0x3,0xc(%eax)
  for(p = ptable.proc; p < &ptable.proc[NPROC]; p++)
8010455c:	83 c0 7c             	add    $0x7c,%eax
8010455f:	3d 54 4c 11 80       	cmp    $0x80114c54,%eax
80104564:	75 e4                	jne    8010454a <exit+0x9a>
      p->parent = initproc;
80104566:	8b 0d 54 4c 11 80    	mov    0x80114c54,%ecx
  for(p = ptable.proc; p < &ptable.proc[NPROC]; p++){
8010456c:	ba 54 2d 11 80       	mov    $0x80112d54,%edx
80104571:	eb 18                	jmp    8010458b <exit+0xdb>
80104573:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
80104578:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010457f:	00 
80104580:	83 c2 7c             	add    $0x7c,%edx
80104583:	81 fa 54 4c 11 80    	cmp    $0x80114c54,%edx
80104589:	74 33                	je     801045be <exit+0x10e>
    if(p->parent == curproc){
8010458b:	39 5a 14             	cmp    %ebx,0x14(%edx)
8010458e:	75 f0                	jne    80104580 <exit+0xd0>
      p->parent = initproc;
80104590:	89 4a 14             	mov    %ecx,0x14(%edx)
      if(p->state == ZOMBIE)
80104593:	83 7a 0c 05          	cmpl   $0x5,0xc(%edx)
80104597:	75 e7                	jne    80104580 <exit+0xd0>
  for(p = ptable.proc; p < &ptable.proc[NPROC]; p++)
80104599:	b8 54 2d 11 80       	mov    $0x80112d54,%eax
8010459e:	eb 0a                	jmp    801045aa <exit+0xfa>
801045a0:	83 c0 7c             	add    $0x7c,%eax
801045a3:	3d 54 4c 11 80       	cmp    $0x80114c54,%eax
801045a8:	74 d6                	je     80104580 <exit+0xd0>
    if(p->state == SLEEPING && p->chan == chan)
801045aa:	83 78 0c 02          	cmpl   $0x2,0xc(%eax)
801045ae:	75 f0                	jne    801045a0 <exit+0xf0>
801045b0:	3b 48 20             	cmp    0x20(%eax),%ecx
801045b3:	75 eb                	jne    801045a0 <exit+0xf0>
      p->state = RUNNABLE;
801045b5:	c7 40 0c 03 00 00 00 	movl   $0x3,0xc(%eax)
801045bc:	eb e2                	jmp    801045a0 <exit+0xf0>
  curproc->state = ZOMBIE;
801045be:	c7 43 0c 05 00 00 00 	movl   $0x5,0xc(%ebx)
  sched();
801045c5:	e8 26 fe ff ff       	call   801043f0 <sched>
  panic("zombie exit");
801045ca:	83 ec 0c             	sub    $0xc,%esp
801045cd:	68 5e 7c 10 80       	push   $0x80107c5e
801045d2:	e8 a9 be ff ff       	call   80100480 <panic>
    panic("init exiting");
801045d7:	83 ec 0c             	sub    $0xc,%esp
801045da:	68 51 7c 10 80       	push   $0x80107c51
801045df:	e8 9c be ff ff       	call   80100480 <panic>
801045e4:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
801045e8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801045ef:	00 

801045f0 <wait>:
{
801045f0:	55                   	push   %ebp
801045f1:	89 e5                	mov    %esp,%ebp
801045f3:	56                   	push   %esi
801045f4:	53                   	push   %ebx
  pushcli();
801045f5:	e8 e6 05 00 00       	call   80104be0 <pushcli>
  c = mycpu();
801045fa:	e8 01 fa ff ff       	call   80104000 <mycpu>
  p = c->proc;
801045ff:	8b b0 ac 00 00 00    	mov    0xac(%eax),%esi
  popcli();
80104605:	e8 26 06 00 00       	call   80104c30 <popcli>
  acquire(&ptable.lock);
8010460a:	83 ec 0c             	sub    $0xc,%esp
8010460d:	68 20 2d 11 80       	push   $0x80112d20
80104612:	e8 29 07 00 00       	call   80104d40 <acquire>
80104617:	83 c4 10             	add    $0x10,%esp
    havekids = 0;
8010461a:	31 c0                	xor    %eax,%eax
    for(p = ptable.proc; p < &ptable.proc[NPROC]; p++){
8010461c:	bb 54 2d 11 80       	mov    $0x80112d54,%ebx
80104621:	eb 18                	jmp    8010463b <wait+0x4b>
80104623:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
80104628:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010462f:	00 
80104630:	83 c3 7c             	add    $0x7c,%ebx
80104633:	81 fb 54 4c 11 80    	cmp    $0x80114c54,%ebx
80104639:	74 1b                	je     80104656 <wait+0x66>
      if(p->parent != curproc)
8010463b:	39 73 14             	cmp    %esi,0x14(%ebx)
8010463e:	75 f0                	jne    80104630 <wait+0x40>
      if(p->state == ZOMBIE){
80104640:	83 7b 0c 05          	cmpl   $0x5,0xc(%ebx)
80104644:	74 62                	je     801046a8 <wait+0xb8>
    for(p = ptable.proc; p < &ptable.proc[NPROC]; p++){
80104646:	83 c3 7c             	add    $0x7c,%ebx
      havekids = 1;
80104649:	b8 01 00 00 00       	mov    $0x1,%eax
    for(p = ptable.proc; p < &ptable.proc[NPROC]; p++){
8010464e:	81 fb 54 4c 11 80    	cmp    $0x80114c54,%ebx
80104654:	75 e5                	jne    8010463b <wait+0x4b>
    if(!havekids || curproc->killed){
80104656:	85 c0                	test   %eax,%eax
80104658:	0f 84 a0 00 00 00    	je     801046fe <wait+0x10e>
8010465e:	8b 46 24             	mov    0x24(%esi),%eax
80104661:	85 c0                	test   %eax,%eax
80104663:	0f 85 95 00 00 00    	jne    801046fe <wait+0x10e>
  pushcli();
80104669:	e8 72 05 00 00       	call   80104be0 <pushcli>
  c = mycpu();
8010466e:	e8 8d f9 ff ff       	call   80104000 <mycpu>
  p = c->proc;
80104673:	8b 98 ac 00 00 00    	mov    0xac(%eax),%ebx
  popcli();
80104679:	e8 b2 05 00 00       	call   80104c30 <popcli>
  if(p == 0)
8010467e:	85 db                	test   %ebx,%ebx
80104680:	0f 84 8f 00 00 00    	je     80104715 <wait+0x125>
  p->chan = chan;
80104686:	89 73 20             	mov    %esi,0x20(%ebx)
  p->state = SLEEPING;
80104689:	c7 43 0c 02 00 00 00 	movl   $0x2,0xc(%ebx)
  sched();
80104690:	e8 5b fd ff ff       	call   801043f0 <sched>
  p->chan = 0;
80104695:	c7 43 20 00 00 00 00 	movl   $0x0,0x20(%ebx)
}
8010469c:	e9 79 ff ff ff       	jmp    8010461a <wait+0x2a>
801046a1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
        kfree(p->kstack);
801046a8:	83 ec 0c             	sub    $0xc,%esp
        pid = p->pid;
801046ab:	8b 73 10             	mov    0x10(%ebx),%esi
        kfree(p->kstack);
801046ae:	ff 73 08             	push   0x8(%ebx)
801046b1:	e8 8a e4 ff ff       	call   80102b40 <kfree>
        p->kstack = 0;
801046b6:	c7 43 08 00 00 00 00 	movl   $0x0,0x8(%ebx)
        freevm(p->pgdir);
801046bd:	5a                   	pop    %edx
801046be:	ff 73 04             	push   0x4(%ebx)
801046c1:	e8 fa 2e 00 00       	call   801075c0 <freevm>
        p->pid = 0;
801046c6:	c7 43 10 00 00 00 00 	movl   $0x0,0x10(%ebx)
        p->parent = 0;
801046cd:	c7 43 14 00 00 00 00 	movl   $0x0,0x14(%ebx)
        p->name[0] = 0;
801046d4:	c6 43 6c 00          	movb   $0x0,0x6c(%ebx)
        p->killed = 0;
801046d8:	c7 43 24 00 00 00 00 	movl   $0x0,0x24(%ebx)
        p->state = UNUSED;
801046df:	c7 43 0c 00 00 00 00 	movl   $0x0,0xc(%ebx)
        release(&ptable.lock);
801046e6:	c7 04 24 20 2d 11 80 	movl   $0x80112d20,(%esp)
801046ed:	e8 ee 05 00 00       	call   80104ce0 <release>
        return pid;
801046f2:	83 c4 10             	add    $0x10,%esp
}
801046f5:	8d 65 f8             	lea    -0x8(%ebp),%esp
801046f8:	89 f0                	mov    %esi,%eax
801046fa:	5b                   	pop    %ebx
801046fb:	5e                   	pop    %esi
801046fc:	5d                   	pop    %ebp
801046fd:	c3                   	ret
      release(&ptable.lock);
801046fe:	83 ec 0c             	sub    $0xc,%esp
      return -1;
80104701:	be ff ff ff ff       	mov    $0xffffffff,%esi
      release(&ptable.lock);
80104706:	68 20 2d 11 80       	push   $0x80112d20
8010470b:	e8 d0 05 00 00       	call   80104ce0 <release>
      return -1;
80104710:	83 c4 10             	add    $0x10,%esp
80104713:	eb e0                	jmp    801046f5 <wait+0x105>
    panic("sleep");
80104715:	83 ec 0c             	sub    $0xc,%esp
80104718:	68 6a 7c 10 80       	push   $0x80107c6a
8010471d:	e8 5e bd ff ff       	call   80100480 <panic>
80104722:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
80104728:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010472f:	00 

80104730 <yield>:
{
80104730:	55                   	push   %ebp
80104731:	89 e5                	mov    %esp,%ebp
80104733:	53                   	push   %ebx
80104734:	83 ec 10             	sub    $0x10,%esp
  acquire(&ptable.lock);  //DOC: yieldlock
80104737:	68 20 2d 11 80       	push   $0x80112d20
8010473c:	e8 ff 05 00 00       	call   80104d40 <acquire>
  pushcli();
80104741:	e8 9a 04 00 00       	call   80104be0 <pushcli>
  c = mycpu();
80104746:	e8 b5 f8 ff ff       	call   80104000 <mycpu>
  p = c->proc;
8010474b:	8b 98 ac 00 00 00    	mov    0xac(%eax),%ebx
  popcli();
80104751:	e8 da 04 00 00       	call   80104c30 <popcli>
  myproc()->state = RUNNABLE;
80104756:	c7 43 0c 03 00 00 00 	movl   $0x3,0xc(%ebx)
  sched();
8010475d:	e8 8e fc ff ff       	call   801043f0 <sched>
  release(&ptable.lock);
80104762:	c7 04 24 20 2d 11 80 	movl   $0x80112d20,(%esp)
80104769:	e8 72 05 00 00       	call   80104ce0 <release>
}
8010476e:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80104771:	83 c4 10             	add    $0x10,%esp
80104774:	c9                   	leave
80104775:	c3                   	ret
80104776:	66 90                	xchg   %ax,%ax
80104778:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010477f:	00 

80104780 <sleep>:
{
80104780:	55                   	push   %ebp
80104781:	89 e5                	mov    %esp,%ebp
80104783:	57                   	push   %edi
80104784:	56                   	push   %esi
80104785:	53                   	push   %ebx
80104786:	83 ec 0c             	sub    $0xc,%esp
80104789:	8b 7d 08             	mov    0x8(%ebp),%edi
8010478c:	8b 75 0c             	mov    0xc(%ebp),%esi
  pushcli();
8010478f:	e8 4c 04 00 00       	call   80104be0 <pushcli>
  c = mycpu();
80104794:	e8 67 f8 ff ff       	call   80104000 <mycpu>
  p = c->proc;
80104799:	8b 98 ac 00 00 00    	mov    0xac(%eax),%ebx
  popcli();
8010479f:	e8 8c 04 00 00       	call   80104c30 <popcli>
  if(p == 0)
801047a4:	85 db                	test   %ebx,%ebx
801047a6:	0f 84 87 00 00 00    	je     80104833 <sleep+0xb3>
  if(lk == 0)
801047ac:	85 f6                	test   %esi,%esi
801047ae:	74 76                	je     80104826 <sleep+0xa6>
  if(lk != &ptable.lock){  //DOC: sleeplock0
801047b0:	81 fe 20 2d 11 80    	cmp    $0x80112d20,%esi
801047b6:	74 50                	je     80104808 <sleep+0x88>
    acquire(&ptable.lock);  //DOC: sleeplock1
801047b8:	83 ec 0c             	sub    $0xc,%esp
801047bb:	68 20 2d 11 80       	push   $0x80112d20
801047c0:	e8 7b 05 00 00       	call   80104d40 <acquire>
    release(lk);
801047c5:	89 34 24             	mov    %esi,(%esp)
801047c8:	e8 13 05 00 00       	call   80104ce0 <release>
  p->chan = chan;
801047cd:	89 7b 20             	mov    %edi,0x20(%ebx)
  p->state = SLEEPING;
801047d0:	c7 43 0c 02 00 00 00 	movl   $0x2,0xc(%ebx)
  sched();
801047d7:	e8 14 fc ff ff       	call   801043f0 <sched>
  p->chan = 0;
801047dc:	c7 43 20 00 00 00 00 	movl   $0x0,0x20(%ebx)
    release(&ptable.lock);
801047e3:	c7 04 24 20 2d 11 80 	movl   $0x80112d20,(%esp)
801047ea:	e8 f1 04 00 00       	call   80104ce0 <release>
    acquire(lk);
801047ef:	83 c4 10             	add    $0x10,%esp
801047f2:	89 75 08             	mov    %esi,0x8(%ebp)
}
801047f5:	8d 65 f4             	lea    -0xc(%ebp),%esp
801047f8:	5b                   	pop    %ebx
801047f9:	5e                   	pop    %esi
801047fa:	5f                   	pop    %edi
801047fb:	5d                   	pop    %ebp
    acquire(lk);
801047fc:	e9 3f 05 00 00       	jmp    80104d40 <acquire>
80104801:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  p->chan = chan;
80104808:	89 7b 20             	mov    %edi,0x20(%ebx)
  p->state = SLEEPING;
8010480b:	c7 43 0c 02 00 00 00 	movl   $0x2,0xc(%ebx)
  sched();
80104812:	e8 d9 fb ff ff       	call   801043f0 <sched>
  p->chan = 0;
80104817:	c7 43 20 00 00 00 00 	movl   $0x0,0x20(%ebx)
}
8010481e:	8d 65 f4             	lea    -0xc(%ebp),%esp
80104821:	5b                   	pop    %ebx
80104822:	5e                   	pop    %esi
80104823:	5f                   	pop    %edi
80104824:	5d                   	pop    %ebp
80104825:	c3                   	ret
    panic("sleep without lk");
80104826:	83 ec 0c             	sub    $0xc,%esp
80104829:	68 70 7c 10 80       	push   $0x80107c70
8010482e:	e8 4d bc ff ff       	call   80100480 <panic>
    panic("sleep");
80104833:	83 ec 0c             	sub    $0xc,%esp
80104836:	68 6a 7c 10 80       	push   $0x80107c6a
8010483b:	e8 40 bc ff ff       	call   80100480 <panic>

80104840 <wakeup>:
}

// Wake up all processes sleeping on chan.
void
wakeup(void *chan)
{
80104840:	55                   	push   %ebp
80104841:	89 e5                	mov    %esp,%ebp
80104843:	53                   	push   %ebx
80104844:	83 ec 10             	sub    $0x10,%esp
80104847:	8b 5d 08             	mov    0x8(%ebp),%ebx
  acquire(&ptable.lock);
8010484a:	68 20 2d 11 80       	push   $0x80112d20
8010484f:	e8 ec 04 00 00       	call   80104d40 <acquire>
80104854:	83 c4 10             	add    $0x10,%esp
  for(p = ptable.proc; p < &ptable.proc[NPROC]; p++)
80104857:	b8 54 2d 11 80       	mov    $0x80112d54,%eax
8010485c:	eb 0c                	jmp    8010486a <wakeup+0x2a>
8010485e:	66 90                	xchg   %ax,%ax
80104860:	83 c0 7c             	add    $0x7c,%eax
80104863:	3d 54 4c 11 80       	cmp    $0x80114c54,%eax
80104868:	74 1c                	je     80104886 <wakeup+0x46>
    if(p->state == SLEEPING && p->chan == chan)
8010486a:	83 78 0c 02          	cmpl   $0x2,0xc(%eax)
8010486e:	75 f0                	jne    80104860 <wakeup+0x20>
80104870:	3b 58 20             	cmp    0x20(%eax),%ebx
80104873:	75 eb                	jne    80104860 <wakeup+0x20>
      p->state = RUNNABLE;
80104875:	c7 40 0c 03 00 00 00 	movl   $0x3,0xc(%eax)
  for(p = ptable.proc; p < &ptable.proc[NPROC]; p++)
8010487c:	83 c0 7c             	add    $0x7c,%eax
8010487f:	3d 54 4c 11 80       	cmp    $0x80114c54,%eax
80104884:	75 e4                	jne    8010486a <wakeup+0x2a>
  wakeup1(chan);
  release(&ptable.lock);
80104886:	c7 45 08 20 2d 11 80 	movl   $0x80112d20,0x8(%ebp)
}
8010488d:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80104890:	c9                   	leave
  release(&ptable.lock);
80104891:	e9 4a 04 00 00       	jmp    80104ce0 <release>
80104896:	66 90                	xchg   %ax,%ax
80104898:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010489f:	00 

801048a0 <kill>:
// Kill the process with the given pid.
// Process won't exit until it returns
// to user space (see trap in trap.c).
int
kill(int pid)
{
801048a0:	55                   	push   %ebp
801048a1:	89 e5                	mov    %esp,%ebp
801048a3:	53                   	push   %ebx
801048a4:	83 ec 10             	sub    $0x10,%esp
801048a7:	8b 5d 08             	mov    0x8(%ebp),%ebx
  struct proc *p;

  acquire(&ptable.lock);
801048aa:	68 20 2d 11 80       	push   $0x80112d20
801048af:	e8 8c 04 00 00       	call   80104d40 <acquire>
801048b4:	83 c4 10             	add    $0x10,%esp
  for(p = ptable.proc; p < &ptable.proc[NPROC]; p++){
801048b7:	b8 54 2d 11 80       	mov    $0x80112d54,%eax
801048bc:	eb 0c                	jmp    801048ca <kill+0x2a>
801048be:	66 90                	xchg   %ax,%ax
801048c0:	83 c0 7c             	add    $0x7c,%eax
801048c3:	3d 54 4c 11 80       	cmp    $0x80114c54,%eax
801048c8:	74 36                	je     80104900 <kill+0x60>
    if(p->pid == pid){
801048ca:	39 58 10             	cmp    %ebx,0x10(%eax)
801048cd:	75 f1                	jne    801048c0 <kill+0x20>
      p->killed = 1;
801048cf:	c7 40 24 01 00 00 00 	movl   $0x1,0x24(%eax)
      // Wake process from sleep if necessary.
      if(p->state == SLEEPING)
801048d6:	83 78 0c 02          	cmpl   $0x2,0xc(%eax)
801048da:	75 07                	jne    801048e3 <kill+0x43>
        p->state = RUNNABLE;
801048dc:	c7 40 0c 03 00 00 00 	movl   $0x3,0xc(%eax)
      release(&ptable.lock);
801048e3:	83 ec 0c             	sub    $0xc,%esp
801048e6:	68 20 2d 11 80       	push   $0x80112d20
801048eb:	e8 f0 03 00 00       	call   80104ce0 <release>
      return 0;
    }
  }
  release(&ptable.lock);
  return -1;
}
801048f0:	8b 5d fc             	mov    -0x4(%ebp),%ebx
      return 0;
801048f3:	83 c4 10             	add    $0x10,%esp
801048f6:	31 c0                	xor    %eax,%eax
}
801048f8:	c9                   	leave
801048f9:	c3                   	ret
801048fa:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  release(&ptable.lock);
80104900:	83 ec 0c             	sub    $0xc,%esp
80104903:	68 20 2d 11 80       	push   $0x80112d20
80104908:	e8 d3 03 00 00       	call   80104ce0 <release>
}
8010490d:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  return -1;
80104910:	83 c4 10             	add    $0x10,%esp
80104913:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
}
80104918:	c9                   	leave
80104919:	c3                   	ret
8010491a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

80104920 <procdump>:
// Print a process listing to console.  For debugging.
// Runs when user types ^P on console.
// No lock to avoid wedging a stuck machine further.
void
procdump(void)
{
80104920:	55                   	push   %ebp
80104921:	89 e5                	mov    %esp,%ebp
80104923:	57                   	push   %edi
80104924:	56                   	push   %esi
      state = states[p->state];
    else
      state = "???";
    cprintf("%d %s %s", p->pid, state, p->name);
    if(p->state == SLEEPING){
      getcallerpcs((uint*)p->context->ebp+2, pc);
80104925:	8d 75 c0             	lea    -0x40(%ebp),%esi
{
80104928:	53                   	push   %ebx
80104929:	bb c0 2d 11 80       	mov    $0x80112dc0,%ebx
8010492e:	83 ec 3c             	sub    $0x3c,%esp
80104931:	eb 24                	jmp    80104957 <procdump+0x37>
80104933:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
      for(i=0; i<10 && pc[i] != 0; i++)
        cprintf(" %p", pc[i]);
    }
    cprintf("\n");
80104938:	83 ec 0c             	sub    $0xc,%esp
8010493b:	68 2f 7e 10 80       	push   $0x80107e2f
80104940:	e8 cb bf ff ff       	call   80100910 <cprintf>
80104945:	83 c4 10             	add    $0x10,%esp
  for(p = ptable.proc; p < &ptable.proc[NPROC]; p++){
80104948:	83 c3 7c             	add    $0x7c,%ebx
8010494b:	81 fb c0 4c 11 80    	cmp    $0x80114cc0,%ebx
80104951:	0f 84 89 00 00 00    	je     801049e0 <procdump+0xc0>
    if(p->state == UNUSED)
80104957:	8b 43 a0             	mov    -0x60(%ebx),%eax
8010495a:	85 c0                	test   %eax,%eax
8010495c:	74 ea                	je     80104948 <procdump+0x28>
      state = "???";
8010495e:	ba 81 7c 10 80       	mov    $0x80107c81,%edx
    if(p->state >= 0 && p->state < NELEM(states) && states[p->state])
80104963:	83 f8 05             	cmp    $0x5,%eax
80104966:	77 11                	ja     80104979 <procdump+0x59>
80104968:	8b 14 85 80 82 10 80 	mov    -0x7fef7d80(,%eax,4),%edx
      state = "???";
8010496f:	b8 81 7c 10 80       	mov    $0x80107c81,%eax
80104974:	85 d2                	test   %edx,%edx
80104976:	0f 44 d0             	cmove  %eax,%edx
    cprintf("%d %s %s", p->pid, state, p->name);
80104979:	53                   	push   %ebx
8010497a:	52                   	push   %edx
8010497b:	ff 73 a4             	push   -0x5c(%ebx)
8010497e:	68 85 7c 10 80       	push   $0x80107c85
80104983:	e8 88 bf ff ff       	call   80100910 <cprintf>
    if(p->state == SLEEPING){
80104988:	83 c4 10             	add    $0x10,%esp
8010498b:	83 7b a0 02          	cmpl   $0x2,-0x60(%ebx)
8010498f:	75 a7                	jne    80104938 <procdump+0x18>
      getcallerpcs((uint*)p->context->ebp+2, pc);
80104991:	83 ec 08             	sub    $0x8,%esp
80104994:	89 f7                	mov    %esi,%edi
80104996:	56                   	push   %esi
80104997:	8b 43 b0             	mov    -0x50(%ebx),%eax
8010499a:	8b 40 0c             	mov    0xc(%eax),%eax
8010499d:	83 c0 08             	add    $0x8,%eax
801049a0:	50                   	push   %eax
801049a1:	e8 9a 01 00 00       	call   80104b40 <getcallerpcs>
      for(i=0; i<10 && pc[i] != 0; i++)
801049a6:	83 c4 10             	add    $0x10,%esp
801049a9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
801049b0:	8b 07                	mov    (%edi),%eax
801049b2:	85 c0                	test   %eax,%eax
801049b4:	74 82                	je     80104938 <procdump+0x18>
        cprintf(" %p", pc[i]);
801049b6:	83 ec 08             	sub    $0x8,%esp
      for(i=0; i<10 && pc[i] != 0; i++)
801049b9:	83 c7 04             	add    $0x4,%edi
        cprintf(" %p", pc[i]);
801049bc:	50                   	push   %eax
801049bd:	68 c1 79 10 80       	push   $0x801079c1
801049c2:	e8 49 bf ff ff       	call   80100910 <cprintf>
      for(i=0; i<10 && pc[i] != 0; i++)
801049c7:	8d 45 e8             	lea    -0x18(%ebp),%eax
801049ca:	83 c4 10             	add    $0x10,%esp
801049cd:	39 c7                	cmp    %eax,%edi
801049cf:	75 df                	jne    801049b0 <procdump+0x90>
801049d1:	e9 62 ff ff ff       	jmp    80104938 <procdump+0x18>
801049d6:	66 90                	xchg   %ax,%ax
801049d8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801049df:	00 
  }
}
801049e0:	8d 65 f4             	lea    -0xc(%ebp),%esp
801049e3:	5b                   	pop    %ebx
801049e4:	5e                   	pop    %esi
801049e5:	5f                   	pop    %edi
801049e6:	5d                   	pop    %ebp
801049e7:	c3                   	ret
801049e8:	66 90                	xchg   %ax,%ax
801049ea:	66 90                	xchg   %ax,%ax
801049ec:	66 90                	xchg   %ax,%ax
801049ee:	66 90                	xchg   %ax,%ax

801049f0 <initsleeplock>:
#include "spinlock.h"
#include "sleeplock.h"

void
initsleeplock(struct sleeplock *lk, char *name)
{
801049f0:	55                   	push   %ebp
801049f1:	89 e5                	mov    %esp,%ebp
801049f3:	53                   	push   %ebx
801049f4:	83 ec 0c             	sub    $0xc,%esp
801049f7:	8b 5d 08             	mov    0x8(%ebp),%ebx
  initlock(&lk->lk, "sleep lock");
801049fa:	68 b8 7c 10 80       	push   $0x80107cb8
801049ff:	8d 43 04             	lea    0x4(%ebx),%eax
80104a02:	50                   	push   %eax
80104a03:	e8 18 01 00 00       	call   80104b20 <initlock>
  lk->name = name;
80104a08:	8b 45 0c             	mov    0xc(%ebp),%eax
  lk->locked = 0;
80104a0b:	c7 03 00 00 00 00    	movl   $0x0,(%ebx)
  lk->pid = 0;
}
80104a11:	83 c4 10             	add    $0x10,%esp
  lk->pid = 0;
80104a14:	c7 43 3c 00 00 00 00 	movl   $0x0,0x3c(%ebx)
  lk->name = name;
80104a1b:	89 43 38             	mov    %eax,0x38(%ebx)
}
80104a1e:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80104a21:	c9                   	leave
80104a22:	c3                   	ret
80104a23:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
80104a28:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80104a2f:	00 

80104a30 <acquiresleep>:

void
acquiresleep(struct sleeplock *lk)
{
80104a30:	55                   	push   %ebp
80104a31:	89 e5                	mov    %esp,%ebp
80104a33:	56                   	push   %esi
80104a34:	53                   	push   %ebx
80104a35:	8b 5d 08             	mov    0x8(%ebp),%ebx
  acquire(&lk->lk);
80104a38:	8d 73 04             	lea    0x4(%ebx),%esi
80104a3b:	83 ec 0c             	sub    $0xc,%esp
80104a3e:	56                   	push   %esi
80104a3f:	e8 fc 02 00 00       	call   80104d40 <acquire>
  while (lk->locked) {
80104a44:	8b 13                	mov    (%ebx),%edx
80104a46:	83 c4 10             	add    $0x10,%esp
80104a49:	85 d2                	test   %edx,%edx
80104a4b:	74 16                	je     80104a63 <acquiresleep+0x33>
80104a4d:	8d 76 00             	lea    0x0(%esi),%esi
    sleep(lk, &lk->lk);
80104a50:	83 ec 08             	sub    $0x8,%esp
80104a53:	56                   	push   %esi
80104a54:	53                   	push   %ebx
80104a55:	e8 26 fd ff ff       	call   80104780 <sleep>
  while (lk->locked) {
80104a5a:	8b 03                	mov    (%ebx),%eax
80104a5c:	83 c4 10             	add    $0x10,%esp
80104a5f:	85 c0                	test   %eax,%eax
80104a61:	75 ed                	jne    80104a50 <acquiresleep+0x20>
  }
  lk->locked = 1;
80104a63:	c7 03 01 00 00 00    	movl   $0x1,(%ebx)
  lk->pid = myproc()->pid;
80104a69:	e8 32 f6 ff ff       	call   801040a0 <myproc>
80104a6e:	8b 40 10             	mov    0x10(%eax),%eax
80104a71:	89 43 3c             	mov    %eax,0x3c(%ebx)
  release(&lk->lk);
80104a74:	89 75 08             	mov    %esi,0x8(%ebp)
}
80104a77:	8d 65 f8             	lea    -0x8(%ebp),%esp
80104a7a:	5b                   	pop    %ebx
80104a7b:	5e                   	pop    %esi
80104a7c:	5d                   	pop    %ebp
  release(&lk->lk);
80104a7d:	e9 5e 02 00 00       	jmp    80104ce0 <release>
80104a82:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
80104a88:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80104a8f:	00 

80104a90 <releasesleep>:

void
releasesleep(struct sleeplock *lk)
{
80104a90:	55                   	push   %ebp
80104a91:	89 e5                	mov    %esp,%ebp
80104a93:	56                   	push   %esi
80104a94:	53                   	push   %ebx
80104a95:	8b 5d 08             	mov    0x8(%ebp),%ebx
  acquire(&lk->lk);
80104a98:	8d 73 04             	lea    0x4(%ebx),%esi
80104a9b:	83 ec 0c             	sub    $0xc,%esp
80104a9e:	56                   	push   %esi
80104a9f:	e8 9c 02 00 00       	call   80104d40 <acquire>
  lk->locked = 0;
80104aa4:	c7 03 00 00 00 00    	movl   $0x0,(%ebx)
  lk->pid = 0;
80104aaa:	c7 43 3c 00 00 00 00 	movl   $0x0,0x3c(%ebx)
  wakeup(lk);
80104ab1:	89 1c 24             	mov    %ebx,(%esp)
80104ab4:	e8 87 fd ff ff       	call   80104840 <wakeup>
  release(&lk->lk);
80104ab9:	83 c4 10             	add    $0x10,%esp
80104abc:	89 75 08             	mov    %esi,0x8(%ebp)
}
80104abf:	8d 65 f8             	lea    -0x8(%ebp),%esp
80104ac2:	5b                   	pop    %ebx
80104ac3:	5e                   	pop    %esi
80104ac4:	5d                   	pop    %ebp
  release(&lk->lk);
80104ac5:	e9 16 02 00 00       	jmp    80104ce0 <release>
80104aca:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

80104ad0 <holdingsleep>:

int
holdingsleep(struct sleeplock *lk)
{
80104ad0:	55                   	push   %ebp
80104ad1:	89 e5                	mov    %esp,%ebp
80104ad3:	57                   	push   %edi
80104ad4:	31 ff                	xor    %edi,%edi
80104ad6:	56                   	push   %esi
80104ad7:	53                   	push   %ebx
80104ad8:	83 ec 18             	sub    $0x18,%esp
80104adb:	8b 5d 08             	mov    0x8(%ebp),%ebx
  int r;
  
  acquire(&lk->lk);
80104ade:	8d 73 04             	lea    0x4(%ebx),%esi
80104ae1:	56                   	push   %esi
80104ae2:	e8 59 02 00 00       	call   80104d40 <acquire>
  r = lk->locked && (lk->pid == myproc()->pid);
80104ae7:	8b 03                	mov    (%ebx),%eax
80104ae9:	83 c4 10             	add    $0x10,%esp
80104aec:	85 c0                	test   %eax,%eax
80104aee:	75 18                	jne    80104b08 <holdingsleep+0x38>
  release(&lk->lk);
80104af0:	83 ec 0c             	sub    $0xc,%esp
80104af3:	56                   	push   %esi
80104af4:	e8 e7 01 00 00       	call   80104ce0 <release>
  return r;
}
80104af9:	8d 65 f4             	lea    -0xc(%ebp),%esp
80104afc:	89 f8                	mov    %edi,%eax
80104afe:	5b                   	pop    %ebx
80104aff:	5e                   	pop    %esi
80104b00:	5f                   	pop    %edi
80104b01:	5d                   	pop    %ebp
80104b02:	c3                   	ret
80104b03:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  r = lk->locked && (lk->pid == myproc()->pid);
80104b08:	8b 5b 3c             	mov    0x3c(%ebx),%ebx
80104b0b:	e8 90 f5 ff ff       	call   801040a0 <myproc>
80104b10:	39 58 10             	cmp    %ebx,0x10(%eax)
80104b13:	0f 94 c0             	sete   %al
80104b16:	0f b6 c0             	movzbl %al,%eax
80104b19:	89 c7                	mov    %eax,%edi
80104b1b:	eb d3                	jmp    80104af0 <holdingsleep+0x20>
80104b1d:	66 90                	xchg   %ax,%ax
80104b1f:	90                   	nop

80104b20 <initlock>:
#include "proc.h"
#include "spinlock.h"

void
initlock(struct spinlock *lk, char *name)
{
80104b20:	55                   	push   %ebp
80104b21:	89 e5                	mov    %esp,%ebp
80104b23:	8b 45 08             	mov    0x8(%ebp),%eax
  lk->name = name;
80104b26:	8b 55 0c             	mov    0xc(%ebp),%edx
  lk->locked = 0;
80104b29:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  lk->name = name;
80104b2f:	89 50 04             	mov    %edx,0x4(%eax)
  lk->cpu = 0;
80104b32:	c7 40 08 00 00 00 00 	movl   $0x0,0x8(%eax)
}
80104b39:	5d                   	pop    %ebp
80104b3a:	c3                   	ret
80104b3b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

80104b40 <getcallerpcs>:
}

// Record the current call stack in pcs[] by following the %ebp chain.
void
getcallerpcs(void *v, uint pcs[])
{
80104b40:	55                   	push   %ebp
  uint *ebp;
  int i;

  ebp = (uint*)v - 2;
  for(i = 0; i < 10; i++){
80104b41:	31 d2                	xor    %edx,%edx
{
80104b43:	89 e5                	mov    %esp,%ebp
80104b45:	53                   	push   %ebx
  ebp = (uint*)v - 2;
80104b46:	8b 45 08             	mov    0x8(%ebp),%eax
{
80104b49:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  ebp = (uint*)v - 2;
80104b4c:	83 e8 08             	sub    $0x8,%eax
  for(i = 0; i < 10; i++){
80104b4f:	90                   	nop
80104b50:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80104b57:	00 
80104b58:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80104b5f:	00 
    if(ebp == 0 || ebp < (uint*)KERNBASE || ebp == (uint*)0xffffffff)
80104b60:	8d 98 00 00 00 80    	lea    -0x80000000(%eax),%ebx
80104b66:	81 fb fe ff ff 7f    	cmp    $0x7ffffffe,%ebx
80104b6c:	77 1a                	ja     80104b88 <getcallerpcs+0x48>
      break;
    pcs[i] = ebp[1];     // saved %eip
80104b6e:	8b 58 04             	mov    0x4(%eax),%ebx
80104b71:	89 1c 91             	mov    %ebx,(%ecx,%edx,4)
  for(i = 0; i < 10; i++){
80104b74:	83 c2 01             	add    $0x1,%edx
    ebp = (uint*)ebp[0]; // saved %ebp
80104b77:	8b 00                	mov    (%eax),%eax
  for(i = 0; i < 10; i++){
80104b79:	83 fa 0a             	cmp    $0xa,%edx
80104b7c:	75 e2                	jne    80104b60 <getcallerpcs+0x20>
  }
  for(; i < 10; i++)
    pcs[i] = 0;
}
80104b7e:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80104b81:	c9                   	leave
80104b82:	c3                   	ret
80104b83:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  for(; i < 10; i++)
80104b88:	8d 04 91             	lea    (%ecx,%edx,4),%eax
80104b8b:	83 c1 28             	add    $0x28,%ecx
80104b8e:	89 ca                	mov    %ecx,%edx
80104b90:	29 c2                	sub    %eax,%edx
80104b92:	83 e2 04             	and    $0x4,%edx
80104b95:	74 29                	je     80104bc0 <getcallerpcs+0x80>
    pcs[i] = 0;
80104b97:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  for(; i < 10; i++)
80104b9d:	83 c0 04             	add    $0x4,%eax
80104ba0:	39 c8                	cmp    %ecx,%eax
80104ba2:	74 da                	je     80104b7e <getcallerpcs+0x3e>
80104ba4:	eb 1a                	jmp    80104bc0 <getcallerpcs+0x80>
80104ba6:	66 90                	xchg   %ax,%ax
80104ba8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80104baf:	00 
80104bb0:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80104bb7:	00 
80104bb8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80104bbf:	00 
    pcs[i] = 0;
80104bc0:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  for(; i < 10; i++)
80104bc6:	83 c0 08             	add    $0x8,%eax
    pcs[i] = 0;
80104bc9:	c7 40 fc 00 00 00 00 	movl   $0x0,-0x4(%eax)
  for(; i < 10; i++)
80104bd0:	39 c8                	cmp    %ecx,%eax
80104bd2:	75 ec                	jne    80104bc0 <getcallerpcs+0x80>
80104bd4:	eb a8                	jmp    80104b7e <getcallerpcs+0x3e>
80104bd6:	66 90                	xchg   %ax,%ax
80104bd8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80104bdf:	00 

80104be0 <pushcli>:
// it takes two popcli to undo two pushcli.  Also, if interrupts
// are off, then pushcli, popcli leaves them off.

void
pushcli(void)
{
80104be0:	55                   	push   %ebp
80104be1:	89 e5                	mov    %esp,%ebp
80104be3:	53                   	push   %ebx
80104be4:	83 ec 04             	sub    $0x4,%esp
80104be7:	9c                   	pushf
80104be8:	5b                   	pop    %ebx
  asm volatile("cli");
80104be9:	fa                   	cli
  int eflags;

  eflags = readeflags();
  cli();
  if(mycpu()->ncli == 0)
80104bea:	e8 11 f4 ff ff       	call   80104000 <mycpu>
80104bef:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
80104bf5:	85 c0                	test   %eax,%eax
80104bf7:	74 17                	je     80104c10 <pushcli+0x30>
    mycpu()->intena = eflags & FL_IF;
  mycpu()->ncli += 1;
80104bf9:	e8 02 f4 ff ff       	call   80104000 <mycpu>
80104bfe:	83 80 a4 00 00 00 01 	addl   $0x1,0xa4(%eax)
}
80104c05:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80104c08:	c9                   	leave
80104c09:	c3                   	ret
80104c0a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    mycpu()->intena = eflags & FL_IF;
80104c10:	e8 eb f3 ff ff       	call   80104000 <mycpu>
80104c15:	81 e3 00 02 00 00    	and    $0x200,%ebx
80104c1b:	89 98 a8 00 00 00    	mov    %ebx,0xa8(%eax)
80104c21:	eb d6                	jmp    80104bf9 <pushcli+0x19>
80104c23:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
80104c28:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80104c2f:	00 

80104c30 <popcli>:

void
popcli(void)
{
80104c30:	55                   	push   %ebp
80104c31:	89 e5                	mov    %esp,%ebp
80104c33:	83 ec 08             	sub    $0x8,%esp
  asm volatile("pushfl; popl %0" : "=r" (eflags));
80104c36:	9c                   	pushf
80104c37:	58                   	pop    %eax
  if(readeflags()&FL_IF)
80104c38:	f6 c4 02             	test   $0x2,%ah
80104c3b:	75 35                	jne    80104c72 <popcli+0x42>
    panic("popcli - interruptible");
  if(--mycpu()->ncli < 0)
80104c3d:	e8 be f3 ff ff       	call   80104000 <mycpu>
80104c42:	83 a8 a4 00 00 00 01 	subl   $0x1,0xa4(%eax)
80104c49:	78 34                	js     80104c7f <popcli+0x4f>
    panic("popcli");
  if(mycpu()->ncli == 0 && mycpu()->intena)
80104c4b:	e8 b0 f3 ff ff       	call   80104000 <mycpu>
80104c50:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
80104c56:	85 d2                	test   %edx,%edx
80104c58:	74 06                	je     80104c60 <popcli+0x30>
    sti();
}
80104c5a:	c9                   	leave
80104c5b:	c3                   	ret
80104c5c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
  if(mycpu()->ncli == 0 && mycpu()->intena)
80104c60:	e8 9b f3 ff ff       	call   80104000 <mycpu>
80104c65:	8b 80 a8 00 00 00    	mov    0xa8(%eax),%eax
80104c6b:	85 c0                	test   %eax,%eax
80104c6d:	74 eb                	je     80104c5a <popcli+0x2a>
  asm volatile("sti");
80104c6f:	fb                   	sti
}
80104c70:	c9                   	leave
80104c71:	c3                   	ret
    panic("popcli - interruptible");
80104c72:	83 ec 0c             	sub    $0xc,%esp
80104c75:	68 c3 7c 10 80       	push   $0x80107cc3
80104c7a:	e8 01 b8 ff ff       	call   80100480 <panic>
    panic("popcli");
80104c7f:	83 ec 0c             	sub    $0xc,%esp
80104c82:	68 da 7c 10 80       	push   $0x80107cda
80104c87:	e8 f4 b7 ff ff       	call   80100480 <panic>
80104c8c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

80104c90 <holding>:
{
80104c90:	55                   	push   %ebp
80104c91:	89 e5                	mov    %esp,%ebp
80104c93:	53                   	push   %ebx
80104c94:	31 db                	xor    %ebx,%ebx
80104c96:	83 ec 04             	sub    $0x4,%esp
  pushcli();
80104c99:	e8 42 ff ff ff       	call   80104be0 <pushcli>
  r = lock->locked && lock->cpu == mycpu();
80104c9e:	8b 45 08             	mov    0x8(%ebp),%eax
80104ca1:	8b 10                	mov    (%eax),%edx
80104ca3:	85 d2                	test   %edx,%edx
80104ca5:	75 11                	jne    80104cb8 <holding+0x28>
  popcli();
80104ca7:	e8 84 ff ff ff       	call   80104c30 <popcli>
}
80104cac:	89 d8                	mov    %ebx,%eax
80104cae:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80104cb1:	c9                   	leave
80104cb2:	c3                   	ret
80104cb3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  r = lock->locked && lock->cpu == mycpu();
80104cb8:	8b 58 08             	mov    0x8(%eax),%ebx
80104cbb:	e8 40 f3 ff ff       	call   80104000 <mycpu>
80104cc0:	39 c3                	cmp    %eax,%ebx
80104cc2:	0f 94 c3             	sete   %bl
  popcli();
80104cc5:	e8 66 ff ff ff       	call   80104c30 <popcli>
  r = lock->locked && lock->cpu == mycpu();
80104cca:	0f b6 db             	movzbl %bl,%ebx
}
80104ccd:	89 d8                	mov    %ebx,%eax
80104ccf:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80104cd2:	c9                   	leave
80104cd3:	c3                   	ret
80104cd4:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
80104cd8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80104cdf:	00 

80104ce0 <release>:
{
80104ce0:	55                   	push   %ebp
80104ce1:	89 e5                	mov    %esp,%ebp
80104ce3:	56                   	push   %esi
80104ce4:	53                   	push   %ebx
80104ce5:	8b 5d 08             	mov    0x8(%ebp),%ebx
  pushcli();
80104ce8:	e8 f3 fe ff ff       	call   80104be0 <pushcli>
  r = lock->locked && lock->cpu == mycpu();
80104ced:	8b 03                	mov    (%ebx),%eax
80104cef:	85 c0                	test   %eax,%eax
80104cf1:	75 15                	jne    80104d08 <release+0x28>
  popcli();
80104cf3:	e8 38 ff ff ff       	call   80104c30 <popcli>
    panic("release");
80104cf8:	83 ec 0c             	sub    $0xc,%esp
80104cfb:	68 e1 7c 10 80       	push   $0x80107ce1
80104d00:	e8 7b b7 ff ff       	call   80100480 <panic>
80104d05:	8d 76 00             	lea    0x0(%esi),%esi
  r = lock->locked && lock->cpu == mycpu();
80104d08:	8b 73 08             	mov    0x8(%ebx),%esi
80104d0b:	e8 f0 f2 ff ff       	call   80104000 <mycpu>
80104d10:	39 c6                	cmp    %eax,%esi
80104d12:	75 df                	jne    80104cf3 <release+0x13>
  popcli();
80104d14:	e8 17 ff ff ff       	call   80104c30 <popcli>
  lk->pcs[0] = 0;
80104d19:	c7 43 0c 00 00 00 00 	movl   $0x0,0xc(%ebx)
  lk->cpu = 0;
80104d20:	c7 43 08 00 00 00 00 	movl   $0x0,0x8(%ebx)
  __sync_synchronize();
80104d27:	f0 83 0c 24 00       	lock orl $0x0,(%esp)
  asm volatile("movl $0, %0" : "+m" (lk->locked) : );
80104d2c:	c7 03 00 00 00 00    	movl   $0x0,(%ebx)
}
80104d32:	8d 65 f8             	lea    -0x8(%ebp),%esp
80104d35:	5b                   	pop    %ebx
80104d36:	5e                   	pop    %esi
80104d37:	5d                   	pop    %ebp
  popcli();
80104d38:	e9 f3 fe ff ff       	jmp    80104c30 <popcli>
80104d3d:	8d 76 00             	lea    0x0(%esi),%esi

80104d40 <acquire>:
{
80104d40:	55                   	push   %ebp
80104d41:	89 e5                	mov    %esp,%ebp
80104d43:	56                   	push   %esi
80104d44:	53                   	push   %ebx
  pushcli(); // disable interrupts to avoid deadlock.
80104d45:	e8 96 fe ff ff       	call   80104be0 <pushcli>
  if(holding(lk))
80104d4a:	8b 5d 08             	mov    0x8(%ebp),%ebx
  pushcli();
80104d4d:	e8 8e fe ff ff       	call   80104be0 <pushcli>
  r = lock->locked && lock->cpu == mycpu();
80104d52:	8b 03                	mov    (%ebx),%eax
80104d54:	85 c0                	test   %eax,%eax
80104d56:	0f 85 c4 00 00 00    	jne    80104e20 <acquire+0xe0>
  popcli();
80104d5c:	e8 cf fe ff ff       	call   80104c30 <popcli>
  asm volatile("lock; xchgl %0, %1" :
80104d61:	b8 01 00 00 00       	mov    $0x1,%eax
80104d66:	f0 87 03             	lock xchg %eax,(%ebx)
               "+m" (*addr), "=a" (result) :
               "1" (newval) :
               "cc");
  return result;
80104d69:	8b 55 08             	mov    0x8(%ebp),%edx
  while(xchg(&lk->locked, 1) != 0)
80104d6c:	85 c0                	test   %eax,%eax
80104d6e:	74 0c                	je     80104d7c <acquire+0x3c>
  asm volatile("lock; xchgl %0, %1" :
80104d70:	b8 01 00 00 00       	mov    $0x1,%eax
80104d75:	f0 87 02             	lock xchg %eax,(%edx)
80104d78:	85 c0                	test   %eax,%eax
80104d7a:	75 f4                	jne    80104d70 <acquire+0x30>
  __sync_synchronize();
80104d7c:	f0 83 0c 24 00       	lock orl $0x0,(%esp)
  lk->cpu = mycpu();
80104d81:	8b 5d 08             	mov    0x8(%ebp),%ebx
80104d84:	e8 77 f2 ff ff       	call   80104000 <mycpu>
  ebp = (uint*)v - 2;
80104d89:	89 ea                	mov    %ebp,%edx
  lk->cpu = mycpu();
80104d8b:	89 43 08             	mov    %eax,0x8(%ebx)
  for(i = 0; i < 10; i++){
80104d8e:	31 c0                	xor    %eax,%eax
80104d90:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80104d97:	00 
80104d98:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80104d9f:	00 
    if(ebp == 0 || ebp < (uint*)KERNBASE || ebp == (uint*)0xffffffff)
80104da0:	8d 8a 00 00 00 80    	lea    -0x80000000(%edx),%ecx
80104da6:	81 f9 fe ff ff 7f    	cmp    $0x7ffffffe,%ecx
80104dac:	77 22                	ja     80104dd0 <acquire+0x90>
    pcs[i] = ebp[1];     // saved %eip
80104dae:	8b 4a 04             	mov    0x4(%edx),%ecx
80104db1:	89 4c 83 0c          	mov    %ecx,0xc(%ebx,%eax,4)
  for(i = 0; i < 10; i++){
80104db5:	83 c0 01             	add    $0x1,%eax
    ebp = (uint*)ebp[0]; // saved %ebp
80104db8:	8b 12                	mov    (%edx),%edx
  for(i = 0; i < 10; i++){
80104dba:	83 f8 0a             	cmp    $0xa,%eax
80104dbd:	75 e1                	jne    80104da0 <acquire+0x60>
}
80104dbf:	8d 65 f8             	lea    -0x8(%ebp),%esp
80104dc2:	5b                   	pop    %ebx
80104dc3:	5e                   	pop    %esi
80104dc4:	5d                   	pop    %ebp
80104dc5:	c3                   	ret
80104dc6:	66 90                	xchg   %ax,%ax
80104dc8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80104dcf:	00 
  for(; i < 10; i++)
80104dd0:	8d 44 83 0c          	lea    0xc(%ebx,%eax,4),%eax
80104dd4:	83 c3 34             	add    $0x34,%ebx
80104dd7:	89 da                	mov    %ebx,%edx
80104dd9:	29 c2                	sub    %eax,%edx
80104ddb:	83 e2 04             	and    $0x4,%edx
80104dde:	74 20                	je     80104e00 <acquire+0xc0>
    pcs[i] = 0;
80104de0:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  for(; i < 10; i++)
80104de6:	83 c0 04             	add    $0x4,%eax
80104de9:	39 d8                	cmp    %ebx,%eax
80104deb:	74 d2                	je     80104dbf <acquire+0x7f>
80104ded:	8d 76 00             	lea    0x0(%esi),%esi
80104df0:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80104df7:	00 
80104df8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80104dff:	00 
    pcs[i] = 0;
80104e00:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  for(; i < 10; i++)
80104e06:	83 c0 08             	add    $0x8,%eax
    pcs[i] = 0;
80104e09:	c7 40 fc 00 00 00 00 	movl   $0x0,-0x4(%eax)
  for(; i < 10; i++)
80104e10:	39 d8                	cmp    %ebx,%eax
80104e12:	75 ec                	jne    80104e00 <acquire+0xc0>
80104e14:	eb a9                	jmp    80104dbf <acquire+0x7f>
80104e16:	66 90                	xchg   %ax,%ax
80104e18:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80104e1f:	00 
  r = lock->locked && lock->cpu == mycpu();
80104e20:	8b 73 08             	mov    0x8(%ebx),%esi
80104e23:	e8 d8 f1 ff ff       	call   80104000 <mycpu>
80104e28:	39 c6                	cmp    %eax,%esi
80104e2a:	0f 85 2c ff ff ff    	jne    80104d5c <acquire+0x1c>
  popcli();
80104e30:	e8 fb fd ff ff       	call   80104c30 <popcli>
    panic("acquire");
80104e35:	83 ec 0c             	sub    $0xc,%esp
80104e38:	68 e9 7c 10 80       	push   $0x80107ce9
80104e3d:	e8 3e b6 ff ff       	call   80100480 <panic>
80104e42:	66 90                	xchg   %ax,%ax
80104e44:	66 90                	xchg   %ax,%ax
80104e46:	66 90                	xchg   %ax,%ax
80104e48:	66 90                	xchg   %ax,%ax
80104e4a:	66 90                	xchg   %ax,%ax
80104e4c:	66 90                	xchg   %ax,%ax
80104e4e:	66 90                	xchg   %ax,%ax
80104e50:	66 90                	xchg   %ax,%ax
80104e52:	66 90                	xchg   %ax,%ax
80104e54:	66 90                	xchg   %ax,%ax
80104e56:	66 90                	xchg   %ax,%ax
80104e58:	66 90                	xchg   %ax,%ax
80104e5a:	66 90                	xchg   %ax,%ax
80104e5c:	66 90                	xchg   %ax,%ax
80104e5e:	66 90                	xchg   %ax,%ax

80104e60 <memset>:
#include "types.h"
#include "x86.h"

void*
memset(void *dst, int c, uint n)
{
80104e60:	55                   	push   %ebp
80104e61:	89 e5                	mov    %esp,%ebp
80104e63:	57                   	push   %edi
80104e64:	8b 55 08             	mov    0x8(%ebp),%edx
80104e67:	8b 4d 10             	mov    0x10(%ebp),%ecx
  if ((int)dst%4 == 0 && n%4 == 0){
80104e6a:	89 d0                	mov    %edx,%eax
80104e6c:	09 c8                	or     %ecx,%eax
80104e6e:	a8 03                	test   $0x3,%al
80104e70:	75 1e                	jne    80104e90 <memset+0x30>
    c &= 0xFF;
80104e72:	0f b6 45 0c          	movzbl 0xc(%ebp),%eax
    stosl(dst, (c<<24)|(c<<16)|(c<<8)|c, n/4);
80104e76:	c1 e9 02             	shr    $0x2,%ecx
  asm volatile("cld; rep stosl" :
80104e79:	89 d7                	mov    %edx,%edi
80104e7b:	69 c0 01 01 01 01    	imul   $0x1010101,%eax,%eax
80104e81:	fc                   	cld
80104e82:	f3 ab                	rep stos %eax,%es:(%edi)
  } else
    stosb(dst, c, n);
  return dst;
}
80104e84:	8b 7d fc             	mov    -0x4(%ebp),%edi
80104e87:	89 d0                	mov    %edx,%eax
80104e89:	c9                   	leave
80104e8a:	c3                   	ret
80104e8b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  asm volatile("cld; rep stosb" :
80104e90:	8b 45 0c             	mov    0xc(%ebp),%eax
80104e93:	89 d7                	mov    %edx,%edi
80104e95:	fc                   	cld
80104e96:	f3 aa                	rep stos %al,%es:(%edi)
80104e98:	8b 7d fc             	mov    -0x4(%ebp),%edi
80104e9b:	89 d0                	mov    %edx,%eax
80104e9d:	c9                   	leave
80104e9e:	c3                   	ret
80104e9f:	90                   	nop

80104ea0 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint n)
{
80104ea0:	55                   	push   %ebp
80104ea1:	89 e5                	mov    %esp,%ebp
80104ea3:	56                   	push   %esi
80104ea4:	8b 75 10             	mov    0x10(%ebp),%esi
80104ea7:	8b 45 08             	mov    0x8(%ebp),%eax
80104eaa:	53                   	push   %ebx
80104eab:	8b 55 0c             	mov    0xc(%ebp),%edx
  const uchar *s1, *s2;

  s1 = v1;
  s2 = v2;
  while(n-- > 0){
80104eae:	85 f6                	test   %esi,%esi
80104eb0:	74 2e                	je     80104ee0 <memcmp+0x40>
80104eb2:	01 c6                	add    %eax,%esi
80104eb4:	eb 14                	jmp    80104eca <memcmp+0x2a>
80104eb6:	66 90                	xchg   %ax,%ax
80104eb8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80104ebf:	00 
    if(*s1 != *s2)
      return *s1 - *s2;
    s1++, s2++;
80104ec0:	83 c0 01             	add    $0x1,%eax
80104ec3:	83 c2 01             	add    $0x1,%edx
  while(n-- > 0){
80104ec6:	39 f0                	cmp    %esi,%eax
80104ec8:	74 16                	je     80104ee0 <memcmp+0x40>
    if(*s1 != *s2)
80104eca:	0f b6 08             	movzbl (%eax),%ecx
80104ecd:	0f b6 1a             	movzbl (%edx),%ebx
80104ed0:	38 d9                	cmp    %bl,%cl
80104ed2:	74 ec                	je     80104ec0 <memcmp+0x20>
      return *s1 - *s2;
80104ed4:	0f b6 c1             	movzbl %cl,%eax
80104ed7:	29 d8                	sub    %ebx,%eax
  }

  return 0;
}
80104ed9:	5b                   	pop    %ebx
80104eda:	5e                   	pop    %esi
80104edb:	5d                   	pop    %ebp
80104edc:	c3                   	ret
80104edd:	8d 76 00             	lea    0x0(%esi),%esi
80104ee0:	5b                   	pop    %ebx
  return 0;
80104ee1:	31 c0                	xor    %eax,%eax
}
80104ee3:	5e                   	pop    %esi
80104ee4:	5d                   	pop    %ebp
80104ee5:	c3                   	ret
80104ee6:	66 90                	xchg   %ax,%ax
80104ee8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80104eef:	00 

80104ef0 <memmove>:

void*
memmove(void *dst, const void *src, uint n)
{
80104ef0:	55                   	push   %ebp
80104ef1:	89 e5                	mov    %esp,%ebp
80104ef3:	57                   	push   %edi
80104ef4:	8b 55 08             	mov    0x8(%ebp),%edx
80104ef7:	8b 45 10             	mov    0x10(%ebp),%eax
80104efa:	56                   	push   %esi
80104efb:	8b 75 0c             	mov    0xc(%ebp),%esi
  const char *s;
  char *d;

  s = src;
  d = dst;
  if(s < d && s + n > d){
80104efe:	39 d6                	cmp    %edx,%esi
80104f00:	73 26                	jae    80104f28 <memmove+0x38>
80104f02:	8d 0c 06             	lea    (%esi,%eax,1),%ecx
80104f05:	39 ca                	cmp    %ecx,%edx
80104f07:	73 1f                	jae    80104f28 <memmove+0x38>
    s += n;
    d += n;
    while(n-- > 0)
80104f09:	85 c0                	test   %eax,%eax
80104f0b:	74 0f                	je     80104f1c <memmove+0x2c>
80104f0d:	83 e8 01             	sub    $0x1,%eax
      *--d = *--s;
80104f10:	0f b6 0c 06          	movzbl (%esi,%eax,1),%ecx
80104f14:	88 0c 02             	mov    %cl,(%edx,%eax,1)
    while(n-- > 0)
80104f17:	83 e8 01             	sub    $0x1,%eax
80104f1a:	73 f4                	jae    80104f10 <memmove+0x20>
  } else
    while(n-- > 0)
      *d++ = *s++;

  return dst;
}
80104f1c:	5e                   	pop    %esi
80104f1d:	89 d0                	mov    %edx,%eax
80104f1f:	5f                   	pop    %edi
80104f20:	5d                   	pop    %ebp
80104f21:	c3                   	ret
80104f22:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    while(n-- > 0)
80104f28:	8d 0c 06             	lea    (%esi,%eax,1),%ecx
80104f2b:	89 d7                	mov    %edx,%edi
80104f2d:	85 c0                	test   %eax,%eax
80104f2f:	74 eb                	je     80104f1c <memmove+0x2c>
80104f31:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
80104f38:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80104f3f:	00 
      *d++ = *s++;
80104f40:	a4                   	movsb  %ds:(%esi),%es:(%edi)
    while(n-- > 0)
80104f41:	39 f1                	cmp    %esi,%ecx
80104f43:	75 fb                	jne    80104f40 <memmove+0x50>
}
80104f45:	5e                   	pop    %esi
80104f46:	89 d0                	mov    %edx,%eax
80104f48:	5f                   	pop    %edi
80104f49:	5d                   	pop    %ebp
80104f4a:	c3                   	ret
80104f4b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

80104f50 <memcpy>:

// memcpy exists to placate GCC.  Use memmove.
void*
memcpy(void *dst, const void *src, uint n)
{
  return memmove(dst, src, n);
80104f50:	eb 9e                	jmp    80104ef0 <memmove>
80104f52:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
80104f58:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80104f5f:	00 

80104f60 <strncmp>:
}

int
strncmp(const char *p, const char *q, uint n)
{
80104f60:	55                   	push   %ebp
80104f61:	89 e5                	mov    %esp,%ebp
80104f63:	53                   	push   %ebx
80104f64:	8b 55 10             	mov    0x10(%ebp),%edx
80104f67:	8b 45 08             	mov    0x8(%ebp),%eax
80104f6a:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  while(n > 0 && *p && *p == *q)
80104f6d:	85 d2                	test   %edx,%edx
80104f6f:	75 16                	jne    80104f87 <strncmp+0x27>
80104f71:	eb 2d                	jmp    80104fa0 <strncmp+0x40>
80104f73:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
80104f78:	3a 19                	cmp    (%ecx),%bl
80104f7a:	75 12                	jne    80104f8e <strncmp+0x2e>
    n--, p++, q++;
80104f7c:	83 c0 01             	add    $0x1,%eax
80104f7f:	83 c1 01             	add    $0x1,%ecx
  while(n > 0 && *p && *p == *q)
80104f82:	83 ea 01             	sub    $0x1,%edx
80104f85:	74 19                	je     80104fa0 <strncmp+0x40>
80104f87:	0f b6 18             	movzbl (%eax),%ebx
80104f8a:	84 db                	test   %bl,%bl
80104f8c:	75 ea                	jne    80104f78 <strncmp+0x18>
  if(n == 0)
    return 0;
  return (uchar)*p - (uchar)*q;
80104f8e:	0f b6 00             	movzbl (%eax),%eax
80104f91:	0f b6 11             	movzbl (%ecx),%edx
}
80104f94:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80104f97:	c9                   	leave
  return (uchar)*p - (uchar)*q;
80104f98:	29 d0                	sub    %edx,%eax
}
80104f9a:	c3                   	ret
80104f9b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
80104fa0:	8b 5d fc             	mov    -0x4(%ebp),%ebx
    return 0;
80104fa3:	31 c0                	xor    %eax,%eax
}
80104fa5:	c9                   	leave
80104fa6:	c3                   	ret
80104fa7:	90                   	nop
80104fa8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80104faf:	00 

80104fb0 <strncpy>:

char*
strncpy(char *s, const char *t, int n)
{
80104fb0:	55                   	push   %ebp
80104fb1:	89 e5                	mov    %esp,%ebp
80104fb3:	53                   	push   %ebx
80104fb4:	8b 4d 0c             	mov    0xc(%ebp),%ecx
80104fb7:	8b 55 10             	mov    0x10(%ebp),%edx
  char *os;

  os = s;
  while(n-- > 0 && (*s++ = *t++) != 0)
80104fba:	8b 45 08             	mov    0x8(%ebp),%eax
80104fbd:	eb 14                	jmp    80104fd3 <strncpy+0x23>
80104fbf:	90                   	nop
80104fc0:	0f b6 19             	movzbl (%ecx),%ebx
80104fc3:	83 c1 01             	add    $0x1,%ecx
80104fc6:	83 c0 01             	add    $0x1,%eax
80104fc9:	88 58 ff             	mov    %bl,-0x1(%eax)
80104fcc:	84 db                	test   %bl,%bl
80104fce:	74 10                	je     80104fe0 <strncpy+0x30>
80104fd0:	83 ea 01             	sub    $0x1,%edx
80104fd3:	85 d2                	test   %edx,%edx
80104fd5:	7f e9                	jg     80104fc0 <strncpy+0x10>
    ;
  while(n-- > 0)
    *s++ = 0;
  return os;
}
80104fd7:	8b 45 08             	mov    0x8(%ebp),%eax
80104fda:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80104fdd:	c9                   	leave
80104fde:	c3                   	ret
80104fdf:	90                   	nop
  while(n-- > 0)
80104fe0:	8d 4c 10 ff          	lea    -0x1(%eax,%edx,1),%ecx
80104fe4:	83 ea 01             	sub    $0x1,%edx
80104fe7:	74 ee                	je     80104fd7 <strncpy+0x27>
80104fe9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    *s++ = 0;
80104ff0:	83 c0 01             	add    $0x1,%eax
80104ff3:	89 ca                	mov    %ecx,%edx
80104ff5:	c6 40 ff 00          	movb   $0x0,-0x1(%eax)
  while(n-- > 0)
80104ff9:	29 c2                	sub    %eax,%edx
80104ffb:	85 d2                	test   %edx,%edx
80104ffd:	7f f1                	jg     80104ff0 <strncpy+0x40>
}
80104fff:	8b 45 08             	mov    0x8(%ebp),%eax
80105002:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80105005:	c9                   	leave
80105006:	c3                   	ret
80105007:	90                   	nop
80105008:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010500f:	00 

80105010 <safestrcpy>:

// Like strncpy but guaranteed to NUL-terminate.
char*
safestrcpy(char *s, const char *t, int n)
{
80105010:	55                   	push   %ebp
80105011:	89 e5                	mov    %esp,%ebp
80105013:	53                   	push   %ebx
80105014:	8b 55 10             	mov    0x10(%ebp),%edx
80105017:	8b 45 0c             	mov    0xc(%ebp),%eax
  char *os;

  os = s;
  if(n <= 0)
8010501a:	85 d2                	test   %edx,%edx
8010501c:	7e 39                	jle    80105057 <safestrcpy+0x47>
8010501e:	8d 5c 10 ff          	lea    -0x1(%eax,%edx,1),%ebx
80105022:	8b 55 08             	mov    0x8(%ebp),%edx
80105025:	eb 29                	jmp    80105050 <safestrcpy+0x40>
80105027:	eb 17                	jmp    80105040 <safestrcpy+0x30>
80105029:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
80105030:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80105037:	00 
80105038:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010503f:	00 
    return os;
  while(--n > 0 && (*s++ = *t++) != 0)
80105040:	0f b6 08             	movzbl (%eax),%ecx
80105043:	83 c0 01             	add    $0x1,%eax
80105046:	83 c2 01             	add    $0x1,%edx
80105049:	88 4a ff             	mov    %cl,-0x1(%edx)
8010504c:	84 c9                	test   %cl,%cl
8010504e:	74 04                	je     80105054 <safestrcpy+0x44>
80105050:	39 d8                	cmp    %ebx,%eax
80105052:	75 ec                	jne    80105040 <safestrcpy+0x30>
    ;
  *s = 0;
80105054:	c6 02 00             	movb   $0x0,(%edx)
  return os;
}
80105057:	8b 45 08             	mov    0x8(%ebp),%eax
8010505a:	8b 5d fc             	mov    -0x4(%ebp),%ebx
8010505d:	c9                   	leave
8010505e:	c3                   	ret
8010505f:	90                   	nop

80105060 <strlen>:

int
strlen(const char *s)
{
80105060:	55                   	push   %ebp
  int n;

  for(n = 0; s[n]; n++)
80105061:	31 c0                	xor    %eax,%eax
{
80105063:	89 e5                	mov    %esp,%ebp
80105065:	8b 55 08             	mov    0x8(%ebp),%edx
  for(n = 0; s[n]; n++)
80105068:	80 3a 00             	cmpb   $0x0,(%edx)
8010506b:	74 0c                	je     80105079 <strlen+0x19>
8010506d:	8d 76 00             	lea    0x0(%esi),%esi
80105070:	83 c0 01             	add    $0x1,%eax
80105073:	80 3c 02 00          	cmpb   $0x0,(%edx,%eax,1)
80105077:	75 f7                	jne    80105070 <strlen+0x10>
    ;
  return n;
}
80105079:	5d                   	pop    %ebp
8010507a:	c3                   	ret

8010507b <swtch>:
# a struct context, and save its address in *old.
# Switch stacks to new and pop previously-saved registers.

.globl swtch
swtch:
  movl 4(%esp), %eax
8010507b:	8b 44 24 04          	mov    0x4(%esp),%eax
  movl 8(%esp), %edx
8010507f:	8b 54 24 08          	mov    0x8(%esp),%edx

  # Save old callee-saved registers
  pushl %ebp
80105083:	55                   	push   %ebp
  pushl %ebx
80105084:	53                   	push   %ebx
  pushl %esi
80105085:	56                   	push   %esi
  pushl %edi
80105086:	57                   	push   %edi

  # Switch stacks
  movl %esp, (%eax)
80105087:	89 20                	mov    %esp,(%eax)
  movl %edx, %esp
80105089:	89 d4                	mov    %edx,%esp

  # Load new callee-saved registers
  popl %edi
8010508b:	5f                   	pop    %edi
  popl %esi
8010508c:	5e                   	pop    %esi
  popl %ebx
8010508d:	5b                   	pop    %ebx
  popl %ebp
8010508e:	5d                   	pop    %ebp
  ret
8010508f:	c3                   	ret

80105090 <fetchint>:
// to a saved program counter, and then the first argument.

// Fetch the int at addr from the current process.
int
fetchint(uint addr, int *ip)
{
80105090:	55                   	push   %ebp
80105091:	89 e5                	mov    %esp,%ebp
80105093:	53                   	push   %ebx
80105094:	83 ec 04             	sub    $0x4,%esp
80105097:	8b 5d 08             	mov    0x8(%ebp),%ebx
  struct proc *curproc = myproc();
8010509a:	e8 01 f0 ff ff       	call   801040a0 <myproc>

  if(addr >= curproc->sz || addr+4 > curproc->sz)
8010509f:	8b 00                	mov    (%eax),%eax
801050a1:	39 c3                	cmp    %eax,%ebx
801050a3:	73 1b                	jae    801050c0 <fetchint+0x30>
801050a5:	8d 53 04             	lea    0x4(%ebx),%edx
801050a8:	39 d0                	cmp    %edx,%eax
801050aa:	72 14                	jb     801050c0 <fetchint+0x30>
    return -1;
  *ip = *(int*)(addr);
801050ac:	8b 45 0c             	mov    0xc(%ebp),%eax
801050af:	8b 13                	mov    (%ebx),%edx
801050b1:	89 10                	mov    %edx,(%eax)
  return 0;
801050b3:	31 c0                	xor    %eax,%eax
}
801050b5:	8b 5d fc             	mov    -0x4(%ebp),%ebx
801050b8:	c9                   	leave
801050b9:	c3                   	ret
801050ba:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    return -1;
801050c0:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
801050c5:	eb ee                	jmp    801050b5 <fetchint+0x25>
801050c7:	90                   	nop
801050c8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801050cf:	00 

801050d0 <fetchstr>:
// Fetch the nul-terminated string at addr from the current process.
// Doesn't actually copy the string - just sets *pp to point at it.
// Returns length of string, not including nul.
int
fetchstr(uint addr, char **pp)
{
801050d0:	55                   	push   %ebp
801050d1:	89 e5                	mov    %esp,%ebp
801050d3:	53                   	push   %ebx
801050d4:	83 ec 04             	sub    $0x4,%esp
801050d7:	8b 5d 08             	mov    0x8(%ebp),%ebx
  char *s, *ep;
  struct proc *curproc = myproc();
801050da:	e8 c1 ef ff ff       	call   801040a0 <myproc>

  if(addr >= curproc->sz)
801050df:	3b 18                	cmp    (%eax),%ebx
801050e1:	73 35                	jae    80105118 <fetchstr+0x48>
    return -1;
  *pp = (char*)addr;
801050e3:	8b 55 0c             	mov    0xc(%ebp),%edx
801050e6:	89 1a                	mov    %ebx,(%edx)
  ep = (char*)curproc->sz;
801050e8:	8b 10                	mov    (%eax),%edx
  for(s = *pp; s < ep; s++){
801050ea:	39 d3                	cmp    %edx,%ebx
801050ec:	73 2a                	jae    80105118 <fetchstr+0x48>
801050ee:	89 d8                	mov    %ebx,%eax
801050f0:	eb 15                	jmp    80105107 <fetchstr+0x37>
801050f2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
801050f8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801050ff:	00 
80105100:	83 c0 01             	add    $0x1,%eax
80105103:	39 d0                	cmp    %edx,%eax
80105105:	73 11                	jae    80105118 <fetchstr+0x48>
    if(*s == 0)
80105107:	80 38 00             	cmpb   $0x0,(%eax)
8010510a:	75 f4                	jne    80105100 <fetchstr+0x30>
      return s - *pp;
8010510c:	29 d8                	sub    %ebx,%eax
  }
  return -1;
}
8010510e:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80105111:	c9                   	leave
80105112:	c3                   	ret
80105113:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
80105118:	8b 5d fc             	mov    -0x4(%ebp),%ebx
    return -1;
8010511b:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
}
80105120:	c9                   	leave
80105121:	c3                   	ret
80105122:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
80105128:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010512f:	00 

80105130 <argint>:

// Fetch the nth 32-bit system call argument.
int
argint(int n, int *ip)
{
80105130:	55                   	push   %ebp
80105131:	89 e5                	mov    %esp,%ebp
80105133:	56                   	push   %esi
80105134:	53                   	push   %ebx
  return fetchint((myproc()->tf->esp) + 4 + 4*n, ip);
80105135:	e8 66 ef ff ff       	call   801040a0 <myproc>
8010513a:	8b 55 08             	mov    0x8(%ebp),%edx
8010513d:	8b 40 18             	mov    0x18(%eax),%eax
80105140:	8b 40 44             	mov    0x44(%eax),%eax
80105143:	8d 1c 90             	lea    (%eax,%edx,4),%ebx
  struct proc *curproc = myproc();
80105146:	e8 55 ef ff ff       	call   801040a0 <myproc>
  return fetchint((myproc()->tf->esp) + 4 + 4*n, ip);
8010514b:	8d 73 04             	lea    0x4(%ebx),%esi
  if(addr >= curproc->sz || addr+4 > curproc->sz)
8010514e:	8b 00                	mov    (%eax),%eax
80105150:	39 c6                	cmp    %eax,%esi
80105152:	73 1c                	jae    80105170 <argint+0x40>
80105154:	8d 53 08             	lea    0x8(%ebx),%edx
80105157:	39 d0                	cmp    %edx,%eax
80105159:	72 15                	jb     80105170 <argint+0x40>
  *ip = *(int*)(addr);
8010515b:	8b 45 0c             	mov    0xc(%ebp),%eax
8010515e:	8b 53 04             	mov    0x4(%ebx),%edx
80105161:	89 10                	mov    %edx,(%eax)
  return 0;
80105163:	31 c0                	xor    %eax,%eax
}
80105165:	5b                   	pop    %ebx
80105166:	5e                   	pop    %esi
80105167:	5d                   	pop    %ebp
80105168:	c3                   	ret
80105169:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    return -1;
80105170:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  return fetchint((myproc()->tf->esp) + 4 + 4*n, ip);
80105175:	eb ee                	jmp    80105165 <argint+0x35>
80105177:	90                   	nop
80105178:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010517f:	00 

80105180 <argptr>:
// Fetch the nth word-sized system call argument as a pointer
// to a block of memory of size bytes.  Check that the pointer
// lies within the process address space.
int
argptr(int n, char **pp, int size)
{
80105180:	55                   	push   %ebp
80105181:	89 e5                	mov    %esp,%ebp
80105183:	57                   	push   %edi
80105184:	56                   	push   %esi
80105185:	53                   	push   %ebx
80105186:	83 ec 0c             	sub    $0xc,%esp
  int i;
  struct proc *curproc = myproc();
80105189:	e8 12 ef ff ff       	call   801040a0 <myproc>
8010518e:	89 c6                	mov    %eax,%esi
  return fetchint((myproc()->tf->esp) + 4 + 4*n, ip);
80105190:	e8 0b ef ff ff       	call   801040a0 <myproc>
80105195:	8b 55 08             	mov    0x8(%ebp),%edx
80105198:	8b 40 18             	mov    0x18(%eax),%eax
8010519b:	8b 40 44             	mov    0x44(%eax),%eax
8010519e:	8d 3c 90             	lea    (%eax,%edx,4),%edi
  struct proc *curproc = myproc();
801051a1:	e8 fa ee ff ff       	call   801040a0 <myproc>
  return fetchint((myproc()->tf->esp) + 4 + 4*n, ip);
801051a6:	8d 5f 04             	lea    0x4(%edi),%ebx
  if(addr >= curproc->sz || addr+4 > curproc->sz)
801051a9:	8b 00                	mov    (%eax),%eax
801051ab:	39 c3                	cmp    %eax,%ebx
801051ad:	73 31                	jae    801051e0 <argptr+0x60>
801051af:	8d 57 08             	lea    0x8(%edi),%edx
801051b2:	39 d0                	cmp    %edx,%eax
801051b4:	72 2a                	jb     801051e0 <argptr+0x60>
 
  if(argint(n, &i) < 0)
    return -1;
  if(size < 0 || (uint)i >= curproc->sz || (uint)i+size > curproc->sz)
801051b6:	8b 45 10             	mov    0x10(%ebp),%eax
801051b9:	85 c0                	test   %eax,%eax
801051bb:	78 23                	js     801051e0 <argptr+0x60>
  *ip = *(int*)(addr);
801051bd:	8b 57 04             	mov    0x4(%edi),%edx
  if(size < 0 || (uint)i >= curproc->sz || (uint)i+size > curproc->sz)
801051c0:	8b 0e                	mov    (%esi),%ecx
801051c2:	39 ca                	cmp    %ecx,%edx
801051c4:	73 1a                	jae    801051e0 <argptr+0x60>
801051c6:	8b 45 10             	mov    0x10(%ebp),%eax
801051c9:	01 d0                	add    %edx,%eax
801051cb:	39 c1                	cmp    %eax,%ecx
801051cd:	72 11                	jb     801051e0 <argptr+0x60>
    return -1;
  *pp = (char*)i;
801051cf:	8b 45 0c             	mov    0xc(%ebp),%eax
801051d2:	89 10                	mov    %edx,(%eax)
  return 0;
801051d4:	31 c0                	xor    %eax,%eax
}
801051d6:	83 c4 0c             	add    $0xc,%esp
801051d9:	5b                   	pop    %ebx
801051da:	5e                   	pop    %esi
801051db:	5f                   	pop    %edi
801051dc:	5d                   	pop    %ebp
801051dd:	c3                   	ret
801051de:	66 90                	xchg   %ax,%ax
    return -1;
801051e0:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
801051e5:	eb ef                	jmp    801051d6 <argptr+0x56>
801051e7:	90                   	nop
801051e8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801051ef:	00 

801051f0 <argstr>:
// Check that the pointer is valid and the string is nul-terminated.
// (There is no shared writable memory, so the string can't change
// between this check and being used by the kernel.)
int
argstr(int n, char **pp)
{
801051f0:	55                   	push   %ebp
801051f1:	89 e5                	mov    %esp,%ebp
801051f3:	56                   	push   %esi
801051f4:	53                   	push   %ebx
  return fetchint((myproc()->tf->esp) + 4 + 4*n, ip);
801051f5:	e8 a6 ee ff ff       	call   801040a0 <myproc>
801051fa:	8b 55 08             	mov    0x8(%ebp),%edx
801051fd:	8b 40 18             	mov    0x18(%eax),%eax
80105200:	8b 40 44             	mov    0x44(%eax),%eax
80105203:	8d 1c 90             	lea    (%eax,%edx,4),%ebx
  struct proc *curproc = myproc();
80105206:	e8 95 ee ff ff       	call   801040a0 <myproc>
  return fetchint((myproc()->tf->esp) + 4 + 4*n, ip);
8010520b:	8d 73 04             	lea    0x4(%ebx),%esi
  if(addr >= curproc->sz || addr+4 > curproc->sz)
8010520e:	8b 00                	mov    (%eax),%eax
80105210:	39 c6                	cmp    %eax,%esi
80105212:	73 44                	jae    80105258 <argstr+0x68>
80105214:	8d 53 08             	lea    0x8(%ebx),%edx
80105217:	39 d0                	cmp    %edx,%eax
80105219:	72 3d                	jb     80105258 <argstr+0x68>
  *ip = *(int*)(addr);
8010521b:	8b 5b 04             	mov    0x4(%ebx),%ebx
  struct proc *curproc = myproc();
8010521e:	e8 7d ee ff ff       	call   801040a0 <myproc>
  if(addr >= curproc->sz)
80105223:	3b 18                	cmp    (%eax),%ebx
80105225:	73 31                	jae    80105258 <argstr+0x68>
  *pp = (char*)addr;
80105227:	8b 55 0c             	mov    0xc(%ebp),%edx
8010522a:	89 1a                	mov    %ebx,(%edx)
  ep = (char*)curproc->sz;
8010522c:	8b 10                	mov    (%eax),%edx
  for(s = *pp; s < ep; s++){
8010522e:	39 d3                	cmp    %edx,%ebx
80105230:	73 26                	jae    80105258 <argstr+0x68>
80105232:	89 d8                	mov    %ebx,%eax
80105234:	eb 11                	jmp    80105247 <argstr+0x57>
80105236:	66 90                	xchg   %ax,%ax
80105238:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010523f:	00 
80105240:	83 c0 01             	add    $0x1,%eax
80105243:	39 d0                	cmp    %edx,%eax
80105245:	73 11                	jae    80105258 <argstr+0x68>
    if(*s == 0)
80105247:	80 38 00             	cmpb   $0x0,(%eax)
8010524a:	75 f4                	jne    80105240 <argstr+0x50>
      return s - *pp;
8010524c:	29 d8                	sub    %ebx,%eax
  int addr;
  if(argint(n, &addr) < 0)
    return -1;
  return fetchstr(addr, pp);
}
8010524e:	5b                   	pop    %ebx
8010524f:	5e                   	pop    %esi
80105250:	5d                   	pop    %ebp
80105251:	c3                   	ret
80105252:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
80105258:	5b                   	pop    %ebx
    return -1;
80105259:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
}
8010525e:	5e                   	pop    %esi
8010525f:	5d                   	pop    %ebp
80105260:	c3                   	ret
80105261:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
80105268:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010526f:	00 

80105270 <syscall>:
[SYS_close]   sys_close,
};

void
syscall(void)
{
80105270:	55                   	push   %ebp
80105271:	89 e5                	mov    %esp,%ebp
80105273:	53                   	push   %ebx
80105274:	83 ec 04             	sub    $0x4,%esp
  int num;
  struct proc *curproc = myproc();
80105277:	e8 24 ee ff ff       	call   801040a0 <myproc>
8010527c:	89 c3                	mov    %eax,%ebx

  num = curproc->tf->eax;
8010527e:	8b 40 18             	mov    0x18(%eax),%eax
80105281:	8b 40 1c             	mov    0x1c(%eax),%eax
  if(num > 0 && num < NELEM(syscalls) && syscalls[num]) {
80105284:	8d 50 ff             	lea    -0x1(%eax),%edx
80105287:	83 fa 14             	cmp    $0x14,%edx
8010528a:	77 24                	ja     801052b0 <syscall+0x40>
8010528c:	8b 14 85 a0 82 10 80 	mov    -0x7fef7d60(,%eax,4),%edx
80105293:	85 d2                	test   %edx,%edx
80105295:	74 19                	je     801052b0 <syscall+0x40>
    curproc->tf->eax = syscalls[num]();
80105297:	ff d2                	call   *%edx
80105299:	89 c2                	mov    %eax,%edx
8010529b:	8b 43 18             	mov    0x18(%ebx),%eax
8010529e:	89 50 1c             	mov    %edx,0x1c(%eax)
  } else {
    cprintf("%d %s: unknown sys call %d\n",
            curproc->pid, curproc->name, num);
    curproc->tf->eax = -1;
  }
}
801052a1:	8b 5d fc             	mov    -0x4(%ebp),%ebx
801052a4:	c9                   	leave
801052a5:	c3                   	ret
801052a6:	66 90                	xchg   %ax,%ax
801052a8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801052af:	00 
    cprintf("%d %s: unknown sys call %d\n",
801052b0:	50                   	push   %eax
            curproc->pid, curproc->name, num);
801052b1:	8d 43 6c             	lea    0x6c(%ebx),%eax
    cprintf("%d %s: unknown sys call %d\n",
801052b4:	50                   	push   %eax
801052b5:	ff 73 10             	push   0x10(%ebx)
801052b8:	68 f1 7c 10 80       	push   $0x80107cf1
801052bd:	e8 4e b6 ff ff       	call   80100910 <cprintf>
    curproc->tf->eax = -1;
801052c2:	8b 43 18             	mov    0x18(%ebx),%eax
801052c5:	83 c4 10             	add    $0x10,%esp
801052c8:	c7 40 1c ff ff ff ff 	movl   $0xffffffff,0x1c(%eax)
}
801052cf:	8b 5d fc             	mov    -0x4(%ebp),%ebx
801052d2:	c9                   	leave
801052d3:	c3                   	ret
801052d4:	66 90                	xchg   %ax,%ax
801052d6:	66 90                	xchg   %ax,%ax
801052d8:	66 90                	xchg   %ax,%ax
801052da:	66 90                	xchg   %ax,%ax
801052dc:	66 90                	xchg   %ax,%ax
801052de:	66 90                	xchg   %ax,%ax

801052e0 <create>:
  return -1;
}

static struct inode*
create(char *path, short type, short major, short minor)
{
801052e0:	55                   	push   %ebp
801052e1:	89 e5                	mov    %esp,%ebp
801052e3:	57                   	push   %edi
801052e4:	56                   	push   %esi
801052e5:	53                   	push   %ebx
  struct inode *ip, *dp;
  char name[DIRSIZ];

  if((dp = nameiparent(path, name)) == 0)
801052e6:	8d 5d da             	lea    -0x26(%ebp),%ebx
{
801052e9:	83 ec 34             	sub    $0x34,%esp
801052ec:	89 4d cc             	mov    %ecx,-0x34(%ebp)
801052ef:	8b 4d 08             	mov    0x8(%ebp),%ecx
801052f2:	89 55 d4             	mov    %edx,-0x2c(%ebp)
801052f5:	89 4d d0             	mov    %ecx,-0x30(%ebp)
  if((dp = nameiparent(path, name)) == 0)
801052f8:	53                   	push   %ebx
801052f9:	50                   	push   %eax
801052fa:	e8 11 d4 ff ff       	call   80102710 <nameiparent>
801052ff:	83 c4 10             	add    $0x10,%esp
80105302:	85 c0                	test   %eax,%eax
80105304:	74 5e                	je     80105364 <create+0x84>
    return 0;
  ilock(dp);
80105306:	83 ec 0c             	sub    $0xc,%esp
80105309:	89 c6                	mov    %eax,%esi
8010530b:	50                   	push   %eax
8010530c:	e8 bf ca ff ff       	call   80101dd0 <ilock>

  if((ip = dirlookup(dp, name, 0)) != 0){
80105311:	83 c4 0c             	add    $0xc,%esp
80105314:	6a 00                	push   $0x0
80105316:	53                   	push   %ebx
80105317:	56                   	push   %esi
80105318:	e8 13 d0 ff ff       	call   80102330 <dirlookup>
8010531d:	83 c4 10             	add    $0x10,%esp
80105320:	89 c7                	mov    %eax,%edi
80105322:	85 c0                	test   %eax,%eax
80105324:	74 4a                	je     80105370 <create+0x90>
    iunlockput(dp);
80105326:	83 ec 0c             	sub    $0xc,%esp
80105329:	56                   	push   %esi
8010532a:	e8 41 cd ff ff       	call   80102070 <iunlockput>
    ilock(ip);
8010532f:	89 3c 24             	mov    %edi,(%esp)
80105332:	e8 99 ca ff ff       	call   80101dd0 <ilock>
    if(type == T_FILE && ip->type == T_FILE)
80105337:	83 c4 10             	add    $0x10,%esp
8010533a:	66 83 7d d4 02       	cmpw   $0x2,-0x2c(%ebp)
8010533f:	75 17                	jne    80105358 <create+0x78>
80105341:	66 83 7f 50 02       	cmpw   $0x2,0x50(%edi)
80105346:	75 10                	jne    80105358 <create+0x78>
    panic("create: dirlink");

  iunlockput(dp);

  return ip;
}
80105348:	8d 65 f4             	lea    -0xc(%ebp),%esp
8010534b:	89 f8                	mov    %edi,%eax
8010534d:	5b                   	pop    %ebx
8010534e:	5e                   	pop    %esi
8010534f:	5f                   	pop    %edi
80105350:	5d                   	pop    %ebp
80105351:	c3                   	ret
80105352:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    iunlockput(ip);
80105358:	83 ec 0c             	sub    $0xc,%esp
8010535b:	57                   	push   %edi
8010535c:	e8 0f cd ff ff       	call   80102070 <iunlockput>
    return 0;
80105361:	83 c4 10             	add    $0x10,%esp
}
80105364:	8d 65 f4             	lea    -0xc(%ebp),%esp
    return 0;
80105367:	31 ff                	xor    %edi,%edi
}
80105369:	5b                   	pop    %ebx
8010536a:	89 f8                	mov    %edi,%eax
8010536c:	5e                   	pop    %esi
8010536d:	5f                   	pop    %edi
8010536e:	5d                   	pop    %ebp
8010536f:	c3                   	ret
  if((ip = ialloc(dp->dev, type)) == 0)
80105370:	0f bf 45 d4          	movswl -0x2c(%ebp),%eax
80105374:	83 ec 08             	sub    $0x8,%esp
80105377:	50                   	push   %eax
80105378:	ff 36                	push   (%esi)
8010537a:	e8 d1 c8 ff ff       	call   80101c50 <ialloc>
8010537f:	83 c4 10             	add    $0x10,%esp
80105382:	89 c7                	mov    %eax,%edi
80105384:	85 c0                	test   %eax,%eax
80105386:	0f 84 af 00 00 00    	je     8010543b <create+0x15b>
  ilock(ip);
8010538c:	83 ec 0c             	sub    $0xc,%esp
8010538f:	50                   	push   %eax
80105390:	e8 3b ca ff ff       	call   80101dd0 <ilock>
  ip->major = major;
80105395:	0f b7 45 cc          	movzwl -0x34(%ebp),%eax
80105399:	66 89 47 52          	mov    %ax,0x52(%edi)
  ip->minor = minor;
8010539d:	0f b7 45 d0          	movzwl -0x30(%ebp),%eax
801053a1:	66 89 47 54          	mov    %ax,0x54(%edi)
  ip->nlink = 1;
801053a5:	b8 01 00 00 00       	mov    $0x1,%eax
801053aa:	66 89 47 56          	mov    %ax,0x56(%edi)
  iupdate(ip);
801053ae:	89 3c 24             	mov    %edi,(%esp)
801053b1:	e8 5a c9 ff ff       	call   80101d10 <iupdate>
  if(type == T_DIR){  // Create . and .. entries.
801053b6:	83 c4 10             	add    $0x10,%esp
801053b9:	66 83 7d d4 01       	cmpw   $0x1,-0x2c(%ebp)
801053be:	74 30                	je     801053f0 <create+0x110>
  if(dirlink(dp, name, ip->inum) < 0)
801053c0:	83 ec 04             	sub    $0x4,%esp
801053c3:	ff 77 04             	push   0x4(%edi)
801053c6:	53                   	push   %ebx
801053c7:	56                   	push   %esi
801053c8:	e8 63 d2 ff ff       	call   80102630 <dirlink>
801053cd:	83 c4 10             	add    $0x10,%esp
801053d0:	85 c0                	test   %eax,%eax
801053d2:	78 74                	js     80105448 <create+0x168>
  iunlockput(dp);
801053d4:	83 ec 0c             	sub    $0xc,%esp
801053d7:	56                   	push   %esi
801053d8:	e8 93 cc ff ff       	call   80102070 <iunlockput>
  return ip;
801053dd:	83 c4 10             	add    $0x10,%esp
}
801053e0:	8d 65 f4             	lea    -0xc(%ebp),%esp
801053e3:	89 f8                	mov    %edi,%eax
801053e5:	5b                   	pop    %ebx
801053e6:	5e                   	pop    %esi
801053e7:	5f                   	pop    %edi
801053e8:	5d                   	pop    %ebp
801053e9:	c3                   	ret
801053ea:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    iupdate(dp);
801053f0:	83 ec 0c             	sub    $0xc,%esp
    dp->nlink++;  // for ".."
801053f3:	66 83 46 56 01       	addw   $0x1,0x56(%esi)
    iupdate(dp);
801053f8:	56                   	push   %esi
801053f9:	e8 12 c9 ff ff       	call   80101d10 <iupdate>
    if(dirlink(ip, ".", ip->inum) < 0 || dirlink(ip, "..", dp->inum) < 0)
801053fe:	83 c4 0c             	add    $0xc,%esp
80105401:	ff 77 04             	push   0x4(%edi)
80105404:	68 29 7d 10 80       	push   $0x80107d29
80105409:	57                   	push   %edi
8010540a:	e8 21 d2 ff ff       	call   80102630 <dirlink>
8010540f:	83 c4 10             	add    $0x10,%esp
80105412:	85 c0                	test   %eax,%eax
80105414:	78 18                	js     8010542e <create+0x14e>
80105416:	83 ec 04             	sub    $0x4,%esp
80105419:	ff 76 04             	push   0x4(%esi)
8010541c:	68 28 7d 10 80       	push   $0x80107d28
80105421:	57                   	push   %edi
80105422:	e8 09 d2 ff ff       	call   80102630 <dirlink>
80105427:	83 c4 10             	add    $0x10,%esp
8010542a:	85 c0                	test   %eax,%eax
8010542c:	79 92                	jns    801053c0 <create+0xe0>
      panic("create dots");
8010542e:	83 ec 0c             	sub    $0xc,%esp
80105431:	68 1c 7d 10 80       	push   $0x80107d1c
80105436:	e8 45 b0 ff ff       	call   80100480 <panic>
    panic("create: ialloc");
8010543b:	83 ec 0c             	sub    $0xc,%esp
8010543e:	68 0d 7d 10 80       	push   $0x80107d0d
80105443:	e8 38 b0 ff ff       	call   80100480 <panic>
    panic("create: dirlink");
80105448:	83 ec 0c             	sub    $0xc,%esp
8010544b:	68 2b 7d 10 80       	push   $0x80107d2b
80105450:	e8 2b b0 ff ff       	call   80100480 <panic>
80105455:	8d 76 00             	lea    0x0(%esi),%esi
80105458:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010545f:	00 

80105460 <sys_dup>:
{
80105460:	55                   	push   %ebp
80105461:	89 e5                	mov    %esp,%ebp
80105463:	56                   	push   %esi
80105464:	53                   	push   %ebx
  if(argint(n, &fd) < 0)
80105465:	8d 45 f4             	lea    -0xc(%ebp),%eax
{
80105468:	83 ec 18             	sub    $0x18,%esp
  if(argint(n, &fd) < 0)
8010546b:	50                   	push   %eax
8010546c:	6a 00                	push   $0x0
8010546e:	e8 bd fc ff ff       	call   80105130 <argint>
80105473:	83 c4 10             	add    $0x10,%esp
80105476:	85 c0                	test   %eax,%eax
80105478:	78 36                	js     801054b0 <sys_dup+0x50>
  if(fd < 0 || fd >= NOFILE || (f=myproc()->ofile[fd]) == 0)
8010547a:	83 7d f4 0f          	cmpl   $0xf,-0xc(%ebp)
8010547e:	77 30                	ja     801054b0 <sys_dup+0x50>
80105480:	e8 1b ec ff ff       	call   801040a0 <myproc>
80105485:	8b 55 f4             	mov    -0xc(%ebp),%edx
80105488:	8b 74 90 28          	mov    0x28(%eax,%edx,4),%esi
8010548c:	85 f6                	test   %esi,%esi
8010548e:	74 20                	je     801054b0 <sys_dup+0x50>
  struct proc *curproc = myproc();
80105490:	e8 0b ec ff ff       	call   801040a0 <myproc>
  for(fd = 0; fd < NOFILE; fd++){
80105495:	31 db                	xor    %ebx,%ebx
80105497:	90                   	nop
80105498:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010549f:	00 
    if(curproc->ofile[fd] == 0){
801054a0:	8b 54 98 28          	mov    0x28(%eax,%ebx,4),%edx
801054a4:	85 d2                	test   %edx,%edx
801054a6:	74 18                	je     801054c0 <sys_dup+0x60>
  for(fd = 0; fd < NOFILE; fd++){
801054a8:	83 c3 01             	add    $0x1,%ebx
801054ab:	83 fb 10             	cmp    $0x10,%ebx
801054ae:	75 f0                	jne    801054a0 <sys_dup+0x40>
    return -1;
801054b0:	bb ff ff ff ff       	mov    $0xffffffff,%ebx
801054b5:	eb 19                	jmp    801054d0 <sys_dup+0x70>
801054b7:	90                   	nop
801054b8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801054bf:	00 
  filedup(f);
801054c0:	83 ec 0c             	sub    $0xc,%esp
      curproc->ofile[fd] = f;
801054c3:	89 74 98 28          	mov    %esi,0x28(%eax,%ebx,4)
  filedup(f);
801054c7:	56                   	push   %esi
801054c8:	e8 c3 bf ff ff       	call   80101490 <filedup>
  return fd;
801054cd:	83 c4 10             	add    $0x10,%esp
}
801054d0:	8d 65 f8             	lea    -0x8(%ebp),%esp
801054d3:	89 d8                	mov    %ebx,%eax
801054d5:	5b                   	pop    %ebx
801054d6:	5e                   	pop    %esi
801054d7:	5d                   	pop    %ebp
801054d8:	c3                   	ret
801054d9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

801054e0 <sys_read>:
{
801054e0:	55                   	push   %ebp
801054e1:	89 e5                	mov    %esp,%ebp
801054e3:	56                   	push   %esi
801054e4:	53                   	push   %ebx
  if(argint(n, &fd) < 0)
801054e5:	8d 5d f4             	lea    -0xc(%ebp),%ebx
{
801054e8:	83 ec 18             	sub    $0x18,%esp
  if(argint(n, &fd) < 0)
801054eb:	53                   	push   %ebx
801054ec:	6a 00                	push   $0x0
801054ee:	e8 3d fc ff ff       	call   80105130 <argint>
801054f3:	83 c4 10             	add    $0x10,%esp
801054f6:	85 c0                	test   %eax,%eax
801054f8:	78 5e                	js     80105558 <sys_read+0x78>
  if(fd < 0 || fd >= NOFILE || (f=myproc()->ofile[fd]) == 0)
801054fa:	83 7d f4 0f          	cmpl   $0xf,-0xc(%ebp)
801054fe:	77 58                	ja     80105558 <sys_read+0x78>
80105500:	e8 9b eb ff ff       	call   801040a0 <myproc>
80105505:	8b 55 f4             	mov    -0xc(%ebp),%edx
80105508:	8b 74 90 28          	mov    0x28(%eax,%edx,4),%esi
8010550c:	85 f6                	test   %esi,%esi
8010550e:	74 48                	je     80105558 <sys_read+0x78>
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argptr(1, &p, n) < 0)
80105510:	83 ec 08             	sub    $0x8,%esp
80105513:	8d 45 f0             	lea    -0x10(%ebp),%eax
80105516:	50                   	push   %eax
80105517:	6a 02                	push   $0x2
80105519:	e8 12 fc ff ff       	call   80105130 <argint>
8010551e:	83 c4 10             	add    $0x10,%esp
80105521:	85 c0                	test   %eax,%eax
80105523:	78 33                	js     80105558 <sys_read+0x78>
80105525:	83 ec 04             	sub    $0x4,%esp
80105528:	ff 75 f0             	push   -0x10(%ebp)
8010552b:	53                   	push   %ebx
8010552c:	6a 01                	push   $0x1
8010552e:	e8 4d fc ff ff       	call   80105180 <argptr>
80105533:	83 c4 10             	add    $0x10,%esp
80105536:	85 c0                	test   %eax,%eax
80105538:	78 1e                	js     80105558 <sys_read+0x78>
  return fileread(f, p, n);
8010553a:	83 ec 04             	sub    $0x4,%esp
8010553d:	ff 75 f0             	push   -0x10(%ebp)
80105540:	ff 75 f4             	push   -0xc(%ebp)
80105543:	56                   	push   %esi
80105544:	e8 c7 c0 ff ff       	call   80101610 <fileread>
80105549:	83 c4 10             	add    $0x10,%esp
}
8010554c:	8d 65 f8             	lea    -0x8(%ebp),%esp
8010554f:	5b                   	pop    %ebx
80105550:	5e                   	pop    %esi
80105551:	5d                   	pop    %ebp
80105552:	c3                   	ret
80105553:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
    return -1;
80105558:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
8010555d:	eb ed                	jmp    8010554c <sys_read+0x6c>
8010555f:	90                   	nop

80105560 <sys_write>:
{
80105560:	55                   	push   %ebp
80105561:	89 e5                	mov    %esp,%ebp
80105563:	56                   	push   %esi
80105564:	53                   	push   %ebx
  if(argint(n, &fd) < 0)
80105565:	8d 5d f4             	lea    -0xc(%ebp),%ebx
{
80105568:	83 ec 18             	sub    $0x18,%esp
  if(argint(n, &fd) < 0)
8010556b:	53                   	push   %ebx
8010556c:	6a 00                	push   $0x0
8010556e:	e8 bd fb ff ff       	call   80105130 <argint>
80105573:	83 c4 10             	add    $0x10,%esp
80105576:	85 c0                	test   %eax,%eax
80105578:	78 5e                	js     801055d8 <sys_write+0x78>
  if(fd < 0 || fd >= NOFILE || (f=myproc()->ofile[fd]) == 0)
8010557a:	83 7d f4 0f          	cmpl   $0xf,-0xc(%ebp)
8010557e:	77 58                	ja     801055d8 <sys_write+0x78>
80105580:	e8 1b eb ff ff       	call   801040a0 <myproc>
80105585:	8b 55 f4             	mov    -0xc(%ebp),%edx
80105588:	8b 74 90 28          	mov    0x28(%eax,%edx,4),%esi
8010558c:	85 f6                	test   %esi,%esi
8010558e:	74 48                	je     801055d8 <sys_write+0x78>
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argptr(1, &p, n) < 0)
80105590:	83 ec 08             	sub    $0x8,%esp
80105593:	8d 45 f0             	lea    -0x10(%ebp),%eax
80105596:	50                   	push   %eax
80105597:	6a 02                	push   $0x2
80105599:	e8 92 fb ff ff       	call   80105130 <argint>
8010559e:	83 c4 10             	add    $0x10,%esp
801055a1:	85 c0                	test   %eax,%eax
801055a3:	78 33                	js     801055d8 <sys_write+0x78>
801055a5:	83 ec 04             	sub    $0x4,%esp
801055a8:	ff 75 f0             	push   -0x10(%ebp)
801055ab:	53                   	push   %ebx
801055ac:	6a 01                	push   $0x1
801055ae:	e8 cd fb ff ff       	call   80105180 <argptr>
801055b3:	83 c4 10             	add    $0x10,%esp
801055b6:	85 c0                	test   %eax,%eax
801055b8:	78 1e                	js     801055d8 <sys_write+0x78>
  return filewrite(f, p, n);
801055ba:	83 ec 04             	sub    $0x4,%esp
801055bd:	ff 75 f0             	push   -0x10(%ebp)
801055c0:	ff 75 f4             	push   -0xc(%ebp)
801055c3:	56                   	push   %esi
801055c4:	e8 d7 c0 ff ff       	call   801016a0 <filewrite>
801055c9:	83 c4 10             	add    $0x10,%esp
}
801055cc:	8d 65 f8             	lea    -0x8(%ebp),%esp
801055cf:	5b                   	pop    %ebx
801055d0:	5e                   	pop    %esi
801055d1:	5d                   	pop    %ebp
801055d2:	c3                   	ret
801055d3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
    return -1;
801055d8:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
801055dd:	eb ed                	jmp    801055cc <sys_write+0x6c>
801055df:	90                   	nop

801055e0 <sys_close>:
{
801055e0:	55                   	push   %ebp
801055e1:	89 e5                	mov    %esp,%ebp
801055e3:	56                   	push   %esi
801055e4:	53                   	push   %ebx
  if(argint(n, &fd) < 0)
801055e5:	8d 45 f4             	lea    -0xc(%ebp),%eax
{
801055e8:	83 ec 18             	sub    $0x18,%esp
  if(argint(n, &fd) < 0)
801055eb:	50                   	push   %eax
801055ec:	6a 00                	push   $0x0
801055ee:	e8 3d fb ff ff       	call   80105130 <argint>
801055f3:	83 c4 10             	add    $0x10,%esp
801055f6:	85 c0                	test   %eax,%eax
801055f8:	78 3e                	js     80105638 <sys_close+0x58>
  if(fd < 0 || fd >= NOFILE || (f=myproc()->ofile[fd]) == 0)
801055fa:	83 7d f4 0f          	cmpl   $0xf,-0xc(%ebp)
801055fe:	77 38                	ja     80105638 <sys_close+0x58>
80105600:	e8 9b ea ff ff       	call   801040a0 <myproc>
80105605:	8b 55 f4             	mov    -0xc(%ebp),%edx
80105608:	8d 5a 08             	lea    0x8(%edx),%ebx
8010560b:	8b 74 98 08          	mov    0x8(%eax,%ebx,4),%esi
8010560f:	85 f6                	test   %esi,%esi
80105611:	74 25                	je     80105638 <sys_close+0x58>
  myproc()->ofile[fd] = 0;
80105613:	e8 88 ea ff ff       	call   801040a0 <myproc>
  fileclose(f);
80105618:	83 ec 0c             	sub    $0xc,%esp
  myproc()->ofile[fd] = 0;
8010561b:	c7 44 98 08 00 00 00 	movl   $0x0,0x8(%eax,%ebx,4)
80105622:	00 
  fileclose(f);
80105623:	56                   	push   %esi
80105624:	e8 b7 be ff ff       	call   801014e0 <fileclose>
  return 0;
80105629:	83 c4 10             	add    $0x10,%esp
8010562c:	31 c0                	xor    %eax,%eax
}
8010562e:	8d 65 f8             	lea    -0x8(%ebp),%esp
80105631:	5b                   	pop    %ebx
80105632:	5e                   	pop    %esi
80105633:	5d                   	pop    %ebp
80105634:	c3                   	ret
80105635:	8d 76 00             	lea    0x0(%esi),%esi
    return -1;
80105638:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
8010563d:	eb ef                	jmp    8010562e <sys_close+0x4e>
8010563f:	90                   	nop

80105640 <sys_fstat>:
{
80105640:	55                   	push   %ebp
80105641:	89 e5                	mov    %esp,%ebp
80105643:	56                   	push   %esi
80105644:	53                   	push   %ebx
  if(argint(n, &fd) < 0)
80105645:	8d 5d f4             	lea    -0xc(%ebp),%ebx
{
80105648:	83 ec 18             	sub    $0x18,%esp
  if(argint(n, &fd) < 0)
8010564b:	53                   	push   %ebx
8010564c:	6a 00                	push   $0x0
8010564e:	e8 dd fa ff ff       	call   80105130 <argint>
80105653:	83 c4 10             	add    $0x10,%esp
80105656:	85 c0                	test   %eax,%eax
80105658:	78 46                	js     801056a0 <sys_fstat+0x60>
  if(fd < 0 || fd >= NOFILE || (f=myproc()->ofile[fd]) == 0)
8010565a:	83 7d f4 0f          	cmpl   $0xf,-0xc(%ebp)
8010565e:	77 40                	ja     801056a0 <sys_fstat+0x60>
80105660:	e8 3b ea ff ff       	call   801040a0 <myproc>
80105665:	8b 55 f4             	mov    -0xc(%ebp),%edx
80105668:	8b 74 90 28          	mov    0x28(%eax,%edx,4),%esi
8010566c:	85 f6                	test   %esi,%esi
8010566e:	74 30                	je     801056a0 <sys_fstat+0x60>
  if(argfd(0, 0, &f) < 0 || argptr(1, (void*)&st, sizeof(*st)) < 0)
80105670:	83 ec 04             	sub    $0x4,%esp
80105673:	6a 14                	push   $0x14
80105675:	53                   	push   %ebx
80105676:	6a 01                	push   $0x1
80105678:	e8 03 fb ff ff       	call   80105180 <argptr>
8010567d:	83 c4 10             	add    $0x10,%esp
80105680:	85 c0                	test   %eax,%eax
80105682:	78 1c                	js     801056a0 <sys_fstat+0x60>
  return filestat(f, st);
80105684:	83 ec 08             	sub    $0x8,%esp
80105687:	ff 75 f4             	push   -0xc(%ebp)
8010568a:	56                   	push   %esi
8010568b:	e8 30 bf ff ff       	call   801015c0 <filestat>
80105690:	83 c4 10             	add    $0x10,%esp
}
80105693:	8d 65 f8             	lea    -0x8(%ebp),%esp
80105696:	5b                   	pop    %ebx
80105697:	5e                   	pop    %esi
80105698:	5d                   	pop    %ebp
80105699:	c3                   	ret
8010569a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    return -1;
801056a0:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
801056a5:	eb ec                	jmp    80105693 <sys_fstat+0x53>
801056a7:	90                   	nop
801056a8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801056af:	00 

801056b0 <sys_link>:
{
801056b0:	55                   	push   %ebp
801056b1:	89 e5                	mov    %esp,%ebp
801056b3:	57                   	push   %edi
801056b4:	56                   	push   %esi
  if(argstr(0, &old) < 0 || argstr(1, &new) < 0)
801056b5:	8d 45 d4             	lea    -0x2c(%ebp),%eax
{
801056b8:	53                   	push   %ebx
801056b9:	83 ec 34             	sub    $0x34,%esp
  if(argstr(0, &old) < 0 || argstr(1, &new) < 0)
801056bc:	50                   	push   %eax
801056bd:	6a 00                	push   $0x0
801056bf:	e8 2c fb ff ff       	call   801051f0 <argstr>
801056c4:	83 c4 10             	add    $0x10,%esp
801056c7:	85 c0                	test   %eax,%eax
801056c9:	0f 88 fb 00 00 00    	js     801057ca <sys_link+0x11a>
801056cf:	83 ec 08             	sub    $0x8,%esp
801056d2:	8d 45 d0             	lea    -0x30(%ebp),%eax
801056d5:	50                   	push   %eax
801056d6:	6a 01                	push   $0x1
801056d8:	e8 13 fb ff ff       	call   801051f0 <argstr>
801056dd:	83 c4 10             	add    $0x10,%esp
801056e0:	85 c0                	test   %eax,%eax
801056e2:	0f 88 e2 00 00 00    	js     801057ca <sys_link+0x11a>
  begin_op();
801056e8:	e8 73 dd ff ff       	call   80103460 <begin_op>
  if((ip = namei(old)) == 0){
801056ed:	83 ec 0c             	sub    $0xc,%esp
801056f0:	ff 75 d4             	push   -0x2c(%ebp)
801056f3:	e8 f8 cf ff ff       	call   801026f0 <namei>
801056f8:	83 c4 10             	add    $0x10,%esp
801056fb:	89 c3                	mov    %eax,%ebx
801056fd:	85 c0                	test   %eax,%eax
801056ff:	0f 84 df 00 00 00    	je     801057e4 <sys_link+0x134>
  ilock(ip);
80105705:	83 ec 0c             	sub    $0xc,%esp
80105708:	50                   	push   %eax
80105709:	e8 c2 c6 ff ff       	call   80101dd0 <ilock>
  if(ip->type == T_DIR){
8010570e:	83 c4 10             	add    $0x10,%esp
80105711:	66 83 7b 50 01       	cmpw   $0x1,0x50(%ebx)
80105716:	0f 84 b5 00 00 00    	je     801057d1 <sys_link+0x121>
  iupdate(ip);
8010571c:	83 ec 0c             	sub    $0xc,%esp
  ip->nlink++;
8010571f:	66 83 43 56 01       	addw   $0x1,0x56(%ebx)
  if((dp = nameiparent(new, name)) == 0)
80105724:	8d 7d da             	lea    -0x26(%ebp),%edi
  iupdate(ip);
80105727:	53                   	push   %ebx
80105728:	e8 e3 c5 ff ff       	call   80101d10 <iupdate>
  iunlock(ip);
8010572d:	89 1c 24             	mov    %ebx,(%esp)
80105730:	e8 7b c7 ff ff       	call   80101eb0 <iunlock>
  if((dp = nameiparent(new, name)) == 0)
80105735:	58                   	pop    %eax
80105736:	5a                   	pop    %edx
80105737:	57                   	push   %edi
80105738:	ff 75 d0             	push   -0x30(%ebp)
8010573b:	e8 d0 cf ff ff       	call   80102710 <nameiparent>
80105740:	83 c4 10             	add    $0x10,%esp
80105743:	89 c6                	mov    %eax,%esi
80105745:	85 c0                	test   %eax,%eax
80105747:	74 5b                	je     801057a4 <sys_link+0xf4>
  ilock(dp);
80105749:	83 ec 0c             	sub    $0xc,%esp
8010574c:	50                   	push   %eax
8010574d:	e8 7e c6 ff ff       	call   80101dd0 <ilock>
  if(dp->dev != ip->dev || dirlink(dp, name, ip->inum) < 0){
80105752:	8b 03                	mov    (%ebx),%eax
80105754:	83 c4 10             	add    $0x10,%esp
80105757:	39 06                	cmp    %eax,(%esi)
80105759:	75 3d                	jne    80105798 <sys_link+0xe8>
8010575b:	83 ec 04             	sub    $0x4,%esp
8010575e:	ff 73 04             	push   0x4(%ebx)
80105761:	57                   	push   %edi
80105762:	56                   	push   %esi
80105763:	e8 c8 ce ff ff       	call   80102630 <dirlink>
80105768:	83 c4 10             	add    $0x10,%esp
8010576b:	85 c0                	test   %eax,%eax
8010576d:	78 29                	js     80105798 <sys_link+0xe8>
  iunlockput(dp);
8010576f:	83 ec 0c             	sub    $0xc,%esp
80105772:	56                   	push   %esi
80105773:	e8 f8 c8 ff ff       	call   80102070 <iunlockput>
  iput(ip);
80105778:	89 1c 24             	mov    %ebx,(%esp)
8010577b:	e8 80 c7 ff ff       	call   80101f00 <iput>
  end_op();
80105780:	e8 4b dd ff ff       	call   801034d0 <end_op>
  return 0;
80105785:	83 c4 10             	add    $0x10,%esp
80105788:	31 c0                	xor    %eax,%eax
}
8010578a:	8d 65 f4             	lea    -0xc(%ebp),%esp
8010578d:	5b                   	pop    %ebx
8010578e:	5e                   	pop    %esi
8010578f:	5f                   	pop    %edi
80105790:	5d                   	pop    %ebp
80105791:	c3                   	ret
80105792:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    iunlockput(dp);
80105798:	83 ec 0c             	sub    $0xc,%esp
8010579b:	56                   	push   %esi
8010579c:	e8 cf c8 ff ff       	call   80102070 <iunlockput>
    goto bad;
801057a1:	83 c4 10             	add    $0x10,%esp
  ilock(ip);
801057a4:	83 ec 0c             	sub    $0xc,%esp
801057a7:	53                   	push   %ebx
801057a8:	e8 23 c6 ff ff       	call   80101dd0 <ilock>
  ip->nlink--;
801057ad:	66 83 6b 56 01       	subw   $0x1,0x56(%ebx)
  iupdate(ip);
801057b2:	89 1c 24             	mov    %ebx,(%esp)
801057b5:	e8 56 c5 ff ff       	call   80101d10 <iupdate>
  iunlockput(ip);
801057ba:	89 1c 24             	mov    %ebx,(%esp)
801057bd:	e8 ae c8 ff ff       	call   80102070 <iunlockput>
  end_op();
801057c2:	e8 09 dd ff ff       	call   801034d0 <end_op>
  return -1;
801057c7:	83 c4 10             	add    $0x10,%esp
    return -1;
801057ca:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
801057cf:	eb b9                	jmp    8010578a <sys_link+0xda>
    iunlockput(ip);
801057d1:	83 ec 0c             	sub    $0xc,%esp
801057d4:	53                   	push   %ebx
801057d5:	e8 96 c8 ff ff       	call   80102070 <iunlockput>
    end_op();
801057da:	e8 f1 dc ff ff       	call   801034d0 <end_op>
    return -1;
801057df:	83 c4 10             	add    $0x10,%esp
801057e2:	eb e6                	jmp    801057ca <sys_link+0x11a>
    end_op();
801057e4:	e8 e7 dc ff ff       	call   801034d0 <end_op>
    return -1;
801057e9:	eb df                	jmp    801057ca <sys_link+0x11a>
801057eb:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

801057f0 <sys_unlink>:
{
801057f0:	55                   	push   %ebp
801057f1:	89 e5                	mov    %esp,%ebp
801057f3:	57                   	push   %edi
801057f4:	56                   	push   %esi
  if(argstr(0, &path) < 0)
801057f5:	8d 45 c0             	lea    -0x40(%ebp),%eax
{
801057f8:	53                   	push   %ebx
801057f9:	83 ec 54             	sub    $0x54,%esp
  if(argstr(0, &path) < 0)
801057fc:	50                   	push   %eax
801057fd:	6a 00                	push   $0x0
801057ff:	e8 ec f9 ff ff       	call   801051f0 <argstr>
80105804:	83 c4 10             	add    $0x10,%esp
80105807:	85 c0                	test   %eax,%eax
80105809:	0f 88 54 01 00 00    	js     80105963 <sys_unlink+0x173>
  begin_op();
8010580f:	e8 4c dc ff ff       	call   80103460 <begin_op>
  if((dp = nameiparent(path, name)) == 0){
80105814:	8d 5d ca             	lea    -0x36(%ebp),%ebx
80105817:	83 ec 08             	sub    $0x8,%esp
8010581a:	53                   	push   %ebx
8010581b:	ff 75 c0             	push   -0x40(%ebp)
8010581e:	e8 ed ce ff ff       	call   80102710 <nameiparent>
80105823:	83 c4 10             	add    $0x10,%esp
80105826:	89 45 b4             	mov    %eax,-0x4c(%ebp)
80105829:	85 c0                	test   %eax,%eax
8010582b:	0f 84 58 01 00 00    	je     80105989 <sys_unlink+0x199>
  ilock(dp);
80105831:	8b 7d b4             	mov    -0x4c(%ebp),%edi
80105834:	83 ec 0c             	sub    $0xc,%esp
80105837:	57                   	push   %edi
80105838:	e8 93 c5 ff ff       	call   80101dd0 <ilock>
  if(namecmp(name, ".") == 0 || namecmp(name, "..") == 0)
8010583d:	58                   	pop    %eax
8010583e:	5a                   	pop    %edx
8010583f:	68 29 7d 10 80       	push   $0x80107d29
80105844:	53                   	push   %ebx
80105845:	e8 c6 ca ff ff       	call   80102310 <namecmp>
8010584a:	83 c4 10             	add    $0x10,%esp
8010584d:	85 c0                	test   %eax,%eax
8010584f:	0f 84 fb 00 00 00    	je     80105950 <sys_unlink+0x160>
80105855:	83 ec 08             	sub    $0x8,%esp
80105858:	68 28 7d 10 80       	push   $0x80107d28
8010585d:	53                   	push   %ebx
8010585e:	e8 ad ca ff ff       	call   80102310 <namecmp>
80105863:	83 c4 10             	add    $0x10,%esp
80105866:	85 c0                	test   %eax,%eax
80105868:	0f 84 e2 00 00 00    	je     80105950 <sys_unlink+0x160>
  if((ip = dirlookup(dp, name, &off)) == 0)
8010586e:	83 ec 04             	sub    $0x4,%esp
80105871:	8d 45 c4             	lea    -0x3c(%ebp),%eax
80105874:	50                   	push   %eax
80105875:	53                   	push   %ebx
80105876:	57                   	push   %edi
80105877:	e8 b4 ca ff ff       	call   80102330 <dirlookup>
8010587c:	83 c4 10             	add    $0x10,%esp
8010587f:	89 c3                	mov    %eax,%ebx
80105881:	85 c0                	test   %eax,%eax
80105883:	0f 84 c7 00 00 00    	je     80105950 <sys_unlink+0x160>
  ilock(ip);
80105889:	83 ec 0c             	sub    $0xc,%esp
8010588c:	50                   	push   %eax
8010588d:	e8 3e c5 ff ff       	call   80101dd0 <ilock>
  if(ip->nlink < 1)
80105892:	83 c4 10             	add    $0x10,%esp
80105895:	66 83 7b 56 00       	cmpw   $0x0,0x56(%ebx)
8010589a:	0f 8e fd 00 00 00    	jle    8010599d <sys_unlink+0x1ad>
  if(ip->type == T_DIR && !isdirempty(ip)){
801058a0:	8d 7d d8             	lea    -0x28(%ebp),%edi
801058a3:	66 83 7b 50 01       	cmpw   $0x1,0x50(%ebx)
801058a8:	74 66                	je     80105910 <sys_unlink+0x120>
  memset(&de, 0, sizeof(de));
801058aa:	83 ec 04             	sub    $0x4,%esp
801058ad:	6a 10                	push   $0x10
801058af:	6a 00                	push   $0x0
801058b1:	57                   	push   %edi
801058b2:	e8 a9 f5 ff ff       	call   80104e60 <memset>
  if(writei(dp, (char*)&de, off, sizeof(de)) != sizeof(de))
801058b7:	6a 10                	push   $0x10
801058b9:	ff 75 c4             	push   -0x3c(%ebp)
801058bc:	57                   	push   %edi
801058bd:	ff 75 b4             	push   -0x4c(%ebp)
801058c0:	e8 2b c9 ff ff       	call   801021f0 <writei>
801058c5:	83 c4 20             	add    $0x20,%esp
801058c8:	83 f8 10             	cmp    $0x10,%eax
801058cb:	0f 85 d9 00 00 00    	jne    801059aa <sys_unlink+0x1ba>
  if(ip->type == T_DIR){
801058d1:	66 83 7b 50 01       	cmpw   $0x1,0x50(%ebx)
801058d6:	0f 84 94 00 00 00    	je     80105970 <sys_unlink+0x180>
  iunlockput(dp);
801058dc:	83 ec 0c             	sub    $0xc,%esp
801058df:	ff 75 b4             	push   -0x4c(%ebp)
801058e2:	e8 89 c7 ff ff       	call   80102070 <iunlockput>
  ip->nlink--;
801058e7:	66 83 6b 56 01       	subw   $0x1,0x56(%ebx)
  iupdate(ip);
801058ec:	89 1c 24             	mov    %ebx,(%esp)
801058ef:	e8 1c c4 ff ff       	call   80101d10 <iupdate>
  iunlockput(ip);
801058f4:	89 1c 24             	mov    %ebx,(%esp)
801058f7:	e8 74 c7 ff ff       	call   80102070 <iunlockput>
  end_op();
801058fc:	e8 cf db ff ff       	call   801034d0 <end_op>
  return 0;
80105901:	83 c4 10             	add    $0x10,%esp
80105904:	31 c0                	xor    %eax,%eax
}
80105906:	8d 65 f4             	lea    -0xc(%ebp),%esp
80105909:	5b                   	pop    %ebx
8010590a:	5e                   	pop    %esi
8010590b:	5f                   	pop    %edi
8010590c:	5d                   	pop    %ebp
8010590d:	c3                   	ret
8010590e:	66 90                	xchg   %ax,%ax
  for(off=2*sizeof(de); off<dp->size; off+=sizeof(de)){
80105910:	83 7b 58 20          	cmpl   $0x20,0x58(%ebx)
80105914:	76 94                	jbe    801058aa <sys_unlink+0xba>
80105916:	be 20 00 00 00       	mov    $0x20,%esi
8010591b:	eb 0b                	jmp    80105928 <sys_unlink+0x138>
8010591d:	8d 76 00             	lea    0x0(%esi),%esi
80105920:	83 c6 10             	add    $0x10,%esi
80105923:	3b 73 58             	cmp    0x58(%ebx),%esi
80105926:	73 82                	jae    801058aa <sys_unlink+0xba>
    if(readi(dp, (char*)&de, off, sizeof(de)) != sizeof(de))
80105928:	6a 10                	push   $0x10
8010592a:	56                   	push   %esi
8010592b:	57                   	push   %edi
8010592c:	53                   	push   %ebx
8010592d:	e8 be c7 ff ff       	call   801020f0 <readi>
80105932:	83 c4 10             	add    $0x10,%esp
80105935:	83 f8 10             	cmp    $0x10,%eax
80105938:	75 56                	jne    80105990 <sys_unlink+0x1a0>
    if(de.inum != 0)
8010593a:	66 83 7d d8 00       	cmpw   $0x0,-0x28(%ebp)
8010593f:	74 df                	je     80105920 <sys_unlink+0x130>
    iunlockput(ip);
80105941:	83 ec 0c             	sub    $0xc,%esp
80105944:	53                   	push   %ebx
80105945:	e8 26 c7 ff ff       	call   80102070 <iunlockput>
    goto bad;
8010594a:	83 c4 10             	add    $0x10,%esp
8010594d:	8d 76 00             	lea    0x0(%esi),%esi
  iunlockput(dp);
80105950:	83 ec 0c             	sub    $0xc,%esp
80105953:	ff 75 b4             	push   -0x4c(%ebp)
80105956:	e8 15 c7 ff ff       	call   80102070 <iunlockput>
  end_op();
8010595b:	e8 70 db ff ff       	call   801034d0 <end_op>
  return -1;
80105960:	83 c4 10             	add    $0x10,%esp
    return -1;
80105963:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
80105968:	eb 9c                	jmp    80105906 <sys_unlink+0x116>
8010596a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    dp->nlink--;
80105970:	8b 45 b4             	mov    -0x4c(%ebp),%eax
    iupdate(dp);
80105973:	83 ec 0c             	sub    $0xc,%esp
    dp->nlink--;
80105976:	66 83 68 56 01       	subw   $0x1,0x56(%eax)
    iupdate(dp);
8010597b:	50                   	push   %eax
8010597c:	e8 8f c3 ff ff       	call   80101d10 <iupdate>
80105981:	83 c4 10             	add    $0x10,%esp
80105984:	e9 53 ff ff ff       	jmp    801058dc <sys_unlink+0xec>
    end_op();
80105989:	e8 42 db ff ff       	call   801034d0 <end_op>
    return -1;
8010598e:	eb d3                	jmp    80105963 <sys_unlink+0x173>
      panic("isdirempty: readi");
80105990:	83 ec 0c             	sub    $0xc,%esp
80105993:	68 4d 7d 10 80       	push   $0x80107d4d
80105998:	e8 e3 aa ff ff       	call   80100480 <panic>
    panic("unlink: nlink < 1");
8010599d:	83 ec 0c             	sub    $0xc,%esp
801059a0:	68 3b 7d 10 80       	push   $0x80107d3b
801059a5:	e8 d6 aa ff ff       	call   80100480 <panic>
    panic("unlink: writei");
801059aa:	83 ec 0c             	sub    $0xc,%esp
801059ad:	68 5f 7d 10 80       	push   $0x80107d5f
801059b2:	e8 c9 aa ff ff       	call   80100480 <panic>
801059b7:	90                   	nop
801059b8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801059bf:	00 

801059c0 <sys_open>:

int
sys_open(void)
{
801059c0:	55                   	push   %ebp
801059c1:	89 e5                	mov    %esp,%ebp
801059c3:	57                   	push   %edi
801059c4:	56                   	push   %esi
  char *path;
  int fd, omode;
  struct file *f;
  struct inode *ip;

  if(argstr(0, &path) < 0 || argint(1, &omode) < 0)
801059c5:	8d 45 e0             	lea    -0x20(%ebp),%eax
{
801059c8:	53                   	push   %ebx
801059c9:	83 ec 24             	sub    $0x24,%esp
  if(argstr(0, &path) < 0 || argint(1, &omode) < 0)
801059cc:	50                   	push   %eax
801059cd:	6a 00                	push   $0x0
801059cf:	e8 1c f8 ff ff       	call   801051f0 <argstr>
801059d4:	83 c4 10             	add    $0x10,%esp
801059d7:	85 c0                	test   %eax,%eax
801059d9:	0f 88 8e 00 00 00    	js     80105a6d <sys_open+0xad>
801059df:	83 ec 08             	sub    $0x8,%esp
801059e2:	8d 45 e4             	lea    -0x1c(%ebp),%eax
801059e5:	50                   	push   %eax
801059e6:	6a 01                	push   $0x1
801059e8:	e8 43 f7 ff ff       	call   80105130 <argint>
801059ed:	83 c4 10             	add    $0x10,%esp
801059f0:	85 c0                	test   %eax,%eax
801059f2:	78 79                	js     80105a6d <sys_open+0xad>
    return -1;

  begin_op();
801059f4:	e8 67 da ff ff       	call   80103460 <begin_op>

  if(omode & O_CREATE){
    ip = create(path, T_FILE, 0, 0);
801059f9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  if(omode & O_CREATE){
801059fc:	f6 45 e5 02          	testb  $0x2,-0x1b(%ebp)
80105a00:	75 76                	jne    80105a78 <sys_open+0xb8>
    if(ip == 0){
      end_op();
      return -1;
    }
  } else {
    if((ip = namei(path)) == 0){
80105a02:	83 ec 0c             	sub    $0xc,%esp
80105a05:	50                   	push   %eax
80105a06:	e8 e5 cc ff ff       	call   801026f0 <namei>
80105a0b:	83 c4 10             	add    $0x10,%esp
80105a0e:	89 c7                	mov    %eax,%edi
80105a10:	85 c0                	test   %eax,%eax
80105a12:	74 7e                	je     80105a92 <sys_open+0xd2>
      end_op();
      return -1;
    }
    ilock(ip);
80105a14:	83 ec 0c             	sub    $0xc,%esp
80105a17:	50                   	push   %eax
80105a18:	e8 b3 c3 ff ff       	call   80101dd0 <ilock>
    if(ip->type == T_DIR && omode != O_RDONLY){
80105a1d:	83 c4 10             	add    $0x10,%esp
80105a20:	66 83 7f 50 01       	cmpw   $0x1,0x50(%edi)
80105a25:	0f 84 bd 00 00 00    	je     80105ae8 <sys_open+0x128>
      end_op();
      return -1;
    }
  }

  if((f = filealloc()) == 0 || (fd = fdalloc(f)) < 0){
80105a2b:	e8 f0 b9 ff ff       	call   80101420 <filealloc>
80105a30:	89 c6                	mov    %eax,%esi
80105a32:	85 c0                	test   %eax,%eax
80105a34:	74 26                	je     80105a5c <sys_open+0x9c>
  struct proc *curproc = myproc();
80105a36:	e8 65 e6 ff ff       	call   801040a0 <myproc>
  for(fd = 0; fd < NOFILE; fd++){
80105a3b:	31 db                	xor    %ebx,%ebx
80105a3d:	8d 76 00             	lea    0x0(%esi),%esi
    if(curproc->ofile[fd] == 0){
80105a40:	8b 54 98 28          	mov    0x28(%eax,%ebx,4),%edx
80105a44:	85 d2                	test   %edx,%edx
80105a46:	74 58                	je     80105aa0 <sys_open+0xe0>
  for(fd = 0; fd < NOFILE; fd++){
80105a48:	83 c3 01             	add    $0x1,%ebx
80105a4b:	83 fb 10             	cmp    $0x10,%ebx
80105a4e:	75 f0                	jne    80105a40 <sys_open+0x80>
    if(f)
      fileclose(f);
80105a50:	83 ec 0c             	sub    $0xc,%esp
80105a53:	56                   	push   %esi
80105a54:	e8 87 ba ff ff       	call   801014e0 <fileclose>
80105a59:	83 c4 10             	add    $0x10,%esp
    iunlockput(ip);
80105a5c:	83 ec 0c             	sub    $0xc,%esp
80105a5f:	57                   	push   %edi
80105a60:	e8 0b c6 ff ff       	call   80102070 <iunlockput>
    end_op();
80105a65:	e8 66 da ff ff       	call   801034d0 <end_op>
    return -1;
80105a6a:	83 c4 10             	add    $0x10,%esp
    return -1;
80105a6d:	bb ff ff ff ff       	mov    $0xffffffff,%ebx
80105a72:	eb 65                	jmp    80105ad9 <sys_open+0x119>
80105a74:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    ip = create(path, T_FILE, 0, 0);
80105a78:	83 ec 0c             	sub    $0xc,%esp
80105a7b:	31 c9                	xor    %ecx,%ecx
80105a7d:	ba 02 00 00 00       	mov    $0x2,%edx
80105a82:	6a 00                	push   $0x0
80105a84:	e8 57 f8 ff ff       	call   801052e0 <create>
    if(ip == 0){
80105a89:	83 c4 10             	add    $0x10,%esp
    ip = create(path, T_FILE, 0, 0);
80105a8c:	89 c7                	mov    %eax,%edi
    if(ip == 0){
80105a8e:	85 c0                	test   %eax,%eax
80105a90:	75 99                	jne    80105a2b <sys_open+0x6b>
      end_op();
80105a92:	e8 39 da ff ff       	call   801034d0 <end_op>
      return -1;
80105a97:	eb d4                	jmp    80105a6d <sys_open+0xad>
80105a99:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  }
  iunlock(ip);
80105aa0:	83 ec 0c             	sub    $0xc,%esp
      curproc->ofile[fd] = f;
80105aa3:	89 74 98 28          	mov    %esi,0x28(%eax,%ebx,4)
  iunlock(ip);
80105aa7:	57                   	push   %edi
80105aa8:	e8 03 c4 ff ff       	call   80101eb0 <iunlock>
  end_op();
80105aad:	e8 1e da ff ff       	call   801034d0 <end_op>

  f->type = FD_INODE;
80105ab2:	c7 06 02 00 00 00    	movl   $0x2,(%esi)
  f->ip = ip;
  f->off = 0;
  f->readable = !(omode & O_WRONLY);
80105ab8:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  f->writable = (omode & O_WRONLY) || (omode & O_RDWR);
80105abb:	83 c4 10             	add    $0x10,%esp
  f->ip = ip;
80105abe:	89 7e 10             	mov    %edi,0x10(%esi)
  f->readable = !(omode & O_WRONLY);
80105ac1:	89 d0                	mov    %edx,%eax
  f->off = 0;
80105ac3:	c7 46 14 00 00 00 00 	movl   $0x0,0x14(%esi)
  f->readable = !(omode & O_WRONLY);
80105aca:	f7 d0                	not    %eax
80105acc:	83 e0 01             	and    $0x1,%eax
  f->writable = (omode & O_WRONLY) || (omode & O_RDWR);
80105acf:	83 e2 03             	and    $0x3,%edx
  f->readable = !(omode & O_WRONLY);
80105ad2:	88 46 08             	mov    %al,0x8(%esi)
  f->writable = (omode & O_WRONLY) || (omode & O_RDWR);
80105ad5:	0f 95 46 09          	setne  0x9(%esi)
  return fd;
}
80105ad9:	8d 65 f4             	lea    -0xc(%ebp),%esp
80105adc:	89 d8                	mov    %ebx,%eax
80105ade:	5b                   	pop    %ebx
80105adf:	5e                   	pop    %esi
80105ae0:	5f                   	pop    %edi
80105ae1:	5d                   	pop    %ebp
80105ae2:	c3                   	ret
80105ae3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
    if(ip->type == T_DIR && omode != O_RDONLY){
80105ae8:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
80105aeb:	85 c9                	test   %ecx,%ecx
80105aed:	0f 84 38 ff ff ff    	je     80105a2b <sys_open+0x6b>
80105af3:	e9 64 ff ff ff       	jmp    80105a5c <sys_open+0x9c>
80105af8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80105aff:	00 

80105b00 <sys_mkdir>:

int
sys_mkdir(void)
{
80105b00:	55                   	push   %ebp
80105b01:	89 e5                	mov    %esp,%ebp
80105b03:	83 ec 18             	sub    $0x18,%esp
  char *path;
  struct inode *ip;

  begin_op();
80105b06:	e8 55 d9 ff ff       	call   80103460 <begin_op>
  if(argstr(0, &path) < 0 || (ip = create(path, T_DIR, 0, 0)) == 0){
80105b0b:	83 ec 08             	sub    $0x8,%esp
80105b0e:	8d 45 f4             	lea    -0xc(%ebp),%eax
80105b11:	50                   	push   %eax
80105b12:	6a 00                	push   $0x0
80105b14:	e8 d7 f6 ff ff       	call   801051f0 <argstr>
80105b19:	83 c4 10             	add    $0x10,%esp
80105b1c:	85 c0                	test   %eax,%eax
80105b1e:	78 30                	js     80105b50 <sys_mkdir+0x50>
80105b20:	83 ec 0c             	sub    $0xc,%esp
80105b23:	8b 45 f4             	mov    -0xc(%ebp),%eax
80105b26:	31 c9                	xor    %ecx,%ecx
80105b28:	ba 01 00 00 00       	mov    $0x1,%edx
80105b2d:	6a 00                	push   $0x0
80105b2f:	e8 ac f7 ff ff       	call   801052e0 <create>
80105b34:	83 c4 10             	add    $0x10,%esp
80105b37:	85 c0                	test   %eax,%eax
80105b39:	74 15                	je     80105b50 <sys_mkdir+0x50>
    end_op();
    return -1;
  }
  iunlockput(ip);
80105b3b:	83 ec 0c             	sub    $0xc,%esp
80105b3e:	50                   	push   %eax
80105b3f:	e8 2c c5 ff ff       	call   80102070 <iunlockput>
  end_op();
80105b44:	e8 87 d9 ff ff       	call   801034d0 <end_op>
  return 0;
80105b49:	83 c4 10             	add    $0x10,%esp
80105b4c:	31 c0                	xor    %eax,%eax
}
80105b4e:	c9                   	leave
80105b4f:	c3                   	ret
    end_op();
80105b50:	e8 7b d9 ff ff       	call   801034d0 <end_op>
    return -1;
80105b55:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
}
80105b5a:	c9                   	leave
80105b5b:	c3                   	ret
80105b5c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

80105b60 <sys_mknod>:

int
sys_mknod(void)
{
80105b60:	55                   	push   %ebp
80105b61:	89 e5                	mov    %esp,%ebp
80105b63:	83 ec 18             	sub    $0x18,%esp
  struct inode *ip;
  char *path;
  int major, minor;

  begin_op();
80105b66:	e8 f5 d8 ff ff       	call   80103460 <begin_op>
  if((argstr(0, &path)) < 0 ||
80105b6b:	83 ec 08             	sub    $0x8,%esp
80105b6e:	8d 45 ec             	lea    -0x14(%ebp),%eax
80105b71:	50                   	push   %eax
80105b72:	6a 00                	push   $0x0
80105b74:	e8 77 f6 ff ff       	call   801051f0 <argstr>
80105b79:	83 c4 10             	add    $0x10,%esp
80105b7c:	85 c0                	test   %eax,%eax
80105b7e:	78 60                	js     80105be0 <sys_mknod+0x80>
     argint(1, &major) < 0 ||
80105b80:	83 ec 08             	sub    $0x8,%esp
80105b83:	8d 45 f0             	lea    -0x10(%ebp),%eax
80105b86:	50                   	push   %eax
80105b87:	6a 01                	push   $0x1
80105b89:	e8 a2 f5 ff ff       	call   80105130 <argint>
  if((argstr(0, &path)) < 0 ||
80105b8e:	83 c4 10             	add    $0x10,%esp
80105b91:	85 c0                	test   %eax,%eax
80105b93:	78 4b                	js     80105be0 <sys_mknod+0x80>
     argint(2, &minor) < 0 ||
80105b95:	83 ec 08             	sub    $0x8,%esp
80105b98:	8d 45 f4             	lea    -0xc(%ebp),%eax
80105b9b:	50                   	push   %eax
80105b9c:	6a 02                	push   $0x2
80105b9e:	e8 8d f5 ff ff       	call   80105130 <argint>
     argint(1, &major) < 0 ||
80105ba3:	83 c4 10             	add    $0x10,%esp
80105ba6:	85 c0                	test   %eax,%eax
80105ba8:	78 36                	js     80105be0 <sys_mknod+0x80>
     (ip = create(path, T_DEV, major, minor)) == 0){
80105baa:	0f bf 45 f4          	movswl -0xc(%ebp),%eax
80105bae:	83 ec 0c             	sub    $0xc,%esp
80105bb1:	0f bf 4d f0          	movswl -0x10(%ebp),%ecx
80105bb5:	ba 03 00 00 00       	mov    $0x3,%edx
80105bba:	50                   	push   %eax
80105bbb:	8b 45 ec             	mov    -0x14(%ebp),%eax
80105bbe:	e8 1d f7 ff ff       	call   801052e0 <create>
     argint(2, &minor) < 0 ||
80105bc3:	83 c4 10             	add    $0x10,%esp
80105bc6:	85 c0                	test   %eax,%eax
80105bc8:	74 16                	je     80105be0 <sys_mknod+0x80>
    end_op();
    return -1;
  }
  iunlockput(ip);
80105bca:	83 ec 0c             	sub    $0xc,%esp
80105bcd:	50                   	push   %eax
80105bce:	e8 9d c4 ff ff       	call   80102070 <iunlockput>
  end_op();
80105bd3:	e8 f8 d8 ff ff       	call   801034d0 <end_op>
  return 0;
80105bd8:	83 c4 10             	add    $0x10,%esp
80105bdb:	31 c0                	xor    %eax,%eax
}
80105bdd:	c9                   	leave
80105bde:	c3                   	ret
80105bdf:	90                   	nop
    end_op();
80105be0:	e8 eb d8 ff ff       	call   801034d0 <end_op>
    return -1;
80105be5:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
}
80105bea:	c9                   	leave
80105beb:	c3                   	ret
80105bec:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

80105bf0 <sys_chdir>:

int
sys_chdir(void)
{
80105bf0:	55                   	push   %ebp
80105bf1:	89 e5                	mov    %esp,%ebp
80105bf3:	56                   	push   %esi
80105bf4:	53                   	push   %ebx
80105bf5:	83 ec 10             	sub    $0x10,%esp
  char *path;
  struct inode *ip;
  struct proc *curproc = myproc();
80105bf8:	e8 a3 e4 ff ff       	call   801040a0 <myproc>
80105bfd:	89 c6                	mov    %eax,%esi
  
  begin_op();
80105bff:	e8 5c d8 ff ff       	call   80103460 <begin_op>
  if(argstr(0, &path) < 0 || (ip = namei(path)) == 0){
80105c04:	83 ec 08             	sub    $0x8,%esp
80105c07:	8d 45 f4             	lea    -0xc(%ebp),%eax
80105c0a:	50                   	push   %eax
80105c0b:	6a 00                	push   $0x0
80105c0d:	e8 de f5 ff ff       	call   801051f0 <argstr>
80105c12:	83 c4 10             	add    $0x10,%esp
80105c15:	85 c0                	test   %eax,%eax
80105c17:	78 77                	js     80105c90 <sys_chdir+0xa0>
80105c19:	83 ec 0c             	sub    $0xc,%esp
80105c1c:	ff 75 f4             	push   -0xc(%ebp)
80105c1f:	e8 cc ca ff ff       	call   801026f0 <namei>
80105c24:	83 c4 10             	add    $0x10,%esp
80105c27:	89 c3                	mov    %eax,%ebx
80105c29:	85 c0                	test   %eax,%eax
80105c2b:	74 63                	je     80105c90 <sys_chdir+0xa0>
    end_op();
    return -1;
  }
  ilock(ip);
80105c2d:	83 ec 0c             	sub    $0xc,%esp
80105c30:	50                   	push   %eax
80105c31:	e8 9a c1 ff ff       	call   80101dd0 <ilock>
  if(ip->type != T_DIR){
80105c36:	83 c4 10             	add    $0x10,%esp
80105c39:	66 83 7b 50 01       	cmpw   $0x1,0x50(%ebx)
80105c3e:	75 30                	jne    80105c70 <sys_chdir+0x80>
    iunlockput(ip);
    end_op();
    return -1;
  }
  iunlock(ip);
80105c40:	83 ec 0c             	sub    $0xc,%esp
80105c43:	53                   	push   %ebx
80105c44:	e8 67 c2 ff ff       	call   80101eb0 <iunlock>
  iput(curproc->cwd);
80105c49:	58                   	pop    %eax
80105c4a:	ff 76 68             	push   0x68(%esi)
80105c4d:	e8 ae c2 ff ff       	call   80101f00 <iput>
  end_op();
80105c52:	e8 79 d8 ff ff       	call   801034d0 <end_op>
  curproc->cwd = ip;
80105c57:	89 5e 68             	mov    %ebx,0x68(%esi)
  return 0;
80105c5a:	83 c4 10             	add    $0x10,%esp
80105c5d:	31 c0                	xor    %eax,%eax
}
80105c5f:	8d 65 f8             	lea    -0x8(%ebp),%esp
80105c62:	5b                   	pop    %ebx
80105c63:	5e                   	pop    %esi
80105c64:	5d                   	pop    %ebp
80105c65:	c3                   	ret
80105c66:	66 90                	xchg   %ax,%ax
80105c68:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80105c6f:	00 
    iunlockput(ip);
80105c70:	83 ec 0c             	sub    $0xc,%esp
80105c73:	53                   	push   %ebx
80105c74:	e8 f7 c3 ff ff       	call   80102070 <iunlockput>
    end_op();
80105c79:	e8 52 d8 ff ff       	call   801034d0 <end_op>
    return -1;
80105c7e:	83 c4 10             	add    $0x10,%esp
    return -1;
80105c81:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
80105c86:	eb d7                	jmp    80105c5f <sys_chdir+0x6f>
80105c88:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80105c8f:	00 
    end_op();
80105c90:	e8 3b d8 ff ff       	call   801034d0 <end_op>
    return -1;
80105c95:	eb ea                	jmp    80105c81 <sys_chdir+0x91>
80105c97:	90                   	nop
80105c98:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80105c9f:	00 

80105ca0 <sys_exec>:

int
sys_exec(void)
{
80105ca0:	55                   	push   %ebp
80105ca1:	89 e5                	mov    %esp,%ebp
80105ca3:	57                   	push   %edi
80105ca4:	56                   	push   %esi
  char *path, *argv[MAXARG];
  int i;
  uint uargv, uarg;

  if(argstr(0, &path) < 0 || argint(1, (int*)&uargv) < 0){
80105ca5:	8d 85 5c ff ff ff    	lea    -0xa4(%ebp),%eax
{
80105cab:	53                   	push   %ebx
80105cac:	81 ec a4 00 00 00    	sub    $0xa4,%esp
  if(argstr(0, &path) < 0 || argint(1, (int*)&uargv) < 0){
80105cb2:	50                   	push   %eax
80105cb3:	6a 00                	push   $0x0
80105cb5:	e8 36 f5 ff ff       	call   801051f0 <argstr>
80105cba:	83 c4 10             	add    $0x10,%esp
80105cbd:	85 c0                	test   %eax,%eax
80105cbf:	0f 88 85 00 00 00    	js     80105d4a <sys_exec+0xaa>
80105cc5:	83 ec 08             	sub    $0x8,%esp
80105cc8:	8d 85 60 ff ff ff    	lea    -0xa0(%ebp),%eax
80105cce:	50                   	push   %eax
80105ccf:	6a 01                	push   $0x1
80105cd1:	e8 5a f4 ff ff       	call   80105130 <argint>
80105cd6:	83 c4 10             	add    $0x10,%esp
80105cd9:	85 c0                	test   %eax,%eax
80105cdb:	78 6d                	js     80105d4a <sys_exec+0xaa>
    return -1;
  }
  memset(argv, 0, sizeof(argv));
80105cdd:	83 ec 04             	sub    $0x4,%esp
80105ce0:	8d b5 68 ff ff ff    	lea    -0x98(%ebp),%esi
  for(i=0;; i++){
80105ce6:	31 db                	xor    %ebx,%ebx
  memset(argv, 0, sizeof(argv));
80105ce8:	68 80 00 00 00       	push   $0x80
80105ced:	6a 00                	push   $0x0
80105cef:	56                   	push   %esi
80105cf0:	e8 6b f1 ff ff       	call   80104e60 <memset>
80105cf5:	83 c4 10             	add    $0x10,%esp
80105cf8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80105cff:	00 
    if(i >= NELEM(argv))
      return -1;
    if(fetchint(uargv+4*i, (int*)&uarg) < 0)
80105d00:	83 ec 08             	sub    $0x8,%esp
80105d03:	8d 85 64 ff ff ff    	lea    -0x9c(%ebp),%eax
80105d09:	50                   	push   %eax
80105d0a:	8d 04 9d 00 00 00 00 	lea    0x0(,%ebx,4),%eax
80105d11:	03 85 60 ff ff ff    	add    -0xa0(%ebp),%eax
80105d17:	50                   	push   %eax
80105d18:	e8 73 f3 ff ff       	call   80105090 <fetchint>
80105d1d:	83 c4 10             	add    $0x10,%esp
80105d20:	85 c0                	test   %eax,%eax
80105d22:	78 26                	js     80105d4a <sys_exec+0xaa>
      return -1;
    if(uarg == 0){
80105d24:	8b 85 64 ff ff ff    	mov    -0x9c(%ebp),%eax
80105d2a:	85 c0                	test   %eax,%eax
80105d2c:	74 32                	je     80105d60 <sys_exec+0xc0>
      argv[i] = 0;
      break;
    }
    if(fetchstr(uarg, &argv[i]) < 0)
80105d2e:	83 ec 08             	sub    $0x8,%esp
80105d31:	8d 14 9e             	lea    (%esi,%ebx,4),%edx
80105d34:	52                   	push   %edx
80105d35:	50                   	push   %eax
80105d36:	e8 95 f3 ff ff       	call   801050d0 <fetchstr>
80105d3b:	83 c4 10             	add    $0x10,%esp
80105d3e:	85 c0                	test   %eax,%eax
80105d40:	78 08                	js     80105d4a <sys_exec+0xaa>
  for(i=0;; i++){
80105d42:	83 c3 01             	add    $0x1,%ebx
    if(i >= NELEM(argv))
80105d45:	83 fb 20             	cmp    $0x20,%ebx
80105d48:	75 b6                	jne    80105d00 <sys_exec+0x60>
      return -1;
  }
  return exec(path, argv);
}
80105d4a:	8d 65 f4             	lea    -0xc(%ebp),%esp
    return -1;
80105d4d:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
}
80105d52:	5b                   	pop    %ebx
80105d53:	5e                   	pop    %esi
80105d54:	5f                   	pop    %edi
80105d55:	5d                   	pop    %ebp
80105d56:	c3                   	ret
80105d57:	90                   	nop
80105d58:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80105d5f:	00 
      argv[i] = 0;
80105d60:	c7 84 9d 68 ff ff ff 	movl   $0x0,-0x98(%ebp,%ebx,4)
80105d67:	00 00 00 00 
  return exec(path, argv);
80105d6b:	83 ec 08             	sub    $0x8,%esp
80105d6e:	56                   	push   %esi
80105d6f:	ff b5 5c ff ff ff    	push   -0xa4(%ebp)
80105d75:	e8 f6 b2 ff ff       	call   80101070 <exec>
80105d7a:	83 c4 10             	add    $0x10,%esp
}
80105d7d:	8d 65 f4             	lea    -0xc(%ebp),%esp
80105d80:	5b                   	pop    %ebx
80105d81:	5e                   	pop    %esi
80105d82:	5f                   	pop    %edi
80105d83:	5d                   	pop    %ebp
80105d84:	c3                   	ret
80105d85:	8d 76 00             	lea    0x0(%esi),%esi
80105d88:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80105d8f:	00 

80105d90 <sys_pipe>:

int
sys_pipe(void)
{
80105d90:	55                   	push   %ebp
80105d91:	89 e5                	mov    %esp,%ebp
80105d93:	57                   	push   %edi
80105d94:	56                   	push   %esi
  int *fd;
  struct file *rf, *wf;
  int fd0, fd1;

  if(argptr(0, (void*)&fd, 2*sizeof(fd[0])) < 0)
80105d95:	8d 45 dc             	lea    -0x24(%ebp),%eax
{
80105d98:	53                   	push   %ebx
80105d99:	83 ec 20             	sub    $0x20,%esp
  if(argptr(0, (void*)&fd, 2*sizeof(fd[0])) < 0)
80105d9c:	6a 08                	push   $0x8
80105d9e:	50                   	push   %eax
80105d9f:	6a 00                	push   $0x0
80105da1:	e8 da f3 ff ff       	call   80105180 <argptr>
80105da6:	83 c4 10             	add    $0x10,%esp
80105da9:	85 c0                	test   %eax,%eax
80105dab:	0f 88 93 00 00 00    	js     80105e44 <sys_pipe+0xb4>
    return -1;
  if(pipealloc(&rf, &wf) < 0)
80105db1:	83 ec 08             	sub    $0x8,%esp
80105db4:	8d 45 e4             	lea    -0x1c(%ebp),%eax
80105db7:	50                   	push   %eax
80105db8:	8d 45 e0             	lea    -0x20(%ebp),%eax
80105dbb:	50                   	push   %eax
80105dbc:	e8 3f dd ff ff       	call   80103b00 <pipealloc>
80105dc1:	83 c4 10             	add    $0x10,%esp
80105dc4:	85 c0                	test   %eax,%eax
80105dc6:	78 7c                	js     80105e44 <sys_pipe+0xb4>
    return -1;
  fd0 = -1;
  if((fd0 = fdalloc(rf)) < 0 || (fd1 = fdalloc(wf)) < 0){
80105dc8:	8b 7d e0             	mov    -0x20(%ebp),%edi
  for(fd = 0; fd < NOFILE; fd++){
80105dcb:	31 db                	xor    %ebx,%ebx
  struct proc *curproc = myproc();
80105dcd:	e8 ce e2 ff ff       	call   801040a0 <myproc>
    if(curproc->ofile[fd] == 0){
80105dd2:	8b 74 98 28          	mov    0x28(%eax,%ebx,4),%esi
80105dd6:	85 f6                	test   %esi,%esi
80105dd8:	74 16                	je     80105df0 <sys_pipe+0x60>
80105dda:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  for(fd = 0; fd < NOFILE; fd++){
80105de0:	83 c3 01             	add    $0x1,%ebx
80105de3:	83 fb 10             	cmp    $0x10,%ebx
80105de6:	74 45                	je     80105e2d <sys_pipe+0x9d>
    if(curproc->ofile[fd] == 0){
80105de8:	8b 74 98 28          	mov    0x28(%eax,%ebx,4),%esi
80105dec:	85 f6                	test   %esi,%esi
80105dee:	75 f0                	jne    80105de0 <sys_pipe+0x50>
      curproc->ofile[fd] = f;
80105df0:	8d 73 08             	lea    0x8(%ebx),%esi
80105df3:	89 7c b0 08          	mov    %edi,0x8(%eax,%esi,4)
  if((fd0 = fdalloc(rf)) < 0 || (fd1 = fdalloc(wf)) < 0){
80105df7:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  struct proc *curproc = myproc();
80105dfa:	e8 a1 e2 ff ff       	call   801040a0 <myproc>
80105dff:	89 c2                	mov    %eax,%edx
  for(fd = 0; fd < NOFILE; fd++){
80105e01:	31 c0                	xor    %eax,%eax
80105e03:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
80105e08:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80105e0f:	00 
    if(curproc->ofile[fd] == 0){
80105e10:	8b 4c 82 28          	mov    0x28(%edx,%eax,4),%ecx
80105e14:	85 c9                	test   %ecx,%ecx
80105e16:	74 38                	je     80105e50 <sys_pipe+0xc0>
  for(fd = 0; fd < NOFILE; fd++){
80105e18:	83 c0 01             	add    $0x1,%eax
80105e1b:	83 f8 10             	cmp    $0x10,%eax
80105e1e:	75 f0                	jne    80105e10 <sys_pipe+0x80>
    if(fd0 >= 0)
      myproc()->ofile[fd0] = 0;
80105e20:	e8 7b e2 ff ff       	call   801040a0 <myproc>
80105e25:	c7 44 b0 08 00 00 00 	movl   $0x0,0x8(%eax,%esi,4)
80105e2c:	00 
    fileclose(rf);
80105e2d:	83 ec 0c             	sub    $0xc,%esp
80105e30:	ff 75 e0             	push   -0x20(%ebp)
80105e33:	e8 a8 b6 ff ff       	call   801014e0 <fileclose>
    fileclose(wf);
80105e38:	58                   	pop    %eax
80105e39:	ff 75 e4             	push   -0x1c(%ebp)
80105e3c:	e8 9f b6 ff ff       	call   801014e0 <fileclose>
    return -1;
80105e41:	83 c4 10             	add    $0x10,%esp
    return -1;
80105e44:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
80105e49:	eb 16                	jmp    80105e61 <sys_pipe+0xd1>
80105e4b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
      curproc->ofile[fd] = f;
80105e50:	89 7c 82 28          	mov    %edi,0x28(%edx,%eax,4)
  }
  fd[0] = fd0;
80105e54:	8b 55 dc             	mov    -0x24(%ebp),%edx
80105e57:	89 1a                	mov    %ebx,(%edx)
  fd[1] = fd1;
80105e59:	8b 55 dc             	mov    -0x24(%ebp),%edx
80105e5c:	89 42 04             	mov    %eax,0x4(%edx)
  return 0;
80105e5f:	31 c0                	xor    %eax,%eax
}
80105e61:	8d 65 f4             	lea    -0xc(%ebp),%esp
80105e64:	5b                   	pop    %ebx
80105e65:	5e                   	pop    %esi
80105e66:	5f                   	pop    %edi
80105e67:	5d                   	pop    %ebp
80105e68:	c3                   	ret
80105e69:	66 90                	xchg   %ax,%ax
80105e6b:	66 90                	xchg   %ax,%ax
80105e6d:	66 90                	xchg   %ax,%ax
80105e6f:	90                   	nop

80105e70 <sys_fork>:
#include "proc.h"

int
sys_fork(void)
{
  return fork();
80105e70:	e9 cb e3 ff ff       	jmp    80104240 <fork>
80105e75:	8d 76 00             	lea    0x0(%esi),%esi
80105e78:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80105e7f:	00 

80105e80 <sys_exit>:
}

int
sys_exit(void)
{
80105e80:	55                   	push   %ebp
80105e81:	89 e5                	mov    %esp,%ebp
80105e83:	83 ec 08             	sub    $0x8,%esp
  exit();
80105e86:	e8 25 e6 ff ff       	call   801044b0 <exit>
  return 0;  // not reached
}
80105e8b:	31 c0                	xor    %eax,%eax
80105e8d:	c9                   	leave
80105e8e:	c3                   	ret
80105e8f:	90                   	nop

80105e90 <sys_wait>:

int
sys_wait(void)
{
  return wait();
80105e90:	e9 5b e7 ff ff       	jmp    801045f0 <wait>
80105e95:	8d 76 00             	lea    0x0(%esi),%esi
80105e98:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80105e9f:	00 

80105ea0 <sys_kill>:
}

int
sys_kill(void)
{
80105ea0:	55                   	push   %ebp
80105ea1:	89 e5                	mov    %esp,%ebp
80105ea3:	83 ec 20             	sub    $0x20,%esp
  int pid;

  if(argint(0, &pid) < 0)
80105ea6:	8d 45 f4             	lea    -0xc(%ebp),%eax
80105ea9:	50                   	push   %eax
80105eaa:	6a 00                	push   $0x0
80105eac:	e8 7f f2 ff ff       	call   80105130 <argint>
80105eb1:	83 c4 10             	add    $0x10,%esp
80105eb4:	85 c0                	test   %eax,%eax
80105eb6:	78 18                	js     80105ed0 <sys_kill+0x30>
    return -1;
  return kill(pid);
80105eb8:	83 ec 0c             	sub    $0xc,%esp
80105ebb:	ff 75 f4             	push   -0xc(%ebp)
80105ebe:	e8 dd e9 ff ff       	call   801048a0 <kill>
80105ec3:	83 c4 10             	add    $0x10,%esp
}
80105ec6:	c9                   	leave
80105ec7:	c3                   	ret
80105ec8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80105ecf:	00 
80105ed0:	c9                   	leave
    return -1;
80105ed1:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
}
80105ed6:	c3                   	ret
80105ed7:	90                   	nop
80105ed8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80105edf:	00 

80105ee0 <sys_getpid>:

int
sys_getpid(void)
{
80105ee0:	55                   	push   %ebp
80105ee1:	89 e5                	mov    %esp,%ebp
80105ee3:	83 ec 08             	sub    $0x8,%esp
  return myproc()->pid;
80105ee6:	e8 b5 e1 ff ff       	call   801040a0 <myproc>
80105eeb:	8b 40 10             	mov    0x10(%eax),%eax
}
80105eee:	c9                   	leave
80105eef:	c3                   	ret

80105ef0 <sys_sbrk>:

int
sys_sbrk(void)
{
80105ef0:	55                   	push   %ebp
80105ef1:	89 e5                	mov    %esp,%ebp
80105ef3:	53                   	push   %ebx
  int addr;
  int n;

  if(argint(0, &n) < 0)
80105ef4:	8d 45 f4             	lea    -0xc(%ebp),%eax
{
80105ef7:	83 ec 1c             	sub    $0x1c,%esp
  if(argint(0, &n) < 0)
80105efa:	50                   	push   %eax
80105efb:	6a 00                	push   $0x0
80105efd:	e8 2e f2 ff ff       	call   80105130 <argint>
80105f02:	83 c4 10             	add    $0x10,%esp
80105f05:	85 c0                	test   %eax,%eax
80105f07:	78 27                	js     80105f30 <sys_sbrk+0x40>
    return -1;
  addr = myproc()->sz;
80105f09:	e8 92 e1 ff ff       	call   801040a0 <myproc>
  if(growproc(n) < 0)
80105f0e:	83 ec 0c             	sub    $0xc,%esp
  addr = myproc()->sz;
80105f11:	8b 18                	mov    (%eax),%ebx
  if(growproc(n) < 0)
80105f13:	ff 75 f4             	push   -0xc(%ebp)
80105f16:	e8 a5 e2 ff ff       	call   801041c0 <growproc>
80105f1b:	83 c4 10             	add    $0x10,%esp
80105f1e:	85 c0                	test   %eax,%eax
80105f20:	78 0e                	js     80105f30 <sys_sbrk+0x40>
  addr = myproc()->sz;
80105f22:	89 d8                	mov    %ebx,%eax
    return -1;
  return addr;
}
80105f24:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80105f27:	c9                   	leave
80105f28:	c3                   	ret
80105f29:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    return -1;
80105f30:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
80105f35:	eb ed                	jmp    80105f24 <sys_sbrk+0x34>
80105f37:	90                   	nop
80105f38:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80105f3f:	00 

80105f40 <sys_sleep>:

int
sys_sleep(void)
{
80105f40:	55                   	push   %ebp
80105f41:	89 e5                	mov    %esp,%ebp
80105f43:	53                   	push   %ebx
  int n;
  uint ticks0;

  if(argint(0, &n) < 0)
80105f44:	8d 45 f4             	lea    -0xc(%ebp),%eax
{
80105f47:	83 ec 1c             	sub    $0x1c,%esp
  if(argint(0, &n) < 0)
80105f4a:	50                   	push   %eax
80105f4b:	6a 00                	push   $0x0
80105f4d:	e8 de f1 ff ff       	call   80105130 <argint>
80105f52:	83 c4 10             	add    $0x10,%esp
80105f55:	85 c0                	test   %eax,%eax
80105f57:	78 64                	js     80105fbd <sys_sleep+0x7d>
    return -1;
  acquire(&tickslock);
80105f59:	83 ec 0c             	sub    $0xc,%esp
80105f5c:	68 80 4c 11 80       	push   $0x80114c80
80105f61:	e8 da ed ff ff       	call   80104d40 <acquire>
  ticks0 = ticks;
  while(ticks - ticks0 < n){
80105f66:	8b 55 f4             	mov    -0xc(%ebp),%edx
80105f69:	83 c4 10             	add    $0x10,%esp
80105f6c:	85 d2                	test   %edx,%edx
80105f6e:	74 58                	je     80105fc8 <sys_sleep+0x88>
  ticks0 = ticks;
80105f70:	8b 1d 60 4c 11 80    	mov    0x80114c60,%ebx
80105f76:	eb 29                	jmp    80105fa1 <sys_sleep+0x61>
80105f78:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80105f7f:	00 
    if(myproc()->killed){
      release(&tickslock);
      return -1;
    }
    sleep(&ticks, &tickslock);
80105f80:	83 ec 08             	sub    $0x8,%esp
80105f83:	68 80 4c 11 80       	push   $0x80114c80
80105f88:	68 60 4c 11 80       	push   $0x80114c60
80105f8d:	e8 ee e7 ff ff       	call   80104780 <sleep>
  while(ticks - ticks0 < n){
80105f92:	a1 60 4c 11 80       	mov    0x80114c60,%eax
80105f97:	83 c4 10             	add    $0x10,%esp
80105f9a:	29 d8                	sub    %ebx,%eax
80105f9c:	3b 45 f4             	cmp    -0xc(%ebp),%eax
80105f9f:	73 27                	jae    80105fc8 <sys_sleep+0x88>
    if(myproc()->killed){
80105fa1:	e8 fa e0 ff ff       	call   801040a0 <myproc>
80105fa6:	8b 40 24             	mov    0x24(%eax),%eax
80105fa9:	85 c0                	test   %eax,%eax
80105fab:	74 d3                	je     80105f80 <sys_sleep+0x40>
      release(&tickslock);
80105fad:	83 ec 0c             	sub    $0xc,%esp
80105fb0:	68 80 4c 11 80       	push   $0x80114c80
80105fb5:	e8 26 ed ff ff       	call   80104ce0 <release>
      return -1;
80105fba:	83 c4 10             	add    $0x10,%esp
    return -1;
80105fbd:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
80105fc2:	eb 16                	jmp    80105fda <sys_sleep+0x9a>
80105fc4:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
  }
  release(&tickslock);
80105fc8:	83 ec 0c             	sub    $0xc,%esp
80105fcb:	68 80 4c 11 80       	push   $0x80114c80
80105fd0:	e8 0b ed ff ff       	call   80104ce0 <release>
  return 0;
80105fd5:	83 c4 10             	add    $0x10,%esp
80105fd8:	31 c0                	xor    %eax,%eax
}
80105fda:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80105fdd:	c9                   	leave
80105fde:	c3                   	ret
80105fdf:	90                   	nop

80105fe0 <sys_uptime>:

// return how many clock tick interrupts have occurred
// since start.
int
sys_uptime(void)
{
80105fe0:	55                   	push   %ebp
80105fe1:	89 e5                	mov    %esp,%ebp
80105fe3:	53                   	push   %ebx
80105fe4:	83 ec 10             	sub    $0x10,%esp
  uint xticks;

  acquire(&tickslock);
80105fe7:	68 80 4c 11 80       	push   $0x80114c80
80105fec:	e8 4f ed ff ff       	call   80104d40 <acquire>
  xticks = ticks;
80105ff1:	8b 1d 60 4c 11 80    	mov    0x80114c60,%ebx
  release(&tickslock);
80105ff7:	c7 04 24 80 4c 11 80 	movl   $0x80114c80,(%esp)
80105ffe:	e8 dd ec ff ff       	call   80104ce0 <release>
  return xticks;
}
80106003:	89 d8                	mov    %ebx,%eax
80106005:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80106008:	c9                   	leave
80106009:	c3                   	ret

8010600a <alltraps>:

  # vectors.S sends all traps here.
.globl alltraps
alltraps:
  # Build trap frame.
  pushl %ds
8010600a:	1e                   	push   %ds
  pushl %es
8010600b:	06                   	push   %es
  pushl %fs
8010600c:	0f a0                	push   %fs
  pushl %gs
8010600e:	0f a8                	push   %gs
  pushal
80106010:	60                   	pusha
  
  # Set up data segments.
  movw $(SEG_KDATA<<3), %ax
80106011:	66 b8 10 00          	mov    $0x10,%ax
  movw %ax, %ds
80106015:	8e d8                	mov    %eax,%ds
  movw %ax, %es
80106017:	8e c0                	mov    %eax,%es

  # Call trap(tf), where tf=%esp
  pushl %esp
80106019:	54                   	push   %esp
  call trap
8010601a:	e8 01 01 00 00       	call   80106120 <trap>
  addl $4, %esp
8010601f:	83 c4 04             	add    $0x4,%esp

80106022 <trapret>:

  # Return falls through to trapret...
.globl trapret
trapret:
  popal
80106022:	61                   	popa
  popl %gs
80106023:	0f a9                	pop    %gs
  popl %fs
80106025:	0f a1                	pop    %fs
  popl %es
80106027:	07                   	pop    %es
  popl %ds
80106028:	1f                   	pop    %ds
  addl $0x8, %esp  # trapno and errcode
80106029:	83 c4 08             	add    $0x8,%esp
  iret
8010602c:	cf                   	iret
8010602d:	66 90                	xchg   %ax,%ax
8010602f:	66 90                	xchg   %ax,%ax
80106031:	66 90                	xchg   %ax,%ax
80106033:	66 90                	xchg   %ax,%ax
80106035:	66 90                	xchg   %ax,%ax
80106037:	66 90                	xchg   %ax,%ax
80106039:	66 90                	xchg   %ax,%ax
8010603b:	66 90                	xchg   %ax,%ax
8010603d:	66 90                	xchg   %ax,%ax
8010603f:	90                   	nop

80106040 <tvinit>:
struct spinlock tickslock;
uint ticks;

void
tvinit(void)
{
80106040:	55                   	push   %ebp
  int i;

  for(i = 0; i < 256; i++)
80106041:	31 c0                	xor    %eax,%eax
{
80106043:	89 e5                	mov    %esp,%ebp
80106045:	83 ec 08             	sub    $0x8,%esp
80106048:	eb 36                	jmp    80106080 <tvinit+0x40>
8010604a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
80106050:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80106057:	00 
80106058:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010605f:	00 
80106060:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80106067:	00 
80106068:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010606f:	00 
80106070:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80106077:	00 
80106078:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010607f:	00 
    SETGATE(idt[i], 0, SEG_KCODE<<3, vectors[i], 0);
80106080:	8b 14 85 08 b0 10 80 	mov    -0x7fef4ff8(,%eax,4),%edx
80106087:	c7 04 c5 c2 4c 11 80 	movl   $0x8e000008,-0x7feeb33e(,%eax,8)
8010608e:	08 00 00 8e 
80106092:	66 89 14 c5 c0 4c 11 	mov    %dx,-0x7feeb340(,%eax,8)
80106099:	80 
8010609a:	c1 ea 10             	shr    $0x10,%edx
8010609d:	66 89 14 c5 c6 4c 11 	mov    %dx,-0x7feeb33a(,%eax,8)
801060a4:	80 
  for(i = 0; i < 256; i++)
801060a5:	83 c0 01             	add    $0x1,%eax
801060a8:	3d 00 01 00 00       	cmp    $0x100,%eax
801060ad:	75 d1                	jne    80106080 <tvinit+0x40>
  SETGATE(idt[T_SYSCALL], 1, SEG_KCODE<<3, vectors[T_SYSCALL], DPL_USER);

  initlock(&tickslock, "time");
801060af:	83 ec 08             	sub    $0x8,%esp
  SETGATE(idt[T_SYSCALL], 1, SEG_KCODE<<3, vectors[T_SYSCALL], DPL_USER);
801060b2:	a1 08 b1 10 80       	mov    0x8010b108,%eax
801060b7:	c7 05 c2 4e 11 80 08 	movl   $0xef000008,0x80114ec2
801060be:	00 00 ef 
  initlock(&tickslock, "time");
801060c1:	68 6e 7d 10 80       	push   $0x80107d6e
801060c6:	68 80 4c 11 80       	push   $0x80114c80
  SETGATE(idt[T_SYSCALL], 1, SEG_KCODE<<3, vectors[T_SYSCALL], DPL_USER);
801060cb:	66 a3 c0 4e 11 80    	mov    %ax,0x80114ec0
801060d1:	c1 e8 10             	shr    $0x10,%eax
801060d4:	66 a3 c6 4e 11 80    	mov    %ax,0x80114ec6
  initlock(&tickslock, "time");
801060da:	e8 41 ea ff ff       	call   80104b20 <initlock>
}
801060df:	83 c4 10             	add    $0x10,%esp
801060e2:	c9                   	leave
801060e3:	c3                   	ret
801060e4:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
801060e8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801060ef:	00 

801060f0 <idtinit>:

void
idtinit(void)
{
801060f0:	55                   	push   %ebp
  pd[0] = size-1;
801060f1:	b8 ff 07 00 00       	mov    $0x7ff,%eax
801060f6:	89 e5                	mov    %esp,%ebp
801060f8:	83 ec 10             	sub    $0x10,%esp
801060fb:	66 89 45 fa          	mov    %ax,-0x6(%ebp)
  pd[1] = (uint)p;
801060ff:	b8 c0 4c 11 80       	mov    $0x80114cc0,%eax
80106104:	66 89 45 fc          	mov    %ax,-0x4(%ebp)
  pd[2] = (uint)p >> 16;
80106108:	c1 e8 10             	shr    $0x10,%eax
8010610b:	66 89 45 fe          	mov    %ax,-0x2(%ebp)
  asm volatile("lidt (%0)" : : "r" (pd));
8010610f:	8d 45 fa             	lea    -0x6(%ebp),%eax
80106112:	0f 01 18             	lidtl  (%eax)
  lidt(idt, sizeof(idt));
}
80106115:	c9                   	leave
80106116:	c3                   	ret
80106117:	90                   	nop
80106118:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010611f:	00 

80106120 <trap>:

//PAGEBREAK: 41
void
trap(struct trapframe *tf)
{
80106120:	55                   	push   %ebp
80106121:	89 e5                	mov    %esp,%ebp
80106123:	57                   	push   %edi
80106124:	56                   	push   %esi
80106125:	53                   	push   %ebx
80106126:	83 ec 1c             	sub    $0x1c,%esp
80106129:	8b 5d 08             	mov    0x8(%ebp),%ebx
  if(tf->trapno == T_SYSCALL){
8010612c:	8b 43 30             	mov    0x30(%ebx),%eax
8010612f:	83 f8 40             	cmp    $0x40,%eax
80106132:	0f 84 68 01 00 00    	je     801062a0 <trap+0x180>
    if(myproc()->killed)
      exit();
    return;
  }

  switch(tf->trapno){
80106138:	83 e8 20             	sub    $0x20,%eax
8010613b:	83 f8 1f             	cmp    $0x1f,%eax
8010613e:	0f 87 7c 00 00 00    	ja     801061c0 <trap+0xa0>
80106144:	ff 24 85 f8 82 10 80 	jmp    *-0x7fef7d08(,%eax,4)
8010614b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
      release(&tickslock);
    }
    lapiceoi();
    break;
  case T_IRQ0 + IRQ_IDE:
    ideintr();
80106150:	e8 2b c7 ff ff       	call   80102880 <ideintr>
    lapiceoi();
80106155:	e8 46 ce ff ff       	call   80102fa0 <lapiceoi>
  }

  // Force process exit if it has been killed and is in user space.
  // (If it is still executing in the kernel, let it keep running
  // until it gets to the regular system call return.)
  if(myproc() && myproc()->killed && (tf->cs&3) == DPL_USER)
8010615a:	e8 41 df ff ff       	call   801040a0 <myproc>
8010615f:	85 c0                	test   %eax,%eax
80106161:	74 1a                	je     8010617d <trap+0x5d>
80106163:	e8 38 df ff ff       	call   801040a0 <myproc>
80106168:	8b 50 24             	mov    0x24(%eax),%edx
8010616b:	85 d2                	test   %edx,%edx
8010616d:	74 0e                	je     8010617d <trap+0x5d>
8010616f:	0f b7 43 3c          	movzwl 0x3c(%ebx),%eax
80106173:	f7 d0                	not    %eax
80106175:	a8 03                	test   $0x3,%al
80106177:	0f 84 eb 01 00 00    	je     80106368 <trap+0x248>
    exit();

  // Force process to give up CPU on clock tick.
  // If interrupts were on while locks held, would need to check nlock.
  if(myproc() && myproc()->state == RUNNING &&
8010617d:	e8 1e df ff ff       	call   801040a0 <myproc>
80106182:	85 c0                	test   %eax,%eax
80106184:	74 0f                	je     80106195 <trap+0x75>
80106186:	e8 15 df ff ff       	call   801040a0 <myproc>
8010618b:	83 78 0c 04          	cmpl   $0x4,0xc(%eax)
8010618f:	0f 84 ab 00 00 00    	je     80106240 <trap+0x120>
     tf->trapno == T_IRQ0+IRQ_TIMER)
    yield();

  // Check if the process has been killed since we yielded
  if(myproc() && myproc()->killed && (tf->cs&3) == DPL_USER)
80106195:	e8 06 df ff ff       	call   801040a0 <myproc>
8010619a:	85 c0                	test   %eax,%eax
8010619c:	74 1a                	je     801061b8 <trap+0x98>
8010619e:	e8 fd de ff ff       	call   801040a0 <myproc>
801061a3:	8b 40 24             	mov    0x24(%eax),%eax
801061a6:	85 c0                	test   %eax,%eax
801061a8:	74 0e                	je     801061b8 <trap+0x98>
801061aa:	0f b7 43 3c          	movzwl 0x3c(%ebx),%eax
801061ae:	f7 d0                	not    %eax
801061b0:	a8 03                	test   $0x3,%al
801061b2:	0f 84 15 01 00 00    	je     801062cd <trap+0x1ad>
    exit();
}
801061b8:	8d 65 f4             	lea    -0xc(%ebp),%esp
801061bb:	5b                   	pop    %ebx
801061bc:	5e                   	pop    %esi
801061bd:	5f                   	pop    %edi
801061be:	5d                   	pop    %ebp
801061bf:	c3                   	ret
    if(myproc() == 0 || (tf->cs&3) == 0){
801061c0:	e8 db de ff ff       	call   801040a0 <myproc>
    cprintf("pid %d %s: trap %d err %d on cpu %d "
801061c5:	8b 73 38             	mov    0x38(%ebx),%esi
801061c8:	89 75 e4             	mov    %esi,-0x1c(%ebp)
    if(myproc() == 0 || (tf->cs&3) == 0){
801061cb:	85 c0                	test   %eax,%eax
801061cd:	0f 84 af 01 00 00    	je     80106382 <trap+0x262>
801061d3:	f6 43 3c 03          	testb  $0x3,0x3c(%ebx)
801061d7:	0f 84 a5 01 00 00    	je     80106382 <trap+0x262>

static inline uint
rcr2(void)
{
  uint val;
  asm volatile("movl %%cr2,%0" : "=r" (val));
801061dd:	0f 20 d7             	mov    %cr2,%edi
    cprintf("pid %d %s: trap %d err %d on cpu %d "
801061e0:	e8 9b de ff ff       	call   80104080 <cpuid>
801061e5:	8b 4b 30             	mov    0x30(%ebx),%ecx
801061e8:	89 45 d8             	mov    %eax,-0x28(%ebp)
801061eb:	8b 43 34             	mov    0x34(%ebx),%eax
801061ee:	89 4d dc             	mov    %ecx,-0x24(%ebp)
801061f1:	89 45 e0             	mov    %eax,-0x20(%ebp)
            myproc()->pid, myproc()->name, tf->trapno,
801061f4:	e8 a7 de ff ff       	call   801040a0 <myproc>
801061f9:	8d 70 6c             	lea    0x6c(%eax),%esi
801061fc:	e8 9f de ff ff       	call   801040a0 <myproc>
    cprintf("pid %d %s: trap %d err %d on cpu %d "
80106201:	57                   	push   %edi
80106202:	ff 75 e4             	push   -0x1c(%ebp)
80106205:	8b 55 d8             	mov    -0x28(%ebp),%edx
80106208:	52                   	push   %edx
80106209:	ff 75 e0             	push   -0x20(%ebp)
8010620c:	8b 4d dc             	mov    -0x24(%ebp),%ecx
8010620f:	51                   	push   %ecx
80106210:	56                   	push   %esi
80106211:	ff 70 10             	push   0x10(%eax)
80106214:	68 e0 7f 10 80       	push   $0x80107fe0
80106219:	e8 f2 a6 ff ff       	call   80100910 <cprintf>
    myproc()->killed = 1;
8010621e:	83 c4 20             	add    $0x20,%esp
80106221:	e8 7a de ff ff       	call   801040a0 <myproc>
80106226:	c7 40 24 01 00 00 00 	movl   $0x1,0x24(%eax)
  if(myproc() && myproc()->killed && (tf->cs&3) == DPL_USER)
8010622d:	e8 6e de ff ff       	call   801040a0 <myproc>
80106232:	85 c0                	test   %eax,%eax
80106234:	0f 85 29 ff ff ff    	jne    80106163 <trap+0x43>
8010623a:	e9 3e ff ff ff       	jmp    8010617d <trap+0x5d>
8010623f:	90                   	nop
  if(myproc() && myproc()->state == RUNNING &&
80106240:	83 7b 30 20          	cmpl   $0x20,0x30(%ebx)
80106244:	0f 85 4b ff ff ff    	jne    80106195 <trap+0x75>
    yield();
8010624a:	e8 e1 e4 ff ff       	call   80104730 <yield>
8010624f:	e9 41 ff ff ff       	jmp    80106195 <trap+0x75>
80106254:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    cprintf("cpu%d: spurious interrupt at %x:%x\n",
80106258:	8b 4b 38             	mov    0x38(%ebx),%ecx
8010625b:	0f b7 53 3c          	movzwl 0x3c(%ebx),%edx
8010625f:	89 4d e0             	mov    %ecx,-0x20(%ebp)
80106262:	89 55 e4             	mov    %edx,-0x1c(%ebp)
80106265:	e8 16 de ff ff       	call   80104080 <cpuid>
8010626a:	8b 4d e0             	mov    -0x20(%ebp),%ecx
8010626d:	51                   	push   %ecx
8010626e:	8b 55 e4             	mov    -0x1c(%ebp),%edx
80106271:	52                   	push   %edx
80106272:	50                   	push   %eax
80106273:	68 88 7f 10 80       	push   $0x80107f88
80106278:	e8 93 a6 ff ff       	call   80100910 <cprintf>
    lapiceoi();
8010627d:	e8 1e cd ff ff       	call   80102fa0 <lapiceoi>
    break;
80106282:	83 c4 10             	add    $0x10,%esp
  if(myproc() && myproc()->killed && (tf->cs&3) == DPL_USER)
80106285:	e8 16 de ff ff       	call   801040a0 <myproc>
8010628a:	85 c0                	test   %eax,%eax
8010628c:	0f 85 d1 fe ff ff    	jne    80106163 <trap+0x43>
80106292:	e9 e6 fe ff ff       	jmp    8010617d <trap+0x5d>
80106297:	90                   	nop
80106298:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010629f:	00 
    if(myproc()->killed)
801062a0:	e8 fb dd ff ff       	call   801040a0 <myproc>
801062a5:	8b 70 24             	mov    0x24(%eax),%esi
801062a8:	85 f6                	test   %esi,%esi
801062aa:	0f 85 c8 00 00 00    	jne    80106378 <trap+0x258>
    myproc()->tf = tf;
801062b0:	e8 eb dd ff ff       	call   801040a0 <myproc>
801062b5:	89 58 18             	mov    %ebx,0x18(%eax)
    syscall();
801062b8:	e8 b3 ef ff ff       	call   80105270 <syscall>
    if(myproc()->killed)
801062bd:	e8 de dd ff ff       	call   801040a0 <myproc>
801062c2:	8b 48 24             	mov    0x24(%eax),%ecx
801062c5:	85 c9                	test   %ecx,%ecx
801062c7:	0f 84 eb fe ff ff    	je     801061b8 <trap+0x98>
}
801062cd:	8d 65 f4             	lea    -0xc(%ebp),%esp
801062d0:	5b                   	pop    %ebx
801062d1:	5e                   	pop    %esi
801062d2:	5f                   	pop    %edi
801062d3:	5d                   	pop    %ebp
      exit();
801062d4:	e9 d7 e1 ff ff       	jmp    801044b0 <exit>
801062d9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    uartintr();
801062e0:	e8 4b 02 00 00       	call   80106530 <uartintr>
    lapiceoi();
801062e5:	e8 b6 cc ff ff       	call   80102fa0 <lapiceoi>
  if(myproc() && myproc()->killed && (tf->cs&3) == DPL_USER)
801062ea:	e8 b1 dd ff ff       	call   801040a0 <myproc>
801062ef:	85 c0                	test   %eax,%eax
801062f1:	0f 85 6c fe ff ff    	jne    80106163 <trap+0x43>
801062f7:	e9 81 fe ff ff       	jmp    8010617d <trap+0x5d>
801062fc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    kbdintr();
80106300:	e8 5b cb ff ff       	call   80102e60 <kbdintr>
    lapiceoi();
80106305:	e8 96 cc ff ff       	call   80102fa0 <lapiceoi>
  if(myproc() && myproc()->killed && (tf->cs&3) == DPL_USER)
8010630a:	e8 91 dd ff ff       	call   801040a0 <myproc>
8010630f:	85 c0                	test   %eax,%eax
80106311:	0f 85 4c fe ff ff    	jne    80106163 <trap+0x43>
80106317:	e9 61 fe ff ff       	jmp    8010617d <trap+0x5d>
8010631c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    if(cpuid() == 0){
80106320:	e8 5b dd ff ff       	call   80104080 <cpuid>
80106325:	85 c0                	test   %eax,%eax
80106327:	0f 85 28 fe ff ff    	jne    80106155 <trap+0x35>
      acquire(&tickslock);
8010632d:	83 ec 0c             	sub    $0xc,%esp
80106330:	68 80 4c 11 80       	push   $0x80114c80
80106335:	e8 06 ea ff ff       	call   80104d40 <acquire>
      ticks++;
8010633a:	83 05 60 4c 11 80 01 	addl   $0x1,0x80114c60
      wakeup(&ticks);
80106341:	c7 04 24 60 4c 11 80 	movl   $0x80114c60,(%esp)
80106348:	e8 f3 e4 ff ff       	call   80104840 <wakeup>
      release(&tickslock);
8010634d:	c7 04 24 80 4c 11 80 	movl   $0x80114c80,(%esp)
80106354:	e8 87 e9 ff ff       	call   80104ce0 <release>
80106359:	83 c4 10             	add    $0x10,%esp
    lapiceoi();
8010635c:	e9 f4 fd ff ff       	jmp    80106155 <trap+0x35>
80106361:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    exit();
80106368:	e8 43 e1 ff ff       	call   801044b0 <exit>
8010636d:	e9 0b fe ff ff       	jmp    8010617d <trap+0x5d>
80106372:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
      exit();
80106378:	e8 33 e1 ff ff       	call   801044b0 <exit>
8010637d:	e9 2e ff ff ff       	jmp    801062b0 <trap+0x190>
80106382:	0f 20 d2             	mov    %cr2,%edx
80106385:	89 55 e0             	mov    %edx,-0x20(%ebp)
      cprintf("unexpected trap %d from cpu %d eip %x (cr2=0x%x)\n",
80106388:	e8 f3 dc ff ff       	call   80104080 <cpuid>
8010638d:	8b 55 e0             	mov    -0x20(%ebp),%edx
80106390:	83 ec 0c             	sub    $0xc,%esp
80106393:	52                   	push   %edx
80106394:	ff 75 e4             	push   -0x1c(%ebp)
80106397:	50                   	push   %eax
80106398:	ff 73 30             	push   0x30(%ebx)
8010639b:	68 ac 7f 10 80       	push   $0x80107fac
801063a0:	e8 6b a5 ff ff       	call   80100910 <cprintf>
      panic("trap");
801063a5:	83 c4 14             	add    $0x14,%esp
801063a8:	68 73 7d 10 80       	push   $0x80107d73
801063ad:	e8 ce a0 ff ff       	call   80100480 <panic>
801063b2:	66 90                	xchg   %ax,%ax
801063b4:	66 90                	xchg   %ax,%ax
801063b6:	66 90                	xchg   %ax,%ax
801063b8:	66 90                	xchg   %ax,%ax
801063ba:	66 90                	xchg   %ax,%ax
801063bc:	66 90                	xchg   %ax,%ax
801063be:	66 90                	xchg   %ax,%ax

801063c0 <uartgetc>:
}

static int
uartgetc(void)
{
  if(!uart)
801063c0:	a1 c0 54 11 80       	mov    0x801154c0,%eax
801063c5:	85 c0                	test   %eax,%eax
801063c7:	74 17                	je     801063e0 <uartgetc+0x20>
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
801063c9:	ba fd 03 00 00       	mov    $0x3fd,%edx
801063ce:	ec                   	in     (%dx),%al
    return -1;
  if(!(inb(COM1+5) & 0x01))
801063cf:	a8 01                	test   $0x1,%al
801063d1:	74 0d                	je     801063e0 <uartgetc+0x20>
801063d3:	ba f8 03 00 00       	mov    $0x3f8,%edx
801063d8:	ec                   	in     (%dx),%al
    return -1;
  return inb(COM1+0);
801063d9:	0f b6 c0             	movzbl %al,%eax
801063dc:	c3                   	ret
801063dd:	8d 76 00             	lea    0x0(%esi),%esi
    return -1;
801063e0:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
}
801063e5:	c3                   	ret
801063e6:	66 90                	xchg   %ax,%ax
801063e8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801063ef:	00 

801063f0 <uartinit>:
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
801063f0:	31 c0                	xor    %eax,%eax
801063f2:	ba fa 03 00 00       	mov    $0x3fa,%edx
801063f7:	ee                   	out    %al,(%dx)
801063f8:	b8 80 ff ff ff       	mov    $0xffffff80,%eax
801063fd:	ba fb 03 00 00       	mov    $0x3fb,%edx
80106402:	ee                   	out    %al,(%dx)
80106403:	b8 0c 00 00 00       	mov    $0xc,%eax
80106408:	ba f8 03 00 00       	mov    $0x3f8,%edx
8010640d:	ee                   	out    %al,(%dx)
8010640e:	31 c0                	xor    %eax,%eax
80106410:	ba f9 03 00 00       	mov    $0x3f9,%edx
80106415:	ee                   	out    %al,(%dx)
80106416:	b8 03 00 00 00       	mov    $0x3,%eax
8010641b:	ba fb 03 00 00       	mov    $0x3fb,%edx
80106420:	ee                   	out    %al,(%dx)
80106421:	ba fc 03 00 00       	mov    $0x3fc,%edx
80106426:	31 c0                	xor    %eax,%eax
80106428:	ee                   	out    %al,(%dx)
80106429:	b8 01 00 00 00       	mov    $0x1,%eax
8010642e:	ba f9 03 00 00       	mov    $0x3f9,%edx
80106433:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
80106434:	ba fd 03 00 00       	mov    $0x3fd,%edx
80106439:	ec                   	in     (%dx),%al
  if(inb(COM1+5) == 0xFF)
8010643a:	3c ff                	cmp    $0xff,%al
8010643c:	0f 84 8e 00 00 00    	je     801064d0 <uartinit+0xe0>
{
80106442:	55                   	push   %ebp
80106443:	ba fa 03 00 00       	mov    $0x3fa,%edx
80106448:	89 e5                	mov    %esp,%ebp
8010644a:	57                   	push   %edi
8010644b:	56                   	push   %esi
8010644c:	53                   	push   %ebx
8010644d:	83 ec 24             	sub    $0x24,%esp
  uart = 1;
80106450:	c7 05 c0 54 11 80 01 	movl   $0x1,0x801154c0
80106457:	00 00 00 
8010645a:	ec                   	in     (%dx),%al
8010645b:	ba f8 03 00 00       	mov    $0x3f8,%edx
80106460:	ec                   	in     (%dx),%al
  ioapicenable(IRQ_COM1, 0);
80106461:	6a 00                	push   $0x0
  for(p="xv6...\n"; *p; p++)
80106463:	bf 78 7d 10 80       	mov    $0x80107d78,%edi
  ioapicenable(IRQ_COM1, 0);
80106468:	6a 04                	push   $0x4
8010646a:	e8 91 c6 ff ff       	call   80102b00 <ioapicenable>
8010646f:	83 c4 10             	add    $0x10,%esp
  for(p="xv6...\n"; *p; p++)
80106472:	c6 45 e7 78          	movb   $0x78,-0x19(%ebp)
80106476:	66 90                	xchg   %ax,%ax
80106478:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010647f:	00 
  if(!uart)
80106480:	a1 c0 54 11 80       	mov    0x801154c0,%eax
80106485:	bb 80 00 00 00       	mov    $0x80,%ebx
8010648a:	85 c0                	test   %eax,%eax
8010648c:	75 14                	jne    801064a2 <uartinit+0xb2>
8010648e:	eb 26                	jmp    801064b6 <uartinit+0xc6>
    microdelay(10);
80106490:	83 ec 0c             	sub    $0xc,%esp
80106493:	6a 0a                	push   $0xa
80106495:	e8 26 cb ff ff       	call   80102fc0 <microdelay>
  for(i = 0; i < 128 && !(inb(COM1+5) & 0x20); i++)
8010649a:	83 c4 10             	add    $0x10,%esp
8010649d:	83 eb 01             	sub    $0x1,%ebx
801064a0:	74 0a                	je     801064ac <uartinit+0xbc>
801064a2:	ba fd 03 00 00       	mov    $0x3fd,%edx
801064a7:	ec                   	in     (%dx),%al
801064a8:	a8 20                	test   $0x20,%al
801064aa:	74 e4                	je     80106490 <uartinit+0xa0>
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
801064ac:	0f b6 45 e7          	movzbl -0x19(%ebp),%eax
801064b0:	ba f8 03 00 00       	mov    $0x3f8,%edx
801064b5:	ee                   	out    %al,(%dx)
  for(p="xv6...\n"; *p; p++)
801064b6:	0f b6 47 01          	movzbl 0x1(%edi),%eax
801064ba:	83 c7 01             	add    $0x1,%edi
801064bd:	88 45 e7             	mov    %al,-0x19(%ebp)
801064c0:	81 ff 7f 7d 10 80    	cmp    $0x80107d7f,%edi
801064c6:	75 b8                	jne    80106480 <uartinit+0x90>
}
801064c8:	8d 65 f4             	lea    -0xc(%ebp),%esp
801064cb:	5b                   	pop    %ebx
801064cc:	5e                   	pop    %esi
801064cd:	5f                   	pop    %edi
801064ce:	5d                   	pop    %ebp
801064cf:	c3                   	ret
801064d0:	c3                   	ret
801064d1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
801064d8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801064df:	00 

801064e0 <uartputc>:
  if(!uart)
801064e0:	a1 c0 54 11 80       	mov    0x801154c0,%eax
801064e5:	85 c0                	test   %eax,%eax
801064e7:	74 3f                	je     80106528 <uartputc+0x48>
{
801064e9:	55                   	push   %ebp
801064ea:	89 e5                	mov    %esp,%ebp
801064ec:	56                   	push   %esi
801064ed:	53                   	push   %ebx
801064ee:	bb 80 00 00 00       	mov    $0x80,%ebx
801064f3:	eb 15                	jmp    8010650a <uartputc+0x2a>
801064f5:	8d 76 00             	lea    0x0(%esi),%esi
    microdelay(10);
801064f8:	83 ec 0c             	sub    $0xc,%esp
801064fb:	6a 0a                	push   $0xa
801064fd:	e8 be ca ff ff       	call   80102fc0 <microdelay>
  for(i = 0; i < 128 && !(inb(COM1+5) & 0x20); i++)
80106502:	83 c4 10             	add    $0x10,%esp
80106505:	83 eb 01             	sub    $0x1,%ebx
80106508:	74 0a                	je     80106514 <uartputc+0x34>
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
8010650a:	ba fd 03 00 00       	mov    $0x3fd,%edx
8010650f:	ec                   	in     (%dx),%al
80106510:	a8 20                	test   $0x20,%al
80106512:	74 e4                	je     801064f8 <uartputc+0x18>
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
80106514:	8b 45 08             	mov    0x8(%ebp),%eax
80106517:	ba f8 03 00 00       	mov    $0x3f8,%edx
8010651c:	ee                   	out    %al,(%dx)
}
8010651d:	8d 65 f8             	lea    -0x8(%ebp),%esp
80106520:	5b                   	pop    %ebx
80106521:	5e                   	pop    %esi
80106522:	5d                   	pop    %ebp
80106523:	c3                   	ret
80106524:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
80106528:	c3                   	ret
80106529:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

80106530 <uartintr>:

void
uartintr(void)
{
80106530:	55                   	push   %ebp
80106531:	89 e5                	mov    %esp,%ebp
80106533:	83 ec 14             	sub    $0x14,%esp
  consoleintr(uartgetc);
80106536:	68 c0 63 10 80       	push   $0x801063c0
8010653b:	e8 50 a6 ff ff       	call   80100b90 <consoleintr>
}
80106540:	83 c4 10             	add    $0x10,%esp
80106543:	c9                   	leave
80106544:	c3                   	ret

80106545 <vector0>:
# generated by vectors.pl - do not edit
# handlers
.globl alltraps
.globl vector0
vector0:
  pushl $0
80106545:	6a 00                	push   $0x0
  pushl $0
80106547:	6a 00                	push   $0x0
  jmp alltraps
80106549:	e9 bc fa ff ff       	jmp    8010600a <alltraps>

8010654e <vector1>:
.globl vector1
vector1:
  pushl $0
8010654e:	6a 00                	push   $0x0
  pushl $1
80106550:	6a 01                	push   $0x1
  jmp alltraps
80106552:	e9 b3 fa ff ff       	jmp    8010600a <alltraps>

80106557 <vector2>:
.globl vector2
vector2:
  pushl $0
80106557:	6a 00                	push   $0x0
  pushl $2
80106559:	6a 02                	push   $0x2
  jmp alltraps
8010655b:	e9 aa fa ff ff       	jmp    8010600a <alltraps>

80106560 <vector3>:
.globl vector3
vector3:
  pushl $0
80106560:	6a 00                	push   $0x0
  pushl $3
80106562:	6a 03                	push   $0x3
  jmp alltraps
80106564:	e9 a1 fa ff ff       	jmp    8010600a <alltraps>

80106569 <vector4>:
.globl vector4
vector4:
  pushl $0
80106569:	6a 00                	push   $0x0
  pushl $4
8010656b:	6a 04                	push   $0x4
  jmp alltraps
8010656d:	e9 98 fa ff ff       	jmp    8010600a <alltraps>

80106572 <vector5>:
.globl vector5
vector5:
  pushl $0
80106572:	6a 00                	push   $0x0
  pushl $5
80106574:	6a 05                	push   $0x5
  jmp alltraps
80106576:	e9 8f fa ff ff       	jmp    8010600a <alltraps>

8010657b <vector6>:
.globl vector6
vector6:
  pushl $0
8010657b:	6a 00                	push   $0x0
  pushl $6
8010657d:	6a 06                	push   $0x6
  jmp alltraps
8010657f:	e9 86 fa ff ff       	jmp    8010600a <alltraps>

80106584 <vector7>:
.globl vector7
vector7:
  pushl $0
80106584:	6a 00                	push   $0x0
  pushl $7
80106586:	6a 07                	push   $0x7
  jmp alltraps
80106588:	e9 7d fa ff ff       	jmp    8010600a <alltraps>

8010658d <vector8>:
.globl vector8
vector8:
  pushl $8
8010658d:	6a 08                	push   $0x8
  jmp alltraps
8010658f:	e9 76 fa ff ff       	jmp    8010600a <alltraps>

80106594 <vector9>:
.globl vector9
vector9:
  pushl $0
80106594:	6a 00                	push   $0x0
  pushl $9
80106596:	6a 09                	push   $0x9
  jmp alltraps
80106598:	e9 6d fa ff ff       	jmp    8010600a <alltraps>

8010659d <vector10>:
.globl vector10
vector10:
  pushl $10
8010659d:	6a 0a                	push   $0xa
  jmp alltraps
8010659f:	e9 66 fa ff ff       	jmp    8010600a <alltraps>

801065a4 <vector11>:
.globl vector11
vector11:
  pushl $11
801065a4:	6a 0b                	push   $0xb
  jmp alltraps
801065a6:	e9 5f fa ff ff       	jmp    8010600a <alltraps>

801065ab <vector12>:
.globl vector12
vector12:
  pushl $12
801065ab:	6a 0c                	push   $0xc
  jmp alltraps
801065ad:	e9 58 fa ff ff       	jmp    8010600a <alltraps>

801065b2 <vector13>:
.globl vector13
vector13:
  pushl $13
801065b2:	6a 0d                	push   $0xd
  jmp alltraps
801065b4:	e9 51 fa ff ff       	jmp    8010600a <alltraps>

801065b9 <vector14>:
.globl vector14
vector14:
  pushl $14
801065b9:	6a 0e                	push   $0xe
  jmp alltraps
801065bb:	e9 4a fa ff ff       	jmp    8010600a <alltraps>

801065c0 <vector15>:
.globl vector15
vector15:
  pushl $0
801065c0:	6a 00                	push   $0x0
  pushl $15
801065c2:	6a 0f                	push   $0xf
  jmp alltraps
801065c4:	e9 41 fa ff ff       	jmp    8010600a <alltraps>

801065c9 <vector16>:
.globl vector16
vector16:
  pushl $0
801065c9:	6a 00                	push   $0x0
  pushl $16
801065cb:	6a 10                	push   $0x10
  jmp alltraps
801065cd:	e9 38 fa ff ff       	jmp    8010600a <alltraps>

801065d2 <vector17>:
.globl vector17
vector17:
  pushl $17
801065d2:	6a 11                	push   $0x11
  jmp alltraps
801065d4:	e9 31 fa ff ff       	jmp    8010600a <alltraps>

801065d9 <vector18>:
.globl vector18
vector18:
  pushl $0
801065d9:	6a 00                	push   $0x0
  pushl $18
801065db:	6a 12                	push   $0x12
  jmp alltraps
801065dd:	e9 28 fa ff ff       	jmp    8010600a <alltraps>

801065e2 <vector19>:
.globl vector19
vector19:
  pushl $0
801065e2:	6a 00                	push   $0x0
  pushl $19
801065e4:	6a 13                	push   $0x13
  jmp alltraps
801065e6:	e9 1f fa ff ff       	jmp    8010600a <alltraps>

801065eb <vector20>:
.globl vector20
vector20:
  pushl $0
801065eb:	6a 00                	push   $0x0
  pushl $20
801065ed:	6a 14                	push   $0x14
  jmp alltraps
801065ef:	e9 16 fa ff ff       	jmp    8010600a <alltraps>

801065f4 <vector21>:
.globl vector21
vector21:
  pushl $0
801065f4:	6a 00                	push   $0x0
  pushl $21
801065f6:	6a 15                	push   $0x15
  jmp alltraps
801065f8:	e9 0d fa ff ff       	jmp    8010600a <alltraps>

801065fd <vector22>:
.globl vector22
vector22:
  pushl $0
801065fd:	6a 00                	push   $0x0
  pushl $22
801065ff:	6a 16                	push   $0x16
  jmp alltraps
80106601:	e9 04 fa ff ff       	jmp    8010600a <alltraps>

80106606 <vector23>:
.globl vector23
vector23:
  pushl $0
80106606:	6a 00                	push   $0x0
  pushl $23
80106608:	6a 17                	push   $0x17
  jmp alltraps
8010660a:	e9 fb f9 ff ff       	jmp    8010600a <alltraps>

8010660f <vector24>:
.globl vector24
vector24:
  pushl $0
8010660f:	6a 00                	push   $0x0
  pushl $24
80106611:	6a 18                	push   $0x18
  jmp alltraps
80106613:	e9 f2 f9 ff ff       	jmp    8010600a <alltraps>

80106618 <vector25>:
.globl vector25
vector25:
  pushl $0
80106618:	6a 00                	push   $0x0
  pushl $25
8010661a:	6a 19                	push   $0x19
  jmp alltraps
8010661c:	e9 e9 f9 ff ff       	jmp    8010600a <alltraps>

80106621 <vector26>:
.globl vector26
vector26:
  pushl $0
80106621:	6a 00                	push   $0x0
  pushl $26
80106623:	6a 1a                	push   $0x1a
  jmp alltraps
80106625:	e9 e0 f9 ff ff       	jmp    8010600a <alltraps>

8010662a <vector27>:
.globl vector27
vector27:
  pushl $0
8010662a:	6a 00                	push   $0x0
  pushl $27
8010662c:	6a 1b                	push   $0x1b
  jmp alltraps
8010662e:	e9 d7 f9 ff ff       	jmp    8010600a <alltraps>

80106633 <vector28>:
.globl vector28
vector28:
  pushl $0
80106633:	6a 00                	push   $0x0
  pushl $28
80106635:	6a 1c                	push   $0x1c
  jmp alltraps
80106637:	e9 ce f9 ff ff       	jmp    8010600a <alltraps>

8010663c <vector29>:
.globl vector29
vector29:
  pushl $0
8010663c:	6a 00                	push   $0x0
  pushl $29
8010663e:	6a 1d                	push   $0x1d
  jmp alltraps
80106640:	e9 c5 f9 ff ff       	jmp    8010600a <alltraps>

80106645 <vector30>:
.globl vector30
vector30:
  pushl $0
80106645:	6a 00                	push   $0x0
  pushl $30
80106647:	6a 1e                	push   $0x1e
  jmp alltraps
80106649:	e9 bc f9 ff ff       	jmp    8010600a <alltraps>

8010664e <vector31>:
.globl vector31
vector31:
  pushl $0
8010664e:	6a 00                	push   $0x0
  pushl $31
80106650:	6a 1f                	push   $0x1f
  jmp alltraps
80106652:	e9 b3 f9 ff ff       	jmp    8010600a <alltraps>

80106657 <vector32>:
.globl vector32
vector32:
  pushl $0
80106657:	6a 00                	push   $0x0
  pushl $32
80106659:	6a 20                	push   $0x20
  jmp alltraps
8010665b:	e9 aa f9 ff ff       	jmp    8010600a <alltraps>

80106660 <vector33>:
.globl vector33
vector33:
  pushl $0
80106660:	6a 00                	push   $0x0
  pushl $33
80106662:	6a 21                	push   $0x21
  jmp alltraps
80106664:	e9 a1 f9 ff ff       	jmp    8010600a <alltraps>

80106669 <vector34>:
.globl vector34
vector34:
  pushl $0
80106669:	6a 00                	push   $0x0
  pushl $34
8010666b:	6a 22                	push   $0x22
  jmp alltraps
8010666d:	e9 98 f9 ff ff       	jmp    8010600a <alltraps>

80106672 <vector35>:
.globl vector35
vector35:
  pushl $0
80106672:	6a 00                	push   $0x0
  pushl $35
80106674:	6a 23                	push   $0x23
  jmp alltraps
80106676:	e9 8f f9 ff ff       	jmp    8010600a <alltraps>

8010667b <vector36>:
.globl vector36
vector36:
  pushl $0
8010667b:	6a 00                	push   $0x0
  pushl $36
8010667d:	6a 24                	push   $0x24
  jmp alltraps
8010667f:	e9 86 f9 ff ff       	jmp    8010600a <alltraps>

80106684 <vector37>:
.globl vector37
vector37:
  pushl $0
80106684:	6a 00                	push   $0x0
  pushl $37
80106686:	6a 25                	push   $0x25
  jmp alltraps
80106688:	e9 7d f9 ff ff       	jmp    8010600a <alltraps>

8010668d <vector38>:
.globl vector38
vector38:
  pushl $0
8010668d:	6a 00                	push   $0x0
  pushl $38
8010668f:	6a 26                	push   $0x26
  jmp alltraps
80106691:	e9 74 f9 ff ff       	jmp    8010600a <alltraps>

80106696 <vector39>:
.globl vector39
vector39:
  pushl $0
80106696:	6a 00                	push   $0x0
  pushl $39
80106698:	6a 27                	push   $0x27
  jmp alltraps
8010669a:	e9 6b f9 ff ff       	jmp    8010600a <alltraps>

8010669f <vector40>:
.globl vector40
vector40:
  pushl $0
8010669f:	6a 00                	push   $0x0
  pushl $40
801066a1:	6a 28                	push   $0x28
  jmp alltraps
801066a3:	e9 62 f9 ff ff       	jmp    8010600a <alltraps>

801066a8 <vector41>:
.globl vector41
vector41:
  pushl $0
801066a8:	6a 00                	push   $0x0
  pushl $41
801066aa:	6a 29                	push   $0x29
  jmp alltraps
801066ac:	e9 59 f9 ff ff       	jmp    8010600a <alltraps>

801066b1 <vector42>:
.globl vector42
vector42:
  pushl $0
801066b1:	6a 00                	push   $0x0
  pushl $42
801066b3:	6a 2a                	push   $0x2a
  jmp alltraps
801066b5:	e9 50 f9 ff ff       	jmp    8010600a <alltraps>

801066ba <vector43>:
.globl vector43
vector43:
  pushl $0
801066ba:	6a 00                	push   $0x0
  pushl $43
801066bc:	6a 2b                	push   $0x2b
  jmp alltraps
801066be:	e9 47 f9 ff ff       	jmp    8010600a <alltraps>

801066c3 <vector44>:
.globl vector44
vector44:
  pushl $0
801066c3:	6a 00                	push   $0x0
  pushl $44
801066c5:	6a 2c                	push   $0x2c
  jmp alltraps
801066c7:	e9 3e f9 ff ff       	jmp    8010600a <alltraps>

801066cc <vector45>:
.globl vector45
vector45:
  pushl $0
801066cc:	6a 00                	push   $0x0
  pushl $45
801066ce:	6a 2d                	push   $0x2d
  jmp alltraps
801066d0:	e9 35 f9 ff ff       	jmp    8010600a <alltraps>

801066d5 <vector46>:
.globl vector46
vector46:
  pushl $0
801066d5:	6a 00                	push   $0x0
  pushl $46
801066d7:	6a 2e                	push   $0x2e
  jmp alltraps
801066d9:	e9 2c f9 ff ff       	jmp    8010600a <alltraps>

801066de <vector47>:
.globl vector47
vector47:
  pushl $0
801066de:	6a 00                	push   $0x0
  pushl $47
801066e0:	6a 2f                	push   $0x2f
  jmp alltraps
801066e2:	e9 23 f9 ff ff       	jmp    8010600a <alltraps>

801066e7 <vector48>:
.globl vector48
vector48:
  pushl $0
801066e7:	6a 00                	push   $0x0
  pushl $48
801066e9:	6a 30                	push   $0x30
  jmp alltraps
801066eb:	e9 1a f9 ff ff       	jmp    8010600a <alltraps>

801066f0 <vector49>:
.globl vector49
vector49:
  pushl $0
801066f0:	6a 00                	push   $0x0
  pushl $49
801066f2:	6a 31                	push   $0x31
  jmp alltraps
801066f4:	e9 11 f9 ff ff       	jmp    8010600a <alltraps>

801066f9 <vector50>:
.globl vector50
vector50:
  pushl $0
801066f9:	6a 00                	push   $0x0
  pushl $50
801066fb:	6a 32                	push   $0x32
  jmp alltraps
801066fd:	e9 08 f9 ff ff       	jmp    8010600a <alltraps>

80106702 <vector51>:
.globl vector51
vector51:
  pushl $0
80106702:	6a 00                	push   $0x0
  pushl $51
80106704:	6a 33                	push   $0x33
  jmp alltraps
80106706:	e9 ff f8 ff ff       	jmp    8010600a <alltraps>

8010670b <vector52>:
.globl vector52
vector52:
  pushl $0
8010670b:	6a 00                	push   $0x0
  pushl $52
8010670d:	6a 34                	push   $0x34
  jmp alltraps
8010670f:	e9 f6 f8 ff ff       	jmp    8010600a <alltraps>

80106714 <vector53>:
.globl vector53
vector53:
  pushl $0
80106714:	6a 00                	push   $0x0
  pushl $53
80106716:	6a 35                	push   $0x35
  jmp alltraps
80106718:	e9 ed f8 ff ff       	jmp    8010600a <alltraps>

8010671d <vector54>:
.globl vector54
vector54:
  pushl $0
8010671d:	6a 00                	push   $0x0
  pushl $54
8010671f:	6a 36                	push   $0x36
  jmp alltraps
80106721:	e9 e4 f8 ff ff       	jmp    8010600a <alltraps>

80106726 <vector55>:
.globl vector55
vector55:
  pushl $0
80106726:	6a 00                	push   $0x0
  pushl $55
80106728:	6a 37                	push   $0x37
  jmp alltraps
8010672a:	e9 db f8 ff ff       	jmp    8010600a <alltraps>

8010672f <vector56>:
.globl vector56
vector56:
  pushl $0
8010672f:	6a 00                	push   $0x0
  pushl $56
80106731:	6a 38                	push   $0x38
  jmp alltraps
80106733:	e9 d2 f8 ff ff       	jmp    8010600a <alltraps>

80106738 <vector57>:
.globl vector57
vector57:
  pushl $0
80106738:	6a 00                	push   $0x0
  pushl $57
8010673a:	6a 39                	push   $0x39
  jmp alltraps
8010673c:	e9 c9 f8 ff ff       	jmp    8010600a <alltraps>

80106741 <vector58>:
.globl vector58
vector58:
  pushl $0
80106741:	6a 00                	push   $0x0
  pushl $58
80106743:	6a 3a                	push   $0x3a
  jmp alltraps
80106745:	e9 c0 f8 ff ff       	jmp    8010600a <alltraps>

8010674a <vector59>:
.globl vector59
vector59:
  pushl $0
8010674a:	6a 00                	push   $0x0
  pushl $59
8010674c:	6a 3b                	push   $0x3b
  jmp alltraps
8010674e:	e9 b7 f8 ff ff       	jmp    8010600a <alltraps>

80106753 <vector60>:
.globl vector60
vector60:
  pushl $0
80106753:	6a 00                	push   $0x0
  pushl $60
80106755:	6a 3c                	push   $0x3c
  jmp alltraps
80106757:	e9 ae f8 ff ff       	jmp    8010600a <alltraps>

8010675c <vector61>:
.globl vector61
vector61:
  pushl $0
8010675c:	6a 00                	push   $0x0
  pushl $61
8010675e:	6a 3d                	push   $0x3d
  jmp alltraps
80106760:	e9 a5 f8 ff ff       	jmp    8010600a <alltraps>

80106765 <vector62>:
.globl vector62
vector62:
  pushl $0
80106765:	6a 00                	push   $0x0
  pushl $62
80106767:	6a 3e                	push   $0x3e
  jmp alltraps
80106769:	e9 9c f8 ff ff       	jmp    8010600a <alltraps>

8010676e <vector63>:
.globl vector63
vector63:
  pushl $0
8010676e:	6a 00                	push   $0x0
  pushl $63
80106770:	6a 3f                	push   $0x3f
  jmp alltraps
80106772:	e9 93 f8 ff ff       	jmp    8010600a <alltraps>

80106777 <vector64>:
.globl vector64
vector64:
  pushl $0
80106777:	6a 00                	push   $0x0
  pushl $64
80106779:	6a 40                	push   $0x40
  jmp alltraps
8010677b:	e9 8a f8 ff ff       	jmp    8010600a <alltraps>

80106780 <vector65>:
.globl vector65
vector65:
  pushl $0
80106780:	6a 00                	push   $0x0
  pushl $65
80106782:	6a 41                	push   $0x41
  jmp alltraps
80106784:	e9 81 f8 ff ff       	jmp    8010600a <alltraps>

80106789 <vector66>:
.globl vector66
vector66:
  pushl $0
80106789:	6a 00                	push   $0x0
  pushl $66
8010678b:	6a 42                	push   $0x42
  jmp alltraps
8010678d:	e9 78 f8 ff ff       	jmp    8010600a <alltraps>

80106792 <vector67>:
.globl vector67
vector67:
  pushl $0
80106792:	6a 00                	push   $0x0
  pushl $67
80106794:	6a 43                	push   $0x43
  jmp alltraps
80106796:	e9 6f f8 ff ff       	jmp    8010600a <alltraps>

8010679b <vector68>:
.globl vector68
vector68:
  pushl $0
8010679b:	6a 00                	push   $0x0
  pushl $68
8010679d:	6a 44                	push   $0x44
  jmp alltraps
8010679f:	e9 66 f8 ff ff       	jmp    8010600a <alltraps>

801067a4 <vector69>:
.globl vector69
vector69:
  pushl $0
801067a4:	6a 00                	push   $0x0
  pushl $69
801067a6:	6a 45                	push   $0x45
  jmp alltraps
801067a8:	e9 5d f8 ff ff       	jmp    8010600a <alltraps>

801067ad <vector70>:
.globl vector70
vector70:
  pushl $0
801067ad:	6a 00                	push   $0x0
  pushl $70
801067af:	6a 46                	push   $0x46
  jmp alltraps
801067b1:	e9 54 f8 ff ff       	jmp    8010600a <alltraps>

801067b6 <vector71>:
.globl vector71
vector71:
  pushl $0
801067b6:	6a 00                	push   $0x0
  pushl $71
801067b8:	6a 47                	push   $0x47
  jmp alltraps
801067ba:	e9 4b f8 ff ff       	jmp    8010600a <alltraps>

801067bf <vector72>:
.globl vector72
vector72:
  pushl $0
801067bf:	6a 00                	push   $0x0
  pushl $72
801067c1:	6a 48                	push   $0x48
  jmp alltraps
801067c3:	e9 42 f8 ff ff       	jmp    8010600a <alltraps>

801067c8 <vector73>:
.globl vector73
vector73:
  pushl $0
801067c8:	6a 00                	push   $0x0
  pushl $73
801067ca:	6a 49                	push   $0x49
  jmp alltraps
801067cc:	e9 39 f8 ff ff       	jmp    8010600a <alltraps>

801067d1 <vector74>:
.globl vector74
vector74:
  pushl $0
801067d1:	6a 00                	push   $0x0
  pushl $74
801067d3:	6a 4a                	push   $0x4a
  jmp alltraps
801067d5:	e9 30 f8 ff ff       	jmp    8010600a <alltraps>

801067da <vector75>:
.globl vector75
vector75:
  pushl $0
801067da:	6a 00                	push   $0x0
  pushl $75
801067dc:	6a 4b                	push   $0x4b
  jmp alltraps
801067de:	e9 27 f8 ff ff       	jmp    8010600a <alltraps>

801067e3 <vector76>:
.globl vector76
vector76:
  pushl $0
801067e3:	6a 00                	push   $0x0
  pushl $76
801067e5:	6a 4c                	push   $0x4c
  jmp alltraps
801067e7:	e9 1e f8 ff ff       	jmp    8010600a <alltraps>

801067ec <vector77>:
.globl vector77
vector77:
  pushl $0
801067ec:	6a 00                	push   $0x0
  pushl $77
801067ee:	6a 4d                	push   $0x4d
  jmp alltraps
801067f0:	e9 15 f8 ff ff       	jmp    8010600a <alltraps>

801067f5 <vector78>:
.globl vector78
vector78:
  pushl $0
801067f5:	6a 00                	push   $0x0
  pushl $78
801067f7:	6a 4e                	push   $0x4e
  jmp alltraps
801067f9:	e9 0c f8 ff ff       	jmp    8010600a <alltraps>

801067fe <vector79>:
.globl vector79
vector79:
  pushl $0
801067fe:	6a 00                	push   $0x0
  pushl $79
80106800:	6a 4f                	push   $0x4f
  jmp alltraps
80106802:	e9 03 f8 ff ff       	jmp    8010600a <alltraps>

80106807 <vector80>:
.globl vector80
vector80:
  pushl $0
80106807:	6a 00                	push   $0x0
  pushl $80
80106809:	6a 50                	push   $0x50
  jmp alltraps
8010680b:	e9 fa f7 ff ff       	jmp    8010600a <alltraps>

80106810 <vector81>:
.globl vector81
vector81:
  pushl $0
80106810:	6a 00                	push   $0x0
  pushl $81
80106812:	6a 51                	push   $0x51
  jmp alltraps
80106814:	e9 f1 f7 ff ff       	jmp    8010600a <alltraps>

80106819 <vector82>:
.globl vector82
vector82:
  pushl $0
80106819:	6a 00                	push   $0x0
  pushl $82
8010681b:	6a 52                	push   $0x52
  jmp alltraps
8010681d:	e9 e8 f7 ff ff       	jmp    8010600a <alltraps>

80106822 <vector83>:
.globl vector83
vector83:
  pushl $0
80106822:	6a 00                	push   $0x0
  pushl $83
80106824:	6a 53                	push   $0x53
  jmp alltraps
80106826:	e9 df f7 ff ff       	jmp    8010600a <alltraps>

8010682b <vector84>:
.globl vector84
vector84:
  pushl $0
8010682b:	6a 00                	push   $0x0
  pushl $84
8010682d:	6a 54                	push   $0x54
  jmp alltraps
8010682f:	e9 d6 f7 ff ff       	jmp    8010600a <alltraps>

80106834 <vector85>:
.globl vector85
vector85:
  pushl $0
80106834:	6a 00                	push   $0x0
  pushl $85
80106836:	6a 55                	push   $0x55
  jmp alltraps
80106838:	e9 cd f7 ff ff       	jmp    8010600a <alltraps>

8010683d <vector86>:
.globl vector86
vector86:
  pushl $0
8010683d:	6a 00                	push   $0x0
  pushl $86
8010683f:	6a 56                	push   $0x56
  jmp alltraps
80106841:	e9 c4 f7 ff ff       	jmp    8010600a <alltraps>

80106846 <vector87>:
.globl vector87
vector87:
  pushl $0
80106846:	6a 00                	push   $0x0
  pushl $87
80106848:	6a 57                	push   $0x57
  jmp alltraps
8010684a:	e9 bb f7 ff ff       	jmp    8010600a <alltraps>

8010684f <vector88>:
.globl vector88
vector88:
  pushl $0
8010684f:	6a 00                	push   $0x0
  pushl $88
80106851:	6a 58                	push   $0x58
  jmp alltraps
80106853:	e9 b2 f7 ff ff       	jmp    8010600a <alltraps>

80106858 <vector89>:
.globl vector89
vector89:
  pushl $0
80106858:	6a 00                	push   $0x0
  pushl $89
8010685a:	6a 59                	push   $0x59
  jmp alltraps
8010685c:	e9 a9 f7 ff ff       	jmp    8010600a <alltraps>

80106861 <vector90>:
.globl vector90
vector90:
  pushl $0
80106861:	6a 00                	push   $0x0
  pushl $90
80106863:	6a 5a                	push   $0x5a
  jmp alltraps
80106865:	e9 a0 f7 ff ff       	jmp    8010600a <alltraps>

8010686a <vector91>:
.globl vector91
vector91:
  pushl $0
8010686a:	6a 00                	push   $0x0
  pushl $91
8010686c:	6a 5b                	push   $0x5b
  jmp alltraps
8010686e:	e9 97 f7 ff ff       	jmp    8010600a <alltraps>

80106873 <vector92>:
.globl vector92
vector92:
  pushl $0
80106873:	6a 00                	push   $0x0
  pushl $92
80106875:	6a 5c                	push   $0x5c
  jmp alltraps
80106877:	e9 8e f7 ff ff       	jmp    8010600a <alltraps>

8010687c <vector93>:
.globl vector93
vector93:
  pushl $0
8010687c:	6a 00                	push   $0x0
  pushl $93
8010687e:	6a 5d                	push   $0x5d
  jmp alltraps
80106880:	e9 85 f7 ff ff       	jmp    8010600a <alltraps>

80106885 <vector94>:
.globl vector94
vector94:
  pushl $0
80106885:	6a 00                	push   $0x0
  pushl $94
80106887:	6a 5e                	push   $0x5e
  jmp alltraps
80106889:	e9 7c f7 ff ff       	jmp    8010600a <alltraps>

8010688e <vector95>:
.globl vector95
vector95:
  pushl $0
8010688e:	6a 00                	push   $0x0
  pushl $95
80106890:	6a 5f                	push   $0x5f
  jmp alltraps
80106892:	e9 73 f7 ff ff       	jmp    8010600a <alltraps>

80106897 <vector96>:
.globl vector96
vector96:
  pushl $0
80106897:	6a 00                	push   $0x0
  pushl $96
80106899:	6a 60                	push   $0x60
  jmp alltraps
8010689b:	e9 6a f7 ff ff       	jmp    8010600a <alltraps>

801068a0 <vector97>:
.globl vector97
vector97:
  pushl $0
801068a0:	6a 00                	push   $0x0
  pushl $97
801068a2:	6a 61                	push   $0x61
  jmp alltraps
801068a4:	e9 61 f7 ff ff       	jmp    8010600a <alltraps>

801068a9 <vector98>:
.globl vector98
vector98:
  pushl $0
801068a9:	6a 00                	push   $0x0
  pushl $98
801068ab:	6a 62                	push   $0x62
  jmp alltraps
801068ad:	e9 58 f7 ff ff       	jmp    8010600a <alltraps>

801068b2 <vector99>:
.globl vector99
vector99:
  pushl $0
801068b2:	6a 00                	push   $0x0
  pushl $99
801068b4:	6a 63                	push   $0x63
  jmp alltraps
801068b6:	e9 4f f7 ff ff       	jmp    8010600a <alltraps>

801068bb <vector100>:
.globl vector100
vector100:
  pushl $0
801068bb:	6a 00                	push   $0x0
  pushl $100
801068bd:	6a 64                	push   $0x64
  jmp alltraps
801068bf:	e9 46 f7 ff ff       	jmp    8010600a <alltraps>

801068c4 <vector101>:
.globl vector101
vector101:
  pushl $0
801068c4:	6a 00                	push   $0x0
  pushl $101
801068c6:	6a 65                	push   $0x65
  jmp alltraps
801068c8:	e9 3d f7 ff ff       	jmp    8010600a <alltraps>

801068cd <vector102>:
.globl vector102
vector102:
  pushl $0
801068cd:	6a 00                	push   $0x0
  pushl $102
801068cf:	6a 66                	push   $0x66
  jmp alltraps
801068d1:	e9 34 f7 ff ff       	jmp    8010600a <alltraps>

801068d6 <vector103>:
.globl vector103
vector103:
  pushl $0
801068d6:	6a 00                	push   $0x0
  pushl $103
801068d8:	6a 67                	push   $0x67
  jmp alltraps
801068da:	e9 2b f7 ff ff       	jmp    8010600a <alltraps>

801068df <vector104>:
.globl vector104
vector104:
  pushl $0
801068df:	6a 00                	push   $0x0
  pushl $104
801068e1:	6a 68                	push   $0x68
  jmp alltraps
801068e3:	e9 22 f7 ff ff       	jmp    8010600a <alltraps>

801068e8 <vector105>:
.globl vector105
vector105:
  pushl $0
801068e8:	6a 00                	push   $0x0
  pushl $105
801068ea:	6a 69                	push   $0x69
  jmp alltraps
801068ec:	e9 19 f7 ff ff       	jmp    8010600a <alltraps>

801068f1 <vector106>:
.globl vector106
vector106:
  pushl $0
801068f1:	6a 00                	push   $0x0
  pushl $106
801068f3:	6a 6a                	push   $0x6a
  jmp alltraps
801068f5:	e9 10 f7 ff ff       	jmp    8010600a <alltraps>

801068fa <vector107>:
.globl vector107
vector107:
  pushl $0
801068fa:	6a 00                	push   $0x0
  pushl $107
801068fc:	6a 6b                	push   $0x6b
  jmp alltraps
801068fe:	e9 07 f7 ff ff       	jmp    8010600a <alltraps>

80106903 <vector108>:
.globl vector108
vector108:
  pushl $0
80106903:	6a 00                	push   $0x0
  pushl $108
80106905:	6a 6c                	push   $0x6c
  jmp alltraps
80106907:	e9 fe f6 ff ff       	jmp    8010600a <alltraps>

8010690c <vector109>:
.globl vector109
vector109:
  pushl $0
8010690c:	6a 00                	push   $0x0
  pushl $109
8010690e:	6a 6d                	push   $0x6d
  jmp alltraps
80106910:	e9 f5 f6 ff ff       	jmp    8010600a <alltraps>

80106915 <vector110>:
.globl vector110
vector110:
  pushl $0
80106915:	6a 00                	push   $0x0
  pushl $110
80106917:	6a 6e                	push   $0x6e
  jmp alltraps
80106919:	e9 ec f6 ff ff       	jmp    8010600a <alltraps>

8010691e <vector111>:
.globl vector111
vector111:
  pushl $0
8010691e:	6a 00                	push   $0x0
  pushl $111
80106920:	6a 6f                	push   $0x6f
  jmp alltraps
80106922:	e9 e3 f6 ff ff       	jmp    8010600a <alltraps>

80106927 <vector112>:
.globl vector112
vector112:
  pushl $0
80106927:	6a 00                	push   $0x0
  pushl $112
80106929:	6a 70                	push   $0x70
  jmp alltraps
8010692b:	e9 da f6 ff ff       	jmp    8010600a <alltraps>

80106930 <vector113>:
.globl vector113
vector113:
  pushl $0
80106930:	6a 00                	push   $0x0
  pushl $113
80106932:	6a 71                	push   $0x71
  jmp alltraps
80106934:	e9 d1 f6 ff ff       	jmp    8010600a <alltraps>

80106939 <vector114>:
.globl vector114
vector114:
  pushl $0
80106939:	6a 00                	push   $0x0
  pushl $114
8010693b:	6a 72                	push   $0x72
  jmp alltraps
8010693d:	e9 c8 f6 ff ff       	jmp    8010600a <alltraps>

80106942 <vector115>:
.globl vector115
vector115:
  pushl $0
80106942:	6a 00                	push   $0x0
  pushl $115
80106944:	6a 73                	push   $0x73
  jmp alltraps
80106946:	e9 bf f6 ff ff       	jmp    8010600a <alltraps>

8010694b <vector116>:
.globl vector116
vector116:
  pushl $0
8010694b:	6a 00                	push   $0x0
  pushl $116
8010694d:	6a 74                	push   $0x74
  jmp alltraps
8010694f:	e9 b6 f6 ff ff       	jmp    8010600a <alltraps>

80106954 <vector117>:
.globl vector117
vector117:
  pushl $0
80106954:	6a 00                	push   $0x0
  pushl $117
80106956:	6a 75                	push   $0x75
  jmp alltraps
80106958:	e9 ad f6 ff ff       	jmp    8010600a <alltraps>

8010695d <vector118>:
.globl vector118
vector118:
  pushl $0
8010695d:	6a 00                	push   $0x0
  pushl $118
8010695f:	6a 76                	push   $0x76
  jmp alltraps
80106961:	e9 a4 f6 ff ff       	jmp    8010600a <alltraps>

80106966 <vector119>:
.globl vector119
vector119:
  pushl $0
80106966:	6a 00                	push   $0x0
  pushl $119
80106968:	6a 77                	push   $0x77
  jmp alltraps
8010696a:	e9 9b f6 ff ff       	jmp    8010600a <alltraps>

8010696f <vector120>:
.globl vector120
vector120:
  pushl $0
8010696f:	6a 00                	push   $0x0
  pushl $120
80106971:	6a 78                	push   $0x78
  jmp alltraps
80106973:	e9 92 f6 ff ff       	jmp    8010600a <alltraps>

80106978 <vector121>:
.globl vector121
vector121:
  pushl $0
80106978:	6a 00                	push   $0x0
  pushl $121
8010697a:	6a 79                	push   $0x79
  jmp alltraps
8010697c:	e9 89 f6 ff ff       	jmp    8010600a <alltraps>

80106981 <vector122>:
.globl vector122
vector122:
  pushl $0
80106981:	6a 00                	push   $0x0
  pushl $122
80106983:	6a 7a                	push   $0x7a
  jmp alltraps
80106985:	e9 80 f6 ff ff       	jmp    8010600a <alltraps>

8010698a <vector123>:
.globl vector123
vector123:
  pushl $0
8010698a:	6a 00                	push   $0x0
  pushl $123
8010698c:	6a 7b                	push   $0x7b
  jmp alltraps
8010698e:	e9 77 f6 ff ff       	jmp    8010600a <alltraps>

80106993 <vector124>:
.globl vector124
vector124:
  pushl $0
80106993:	6a 00                	push   $0x0
  pushl $124
80106995:	6a 7c                	push   $0x7c
  jmp alltraps
80106997:	e9 6e f6 ff ff       	jmp    8010600a <alltraps>

8010699c <vector125>:
.globl vector125
vector125:
  pushl $0
8010699c:	6a 00                	push   $0x0
  pushl $125
8010699e:	6a 7d                	push   $0x7d
  jmp alltraps
801069a0:	e9 65 f6 ff ff       	jmp    8010600a <alltraps>

801069a5 <vector126>:
.globl vector126
vector126:
  pushl $0
801069a5:	6a 00                	push   $0x0
  pushl $126
801069a7:	6a 7e                	push   $0x7e
  jmp alltraps
801069a9:	e9 5c f6 ff ff       	jmp    8010600a <alltraps>

801069ae <vector127>:
.globl vector127
vector127:
  pushl $0
801069ae:	6a 00                	push   $0x0
  pushl $127
801069b0:	6a 7f                	push   $0x7f
  jmp alltraps
801069b2:	e9 53 f6 ff ff       	jmp    8010600a <alltraps>

801069b7 <vector128>:
.globl vector128
vector128:
  pushl $0
801069b7:	6a 00                	push   $0x0
  pushl $128
801069b9:	68 80 00 00 00       	push   $0x80
  jmp alltraps
801069be:	e9 47 f6 ff ff       	jmp    8010600a <alltraps>

801069c3 <vector129>:
.globl vector129
vector129:
  pushl $0
801069c3:	6a 00                	push   $0x0
  pushl $129
801069c5:	68 81 00 00 00       	push   $0x81
  jmp alltraps
801069ca:	e9 3b f6 ff ff       	jmp    8010600a <alltraps>

801069cf <vector130>:
.globl vector130
vector130:
  pushl $0
801069cf:	6a 00                	push   $0x0
  pushl $130
801069d1:	68 82 00 00 00       	push   $0x82
  jmp alltraps
801069d6:	e9 2f f6 ff ff       	jmp    8010600a <alltraps>

801069db <vector131>:
.globl vector131
vector131:
  pushl $0
801069db:	6a 00                	push   $0x0
  pushl $131
801069dd:	68 83 00 00 00       	push   $0x83
  jmp alltraps
801069e2:	e9 23 f6 ff ff       	jmp    8010600a <alltraps>

801069e7 <vector132>:
.globl vector132
vector132:
  pushl $0
801069e7:	6a 00                	push   $0x0
  pushl $132
801069e9:	68 84 00 00 00       	push   $0x84
  jmp alltraps
801069ee:	e9 17 f6 ff ff       	jmp    8010600a <alltraps>

801069f3 <vector133>:
.globl vector133
vector133:
  pushl $0
801069f3:	6a 00                	push   $0x0
  pushl $133
801069f5:	68 85 00 00 00       	push   $0x85
  jmp alltraps
801069fa:	e9 0b f6 ff ff       	jmp    8010600a <alltraps>

801069ff <vector134>:
.globl vector134
vector134:
  pushl $0
801069ff:	6a 00                	push   $0x0
  pushl $134
80106a01:	68 86 00 00 00       	push   $0x86
  jmp alltraps
80106a06:	e9 ff f5 ff ff       	jmp    8010600a <alltraps>

80106a0b <vector135>:
.globl vector135
vector135:
  pushl $0
80106a0b:	6a 00                	push   $0x0
  pushl $135
80106a0d:	68 87 00 00 00       	push   $0x87
  jmp alltraps
80106a12:	e9 f3 f5 ff ff       	jmp    8010600a <alltraps>

80106a17 <vector136>:
.globl vector136
vector136:
  pushl $0
80106a17:	6a 00                	push   $0x0
  pushl $136
80106a19:	68 88 00 00 00       	push   $0x88
  jmp alltraps
80106a1e:	e9 e7 f5 ff ff       	jmp    8010600a <alltraps>

80106a23 <vector137>:
.globl vector137
vector137:
  pushl $0
80106a23:	6a 00                	push   $0x0
  pushl $137
80106a25:	68 89 00 00 00       	push   $0x89
  jmp alltraps
80106a2a:	e9 db f5 ff ff       	jmp    8010600a <alltraps>

80106a2f <vector138>:
.globl vector138
vector138:
  pushl $0
80106a2f:	6a 00                	push   $0x0
  pushl $138
80106a31:	68 8a 00 00 00       	push   $0x8a
  jmp alltraps
80106a36:	e9 cf f5 ff ff       	jmp    8010600a <alltraps>

80106a3b <vector139>:
.globl vector139
vector139:
  pushl $0
80106a3b:	6a 00                	push   $0x0
  pushl $139
80106a3d:	68 8b 00 00 00       	push   $0x8b
  jmp alltraps
80106a42:	e9 c3 f5 ff ff       	jmp    8010600a <alltraps>

80106a47 <vector140>:
.globl vector140
vector140:
  pushl $0
80106a47:	6a 00                	push   $0x0
  pushl $140
80106a49:	68 8c 00 00 00       	push   $0x8c
  jmp alltraps
80106a4e:	e9 b7 f5 ff ff       	jmp    8010600a <alltraps>

80106a53 <vector141>:
.globl vector141
vector141:
  pushl $0
80106a53:	6a 00                	push   $0x0
  pushl $141
80106a55:	68 8d 00 00 00       	push   $0x8d
  jmp alltraps
80106a5a:	e9 ab f5 ff ff       	jmp    8010600a <alltraps>

80106a5f <vector142>:
.globl vector142
vector142:
  pushl $0
80106a5f:	6a 00                	push   $0x0
  pushl $142
80106a61:	68 8e 00 00 00       	push   $0x8e
  jmp alltraps
80106a66:	e9 9f f5 ff ff       	jmp    8010600a <alltraps>

80106a6b <vector143>:
.globl vector143
vector143:
  pushl $0
80106a6b:	6a 00                	push   $0x0
  pushl $143
80106a6d:	68 8f 00 00 00       	push   $0x8f
  jmp alltraps
80106a72:	e9 93 f5 ff ff       	jmp    8010600a <alltraps>

80106a77 <vector144>:
.globl vector144
vector144:
  pushl $0
80106a77:	6a 00                	push   $0x0
  pushl $144
80106a79:	68 90 00 00 00       	push   $0x90
  jmp alltraps
80106a7e:	e9 87 f5 ff ff       	jmp    8010600a <alltraps>

80106a83 <vector145>:
.globl vector145
vector145:
  pushl $0
80106a83:	6a 00                	push   $0x0
  pushl $145
80106a85:	68 91 00 00 00       	push   $0x91
  jmp alltraps
80106a8a:	e9 7b f5 ff ff       	jmp    8010600a <alltraps>

80106a8f <vector146>:
.globl vector146
vector146:
  pushl $0
80106a8f:	6a 00                	push   $0x0
  pushl $146
80106a91:	68 92 00 00 00       	push   $0x92
  jmp alltraps
80106a96:	e9 6f f5 ff ff       	jmp    8010600a <alltraps>

80106a9b <vector147>:
.globl vector147
vector147:
  pushl $0
80106a9b:	6a 00                	push   $0x0
  pushl $147
80106a9d:	68 93 00 00 00       	push   $0x93
  jmp alltraps
80106aa2:	e9 63 f5 ff ff       	jmp    8010600a <alltraps>

80106aa7 <vector148>:
.globl vector148
vector148:
  pushl $0
80106aa7:	6a 00                	push   $0x0
  pushl $148
80106aa9:	68 94 00 00 00       	push   $0x94
  jmp alltraps
80106aae:	e9 57 f5 ff ff       	jmp    8010600a <alltraps>

80106ab3 <vector149>:
.globl vector149
vector149:
  pushl $0
80106ab3:	6a 00                	push   $0x0
  pushl $149
80106ab5:	68 95 00 00 00       	push   $0x95
  jmp alltraps
80106aba:	e9 4b f5 ff ff       	jmp    8010600a <alltraps>

80106abf <vector150>:
.globl vector150
vector150:
  pushl $0
80106abf:	6a 00                	push   $0x0
  pushl $150
80106ac1:	68 96 00 00 00       	push   $0x96
  jmp alltraps
80106ac6:	e9 3f f5 ff ff       	jmp    8010600a <alltraps>

80106acb <vector151>:
.globl vector151
vector151:
  pushl $0
80106acb:	6a 00                	push   $0x0
  pushl $151
80106acd:	68 97 00 00 00       	push   $0x97
  jmp alltraps
80106ad2:	e9 33 f5 ff ff       	jmp    8010600a <alltraps>

80106ad7 <vector152>:
.globl vector152
vector152:
  pushl $0
80106ad7:	6a 00                	push   $0x0
  pushl $152
80106ad9:	68 98 00 00 00       	push   $0x98
  jmp alltraps
80106ade:	e9 27 f5 ff ff       	jmp    8010600a <alltraps>

80106ae3 <vector153>:
.globl vector153
vector153:
  pushl $0
80106ae3:	6a 00                	push   $0x0
  pushl $153
80106ae5:	68 99 00 00 00       	push   $0x99
  jmp alltraps
80106aea:	e9 1b f5 ff ff       	jmp    8010600a <alltraps>

80106aef <vector154>:
.globl vector154
vector154:
  pushl $0
80106aef:	6a 00                	push   $0x0
  pushl $154
80106af1:	68 9a 00 00 00       	push   $0x9a
  jmp alltraps
80106af6:	e9 0f f5 ff ff       	jmp    8010600a <alltraps>

80106afb <vector155>:
.globl vector155
vector155:
  pushl $0
80106afb:	6a 00                	push   $0x0
  pushl $155
80106afd:	68 9b 00 00 00       	push   $0x9b
  jmp alltraps
80106b02:	e9 03 f5 ff ff       	jmp    8010600a <alltraps>

80106b07 <vector156>:
.globl vector156
vector156:
  pushl $0
80106b07:	6a 00                	push   $0x0
  pushl $156
80106b09:	68 9c 00 00 00       	push   $0x9c
  jmp alltraps
80106b0e:	e9 f7 f4 ff ff       	jmp    8010600a <alltraps>

80106b13 <vector157>:
.globl vector157
vector157:
  pushl $0
80106b13:	6a 00                	push   $0x0
  pushl $157
80106b15:	68 9d 00 00 00       	push   $0x9d
  jmp alltraps
80106b1a:	e9 eb f4 ff ff       	jmp    8010600a <alltraps>

80106b1f <vector158>:
.globl vector158
vector158:
  pushl $0
80106b1f:	6a 00                	push   $0x0
  pushl $158
80106b21:	68 9e 00 00 00       	push   $0x9e
  jmp alltraps
80106b26:	e9 df f4 ff ff       	jmp    8010600a <alltraps>

80106b2b <vector159>:
.globl vector159
vector159:
  pushl $0
80106b2b:	6a 00                	push   $0x0
  pushl $159
80106b2d:	68 9f 00 00 00       	push   $0x9f
  jmp alltraps
80106b32:	e9 d3 f4 ff ff       	jmp    8010600a <alltraps>

80106b37 <vector160>:
.globl vector160
vector160:
  pushl $0
80106b37:	6a 00                	push   $0x0
  pushl $160
80106b39:	68 a0 00 00 00       	push   $0xa0
  jmp alltraps
80106b3e:	e9 c7 f4 ff ff       	jmp    8010600a <alltraps>

80106b43 <vector161>:
.globl vector161
vector161:
  pushl $0
80106b43:	6a 00                	push   $0x0
  pushl $161
80106b45:	68 a1 00 00 00       	push   $0xa1
  jmp alltraps
80106b4a:	e9 bb f4 ff ff       	jmp    8010600a <alltraps>

80106b4f <vector162>:
.globl vector162
vector162:
  pushl $0
80106b4f:	6a 00                	push   $0x0
  pushl $162
80106b51:	68 a2 00 00 00       	push   $0xa2
  jmp alltraps
80106b56:	e9 af f4 ff ff       	jmp    8010600a <alltraps>

80106b5b <vector163>:
.globl vector163
vector163:
  pushl $0
80106b5b:	6a 00                	push   $0x0
  pushl $163
80106b5d:	68 a3 00 00 00       	push   $0xa3
  jmp alltraps
80106b62:	e9 a3 f4 ff ff       	jmp    8010600a <alltraps>

80106b67 <vector164>:
.globl vector164
vector164:
  pushl $0
80106b67:	6a 00                	push   $0x0
  pushl $164
80106b69:	68 a4 00 00 00       	push   $0xa4
  jmp alltraps
80106b6e:	e9 97 f4 ff ff       	jmp    8010600a <alltraps>

80106b73 <vector165>:
.globl vector165
vector165:
  pushl $0
80106b73:	6a 00                	push   $0x0
  pushl $165
80106b75:	68 a5 00 00 00       	push   $0xa5
  jmp alltraps
80106b7a:	e9 8b f4 ff ff       	jmp    8010600a <alltraps>

80106b7f <vector166>:
.globl vector166
vector166:
  pushl $0
80106b7f:	6a 00                	push   $0x0
  pushl $166
80106b81:	68 a6 00 00 00       	push   $0xa6
  jmp alltraps
80106b86:	e9 7f f4 ff ff       	jmp    8010600a <alltraps>

80106b8b <vector167>:
.globl vector167
vector167:
  pushl $0
80106b8b:	6a 00                	push   $0x0
  pushl $167
80106b8d:	68 a7 00 00 00       	push   $0xa7
  jmp alltraps
80106b92:	e9 73 f4 ff ff       	jmp    8010600a <alltraps>

80106b97 <vector168>:
.globl vector168
vector168:
  pushl $0
80106b97:	6a 00                	push   $0x0
  pushl $168
80106b99:	68 a8 00 00 00       	push   $0xa8
  jmp alltraps
80106b9e:	e9 67 f4 ff ff       	jmp    8010600a <alltraps>

80106ba3 <vector169>:
.globl vector169
vector169:
  pushl $0
80106ba3:	6a 00                	push   $0x0
  pushl $169
80106ba5:	68 a9 00 00 00       	push   $0xa9
  jmp alltraps
80106baa:	e9 5b f4 ff ff       	jmp    8010600a <alltraps>

80106baf <vector170>:
.globl vector170
vector170:
  pushl $0
80106baf:	6a 00                	push   $0x0
  pushl $170
80106bb1:	68 aa 00 00 00       	push   $0xaa
  jmp alltraps
80106bb6:	e9 4f f4 ff ff       	jmp    8010600a <alltraps>

80106bbb <vector171>:
.globl vector171
vector171:
  pushl $0
80106bbb:	6a 00                	push   $0x0
  pushl $171
80106bbd:	68 ab 00 00 00       	push   $0xab
  jmp alltraps
80106bc2:	e9 43 f4 ff ff       	jmp    8010600a <alltraps>

80106bc7 <vector172>:
.globl vector172
vector172:
  pushl $0
80106bc7:	6a 00                	push   $0x0
  pushl $172
80106bc9:	68 ac 00 00 00       	push   $0xac
  jmp alltraps
80106bce:	e9 37 f4 ff ff       	jmp    8010600a <alltraps>

80106bd3 <vector173>:
.globl vector173
vector173:
  pushl $0
80106bd3:	6a 00                	push   $0x0
  pushl $173
80106bd5:	68 ad 00 00 00       	push   $0xad
  jmp alltraps
80106bda:	e9 2b f4 ff ff       	jmp    8010600a <alltraps>

80106bdf <vector174>:
.globl vector174
vector174:
  pushl $0
80106bdf:	6a 00                	push   $0x0
  pushl $174
80106be1:	68 ae 00 00 00       	push   $0xae
  jmp alltraps
80106be6:	e9 1f f4 ff ff       	jmp    8010600a <alltraps>

80106beb <vector175>:
.globl vector175
vector175:
  pushl $0
80106beb:	6a 00                	push   $0x0
  pushl $175
80106bed:	68 af 00 00 00       	push   $0xaf
  jmp alltraps
80106bf2:	e9 13 f4 ff ff       	jmp    8010600a <alltraps>

80106bf7 <vector176>:
.globl vector176
vector176:
  pushl $0
80106bf7:	6a 00                	push   $0x0
  pushl $176
80106bf9:	68 b0 00 00 00       	push   $0xb0
  jmp alltraps
80106bfe:	e9 07 f4 ff ff       	jmp    8010600a <alltraps>

80106c03 <vector177>:
.globl vector177
vector177:
  pushl $0
80106c03:	6a 00                	push   $0x0
  pushl $177
80106c05:	68 b1 00 00 00       	push   $0xb1
  jmp alltraps
80106c0a:	e9 fb f3 ff ff       	jmp    8010600a <alltraps>

80106c0f <vector178>:
.globl vector178
vector178:
  pushl $0
80106c0f:	6a 00                	push   $0x0
  pushl $178
80106c11:	68 b2 00 00 00       	push   $0xb2
  jmp alltraps
80106c16:	e9 ef f3 ff ff       	jmp    8010600a <alltraps>

80106c1b <vector179>:
.globl vector179
vector179:
  pushl $0
80106c1b:	6a 00                	push   $0x0
  pushl $179
80106c1d:	68 b3 00 00 00       	push   $0xb3
  jmp alltraps
80106c22:	e9 e3 f3 ff ff       	jmp    8010600a <alltraps>

80106c27 <vector180>:
.globl vector180
vector180:
  pushl $0
80106c27:	6a 00                	push   $0x0
  pushl $180
80106c29:	68 b4 00 00 00       	push   $0xb4
  jmp alltraps
80106c2e:	e9 d7 f3 ff ff       	jmp    8010600a <alltraps>

80106c33 <vector181>:
.globl vector181
vector181:
  pushl $0
80106c33:	6a 00                	push   $0x0
  pushl $181
80106c35:	68 b5 00 00 00       	push   $0xb5
  jmp alltraps
80106c3a:	e9 cb f3 ff ff       	jmp    8010600a <alltraps>

80106c3f <vector182>:
.globl vector182
vector182:
  pushl $0
80106c3f:	6a 00                	push   $0x0
  pushl $182
80106c41:	68 b6 00 00 00       	push   $0xb6
  jmp alltraps
80106c46:	e9 bf f3 ff ff       	jmp    8010600a <alltraps>

80106c4b <vector183>:
.globl vector183
vector183:
  pushl $0
80106c4b:	6a 00                	push   $0x0
  pushl $183
80106c4d:	68 b7 00 00 00       	push   $0xb7
  jmp alltraps
80106c52:	e9 b3 f3 ff ff       	jmp    8010600a <alltraps>

80106c57 <vector184>:
.globl vector184
vector184:
  pushl $0
80106c57:	6a 00                	push   $0x0
  pushl $184
80106c59:	68 b8 00 00 00       	push   $0xb8
  jmp alltraps
80106c5e:	e9 a7 f3 ff ff       	jmp    8010600a <alltraps>

80106c63 <vector185>:
.globl vector185
vector185:
  pushl $0
80106c63:	6a 00                	push   $0x0
  pushl $185
80106c65:	68 b9 00 00 00       	push   $0xb9
  jmp alltraps
80106c6a:	e9 9b f3 ff ff       	jmp    8010600a <alltraps>

80106c6f <vector186>:
.globl vector186
vector186:
  pushl $0
80106c6f:	6a 00                	push   $0x0
  pushl $186
80106c71:	68 ba 00 00 00       	push   $0xba
  jmp alltraps
80106c76:	e9 8f f3 ff ff       	jmp    8010600a <alltraps>

80106c7b <vector187>:
.globl vector187
vector187:
  pushl $0
80106c7b:	6a 00                	push   $0x0
  pushl $187
80106c7d:	68 bb 00 00 00       	push   $0xbb
  jmp alltraps
80106c82:	e9 83 f3 ff ff       	jmp    8010600a <alltraps>

80106c87 <vector188>:
.globl vector188
vector188:
  pushl $0
80106c87:	6a 00                	push   $0x0
  pushl $188
80106c89:	68 bc 00 00 00       	push   $0xbc
  jmp alltraps
80106c8e:	e9 77 f3 ff ff       	jmp    8010600a <alltraps>

80106c93 <vector189>:
.globl vector189
vector189:
  pushl $0
80106c93:	6a 00                	push   $0x0
  pushl $189
80106c95:	68 bd 00 00 00       	push   $0xbd
  jmp alltraps
80106c9a:	e9 6b f3 ff ff       	jmp    8010600a <alltraps>

80106c9f <vector190>:
.globl vector190
vector190:
  pushl $0
80106c9f:	6a 00                	push   $0x0
  pushl $190
80106ca1:	68 be 00 00 00       	push   $0xbe
  jmp alltraps
80106ca6:	e9 5f f3 ff ff       	jmp    8010600a <alltraps>

80106cab <vector191>:
.globl vector191
vector191:
  pushl $0
80106cab:	6a 00                	push   $0x0
  pushl $191
80106cad:	68 bf 00 00 00       	push   $0xbf
  jmp alltraps
80106cb2:	e9 53 f3 ff ff       	jmp    8010600a <alltraps>

80106cb7 <vector192>:
.globl vector192
vector192:
  pushl $0
80106cb7:	6a 00                	push   $0x0
  pushl $192
80106cb9:	68 c0 00 00 00       	push   $0xc0
  jmp alltraps
80106cbe:	e9 47 f3 ff ff       	jmp    8010600a <alltraps>

80106cc3 <vector193>:
.globl vector193
vector193:
  pushl $0
80106cc3:	6a 00                	push   $0x0
  pushl $193
80106cc5:	68 c1 00 00 00       	push   $0xc1
  jmp alltraps
80106cca:	e9 3b f3 ff ff       	jmp    8010600a <alltraps>

80106ccf <vector194>:
.globl vector194
vector194:
  pushl $0
80106ccf:	6a 00                	push   $0x0
  pushl $194
80106cd1:	68 c2 00 00 00       	push   $0xc2
  jmp alltraps
80106cd6:	e9 2f f3 ff ff       	jmp    8010600a <alltraps>

80106cdb <vector195>:
.globl vector195
vector195:
  pushl $0
80106cdb:	6a 00                	push   $0x0
  pushl $195
80106cdd:	68 c3 00 00 00       	push   $0xc3
  jmp alltraps
80106ce2:	e9 23 f3 ff ff       	jmp    8010600a <alltraps>

80106ce7 <vector196>:
.globl vector196
vector196:
  pushl $0
80106ce7:	6a 00                	push   $0x0
  pushl $196
80106ce9:	68 c4 00 00 00       	push   $0xc4
  jmp alltraps
80106cee:	e9 17 f3 ff ff       	jmp    8010600a <alltraps>

80106cf3 <vector197>:
.globl vector197
vector197:
  pushl $0
80106cf3:	6a 00                	push   $0x0
  pushl $197
80106cf5:	68 c5 00 00 00       	push   $0xc5
  jmp alltraps
80106cfa:	e9 0b f3 ff ff       	jmp    8010600a <alltraps>

80106cff <vector198>:
.globl vector198
vector198:
  pushl $0
80106cff:	6a 00                	push   $0x0
  pushl $198
80106d01:	68 c6 00 00 00       	push   $0xc6
  jmp alltraps
80106d06:	e9 ff f2 ff ff       	jmp    8010600a <alltraps>

80106d0b <vector199>:
.globl vector199
vector199:
  pushl $0
80106d0b:	6a 00                	push   $0x0
  pushl $199
80106d0d:	68 c7 00 00 00       	push   $0xc7
  jmp alltraps
80106d12:	e9 f3 f2 ff ff       	jmp    8010600a <alltraps>

80106d17 <vector200>:
.globl vector200
vector200:
  pushl $0
80106d17:	6a 00                	push   $0x0
  pushl $200
80106d19:	68 c8 00 00 00       	push   $0xc8
  jmp alltraps
80106d1e:	e9 e7 f2 ff ff       	jmp    8010600a <alltraps>

80106d23 <vector201>:
.globl vector201
vector201:
  pushl $0
80106d23:	6a 00                	push   $0x0
  pushl $201
80106d25:	68 c9 00 00 00       	push   $0xc9
  jmp alltraps
80106d2a:	e9 db f2 ff ff       	jmp    8010600a <alltraps>

80106d2f <vector202>:
.globl vector202
vector202:
  pushl $0
80106d2f:	6a 00                	push   $0x0
  pushl $202
80106d31:	68 ca 00 00 00       	push   $0xca
  jmp alltraps
80106d36:	e9 cf f2 ff ff       	jmp    8010600a <alltraps>

80106d3b <vector203>:
.globl vector203
vector203:
  pushl $0
80106d3b:	6a 00                	push   $0x0
  pushl $203
80106d3d:	68 cb 00 00 00       	push   $0xcb
  jmp alltraps
80106d42:	e9 c3 f2 ff ff       	jmp    8010600a <alltraps>

80106d47 <vector204>:
.globl vector204
vector204:
  pushl $0
80106d47:	6a 00                	push   $0x0
  pushl $204
80106d49:	68 cc 00 00 00       	push   $0xcc
  jmp alltraps
80106d4e:	e9 b7 f2 ff ff       	jmp    8010600a <alltraps>

80106d53 <vector205>:
.globl vector205
vector205:
  pushl $0
80106d53:	6a 00                	push   $0x0
  pushl $205
80106d55:	68 cd 00 00 00       	push   $0xcd
  jmp alltraps
80106d5a:	e9 ab f2 ff ff       	jmp    8010600a <alltraps>

80106d5f <vector206>:
.globl vector206
vector206:
  pushl $0
80106d5f:	6a 00                	push   $0x0
  pushl $206
80106d61:	68 ce 00 00 00       	push   $0xce
  jmp alltraps
80106d66:	e9 9f f2 ff ff       	jmp    8010600a <alltraps>

80106d6b <vector207>:
.globl vector207
vector207:
  pushl $0
80106d6b:	6a 00                	push   $0x0
  pushl $207
80106d6d:	68 cf 00 00 00       	push   $0xcf
  jmp alltraps
80106d72:	e9 93 f2 ff ff       	jmp    8010600a <alltraps>

80106d77 <vector208>:
.globl vector208
vector208:
  pushl $0
80106d77:	6a 00                	push   $0x0
  pushl $208
80106d79:	68 d0 00 00 00       	push   $0xd0
  jmp alltraps
80106d7e:	e9 87 f2 ff ff       	jmp    8010600a <alltraps>

80106d83 <vector209>:
.globl vector209
vector209:
  pushl $0
80106d83:	6a 00                	push   $0x0
  pushl $209
80106d85:	68 d1 00 00 00       	push   $0xd1
  jmp alltraps
80106d8a:	e9 7b f2 ff ff       	jmp    8010600a <alltraps>

80106d8f <vector210>:
.globl vector210
vector210:
  pushl $0
80106d8f:	6a 00                	push   $0x0
  pushl $210
80106d91:	68 d2 00 00 00       	push   $0xd2
  jmp alltraps
80106d96:	e9 6f f2 ff ff       	jmp    8010600a <alltraps>

80106d9b <vector211>:
.globl vector211
vector211:
  pushl $0
80106d9b:	6a 00                	push   $0x0
  pushl $211
80106d9d:	68 d3 00 00 00       	push   $0xd3
  jmp alltraps
80106da2:	e9 63 f2 ff ff       	jmp    8010600a <alltraps>

80106da7 <vector212>:
.globl vector212
vector212:
  pushl $0
80106da7:	6a 00                	push   $0x0
  pushl $212
80106da9:	68 d4 00 00 00       	push   $0xd4
  jmp alltraps
80106dae:	e9 57 f2 ff ff       	jmp    8010600a <alltraps>

80106db3 <vector213>:
.globl vector213
vector213:
  pushl $0
80106db3:	6a 00                	push   $0x0
  pushl $213
80106db5:	68 d5 00 00 00       	push   $0xd5
  jmp alltraps
80106dba:	e9 4b f2 ff ff       	jmp    8010600a <alltraps>

80106dbf <vector214>:
.globl vector214
vector214:
  pushl $0
80106dbf:	6a 00                	push   $0x0
  pushl $214
80106dc1:	68 d6 00 00 00       	push   $0xd6
  jmp alltraps
80106dc6:	e9 3f f2 ff ff       	jmp    8010600a <alltraps>

80106dcb <vector215>:
.globl vector215
vector215:
  pushl $0
80106dcb:	6a 00                	push   $0x0
  pushl $215
80106dcd:	68 d7 00 00 00       	push   $0xd7
  jmp alltraps
80106dd2:	e9 33 f2 ff ff       	jmp    8010600a <alltraps>

80106dd7 <vector216>:
.globl vector216
vector216:
  pushl $0
80106dd7:	6a 00                	push   $0x0
  pushl $216
80106dd9:	68 d8 00 00 00       	push   $0xd8
  jmp alltraps
80106dde:	e9 27 f2 ff ff       	jmp    8010600a <alltraps>

80106de3 <vector217>:
.globl vector217
vector217:
  pushl $0
80106de3:	6a 00                	push   $0x0
  pushl $217
80106de5:	68 d9 00 00 00       	push   $0xd9
  jmp alltraps
80106dea:	e9 1b f2 ff ff       	jmp    8010600a <alltraps>

80106def <vector218>:
.globl vector218
vector218:
  pushl $0
80106def:	6a 00                	push   $0x0
  pushl $218
80106df1:	68 da 00 00 00       	push   $0xda
  jmp alltraps
80106df6:	e9 0f f2 ff ff       	jmp    8010600a <alltraps>

80106dfb <vector219>:
.globl vector219
vector219:
  pushl $0
80106dfb:	6a 00                	push   $0x0
  pushl $219
80106dfd:	68 db 00 00 00       	push   $0xdb
  jmp alltraps
80106e02:	e9 03 f2 ff ff       	jmp    8010600a <alltraps>

80106e07 <vector220>:
.globl vector220
vector220:
  pushl $0
80106e07:	6a 00                	push   $0x0
  pushl $220
80106e09:	68 dc 00 00 00       	push   $0xdc
  jmp alltraps
80106e0e:	e9 f7 f1 ff ff       	jmp    8010600a <alltraps>

80106e13 <vector221>:
.globl vector221
vector221:
  pushl $0
80106e13:	6a 00                	push   $0x0
  pushl $221
80106e15:	68 dd 00 00 00       	push   $0xdd
  jmp alltraps
80106e1a:	e9 eb f1 ff ff       	jmp    8010600a <alltraps>

80106e1f <vector222>:
.globl vector222
vector222:
  pushl $0
80106e1f:	6a 00                	push   $0x0
  pushl $222
80106e21:	68 de 00 00 00       	push   $0xde
  jmp alltraps
80106e26:	e9 df f1 ff ff       	jmp    8010600a <alltraps>

80106e2b <vector223>:
.globl vector223
vector223:
  pushl $0
80106e2b:	6a 00                	push   $0x0
  pushl $223
80106e2d:	68 df 00 00 00       	push   $0xdf
  jmp alltraps
80106e32:	e9 d3 f1 ff ff       	jmp    8010600a <alltraps>

80106e37 <vector224>:
.globl vector224
vector224:
  pushl $0
80106e37:	6a 00                	push   $0x0
  pushl $224
80106e39:	68 e0 00 00 00       	push   $0xe0
  jmp alltraps
80106e3e:	e9 c7 f1 ff ff       	jmp    8010600a <alltraps>

80106e43 <vector225>:
.globl vector225
vector225:
  pushl $0
80106e43:	6a 00                	push   $0x0
  pushl $225
80106e45:	68 e1 00 00 00       	push   $0xe1
  jmp alltraps
80106e4a:	e9 bb f1 ff ff       	jmp    8010600a <alltraps>

80106e4f <vector226>:
.globl vector226
vector226:
  pushl $0
80106e4f:	6a 00                	push   $0x0
  pushl $226
80106e51:	68 e2 00 00 00       	push   $0xe2
  jmp alltraps
80106e56:	e9 af f1 ff ff       	jmp    8010600a <alltraps>

80106e5b <vector227>:
.globl vector227
vector227:
  pushl $0
80106e5b:	6a 00                	push   $0x0
  pushl $227
80106e5d:	68 e3 00 00 00       	push   $0xe3
  jmp alltraps
80106e62:	e9 a3 f1 ff ff       	jmp    8010600a <alltraps>

80106e67 <vector228>:
.globl vector228
vector228:
  pushl $0
80106e67:	6a 00                	push   $0x0
  pushl $228
80106e69:	68 e4 00 00 00       	push   $0xe4
  jmp alltraps
80106e6e:	e9 97 f1 ff ff       	jmp    8010600a <alltraps>

80106e73 <vector229>:
.globl vector229
vector229:
  pushl $0
80106e73:	6a 00                	push   $0x0
  pushl $229
80106e75:	68 e5 00 00 00       	push   $0xe5
  jmp alltraps
80106e7a:	e9 8b f1 ff ff       	jmp    8010600a <alltraps>

80106e7f <vector230>:
.globl vector230
vector230:
  pushl $0
80106e7f:	6a 00                	push   $0x0
  pushl $230
80106e81:	68 e6 00 00 00       	push   $0xe6
  jmp alltraps
80106e86:	e9 7f f1 ff ff       	jmp    8010600a <alltraps>

80106e8b <vector231>:
.globl vector231
vector231:
  pushl $0
80106e8b:	6a 00                	push   $0x0
  pushl $231
80106e8d:	68 e7 00 00 00       	push   $0xe7
  jmp alltraps
80106e92:	e9 73 f1 ff ff       	jmp    8010600a <alltraps>

80106e97 <vector232>:
.globl vector232
vector232:
  pushl $0
80106e97:	6a 00                	push   $0x0
  pushl $232
80106e99:	68 e8 00 00 00       	push   $0xe8
  jmp alltraps
80106e9e:	e9 67 f1 ff ff       	jmp    8010600a <alltraps>

80106ea3 <vector233>:
.globl vector233
vector233:
  pushl $0
80106ea3:	6a 00                	push   $0x0
  pushl $233
80106ea5:	68 e9 00 00 00       	push   $0xe9
  jmp alltraps
80106eaa:	e9 5b f1 ff ff       	jmp    8010600a <alltraps>

80106eaf <vector234>:
.globl vector234
vector234:
  pushl $0
80106eaf:	6a 00                	push   $0x0
  pushl $234
80106eb1:	68 ea 00 00 00       	push   $0xea
  jmp alltraps
80106eb6:	e9 4f f1 ff ff       	jmp    8010600a <alltraps>

80106ebb <vector235>:
.globl vector235
vector235:
  pushl $0
80106ebb:	6a 00                	push   $0x0
  pushl $235
80106ebd:	68 eb 00 00 00       	push   $0xeb
  jmp alltraps
80106ec2:	e9 43 f1 ff ff       	jmp    8010600a <alltraps>

80106ec7 <vector236>:
.globl vector236
vector236:
  pushl $0
80106ec7:	6a 00                	push   $0x0
  pushl $236
80106ec9:	68 ec 00 00 00       	push   $0xec
  jmp alltraps
80106ece:	e9 37 f1 ff ff       	jmp    8010600a <alltraps>

80106ed3 <vector237>:
.globl vector237
vector237:
  pushl $0
80106ed3:	6a 00                	push   $0x0
  pushl $237
80106ed5:	68 ed 00 00 00       	push   $0xed
  jmp alltraps
80106eda:	e9 2b f1 ff ff       	jmp    8010600a <alltraps>

80106edf <vector238>:
.globl vector238
vector238:
  pushl $0
80106edf:	6a 00                	push   $0x0
  pushl $238
80106ee1:	68 ee 00 00 00       	push   $0xee
  jmp alltraps
80106ee6:	e9 1f f1 ff ff       	jmp    8010600a <alltraps>

80106eeb <vector239>:
.globl vector239
vector239:
  pushl $0
80106eeb:	6a 00                	push   $0x0
  pushl $239
80106eed:	68 ef 00 00 00       	push   $0xef
  jmp alltraps
80106ef2:	e9 13 f1 ff ff       	jmp    8010600a <alltraps>

80106ef7 <vector240>:
.globl vector240
vector240:
  pushl $0
80106ef7:	6a 00                	push   $0x0
  pushl $240
80106ef9:	68 f0 00 00 00       	push   $0xf0
  jmp alltraps
80106efe:	e9 07 f1 ff ff       	jmp    8010600a <alltraps>

80106f03 <vector241>:
.globl vector241
vector241:
  pushl $0
80106f03:	6a 00                	push   $0x0
  pushl $241
80106f05:	68 f1 00 00 00       	push   $0xf1
  jmp alltraps
80106f0a:	e9 fb f0 ff ff       	jmp    8010600a <alltraps>

80106f0f <vector242>:
.globl vector242
vector242:
  pushl $0
80106f0f:	6a 00                	push   $0x0
  pushl $242
80106f11:	68 f2 00 00 00       	push   $0xf2
  jmp alltraps
80106f16:	e9 ef f0 ff ff       	jmp    8010600a <alltraps>

80106f1b <vector243>:
.globl vector243
vector243:
  pushl $0
80106f1b:	6a 00                	push   $0x0
  pushl $243
80106f1d:	68 f3 00 00 00       	push   $0xf3
  jmp alltraps
80106f22:	e9 e3 f0 ff ff       	jmp    8010600a <alltraps>

80106f27 <vector244>:
.globl vector244
vector244:
  pushl $0
80106f27:	6a 00                	push   $0x0
  pushl $244
80106f29:	68 f4 00 00 00       	push   $0xf4
  jmp alltraps
80106f2e:	e9 d7 f0 ff ff       	jmp    8010600a <alltraps>

80106f33 <vector245>:
.globl vector245
vector245:
  pushl $0
80106f33:	6a 00                	push   $0x0
  pushl $245
80106f35:	68 f5 00 00 00       	push   $0xf5
  jmp alltraps
80106f3a:	e9 cb f0 ff ff       	jmp    8010600a <alltraps>

80106f3f <vector246>:
.globl vector246
vector246:
  pushl $0
80106f3f:	6a 00                	push   $0x0
  pushl $246
80106f41:	68 f6 00 00 00       	push   $0xf6
  jmp alltraps
80106f46:	e9 bf f0 ff ff       	jmp    8010600a <alltraps>

80106f4b <vector247>:
.globl vector247
vector247:
  pushl $0
80106f4b:	6a 00                	push   $0x0
  pushl $247
80106f4d:	68 f7 00 00 00       	push   $0xf7
  jmp alltraps
80106f52:	e9 b3 f0 ff ff       	jmp    8010600a <alltraps>

80106f57 <vector248>:
.globl vector248
vector248:
  pushl $0
80106f57:	6a 00                	push   $0x0
  pushl $248
80106f59:	68 f8 00 00 00       	push   $0xf8
  jmp alltraps
80106f5e:	e9 a7 f0 ff ff       	jmp    8010600a <alltraps>

80106f63 <vector249>:
.globl vector249
vector249:
  pushl $0
80106f63:	6a 00                	push   $0x0
  pushl $249
80106f65:	68 f9 00 00 00       	push   $0xf9
  jmp alltraps
80106f6a:	e9 9b f0 ff ff       	jmp    8010600a <alltraps>

80106f6f <vector250>:
.globl vector250
vector250:
  pushl $0
80106f6f:	6a 00                	push   $0x0
  pushl $250
80106f71:	68 fa 00 00 00       	push   $0xfa
  jmp alltraps
80106f76:	e9 8f f0 ff ff       	jmp    8010600a <alltraps>

80106f7b <vector251>:
.globl vector251
vector251:
  pushl $0
80106f7b:	6a 00                	push   $0x0
  pushl $251
80106f7d:	68 fb 00 00 00       	push   $0xfb
  jmp alltraps
80106f82:	e9 83 f0 ff ff       	jmp    8010600a <alltraps>

80106f87 <vector252>:
.globl vector252
vector252:
  pushl $0
80106f87:	6a 00                	push   $0x0
  pushl $252
80106f89:	68 fc 00 00 00       	push   $0xfc
  jmp alltraps
80106f8e:	e9 77 f0 ff ff       	jmp    8010600a <alltraps>

80106f93 <vector253>:
.globl vector253
vector253:
  pushl $0
80106f93:	6a 00                	push   $0x0
  pushl $253
80106f95:	68 fd 00 00 00       	push   $0xfd
  jmp alltraps
80106f9a:	e9 6b f0 ff ff       	jmp    8010600a <alltraps>

80106f9f <vector254>:
.globl vector254
vector254:
  pushl $0
80106f9f:	6a 00                	push   $0x0
  pushl $254
80106fa1:	68 fe 00 00 00       	push   $0xfe
  jmp alltraps
80106fa6:	e9 5f f0 ff ff       	jmp    8010600a <alltraps>

80106fab <vector255>:
.globl vector255
vector255:
  pushl $0
80106fab:	6a 00                	push   $0x0
  pushl $255
80106fad:	68 ff 00 00 00       	push   $0xff
  jmp alltraps
80106fb2:	e9 53 f0 ff ff       	jmp    8010600a <alltraps>
80106fb7:	66 90                	xchg   %ax,%ax
80106fb9:	66 90                	xchg   %ax,%ax
80106fbb:	66 90                	xchg   %ax,%ax
80106fbd:	66 90                	xchg   %ax,%ax
80106fbf:	90                   	nop

80106fc0 <deallocuvm.part.0>:
// Deallocate user pages to bring the process size from oldsz to
// newsz.  oldsz and newsz need not be page-aligned, nor does newsz
// need to be less than oldsz.  oldsz can be larger than the actual
// process size.  Returns the new process size.
int
deallocuvm(pde_t *pgdir, uint oldsz, uint newsz)
80106fc0:	55                   	push   %ebp
80106fc1:	89 e5                	mov    %esp,%ebp
80106fc3:	57                   	push   %edi
80106fc4:	56                   	push   %esi
80106fc5:	53                   	push   %ebx
  uint a, pa;

  if(newsz >= oldsz)
    return oldsz;

  a = PGROUNDUP(newsz);
80106fc6:	8d 99 ff 0f 00 00    	lea    0xfff(%ecx),%ebx
80106fcc:	81 e3 00 f0 ff ff    	and    $0xfffff000,%ebx
deallocuvm(pde_t *pgdir, uint oldsz, uint newsz)
80106fd2:	83 ec 1c             	sub    $0x1c,%esp
  for(; a  < oldsz; a += PGSIZE){
80106fd5:	39 d3                	cmp    %edx,%ebx
80106fd7:	73 6c                	jae    80107045 <deallocuvm.part.0+0x85>
80106fd9:	89 4d e0             	mov    %ecx,-0x20(%ebp)
80106fdc:	89 c6                	mov    %eax,%esi
80106fde:	89 d7                	mov    %edx,%edi
80106fe0:	eb 28                	jmp    8010700a <deallocuvm.part.0+0x4a>
80106fe2:	eb 1c                	jmp    80107000 <deallocuvm.part.0+0x40>
80106fe4:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
80106fe8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80106fef:	00 
80106ff0:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80106ff7:	00 
80106ff8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80106fff:	00 
    pte = walkpgdir(pgdir, (char*)a, 0);
    if(!pte)
      a = PGADDR(PDX(a) + 1, 0, 0) - PGSIZE;
80107000:	8d 5a 01             	lea    0x1(%edx),%ebx
80107003:	c1 e3 16             	shl    $0x16,%ebx
  for(; a  < oldsz; a += PGSIZE){
80107006:	39 fb                	cmp    %edi,%ebx
80107008:	73 38                	jae    80107042 <deallocuvm.part.0+0x82>
  pde = &pgdir[PDX(va)];
8010700a:	89 da                	mov    %ebx,%edx
8010700c:	c1 ea 16             	shr    $0x16,%edx
  if(*pde & PTE_P){
8010700f:	8b 04 96             	mov    (%esi,%edx,4),%eax
80107012:	a8 01                	test   $0x1,%al
80107014:	74 ea                	je     80107000 <deallocuvm.part.0+0x40>
  return &pgtab[PTX(va)];
80107016:	89 d9                	mov    %ebx,%ecx
    pgtab = (pte_t*)P2V(PTE_ADDR(*pde));
80107018:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  return &pgtab[PTX(va)];
8010701d:	c1 e9 0a             	shr    $0xa,%ecx
80107020:	81 e1 fc 0f 00 00    	and    $0xffc,%ecx
80107026:	8d 84 08 00 00 00 80 	lea    -0x80000000(%eax,%ecx,1),%eax
    if(!pte)
8010702d:	85 c0                	test   %eax,%eax
8010702f:	74 cf                	je     80107000 <deallocuvm.part.0+0x40>
    else if((*pte & PTE_P) != 0){
80107031:	8b 10                	mov    (%eax),%edx
80107033:	f6 c2 01             	test   $0x1,%dl
80107036:	75 18                	jne    80107050 <deallocuvm.part.0+0x90>
  for(; a  < oldsz; a += PGSIZE){
80107038:	81 c3 00 10 00 00    	add    $0x1000,%ebx
8010703e:	39 fb                	cmp    %edi,%ebx
80107040:	72 c8                	jb     8010700a <deallocuvm.part.0+0x4a>
80107042:	8b 4d e0             	mov    -0x20(%ebp),%ecx
      kfree(v);
      *pte = 0;
    }
  }
  return newsz;
}
80107045:	8d 65 f4             	lea    -0xc(%ebp),%esp
80107048:	89 c8                	mov    %ecx,%eax
8010704a:	5b                   	pop    %ebx
8010704b:	5e                   	pop    %esi
8010704c:	5f                   	pop    %edi
8010704d:	5d                   	pop    %ebp
8010704e:	c3                   	ret
8010704f:	90                   	nop
      if(pa == 0)
80107050:	81 e2 00 f0 ff ff    	and    $0xfffff000,%edx
80107056:	74 26                	je     8010707e <deallocuvm.part.0+0xbe>
      kfree(v);
80107058:	83 ec 0c             	sub    $0xc,%esp
      char *v = P2V(pa);
8010705b:	81 c2 00 00 00 80    	add    $0x80000000,%edx
80107061:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  for(; a  < oldsz; a += PGSIZE){
80107064:	81 c3 00 10 00 00    	add    $0x1000,%ebx
      kfree(v);
8010706a:	52                   	push   %edx
8010706b:	e8 d0 ba ff ff       	call   80102b40 <kfree>
      *pte = 0;
80107070:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  for(; a  < oldsz; a += PGSIZE){
80107073:	83 c4 10             	add    $0x10,%esp
      *pte = 0;
80107076:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
8010707c:	eb 88                	jmp    80107006 <deallocuvm.part.0+0x46>
        panic("kfree");
8010707e:	83 ec 0c             	sub    $0xc,%esp
80107081:	68 4c 7b 10 80       	push   $0x80107b4c
80107086:	e8 f5 93 ff ff       	call   80100480 <panic>
8010708b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

80107090 <mappages>:
{
80107090:	55                   	push   %ebp
80107091:	89 e5                	mov    %esp,%ebp
80107093:	57                   	push   %edi
  last = (char*)PGROUNDDOWN(((uint)va) + size - 1);
80107094:	8d 7c 0a ff          	lea    -0x1(%edx,%ecx,1),%edi
{
80107098:	56                   	push   %esi
  last = (char*)PGROUNDDOWN(((uint)va) + size - 1);
80107099:	81 e7 00 f0 ff ff    	and    $0xfffff000,%edi
8010709f:	89 c6                	mov    %eax,%esi
{
801070a1:	53                   	push   %ebx
  a = (char*)PGROUNDDOWN((uint)va);
801070a2:	89 d3                	mov    %edx,%ebx
801070a4:	81 e3 00 f0 ff ff    	and    $0xfffff000,%ebx
{
801070aa:	83 ec 1c             	sub    $0x1c,%esp
801070ad:	8b 4d 08             	mov    0x8(%ebp),%ecx
  last = (char*)PGROUNDDOWN(((uint)va) + size - 1);
801070b0:	89 7d e4             	mov    %edi,-0x1c(%ebp)
801070b3:	29 d9                	sub    %ebx,%ecx
801070b5:	89 4d e0             	mov    %ecx,-0x20(%ebp)
801070b8:	eb 42                	jmp    801070fc <mappages+0x6c>
801070ba:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  return &pgtab[PTX(va)];
801070c0:	89 da                	mov    %ebx,%edx
    pgtab = (pte_t*)P2V(PTE_ADDR(*pde));
801070c2:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  return &pgtab[PTX(va)];
801070c7:	c1 ea 0a             	shr    $0xa,%edx
801070ca:	81 e2 fc 0f 00 00    	and    $0xffc,%edx
801070d0:	8d 94 10 00 00 00 80 	lea    -0x80000000(%eax,%edx,1),%edx
    if((pte = walkpgdir(pgdir, a, 1)) == 0)
801070d7:	85 d2                	test   %edx,%edx
801070d9:	74 6d                	je     80107148 <mappages+0xb8>
    if(*pte & PTE_P)
801070db:	f6 02 01             	testb  $0x1,(%edx)
801070de:	0f 85 7e 00 00 00    	jne    80107162 <mappages+0xd2>
    *pte = pa | perm | PTE_P;
801070e4:	8b 45 e0             	mov    -0x20(%ebp),%eax
801070e7:	01 d8                	add    %ebx,%eax
801070e9:	0b 45 0c             	or     0xc(%ebp),%eax
801070ec:	83 c8 01             	or     $0x1,%eax
801070ef:	89 02                	mov    %eax,(%edx)
    if(a == last)
801070f1:	3b 5d e4             	cmp    -0x1c(%ebp),%ebx
801070f4:	74 62                	je     80107158 <mappages+0xc8>
    a += PGSIZE;
801070f6:	81 c3 00 10 00 00    	add    $0x1000,%ebx
  pde = &pgdir[PDX(va)];
801070fc:	89 d8                	mov    %ebx,%eax
801070fe:	c1 e8 16             	shr    $0x16,%eax
80107101:	8d 3c 86             	lea    (%esi,%eax,4),%edi
  if(*pde & PTE_P){
80107104:	8b 07                	mov    (%edi),%eax
80107106:	a8 01                	test   $0x1,%al
80107108:	75 b6                	jne    801070c0 <mappages+0x30>
    if(!alloc || (pgtab = (pte_t*)kalloc()) == 0)
8010710a:	e8 01 bc ff ff       	call   80102d10 <kalloc>
8010710f:	85 c0                	test   %eax,%eax
80107111:	74 35                	je     80107148 <mappages+0xb8>
    memset(pgtab, 0, PGSIZE);
80107113:	83 ec 04             	sub    $0x4,%esp
80107116:	68 00 10 00 00       	push   $0x1000
8010711b:	6a 00                	push   $0x0
8010711d:	50                   	push   %eax
8010711e:	89 45 dc             	mov    %eax,-0x24(%ebp)
80107121:	e8 3a dd ff ff       	call   80104e60 <memset>
    *pde = V2P(pgtab) | PTE_P | PTE_W | PTE_U;
80107126:	8b 55 dc             	mov    -0x24(%ebp),%edx
  return &pgtab[PTX(va)];
80107129:	83 c4 10             	add    $0x10,%esp
    *pde = V2P(pgtab) | PTE_P | PTE_W | PTE_U;
8010712c:	8d 82 00 00 00 80    	lea    -0x80000000(%edx),%eax
80107132:	83 c8 07             	or     $0x7,%eax
80107135:	89 07                	mov    %eax,(%edi)
  return &pgtab[PTX(va)];
80107137:	89 d8                	mov    %ebx,%eax
80107139:	c1 e8 0a             	shr    $0xa,%eax
8010713c:	25 fc 0f 00 00       	and    $0xffc,%eax
80107141:	01 c2                	add    %eax,%edx
80107143:	eb 96                	jmp    801070db <mappages+0x4b>
80107145:	8d 76 00             	lea    0x0(%esi),%esi
}
80107148:	8d 65 f4             	lea    -0xc(%ebp),%esp
      return -1;
8010714b:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
}
80107150:	5b                   	pop    %ebx
80107151:	5e                   	pop    %esi
80107152:	5f                   	pop    %edi
80107153:	5d                   	pop    %ebp
80107154:	c3                   	ret
80107155:	8d 76 00             	lea    0x0(%esi),%esi
80107158:	8d 65 f4             	lea    -0xc(%ebp),%esp
  return 0;
8010715b:	31 c0                	xor    %eax,%eax
}
8010715d:	5b                   	pop    %ebx
8010715e:	5e                   	pop    %esi
8010715f:	5f                   	pop    %edi
80107160:	5d                   	pop    %ebp
80107161:	c3                   	ret
      panic("remap");
80107162:	83 ec 0c             	sub    $0xc,%esp
80107165:	68 80 7d 10 80       	push   $0x80107d80
8010716a:	e8 11 93 ff ff       	call   80100480 <panic>
8010716f:	90                   	nop

80107170 <seginit>:
{
80107170:	55                   	push   %ebp
80107171:	89 e5                	mov    %esp,%ebp
80107173:	83 ec 18             	sub    $0x18,%esp
  c = &cpus[cpuid()];
80107176:	e8 05 cf ff ff       	call   80104080 <cpuid>
  pd[0] = size-1;
8010717b:	ba 2f 00 00 00       	mov    $0x2f,%edx
  c->gdt[SEG_KCODE] = SEG(STA_X|STA_R, 0, 0xffffffff, 0);
80107180:	69 c0 b0 00 00 00    	imul   $0xb0,%eax,%eax
80107186:	c7 80 18 28 11 80 ff 	movl   $0xffff,-0x7feed7e8(%eax)
8010718d:	ff 00 00 
  c->gdt[SEG_KDATA] = SEG(STA_W, 0, 0xffffffff, 0);
80107190:	c7 80 20 28 11 80 ff 	movl   $0xffff,-0x7feed7e0(%eax)
80107197:	ff 00 00 
  c->gdt[SEG_UCODE] = SEG(STA_X|STA_R, 0, 0xffffffff, DPL_USER);
8010719a:	c7 80 28 28 11 80 ff 	movl   $0xffff,-0x7feed7d8(%eax)
801071a1:	ff 00 00 
  c->gdt[SEG_UDATA] = SEG(STA_W, 0, 0xffffffff, DPL_USER);
801071a4:	c7 80 30 28 11 80 ff 	movl   $0xffff,-0x7feed7d0(%eax)
801071ab:	ff 00 00 
  c->gdt[SEG_KCODE] = SEG(STA_X|STA_R, 0, 0xffffffff, 0);
801071ae:	c7 80 1c 28 11 80 00 	movl   $0xcf9a00,-0x7feed7e4(%eax)
801071b5:	9a cf 00 
  c->gdt[SEG_KDATA] = SEG(STA_W, 0, 0xffffffff, 0);
801071b8:	c7 80 24 28 11 80 00 	movl   $0xcf9200,-0x7feed7dc(%eax)
801071bf:	92 cf 00 
  c->gdt[SEG_UCODE] = SEG(STA_X|STA_R, 0, 0xffffffff, DPL_USER);
801071c2:	c7 80 2c 28 11 80 00 	movl   $0xcffa00,-0x7feed7d4(%eax)
801071c9:	fa cf 00 
  c->gdt[SEG_UDATA] = SEG(STA_W, 0, 0xffffffff, DPL_USER);
801071cc:	c7 80 34 28 11 80 00 	movl   $0xcff200,-0x7feed7cc(%eax)
801071d3:	f2 cf 00 
  lgdt(c->gdt, sizeof(c->gdt));
801071d6:	05 10 28 11 80       	add    $0x80112810,%eax
801071db:	66 89 55 f2          	mov    %dx,-0xe(%ebp)
  pd[1] = (uint)p;
801071df:	66 89 45 f4          	mov    %ax,-0xc(%ebp)
  pd[2] = (uint)p >> 16;
801071e3:	c1 e8 10             	shr    $0x10,%eax
801071e6:	66 89 45 f6          	mov    %ax,-0xa(%ebp)
  asm volatile("lgdt (%0)" : : "r" (pd));
801071ea:	8d 45 f2             	lea    -0xe(%ebp),%eax
801071ed:	0f 01 10             	lgdtl  (%eax)
}
801071f0:	c9                   	leave
801071f1:	c3                   	ret
801071f2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
801071f8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801071ff:	00 

80107200 <switchkvm>:
  lcr3(V2P(kpgdir));   // switch to the kernel page table
80107200:	a1 c4 54 11 80       	mov    0x801154c4,%eax
80107205:	05 00 00 00 80       	add    $0x80000000,%eax
}

static inline void
lcr3(uint val)
{
  asm volatile("movl %0,%%cr3" : : "r" (val));
8010720a:	0f 22 d8             	mov    %eax,%cr3
}
8010720d:	c3                   	ret
8010720e:	66 90                	xchg   %ax,%ax

80107210 <switchuvm>:
{
80107210:	55                   	push   %ebp
80107211:	89 e5                	mov    %esp,%ebp
80107213:	57                   	push   %edi
80107214:	56                   	push   %esi
80107215:	53                   	push   %ebx
80107216:	83 ec 1c             	sub    $0x1c,%esp
80107219:	8b 5d 08             	mov    0x8(%ebp),%ebx
  if(p == 0)
8010721c:	85 db                	test   %ebx,%ebx
8010721e:	0f 84 c9 00 00 00    	je     801072ed <switchuvm+0xdd>
  if(p->kstack == 0)
80107224:	8b 43 08             	mov    0x8(%ebx),%eax
80107227:	85 c0                	test   %eax,%eax
80107229:	0f 84 d8 00 00 00    	je     80107307 <switchuvm+0xf7>
  if(p->pgdir == 0)
8010722f:	8b 43 04             	mov    0x4(%ebx),%eax
80107232:	85 c0                	test   %eax,%eax
80107234:	0f 84 c0 00 00 00    	je     801072fa <switchuvm+0xea>
  pushcli();
8010723a:	e8 a1 d9 ff ff       	call   80104be0 <pushcli>
  mycpu()->gdt[SEG_TSS] = SEG16(STS_T32A, &mycpu()->ts,
8010723f:	e8 bc cd ff ff       	call   80104000 <mycpu>
80107244:	89 c6                	mov    %eax,%esi
80107246:	e8 b5 cd ff ff       	call   80104000 <mycpu>
8010724b:	8d 78 08             	lea    0x8(%eax),%edi
8010724e:	e8 ad cd ff ff       	call   80104000 <mycpu>
80107253:	89 45 e4             	mov    %eax,-0x1c(%ebp)
80107256:	e8 a5 cd ff ff       	call   80104000 <mycpu>
8010725b:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
8010725e:	ba 67 00 00 00       	mov    $0x67,%edx
80107263:	66 89 be 9a 00 00 00 	mov    %di,0x9a(%esi)
8010726a:	83 c0 08             	add    $0x8,%eax
8010726d:	66 89 96 98 00 00 00 	mov    %dx,0x98(%esi)
  mycpu()->ts.iomb = (ushort) 0xFFFF;
80107274:	bf ff ff ff ff       	mov    $0xffffffff,%edi
  mycpu()->gdt[SEG_TSS] = SEG16(STS_T32A, &mycpu()->ts,
80107279:	83 c1 08             	add    $0x8,%ecx
8010727c:	c1 e8 18             	shr    $0x18,%eax
8010727f:	c1 e9 10             	shr    $0x10,%ecx
80107282:	88 86 9f 00 00 00    	mov    %al,0x9f(%esi)
80107288:	88 8e 9c 00 00 00    	mov    %cl,0x9c(%esi)
8010728e:	b9 99 40 00 00       	mov    $0x4099,%ecx
80107293:	66 89 8e 9d 00 00 00 	mov    %cx,0x9d(%esi)
  mycpu()->ts.ss0 = SEG_KDATA << 3;
8010729a:	be 10 00 00 00       	mov    $0x10,%esi
  mycpu()->gdt[SEG_TSS].s = 0;
8010729f:	e8 5c cd ff ff       	call   80104000 <mycpu>
801072a4:	80 a0 9d 00 00 00 ef 	andb   $0xef,0x9d(%eax)
  mycpu()->ts.ss0 = SEG_KDATA << 3;
801072ab:	e8 50 cd ff ff       	call   80104000 <mycpu>
801072b0:	66 89 70 10          	mov    %si,0x10(%eax)
  mycpu()->ts.esp0 = (uint)p->kstack + KSTACKSIZE;
801072b4:	8b 73 08             	mov    0x8(%ebx),%esi
801072b7:	81 c6 00 10 00 00    	add    $0x1000,%esi
801072bd:	e8 3e cd ff ff       	call   80104000 <mycpu>
801072c2:	89 70 0c             	mov    %esi,0xc(%eax)
  mycpu()->ts.iomb = (ushort) 0xFFFF;
801072c5:	e8 36 cd ff ff       	call   80104000 <mycpu>
801072ca:	66 89 78 6e          	mov    %di,0x6e(%eax)
  asm volatile("ltr %0" : : "r" (sel));
801072ce:	b8 28 00 00 00       	mov    $0x28,%eax
801072d3:	0f 00 d8             	ltr    %eax
  lcr3(V2P(p->pgdir));  // switch to process's address space
801072d6:	8b 43 04             	mov    0x4(%ebx),%eax
801072d9:	05 00 00 00 80       	add    $0x80000000,%eax
  asm volatile("movl %0,%%cr3" : : "r" (val));
801072de:	0f 22 d8             	mov    %eax,%cr3
}
801072e1:	8d 65 f4             	lea    -0xc(%ebp),%esp
801072e4:	5b                   	pop    %ebx
801072e5:	5e                   	pop    %esi
801072e6:	5f                   	pop    %edi
801072e7:	5d                   	pop    %ebp
  popcli();
801072e8:	e9 43 d9 ff ff       	jmp    80104c30 <popcli>
    panic("switchuvm: no process");
801072ed:	83 ec 0c             	sub    $0xc,%esp
801072f0:	68 86 7d 10 80       	push   $0x80107d86
801072f5:	e8 86 91 ff ff       	call   80100480 <panic>
    panic("switchuvm: no pgdir");
801072fa:	83 ec 0c             	sub    $0xc,%esp
801072fd:	68 b1 7d 10 80       	push   $0x80107db1
80107302:	e8 79 91 ff ff       	call   80100480 <panic>
    panic("switchuvm: no kstack");
80107307:	83 ec 0c             	sub    $0xc,%esp
8010730a:	68 9c 7d 10 80       	push   $0x80107d9c
8010730f:	e8 6c 91 ff ff       	call   80100480 <panic>
80107314:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
80107318:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010731f:	00 

80107320 <inituvm>:
{
80107320:	55                   	push   %ebp
80107321:	89 e5                	mov    %esp,%ebp
80107323:	57                   	push   %edi
80107324:	56                   	push   %esi
80107325:	53                   	push   %ebx
80107326:	83 ec 1c             	sub    $0x1c,%esp
80107329:	8b 45 08             	mov    0x8(%ebp),%eax
8010732c:	8b 75 10             	mov    0x10(%ebp),%esi
8010732f:	8b 7d 0c             	mov    0xc(%ebp),%edi
80107332:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  if(sz >= PGSIZE)
80107335:	81 fe ff 0f 00 00    	cmp    $0xfff,%esi
8010733b:	77 49                	ja     80107386 <inituvm+0x66>
  mem = kalloc();
8010733d:	e8 ce b9 ff ff       	call   80102d10 <kalloc>
  memset(mem, 0, PGSIZE);
80107342:	83 ec 04             	sub    $0x4,%esp
80107345:	68 00 10 00 00       	push   $0x1000
  mem = kalloc();
8010734a:	89 c3                	mov    %eax,%ebx
  memset(mem, 0, PGSIZE);
8010734c:	6a 00                	push   $0x0
8010734e:	50                   	push   %eax
8010734f:	e8 0c db ff ff       	call   80104e60 <memset>
  mappages(pgdir, 0, PGSIZE, V2P(mem), PTE_W|PTE_U);
80107354:	58                   	pop    %eax
80107355:	8d 83 00 00 00 80    	lea    -0x80000000(%ebx),%eax
8010735b:	5a                   	pop    %edx
8010735c:	6a 06                	push   $0x6
8010735e:	b9 00 10 00 00       	mov    $0x1000,%ecx
80107363:	31 d2                	xor    %edx,%edx
80107365:	50                   	push   %eax
80107366:	8b 45 e4             	mov    -0x1c(%ebp),%eax
80107369:	e8 22 fd ff ff       	call   80107090 <mappages>
  memmove(mem, init, sz);
8010736e:	83 c4 10             	add    $0x10,%esp
80107371:	89 75 10             	mov    %esi,0x10(%ebp)
80107374:	89 7d 0c             	mov    %edi,0xc(%ebp)
80107377:	89 5d 08             	mov    %ebx,0x8(%ebp)
}
8010737a:	8d 65 f4             	lea    -0xc(%ebp),%esp
8010737d:	5b                   	pop    %ebx
8010737e:	5e                   	pop    %esi
8010737f:	5f                   	pop    %edi
80107380:	5d                   	pop    %ebp
  memmove(mem, init, sz);
80107381:	e9 6a db ff ff       	jmp    80104ef0 <memmove>
    panic("inituvm: more than a page");
80107386:	83 ec 0c             	sub    $0xc,%esp
80107389:	68 c5 7d 10 80       	push   $0x80107dc5
8010738e:	e8 ed 90 ff ff       	call   80100480 <panic>
80107393:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
80107398:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010739f:	00 

801073a0 <loaduvm>:
{
801073a0:	55                   	push   %ebp
801073a1:	89 e5                	mov    %esp,%ebp
801073a3:	57                   	push   %edi
801073a4:	56                   	push   %esi
801073a5:	53                   	push   %ebx
801073a6:	83 ec 0c             	sub    $0xc,%esp
  if((uint) addr % PGSIZE != 0)
801073a9:	8b 75 0c             	mov    0xc(%ebp),%esi
{
801073ac:	8b 7d 18             	mov    0x18(%ebp),%edi
  if((uint) addr % PGSIZE != 0)
801073af:	81 e6 ff 0f 00 00    	and    $0xfff,%esi
801073b5:	0f 85 a2 00 00 00    	jne    8010745d <loaduvm+0xbd>
  for(i = 0; i < sz; i += PGSIZE){
801073bb:	85 ff                	test   %edi,%edi
801073bd:	74 7d                	je     8010743c <loaduvm+0x9c>
801073bf:	90                   	nop
  pde = &pgdir[PDX(va)];
801073c0:	8b 45 0c             	mov    0xc(%ebp),%eax
  if(*pde & PTE_P){
801073c3:	8b 55 08             	mov    0x8(%ebp),%edx
801073c6:	01 f0                	add    %esi,%eax
  pde = &pgdir[PDX(va)];
801073c8:	89 c1                	mov    %eax,%ecx
801073ca:	c1 e9 16             	shr    $0x16,%ecx
  if(*pde & PTE_P){
801073cd:	8b 0c 8a             	mov    (%edx,%ecx,4),%ecx
801073d0:	f6 c1 01             	test   $0x1,%cl
801073d3:	75 13                	jne    801073e8 <loaduvm+0x48>
      panic("loaduvm: address should exist");
801073d5:	83 ec 0c             	sub    $0xc,%esp
801073d8:	68 df 7d 10 80       	push   $0x80107ddf
801073dd:	e8 9e 90 ff ff       	call   80100480 <panic>
801073e2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  return &pgtab[PTX(va)];
801073e8:	c1 e8 0a             	shr    $0xa,%eax
    pgtab = (pte_t*)P2V(PTE_ADDR(*pde));
801073eb:	81 e1 00 f0 ff ff    	and    $0xfffff000,%ecx
  return &pgtab[PTX(va)];
801073f1:	25 fc 0f 00 00       	and    $0xffc,%eax
801073f6:	8d 8c 01 00 00 00 80 	lea    -0x80000000(%ecx,%eax,1),%ecx
    if((pte = walkpgdir(pgdir, addr+i, 0)) == 0)
801073fd:	85 c9                	test   %ecx,%ecx
801073ff:	74 d4                	je     801073d5 <loaduvm+0x35>
    if(sz - i < PGSIZE)
80107401:	89 fb                	mov    %edi,%ebx
80107403:	b8 00 10 00 00       	mov    $0x1000,%eax
80107408:	29 f3                	sub    %esi,%ebx
8010740a:	39 c3                	cmp    %eax,%ebx
8010740c:	0f 47 d8             	cmova  %eax,%ebx
    if(readi(ip, P2V(pa), offset+i, n) != n)
8010740f:	53                   	push   %ebx
80107410:	8b 45 14             	mov    0x14(%ebp),%eax
80107413:	01 f0                	add    %esi,%eax
80107415:	50                   	push   %eax
    pa = PTE_ADDR(*pte);
80107416:	8b 01                	mov    (%ecx),%eax
80107418:	25 00 f0 ff ff       	and    $0xfffff000,%eax
    if(readi(ip, P2V(pa), offset+i, n) != n)
8010741d:	05 00 00 00 80       	add    $0x80000000,%eax
80107422:	50                   	push   %eax
80107423:	ff 75 10             	push   0x10(%ebp)
80107426:	e8 c5 ac ff ff       	call   801020f0 <readi>
8010742b:	83 c4 10             	add    $0x10,%esp
8010742e:	39 d8                	cmp    %ebx,%eax
80107430:	75 1e                	jne    80107450 <loaduvm+0xb0>
  for(i = 0; i < sz; i += PGSIZE){
80107432:	81 c6 00 10 00 00    	add    $0x1000,%esi
80107438:	39 fe                	cmp    %edi,%esi
8010743a:	72 84                	jb     801073c0 <loaduvm+0x20>
}
8010743c:	8d 65 f4             	lea    -0xc(%ebp),%esp
  return 0;
8010743f:	31 c0                	xor    %eax,%eax
}
80107441:	5b                   	pop    %ebx
80107442:	5e                   	pop    %esi
80107443:	5f                   	pop    %edi
80107444:	5d                   	pop    %ebp
80107445:	c3                   	ret
80107446:	66 90                	xchg   %ax,%ax
80107448:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010744f:	00 
80107450:	8d 65 f4             	lea    -0xc(%ebp),%esp
      return -1;
80107453:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
}
80107458:	5b                   	pop    %ebx
80107459:	5e                   	pop    %esi
8010745a:	5f                   	pop    %edi
8010745b:	5d                   	pop    %ebp
8010745c:	c3                   	ret
    panic("loaduvm: addr must be page aligned");
8010745d:	83 ec 0c             	sub    $0xc,%esp
80107460:	68 24 80 10 80       	push   $0x80108024
80107465:	e8 16 90 ff ff       	call   80100480 <panic>
8010746a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

80107470 <allocuvm>:
{
80107470:	55                   	push   %ebp
80107471:	89 e5                	mov    %esp,%ebp
80107473:	57                   	push   %edi
80107474:	56                   	push   %esi
80107475:	53                   	push   %ebx
80107476:	83 ec 1c             	sub    $0x1c,%esp
80107479:	8b 75 10             	mov    0x10(%ebp),%esi
  if(newsz >= KERNBASE)
8010747c:	85 f6                	test   %esi,%esi
8010747e:	0f 88 99 00 00 00    	js     8010751d <allocuvm+0xad>
80107484:	89 f2                	mov    %esi,%edx
  if(newsz < oldsz)
80107486:	3b 75 0c             	cmp    0xc(%ebp),%esi
80107489:	0f 82 a1 00 00 00    	jb     80107530 <allocuvm+0xc0>
  a = PGROUNDUP(oldsz);
8010748f:	8b 45 0c             	mov    0xc(%ebp),%eax
80107492:	05 ff 0f 00 00       	add    $0xfff,%eax
80107497:	25 00 f0 ff ff       	and    $0xfffff000,%eax
8010749c:	89 c7                	mov    %eax,%edi
  for(; a < newsz; a += PGSIZE){
8010749e:	39 f0                	cmp    %esi,%eax
801074a0:	0f 83 8d 00 00 00    	jae    80107533 <allocuvm+0xc3>
801074a6:	89 75 e4             	mov    %esi,-0x1c(%ebp)
801074a9:	eb 45                	jmp    801074f0 <allocuvm+0x80>
801074ab:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
    memset(mem, 0, PGSIZE);
801074b0:	83 ec 04             	sub    $0x4,%esp
801074b3:	68 00 10 00 00       	push   $0x1000
801074b8:	6a 00                	push   $0x0
801074ba:	50                   	push   %eax
801074bb:	e8 a0 d9 ff ff       	call   80104e60 <memset>
    if(mappages(pgdir, (char*)a, PGSIZE, V2P(mem), PTE_W|PTE_U) < 0){
801074c0:	58                   	pop    %eax
801074c1:	8d 83 00 00 00 80    	lea    -0x80000000(%ebx),%eax
801074c7:	5a                   	pop    %edx
801074c8:	6a 06                	push   $0x6
801074ca:	b9 00 10 00 00       	mov    $0x1000,%ecx
801074cf:	89 fa                	mov    %edi,%edx
801074d1:	50                   	push   %eax
801074d2:	8b 45 08             	mov    0x8(%ebp),%eax
801074d5:	e8 b6 fb ff ff       	call   80107090 <mappages>
801074da:	83 c4 10             	add    $0x10,%esp
801074dd:	83 f8 ff             	cmp    $0xffffffff,%eax
801074e0:	74 5e                	je     80107540 <allocuvm+0xd0>
  for(; a < newsz; a += PGSIZE){
801074e2:	81 c7 00 10 00 00    	add    $0x1000,%edi
801074e8:	39 f7                	cmp    %esi,%edi
801074ea:	0f 83 88 00 00 00    	jae    80107578 <allocuvm+0x108>
    mem = kalloc();
801074f0:	e8 1b b8 ff ff       	call   80102d10 <kalloc>
801074f5:	89 c3                	mov    %eax,%ebx
    if(mem == 0){
801074f7:	85 c0                	test   %eax,%eax
801074f9:	75 b5                	jne    801074b0 <allocuvm+0x40>
      cprintf("allocuvm out of memory\n");
801074fb:	83 ec 0c             	sub    $0xc,%esp
801074fe:	68 fd 7d 10 80       	push   $0x80107dfd
80107503:	e8 08 94 ff ff       	call   80100910 <cprintf>
  if(newsz >= oldsz)
80107508:	83 c4 10             	add    $0x10,%esp
8010750b:	3b 75 0c             	cmp    0xc(%ebp),%esi
8010750e:	74 0d                	je     8010751d <allocuvm+0xad>
80107510:	8b 4d 0c             	mov    0xc(%ebp),%ecx
80107513:	8b 45 08             	mov    0x8(%ebp),%eax
80107516:	89 f2                	mov    %esi,%edx
80107518:	e8 a3 fa ff ff       	call   80106fc0 <deallocuvm.part.0>
    return 0;
8010751d:	31 d2                	xor    %edx,%edx
}
8010751f:	8d 65 f4             	lea    -0xc(%ebp),%esp
80107522:	89 d0                	mov    %edx,%eax
80107524:	5b                   	pop    %ebx
80107525:	5e                   	pop    %esi
80107526:	5f                   	pop    %edi
80107527:	5d                   	pop    %ebp
80107528:	c3                   	ret
80107529:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    return oldsz;
80107530:	8b 55 0c             	mov    0xc(%ebp),%edx
}
80107533:	8d 65 f4             	lea    -0xc(%ebp),%esp
80107536:	89 d0                	mov    %edx,%eax
80107538:	5b                   	pop    %ebx
80107539:	5e                   	pop    %esi
8010753a:	5f                   	pop    %edi
8010753b:	5d                   	pop    %ebp
8010753c:	c3                   	ret
8010753d:	8d 76 00             	lea    0x0(%esi),%esi
      cprintf("allocuvm out of memory (2)\n");
80107540:	83 ec 0c             	sub    $0xc,%esp
80107543:	68 15 7e 10 80       	push   $0x80107e15
80107548:	e8 c3 93 ff ff       	call   80100910 <cprintf>
  if(newsz >= oldsz)
8010754d:	83 c4 10             	add    $0x10,%esp
80107550:	3b 75 0c             	cmp    0xc(%ebp),%esi
80107553:	74 0d                	je     80107562 <allocuvm+0xf2>
80107555:	8b 4d 0c             	mov    0xc(%ebp),%ecx
80107558:	8b 45 08             	mov    0x8(%ebp),%eax
8010755b:	89 f2                	mov    %esi,%edx
8010755d:	e8 5e fa ff ff       	call   80106fc0 <deallocuvm.part.0>
      kfree(mem);
80107562:	83 ec 0c             	sub    $0xc,%esp
80107565:	53                   	push   %ebx
80107566:	e8 d5 b5 ff ff       	call   80102b40 <kfree>
      return 0;
8010756b:	83 c4 10             	add    $0x10,%esp
    return 0;
8010756e:	31 d2                	xor    %edx,%edx
80107570:	eb ad                	jmp    8010751f <allocuvm+0xaf>
80107572:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
80107578:	8b 55 e4             	mov    -0x1c(%ebp),%edx
}
8010757b:	8d 65 f4             	lea    -0xc(%ebp),%esp
8010757e:	5b                   	pop    %ebx
8010757f:	5e                   	pop    %esi
80107580:	89 d0                	mov    %edx,%eax
80107582:	5f                   	pop    %edi
80107583:	5d                   	pop    %ebp
80107584:	c3                   	ret
80107585:	8d 76 00             	lea    0x0(%esi),%esi
80107588:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010758f:	00 

80107590 <deallocuvm>:
{
80107590:	55                   	push   %ebp
80107591:	89 e5                	mov    %esp,%ebp
80107593:	8b 55 0c             	mov    0xc(%ebp),%edx
80107596:	8b 4d 10             	mov    0x10(%ebp),%ecx
80107599:	8b 45 08             	mov    0x8(%ebp),%eax
  if(newsz >= oldsz)
8010759c:	39 d1                	cmp    %edx,%ecx
8010759e:	73 10                	jae    801075b0 <deallocuvm+0x20>
}
801075a0:	5d                   	pop    %ebp
801075a1:	e9 1a fa ff ff       	jmp    80106fc0 <deallocuvm.part.0>
801075a6:	66 90                	xchg   %ax,%ax
801075a8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801075af:	00 
801075b0:	89 d0                	mov    %edx,%eax
801075b2:	5d                   	pop    %ebp
801075b3:	c3                   	ret
801075b4:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
801075b8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801075bf:	00 

801075c0 <freevm>:

// Free a page table and all the physical memory pages
// in the user part.
void
freevm(pde_t *pgdir)
{
801075c0:	55                   	push   %ebp
801075c1:	89 e5                	mov    %esp,%ebp
801075c3:	57                   	push   %edi
801075c4:	56                   	push   %esi
801075c5:	53                   	push   %ebx
801075c6:	83 ec 0c             	sub    $0xc,%esp
801075c9:	8b 75 08             	mov    0x8(%ebp),%esi
  uint i;

  if(pgdir == 0)
801075cc:	85 f6                	test   %esi,%esi
801075ce:	74 59                	je     80107629 <freevm+0x69>
  if(newsz >= oldsz)
801075d0:	31 c9                	xor    %ecx,%ecx
801075d2:	ba 00 00 00 80       	mov    $0x80000000,%edx
801075d7:	89 f0                	mov    %esi,%eax
801075d9:	89 f3                	mov    %esi,%ebx
801075db:	e8 e0 f9 ff ff       	call   80106fc0 <deallocuvm.part.0>
    panic("freevm: no pgdir");
  deallocuvm(pgdir, KERNBASE, 0);
  for(i = 0; i < NPDENTRIES; i++){
801075e0:	8d be 00 10 00 00    	lea    0x1000(%esi),%edi
801075e6:	eb 0f                	jmp    801075f7 <freevm+0x37>
801075e8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801075ef:	00 
801075f0:	83 c3 04             	add    $0x4,%ebx
801075f3:	39 fb                	cmp    %edi,%ebx
801075f5:	74 23                	je     8010761a <freevm+0x5a>
    if(pgdir[i] & PTE_P){
801075f7:	8b 03                	mov    (%ebx),%eax
801075f9:	a8 01                	test   $0x1,%al
801075fb:	74 f3                	je     801075f0 <freevm+0x30>
      char * v = P2V(PTE_ADDR(pgdir[i]));
801075fd:	25 00 f0 ff ff       	and    $0xfffff000,%eax
      kfree(v);
80107602:	83 ec 0c             	sub    $0xc,%esp
  for(i = 0; i < NPDENTRIES; i++){
80107605:	83 c3 04             	add    $0x4,%ebx
      char * v = P2V(PTE_ADDR(pgdir[i]));
80107608:	05 00 00 00 80       	add    $0x80000000,%eax
      kfree(v);
8010760d:	50                   	push   %eax
8010760e:	e8 2d b5 ff ff       	call   80102b40 <kfree>
80107613:	83 c4 10             	add    $0x10,%esp
  for(i = 0; i < NPDENTRIES; i++){
80107616:	39 fb                	cmp    %edi,%ebx
80107618:	75 dd                	jne    801075f7 <freevm+0x37>
    }
  }
  kfree((char*)pgdir);
8010761a:	89 75 08             	mov    %esi,0x8(%ebp)
}
8010761d:	8d 65 f4             	lea    -0xc(%ebp),%esp
80107620:	5b                   	pop    %ebx
80107621:	5e                   	pop    %esi
80107622:	5f                   	pop    %edi
80107623:	5d                   	pop    %ebp
  kfree((char*)pgdir);
80107624:	e9 17 b5 ff ff       	jmp    80102b40 <kfree>
    panic("freevm: no pgdir");
80107629:	83 ec 0c             	sub    $0xc,%esp
8010762c:	68 31 7e 10 80       	push   $0x80107e31
80107631:	e8 4a 8e ff ff       	call   80100480 <panic>
80107636:	66 90                	xchg   %ax,%ax
80107638:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010763f:	00 

80107640 <setupkvm>:
{
80107640:	55                   	push   %ebp
80107641:	89 e5                	mov    %esp,%ebp
80107643:	56                   	push   %esi
80107644:	53                   	push   %ebx
  if((pgdir = (pde_t*)kalloc()) == 0)
80107645:	e8 c6 b6 ff ff       	call   80102d10 <kalloc>
8010764a:	85 c0                	test   %eax,%eax
8010764c:	74 5e                	je     801076ac <setupkvm+0x6c>
  memset(pgdir, 0, PGSIZE);
8010764e:	83 ec 04             	sub    $0x4,%esp
80107651:	89 c6                	mov    %eax,%esi
  for(k = kmap; k < &kmap[NELEM(kmap)]; k++)
80107653:	bb 20 b4 10 80       	mov    $0x8010b420,%ebx
  memset(pgdir, 0, PGSIZE);
80107658:	68 00 10 00 00       	push   $0x1000
8010765d:	6a 00                	push   $0x0
8010765f:	50                   	push   %eax
80107660:	e8 fb d7 ff ff       	call   80104e60 <memset>
80107665:	83 c4 10             	add    $0x10,%esp
    if(mappages(pgdir, k->virt, k->phys_end - k->phys_start,
80107668:	8b 43 04             	mov    0x4(%ebx),%eax
8010766b:	83 ec 08             	sub    $0x8,%esp
8010766e:	8b 4b 08             	mov    0x8(%ebx),%ecx
80107671:	8b 13                	mov    (%ebx),%edx
80107673:	ff 73 0c             	push   0xc(%ebx)
80107676:	50                   	push   %eax
80107677:	29 c1                	sub    %eax,%ecx
80107679:	89 f0                	mov    %esi,%eax
8010767b:	e8 10 fa ff ff       	call   80107090 <mappages>
80107680:	83 c4 10             	add    $0x10,%esp
80107683:	83 f8 ff             	cmp    $0xffffffff,%eax
80107686:	74 18                	je     801076a0 <setupkvm+0x60>
  for(k = kmap; k < &kmap[NELEM(kmap)]; k++)
80107688:	83 c3 10             	add    $0x10,%ebx
8010768b:	81 fb 60 b4 10 80    	cmp    $0x8010b460,%ebx
80107691:	75 d5                	jne    80107668 <setupkvm+0x28>
}
80107693:	8d 65 f8             	lea    -0x8(%ebp),%esp
80107696:	89 f0                	mov    %esi,%eax
80107698:	5b                   	pop    %ebx
80107699:	5e                   	pop    %esi
8010769a:	5d                   	pop    %ebp
8010769b:	c3                   	ret
8010769c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
      freevm(pgdir);
801076a0:	83 ec 0c             	sub    $0xc,%esp
801076a3:	56                   	push   %esi
801076a4:	e8 17 ff ff ff       	call   801075c0 <freevm>
      return 0;
801076a9:	83 c4 10             	add    $0x10,%esp
}
801076ac:	8d 65 f8             	lea    -0x8(%ebp),%esp
    return 0;
801076af:	31 f6                	xor    %esi,%esi
}
801076b1:	89 f0                	mov    %esi,%eax
801076b3:	5b                   	pop    %ebx
801076b4:	5e                   	pop    %esi
801076b5:	5d                   	pop    %ebp
801076b6:	c3                   	ret
801076b7:	90                   	nop
801076b8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801076bf:	00 

801076c0 <kvmalloc>:
{
801076c0:	55                   	push   %ebp
801076c1:	89 e5                	mov    %esp,%ebp
801076c3:	83 ec 08             	sub    $0x8,%esp
  kpgdir = setupkvm();
801076c6:	e8 75 ff ff ff       	call   80107640 <setupkvm>
801076cb:	a3 c4 54 11 80       	mov    %eax,0x801154c4
  lcr3(V2P(kpgdir));   // switch to the kernel page table
801076d0:	05 00 00 00 80       	add    $0x80000000,%eax
801076d5:	0f 22 d8             	mov    %eax,%cr3
}
801076d8:	c9                   	leave
801076d9:	c3                   	ret
801076da:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

801076e0 <clearpteu>:

// Clear PTE_U on a page. Used to create an inaccessible
// page beneath the user stack.
void
clearpteu(pde_t *pgdir, char *uva)
{
801076e0:	55                   	push   %ebp
801076e1:	89 e5                	mov    %esp,%ebp
801076e3:	83 ec 08             	sub    $0x8,%esp
801076e6:	8b 45 0c             	mov    0xc(%ebp),%eax
  if(*pde & PTE_P){
801076e9:	8b 55 08             	mov    0x8(%ebp),%edx
  pde = &pgdir[PDX(va)];
801076ec:	89 c1                	mov    %eax,%ecx
801076ee:	c1 e9 16             	shr    $0x16,%ecx
  if(*pde & PTE_P){
801076f1:	8b 14 8a             	mov    (%edx,%ecx,4),%edx
801076f4:	f6 c2 01             	test   $0x1,%dl
801076f7:	75 17                	jne    80107710 <clearpteu+0x30>
  pte_t *pte;

  pte = walkpgdir(pgdir, uva, 0);
  if(pte == 0)
    panic("clearpteu");
801076f9:	83 ec 0c             	sub    $0xc,%esp
801076fc:	68 42 7e 10 80       	push   $0x80107e42
80107701:	e8 7a 8d ff ff       	call   80100480 <panic>
80107706:	66 90                	xchg   %ax,%ax
80107708:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010770f:	00 
  return &pgtab[PTX(va)];
80107710:	c1 e8 0a             	shr    $0xa,%eax
    pgtab = (pte_t*)P2V(PTE_ADDR(*pde));
80107713:	81 e2 00 f0 ff ff    	and    $0xfffff000,%edx
  return &pgtab[PTX(va)];
80107719:	25 fc 0f 00 00       	and    $0xffc,%eax
8010771e:	8d 84 02 00 00 00 80 	lea    -0x80000000(%edx,%eax,1),%eax
  if(pte == 0)
80107725:	85 c0                	test   %eax,%eax
80107727:	74 d0                	je     801076f9 <clearpteu+0x19>
  *pte &= ~PTE_U;
80107729:	83 20 fb             	andl   $0xfffffffb,(%eax)
}
8010772c:	c9                   	leave
8010772d:	c3                   	ret
8010772e:	66 90                	xchg   %ax,%ax

80107730 <copyuvm>:

// Given a parent process's page table, create a copy
// of it for a child.
pde_t*
copyuvm(pde_t *pgdir, uint sz)
{
80107730:	55                   	push   %ebp
80107731:	89 e5                	mov    %esp,%ebp
80107733:	57                   	push   %edi
80107734:	56                   	push   %esi
80107735:	53                   	push   %ebx
80107736:	83 ec 1c             	sub    $0x1c,%esp
  pde_t *d;
  pte_t *pte;
  uint pa, i, flags;
  char *mem;

  if((d = setupkvm()) == 0)
80107739:	e8 02 ff ff ff       	call   80107640 <setupkvm>
8010773e:	85 c0                	test   %eax,%eax
80107740:	0f 84 e1 00 00 00    	je     80107827 <copyuvm+0xf7>
    return 0;
  for(i = 0; i < sz; i += PGSIZE){
80107746:	8b 4d 0c             	mov    0xc(%ebp),%ecx
80107749:	89 c2                	mov    %eax,%edx
8010774b:	85 c9                	test   %ecx,%ecx
8010774d:	0f 84 b5 00 00 00    	je     80107808 <copyuvm+0xd8>
80107753:	89 45 e4             	mov    %eax,-0x1c(%ebp)
80107756:	31 ff                	xor    %edi,%edi
80107758:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010775f:	00 
  if(*pde & PTE_P){
80107760:	8b 4d 08             	mov    0x8(%ebp),%ecx
  pde = &pgdir[PDX(va)];
80107763:	89 f8                	mov    %edi,%eax
80107765:	c1 e8 16             	shr    $0x16,%eax
  if(*pde & PTE_P){
80107768:	8b 04 81             	mov    (%ecx,%eax,4),%eax
8010776b:	a8 01                	test   $0x1,%al
8010776d:	75 11                	jne    80107780 <copyuvm+0x50>
    if((pte = walkpgdir(pgdir, (void *) i, 0)) == 0)
      panic("copyuvm: pte should exist");
8010776f:	83 ec 0c             	sub    $0xc,%esp
80107772:	68 4c 7e 10 80       	push   $0x80107e4c
80107777:	e8 04 8d ff ff       	call   80100480 <panic>
8010777c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
  return &pgtab[PTX(va)];
80107780:	89 fa                	mov    %edi,%edx
    pgtab = (pte_t*)P2V(PTE_ADDR(*pde));
80107782:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  return &pgtab[PTX(va)];
80107787:	c1 ea 0a             	shr    $0xa,%edx
8010778a:	81 e2 fc 0f 00 00    	and    $0xffc,%edx
80107790:	8d 84 10 00 00 00 80 	lea    -0x80000000(%eax,%edx,1),%eax
    if((pte = walkpgdir(pgdir, (void *) i, 0)) == 0)
80107797:	85 c0                	test   %eax,%eax
80107799:	74 d4                	je     8010776f <copyuvm+0x3f>
    if(!(*pte & PTE_P))
8010779b:	8b 30                	mov    (%eax),%esi
8010779d:	f7 c6 01 00 00 00    	test   $0x1,%esi
801077a3:	0f 84 98 00 00 00    	je     80107841 <copyuvm+0x111>
      panic("copyuvm: page not present");
    pa = PTE_ADDR(*pte);
    flags = PTE_FLAGS(*pte);
    if((mem = kalloc()) == 0)
801077a9:	e8 62 b5 ff ff       	call   80102d10 <kalloc>
801077ae:	89 c3                	mov    %eax,%ebx
801077b0:	85 c0                	test   %eax,%eax
801077b2:	74 64                	je     80107818 <copyuvm+0xe8>
    pa = PTE_ADDR(*pte);
801077b4:	89 f0                	mov    %esi,%eax
      goto bad;
    memmove(mem, (char*)P2V(pa), PGSIZE);
801077b6:	83 ec 04             	sub    $0x4,%esp
    flags = PTE_FLAGS(*pte);
801077b9:	81 e6 ff 0f 00 00    	and    $0xfff,%esi
    pa = PTE_ADDR(*pte);
801077bf:	25 00 f0 ff ff       	and    $0xfffff000,%eax
    memmove(mem, (char*)P2V(pa), PGSIZE);
801077c4:	68 00 10 00 00       	push   $0x1000
801077c9:	05 00 00 00 80       	add    $0x80000000,%eax
801077ce:	50                   	push   %eax
801077cf:	53                   	push   %ebx
801077d0:	e8 1b d7 ff ff       	call   80104ef0 <memmove>
    if(mappages(d, (void*)i, PGSIZE, V2P(mem), flags) < 0) {
801077d5:	58                   	pop    %eax
801077d6:	8d 83 00 00 00 80    	lea    -0x80000000(%ebx),%eax
801077dc:	5a                   	pop    %edx
801077dd:	56                   	push   %esi
801077de:	b9 00 10 00 00       	mov    $0x1000,%ecx
801077e3:	89 fa                	mov    %edi,%edx
801077e5:	50                   	push   %eax
801077e6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
801077e9:	e8 a2 f8 ff ff       	call   80107090 <mappages>
801077ee:	83 c4 10             	add    $0x10,%esp
801077f1:	83 f8 ff             	cmp    $0xffffffff,%eax
801077f4:	74 3a                	je     80107830 <copyuvm+0x100>
  for(i = 0; i < sz; i += PGSIZE){
801077f6:	81 c7 00 10 00 00    	add    $0x1000,%edi
801077fc:	3b 7d 0c             	cmp    0xc(%ebp),%edi
801077ff:	0f 82 5b ff ff ff    	jb     80107760 <copyuvm+0x30>
80107805:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  return d;

bad:
  freevm(d);
  return 0;
}
80107808:	8d 65 f4             	lea    -0xc(%ebp),%esp
8010780b:	89 d0                	mov    %edx,%eax
8010780d:	5b                   	pop    %ebx
8010780e:	5e                   	pop    %esi
8010780f:	5f                   	pop    %edi
80107810:	5d                   	pop    %ebp
80107811:	c3                   	ret
80107812:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
80107818:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  freevm(d);
8010781b:	83 ec 0c             	sub    $0xc,%esp
8010781e:	52                   	push   %edx
8010781f:	e8 9c fd ff ff       	call   801075c0 <freevm>
  return 0;
80107824:	83 c4 10             	add    $0x10,%esp
    return 0;
80107827:	31 d2                	xor    %edx,%edx
80107829:	eb dd                	jmp    80107808 <copyuvm+0xd8>
8010782b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
      kfree(mem);
80107830:	83 ec 0c             	sub    $0xc,%esp
80107833:	53                   	push   %ebx
80107834:	e8 07 b3 ff ff       	call   80102b40 <kfree>
      goto bad;
80107839:	8b 55 e4             	mov    -0x1c(%ebp),%edx
8010783c:	83 c4 10             	add    $0x10,%esp
8010783f:	eb da                	jmp    8010781b <copyuvm+0xeb>
      panic("copyuvm: page not present");
80107841:	83 ec 0c             	sub    $0xc,%esp
80107844:	68 66 7e 10 80       	push   $0x80107e66
80107849:	e8 32 8c ff ff       	call   80100480 <panic>
8010784e:	66 90                	xchg   %ax,%ax

80107850 <uva2ka>:

//PAGEBREAK!
// Map user virtual address to kernel address.
char*
uva2ka(pde_t *pgdir, char *uva)
{
80107850:	55                   	push   %ebp
80107851:	89 e5                	mov    %esp,%ebp
80107853:	8b 45 0c             	mov    0xc(%ebp),%eax
  if(*pde & PTE_P){
80107856:	8b 55 08             	mov    0x8(%ebp),%edx
  pde = &pgdir[PDX(va)];
80107859:	89 c1                	mov    %eax,%ecx
8010785b:	c1 e9 16             	shr    $0x16,%ecx
  if(*pde & PTE_P){
8010785e:	8b 14 8a             	mov    (%edx,%ecx,4),%edx
80107861:	f6 c2 01             	test   $0x1,%dl
80107864:	0f 84 f0 00 00 00    	je     8010795a <uva2ka.cold>
  return &pgtab[PTX(va)];
8010786a:	c1 e8 0c             	shr    $0xc,%eax
    pgtab = (pte_t*)P2V(PTE_ADDR(*pde));
8010786d:	81 e2 00 f0 ff ff    	and    $0xfffff000,%edx
  if((*pte & PTE_P) == 0)
    return 0;
  if((*pte & PTE_U) == 0)
    return 0;
  return (char*)P2V(PTE_ADDR(*pte));
}
80107873:	5d                   	pop    %ebp
  return &pgtab[PTX(va)];
80107874:	25 ff 03 00 00       	and    $0x3ff,%eax
  if((*pte & PTE_P) == 0)
80107879:	8b 94 82 00 00 00 80 	mov    -0x80000000(%edx,%eax,4),%edx
  return (char*)P2V(PTE_ADDR(*pte));
80107880:	89 d0                	mov    %edx,%eax
80107882:	f7 d2                	not    %edx
80107884:	25 00 f0 ff ff       	and    $0xfffff000,%eax
80107889:	05 00 00 00 80       	add    $0x80000000,%eax
8010788e:	83 e2 05             	and    $0x5,%edx
80107891:	ba 00 00 00 00       	mov    $0x0,%edx
80107896:	0f 45 c2             	cmovne %edx,%eax
}
80107899:	c3                   	ret
8010789a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

801078a0 <copyout>:
// Copy len bytes from p to user address va in page table pgdir.
// Most useful when pgdir is not the current page table.
// uva2ka ensures this only works for PTE_U pages.
int
copyout(pde_t *pgdir, uint va, void *p, uint len)
{
801078a0:	55                   	push   %ebp
801078a1:	89 e5                	mov    %esp,%ebp
801078a3:	57                   	push   %edi
801078a4:	56                   	push   %esi
801078a5:	53                   	push   %ebx
801078a6:	83 ec 0c             	sub    $0xc,%esp
801078a9:	8b 75 14             	mov    0x14(%ebp),%esi
801078ac:	8b 4d 0c             	mov    0xc(%ebp),%ecx
801078af:	8b 55 10             	mov    0x10(%ebp),%edx
  char *buf, *pa0;
  uint n, va0;

  buf = (char*)p;
  while(len > 0){
801078b2:	85 f6                	test   %esi,%esi
801078b4:	75 49                	jne    801078ff <copyout+0x5f>
801078b6:	e9 95 00 00 00       	jmp    80107950 <copyout+0xb0>
801078bb:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  return (char*)P2V(PTE_ADDR(*pte));
801078c0:	25 00 f0 ff ff       	and    $0xfffff000,%eax
    va0 = (uint)PGROUNDDOWN(va);
    pa0 = uva2ka(pgdir, (char*)va0);
    if(pa0 == 0)
801078c5:	05 00 00 00 80       	add    $0x80000000,%eax
801078ca:	74 6e                	je     8010793a <copyout+0x9a>
      return -1;
    n = PGSIZE - (va - va0);
801078cc:	89 fb                	mov    %edi,%ebx
801078ce:	29 cb                	sub    %ecx,%ebx
801078d0:	81 c3 00 10 00 00    	add    $0x1000,%ebx
    if(n > len)
801078d6:	39 f3                	cmp    %esi,%ebx
801078d8:	0f 47 de             	cmova  %esi,%ebx
      n = len;
    memmove(pa0 + (va - va0), buf, n);
801078db:	29 f9                	sub    %edi,%ecx
801078dd:	83 ec 04             	sub    $0x4,%esp
801078e0:	01 c8                	add    %ecx,%eax
801078e2:	53                   	push   %ebx
801078e3:	52                   	push   %edx
801078e4:	89 55 10             	mov    %edx,0x10(%ebp)
801078e7:	50                   	push   %eax
801078e8:	e8 03 d6 ff ff       	call   80104ef0 <memmove>
    len -= n;
    buf += n;
801078ed:	8b 55 10             	mov    0x10(%ebp),%edx
    va = va0 + PGSIZE;
801078f0:	8d 8f 00 10 00 00    	lea    0x1000(%edi),%ecx
  while(len > 0){
801078f6:	83 c4 10             	add    $0x10,%esp
    buf += n;
801078f9:	01 da                	add    %ebx,%edx
  while(len > 0){
801078fb:	29 de                	sub    %ebx,%esi
801078fd:	74 51                	je     80107950 <copyout+0xb0>
  if(*pde & PTE_P){
801078ff:	8b 5d 08             	mov    0x8(%ebp),%ebx
  pde = &pgdir[PDX(va)];
80107902:	89 c8                	mov    %ecx,%eax
    va0 = (uint)PGROUNDDOWN(va);
80107904:	89 cf                	mov    %ecx,%edi
  pde = &pgdir[PDX(va)];
80107906:	c1 e8 16             	shr    $0x16,%eax
    va0 = (uint)PGROUNDDOWN(va);
80107909:	81 e7 00 f0 ff ff    	and    $0xfffff000,%edi
  if(*pde & PTE_P){
8010790f:	8b 04 83             	mov    (%ebx,%eax,4),%eax
80107912:	a8 01                	test   $0x1,%al
80107914:	0f 84 47 00 00 00    	je     80107961 <copyout.cold>
  return &pgtab[PTX(va)];
8010791a:	89 fb                	mov    %edi,%ebx
    pgtab = (pte_t*)P2V(PTE_ADDR(*pde));
8010791c:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  return &pgtab[PTX(va)];
80107921:	c1 eb 0c             	shr    $0xc,%ebx
80107924:	81 e3 ff 03 00 00    	and    $0x3ff,%ebx
  if((*pte & PTE_P) == 0)
8010792a:	8b 84 98 00 00 00 80 	mov    -0x80000000(%eax,%ebx,4),%eax
  if((*pte & PTE_U) == 0)
80107931:	89 c3                	mov    %eax,%ebx
80107933:	f7 d3                	not    %ebx
80107935:	83 e3 05             	and    $0x5,%ebx
80107938:	74 86                	je     801078c0 <copyout+0x20>
  }
  return 0;
}
8010793a:	8d 65 f4             	lea    -0xc(%ebp),%esp
      return -1;
8010793d:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
}
80107942:	5b                   	pop    %ebx
80107943:	5e                   	pop    %esi
80107944:	5f                   	pop    %edi
80107945:	5d                   	pop    %ebp
80107946:	c3                   	ret
80107947:	90                   	nop
80107948:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010794f:	00 
80107950:	8d 65 f4             	lea    -0xc(%ebp),%esp
  return 0;
80107953:	31 c0                	xor    %eax,%eax
}
80107955:	5b                   	pop    %ebx
80107956:	5e                   	pop    %esi
80107957:	5f                   	pop    %edi
80107958:	5d                   	pop    %ebp
80107959:	c3                   	ret

8010795a <uva2ka.cold>:
  if((*pte & PTE_P) == 0)
8010795a:	a1 00 00 00 00       	mov    0x0,%eax
8010795f:	0f 0b                	ud2

80107961 <copyout.cold>:
80107961:	a1 00 00 00 00       	mov    0x0,%eax
80107966:	0f 0b                	ud2
