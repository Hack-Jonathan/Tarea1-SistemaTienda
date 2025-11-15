
main.o:     file format pe-i386


Disassembly of section .text:

00000000 <_main>:
   0:	55                   	push   %ebp
   1:	89 e5                	mov    %esp,%ebp
   3:	53                   	push   %ebx
   4:	83 e4 f0             	and    $0xfffffff0,%esp
   7:	81 ec b0 02 00 00    	sub    $0x2b0,%esp
   d:	e8 00 00 00 00       	call   12 <_main+0x12>
  12:	c7 84 24 70 02 00 00 	movl   $0x0,0x270(%esp)
  19:	00 00 00 00 
  1d:	c7 84 24 6c 02 00 00 	movl   $0x0,0x26c(%esp)
  24:	00 00 00 00 
  28:	c7 84 24 8c 02 00 00 	movl   $0x0,0x28c(%esp)
  2f:	00 00 00 00 
  33:	c7 84 24 88 02 00 00 	movl   $0x0,0x288(%esp)
  3a:	00 00 00 00 
  3e:	8d 84 24 70 02 00 00 	lea    0x270(%esp),%eax
  45:	89 44 24 04          	mov    %eax,0x4(%esp)
  49:	c7 04 24 00 00 00 00 	movl   $0x0,(%esp)
  50:	e8 00 00 00 00       	call   55 <_main+0x55>
  55:	89 84 24 8c 02 00 00 	mov    %eax,0x28c(%esp)
  5c:	8d 84 24 6c 02 00 00 	lea    0x26c(%esp),%eax
  63:	89 44 24 04          	mov    %eax,0x4(%esp)
  67:	c7 04 24 0f 00 00 00 	movl   $0xf,(%esp)
  6e:	e8 00 00 00 00       	call   73 <_main+0x73>
  73:	89 84 24 88 02 00 00 	mov    %eax,0x288(%esp)
  7a:	83 bc 24 8c 02 00 00 	cmpl   $0x0,0x28c(%esp)
  81:	00 
  82:	74 0a                	je     8e <_main+0x8e>
  84:	83 bc 24 88 02 00 00 	cmpl   $0x0,0x288(%esp)
  8b:	00 
  8c:	75 16                	jne    a4 <_main+0xa4>
  8e:	c7 04 24 1c 00 00 00 	movl   $0x1c,(%esp)
  95:	e8 00 00 00 00       	call   9a <_main+0x9a>
  9a:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  9f:	e9 0a 07 00 00       	jmp    7ae <_main+0x7ae>
  a4:	c7 84 24 ac 02 00 00 	movl   $0x0,0x2ac(%esp)
  ab:	00 00 00 00 
  af:	c7 84 24 a8 02 00 00 	movl   $0x0,0x2a8(%esp)
  b6:	00 00 00 00 
  ba:	c7 04 24 5c 00 00 00 	movl   $0x5c,(%esp)
  c1:	e8 00 00 00 00       	call   c6 <_main+0xc6>
  c6:	e9 b7 00 00 00       	jmp    182 <_main+0x182>
  cb:	c7 04 24 85 00 00 00 	movl   $0x85,(%esp)
  d2:	e8 00 00 00 00       	call   d7 <_main+0xd7>
  d7:	8d 84 24 4e 02 00 00 	lea    0x24e(%esp),%eax
  de:	89 44 24 04          	mov    %eax,0x4(%esp)
  e2:	c7 04 24 8f 00 00 00 	movl   $0x8f,(%esp)
  e9:	e8 00 00 00 00       	call   ee <_main+0xee>
  ee:	c7 04 24 92 00 00 00 	movl   $0x92,(%esp)
  f5:	e8 00 00 00 00       	call   fa <_main+0xfa>
  fa:	8d 84 24 30 02 00 00 	lea    0x230(%esp),%eax
 101:	89 44 24 04          	mov    %eax,0x4(%esp)
 105:	c7 04 24 8f 00 00 00 	movl   $0x8f,(%esp)
 10c:	e8 00 00 00 00       	call   111 <_main+0x111>
 111:	8b 84 24 70 02 00 00 	mov    0x270(%esp),%eax
 118:	8d 94 24 30 02 00 00 	lea    0x230(%esp),%edx
 11f:	89 54 24 0c          	mov    %edx,0xc(%esp)
 123:	8d 94 24 4e 02 00 00 	lea    0x24e(%esp),%edx
 12a:	89 54 24 08          	mov    %edx,0x8(%esp)
 12e:	8b 94 24 8c 02 00 00 	mov    0x28c(%esp),%edx
 135:	89 54 24 04          	mov    %edx,0x4(%esp)
 139:	89 04 24             	mov    %eax,(%esp)
 13c:	e8 00 00 00 00       	call   141 <_main+0x141>
 141:	85 c0                	test   %eax,%eax
 143:	74 19                	je     15e <_main+0x15e>
 145:	c7 84 24 a8 02 00 00 	movl   $0x1,0x2a8(%esp)
 14c:	01 00 00 00 
 150:	c7 04 24 9a 00 00 00 	movl   $0x9a,(%esp)
 157:	e8 00 00 00 00       	call   15c <_main+0x15c>
 15c:	eb 24                	jmp    182 <_main+0x182>
 15e:	83 84 24 ac 02 00 00 	addl   $0x1,0x2ac(%esp)
 165:	01 
 166:	b8 03 00 00 00       	mov    $0x3,%eax
 16b:	2b 84 24 ac 02 00 00 	sub    0x2ac(%esp),%eax
 172:	89 44 24 04          	mov    %eax,0x4(%esp)
 176:	c7 04 24 a8 00 00 00 	movl   $0xa8,(%esp)
 17d:	e8 00 00 00 00       	call   182 <_main+0x182>
 182:	83 bc 24 ac 02 00 00 	cmpl   $0x2,0x2ac(%esp)
 189:	02 
 18a:	7f 0e                	jg     19a <_main+0x19a>
 18c:	83 bc 24 a8 02 00 00 	cmpl   $0x0,0x2a8(%esp)
 193:	00 
 194:	0f 84 31 ff ff ff    	je     cb <_main+0xcb>
 19a:	83 bc 24 a8 02 00 00 	cmpl   $0x0,0x2a8(%esp)
 1a1:	00 
 1a2:	75 34                	jne    1d8 <_main+0x1d8>
 1a4:	c7 04 24 dc 00 00 00 	movl   $0xdc,(%esp)
 1ab:	e8 00 00 00 00       	call   1b0 <_main+0x1b0>
 1b0:	8b 84 24 70 02 00 00 	mov    0x270(%esp),%eax
 1b7:	89 04 24             	mov    %eax,(%esp)
 1ba:	e8 00 00 00 00       	call   1bf <_main+0x1bf>
 1bf:	8b 84 24 6c 02 00 00 	mov    0x26c(%esp),%eax
 1c6:	89 04 24             	mov    %eax,(%esp)
 1c9:	e8 00 00 00 00       	call   1ce <_main+0x1ce>
 1ce:	b8 00 00 00 00       	mov    $0x0,%eax
 1d3:	e9 d6 05 00 00       	jmp    7ae <_main+0x7ae>
 1d8:	c6 84 24 2f 02 00 00 	movb   $0x73,0x22f(%esp)
 1df:	73 
 1e0:	e9 7a 05 00 00       	jmp    75f <_main+0x75f>
 1e5:	c7 04 24 17 01 00 00 	movl   $0x117,(%esp)
 1ec:	e8 00 00 00 00       	call   1f1 <_main+0x1f1>
 1f1:	89 84 24 84 02 00 00 	mov    %eax,0x284(%esp)
 1f8:	c7 04 24 00 00 00 00 	movl   $0x0,(%esp)
 1ff:	e8 00 00 00 00       	call   204 <_main+0x204>
 204:	89 84 24 20 02 00 00 	mov    %eax,0x220(%esp)
 20b:	8d 84 24 20 02 00 00 	lea    0x220(%esp),%eax
 212:	89 04 24             	mov    %eax,(%esp)
 215:	e8 00 00 00 00       	call   21a <_main+0x21a>
 21a:	8b 10                	mov    (%eax),%edx
 21c:	89 54 24 4c          	mov    %edx,0x4c(%esp)
 220:	8b 50 04             	mov    0x4(%eax),%edx
 223:	89 54 24 50          	mov    %edx,0x50(%esp)
 227:	8b 50 08             	mov    0x8(%eax),%edx
 22a:	89 54 24 54          	mov    %edx,0x54(%esp)
 22e:	8b 50 0c             	mov    0xc(%eax),%edx
 231:	89 54 24 58          	mov    %edx,0x58(%esp)
 235:	8b 50 10             	mov    0x10(%eax),%edx
 238:	89 54 24 5c          	mov    %edx,0x5c(%esp)
 23c:	8b 50 14             	mov    0x14(%eax),%edx
 23f:	89 54 24 60          	mov    %edx,0x60(%esp)
 243:	8b 50 18             	mov    0x18(%eax),%edx
 246:	89 54 24 64          	mov    %edx,0x64(%esp)
 24a:	8b 50 1c             	mov    0x1c(%eax),%edx
 24d:	89 54 24 68          	mov    %edx,0x68(%esp)
 251:	8b 40 20             	mov    0x20(%eax),%eax
 254:	89 44 24 6c          	mov    %eax,0x6c(%esp)
 258:	8b 44 24 58          	mov    0x58(%esp),%eax
 25c:	8b 54 24 5c          	mov    0x5c(%esp),%edx
 260:	8d 4a 01             	lea    0x1(%edx),%ecx
 263:	8b 54 24 60          	mov    0x60(%esp),%edx
 267:	81 c2 6c 07 00 00    	add    $0x76c,%edx
 26d:	89 44 24 10          	mov    %eax,0x10(%esp)
 271:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
 275:	89 54 24 08          	mov    %edx,0x8(%esp)
 279:	c7 44 24 04 22 01 00 	movl   $0x122,0x4(%esp)
 280:	00 
 281:	8d 84 24 24 02 00 00 	lea    0x224(%esp),%eax
 288:	89 04 24             	mov    %eax,(%esp)
 28b:	e8 00 00 00 00       	call   290 <_main+0x290>
 290:	c7 04 24 2f 01 00 00 	movl   $0x12f,(%esp)
 297:	e8 00 00 00 00       	call   29c <_main+0x29c>
 29c:	8b 84 24 84 02 00 00 	mov    0x284(%esp),%eax
 2a3:	89 44 24 04          	mov    %eax,0x4(%esp)
 2a7:	c7 04 24 4b 01 00 00 	movl   $0x14b,(%esp)
 2ae:	e8 00 00 00 00       	call   2b3 <_main+0x2b3>
 2b3:	8d 84 24 24 02 00 00 	lea    0x224(%esp),%eax
 2ba:	89 44 24 04          	mov    %eax,0x4(%esp)
 2be:	c7 04 24 5c 01 00 00 	movl   $0x15c,(%esp)
 2c5:	e8 00 00 00 00       	call   2ca <_main+0x2ca>
 2ca:	c7 84 24 a4 02 00 00 	movl   $0x0,0x2a4(%esp)
 2d1:	00 00 00 00 
 2d5:	c6 84 24 1f 02 00 00 	movb   $0x73,0x21f(%esp)
 2dc:	73 
 2dd:	d9 ee                	fldz   
 2df:	dd 9c 24 98 02 00 00 	fstpl  0x298(%esp)
 2e6:	e9 55 01 00 00       	jmp    440 <_main+0x440>
 2eb:	c7 84 24 04 02 00 00 	movl   $0x0,0x204(%esp)
 2f2:	00 00 00 00 
 2f6:	c7 04 24 67 01 00 00 	movl   $0x167,(%esp)
 2fd:	e8 00 00 00 00       	call   302 <_main+0x302>
 302:	8d 84 24 0b 02 00 00 	lea    0x20b(%esp),%eax
 309:	89 44 24 04          	mov    %eax,0x4(%esp)
 30d:	c7 04 24 8f 00 00 00 	movl   $0x8f,(%esp)
 314:	e8 00 00 00 00       	call   319 <_main+0x319>
 319:	8b 84 24 6c 02 00 00 	mov    0x26c(%esp),%eax
 320:	8d 94 24 0b 02 00 00 	lea    0x20b(%esp),%edx
 327:	89 54 24 08          	mov    %edx,0x8(%esp)
 32b:	8b 94 24 88 02 00 00 	mov    0x288(%esp),%edx
 332:	89 54 24 04          	mov    %edx,0x4(%esp)
 336:	89 04 24             	mov    %eax,(%esp)
 339:	e8 00 00 00 00       	call   33e <_main+0x33e>
 33e:	89 84 24 80 02 00 00 	mov    %eax,0x280(%esp)
 345:	83 bc 24 80 02 00 00 	cmpl   $0x0,0x280(%esp)
 34c:	00 
 34d:	75 11                	jne    360 <_main+0x360>
 34f:	c7 04 24 85 01 00 00 	movl   $0x185,(%esp)
 356:	e8 00 00 00 00       	call   35b <_main+0x35b>
 35b:	e9 e0 00 00 00       	jmp    440 <_main+0x440>
 360:	8b 84 24 80 02 00 00 	mov    0x280(%esp),%eax
 367:	83 c0 14             	add    $0x14,%eax
 36a:	89 44 24 04          	mov    %eax,0x4(%esp)
 36e:	c7 04 24 a0 01 00 00 	movl   $0x1a0,(%esp)
 375:	e8 00 00 00 00       	call   37a <_main+0x37a>
 37a:	8b 84 24 80 02 00 00 	mov    0x280(%esp),%eax
 381:	8b 40 78             	mov    0x78(%eax),%eax
 384:	89 44 24 04          	mov    %eax,0x4(%esp)
 388:	c7 04 24 ae 01 00 00 	movl   $0x1ae,(%esp)
 38f:	e8 00 00 00 00       	call   394 <_main+0x394>
 394:	c7 04 24 bf 01 00 00 	movl   $0x1bf,(%esp)
 39b:	e8 00 00 00 00       	call   3a0 <_main+0x3a0>
 3a0:	8d 84 24 04 02 00 00 	lea    0x204(%esp),%eax
 3a7:	89 44 24 04          	mov    %eax,0x4(%esp)
 3ab:	c7 04 24 d3 01 00 00 	movl   $0x1d3,(%esp)
 3b2:	e8 00 00 00 00       	call   3b7 <_main+0x3b7>
 3b7:	8b 84 24 04 02 00 00 	mov    0x204(%esp),%eax
 3be:	85 c0                	test   %eax,%eax
 3c0:	7e 15                	jle    3d7 <_main+0x3d7>
 3c2:	8b 84 24 80 02 00 00 	mov    0x280(%esp),%eax
 3c9:	8b 50 78             	mov    0x78(%eax),%edx
 3cc:	8b 84 24 04 02 00 00 	mov    0x204(%esp),%eax
 3d3:	39 c2                	cmp    %eax,%edx
 3d5:	7d 0e                	jge    3e5 <_main+0x3e5>
 3d7:	c7 04 24 d8 01 00 00 	movl   $0x1d8,(%esp)
 3de:	e8 00 00 00 00       	call   3e3 <_main+0x3e3>
 3e3:	eb 5b                	jmp    440 <_main+0x440>
 3e5:	8b 84 24 a4 02 00 00 	mov    0x2a4(%esp),%eax
 3ec:	8b 94 24 80 02 00 00 	mov    0x280(%esp),%edx
 3f3:	89 54 c4 70          	mov    %edx,0x70(%esp,%eax,8)
 3f7:	8b 94 24 04 02 00 00 	mov    0x204(%esp),%edx
 3fe:	8b 84 24 a4 02 00 00 	mov    0x2a4(%esp),%eax
 405:	89 54 c4 74          	mov    %edx,0x74(%esp,%eax,8)
 409:	83 84 24 a4 02 00 00 	addl   $0x1,0x2a4(%esp)
 410:	01 
 411:	c7 04 24 14 02 00 00 	movl   $0x214,(%esp)
 418:	e8 00 00 00 00       	call   41d <_main+0x41d>
 41d:	c7 04 24 38 02 00 00 	movl   $0x238,(%esp)
 424:	e8 00 00 00 00       	call   429 <_main+0x429>
 429:	8d 84 24 1f 02 00 00 	lea    0x21f(%esp),%eax
 430:	89 44 24 04          	mov    %eax,0x4(%esp)
 434:	c7 04 24 5f 02 00 00 	movl   $0x25f,(%esp)
 43b:	e8 00 00 00 00       	call   440 <_main+0x440>
 440:	0f b6 84 24 1f 02 00 	movzbl 0x21f(%esp),%eax
 447:	00 
 448:	3c 73                	cmp    $0x73,%al
 44a:	0f 84 9b fe ff ff    	je     2eb <_main+0x2eb>
 450:	0f b6 84 24 1f 02 00 	movzbl 0x21f(%esp),%eax
 457:	00 
 458:	3c 53                	cmp    $0x53,%al
 45a:	0f 84 8b fe ff ff    	je     2eb <_main+0x2eb>
 460:	83 bc 24 a4 02 00 00 	cmpl   $0x0,0x2a4(%esp)
 467:	00 
 468:	0f 8e c2 02 00 00    	jle    730 <_main+0x730>
 46e:	8b 84 24 84 02 00 00 	mov    0x284(%esp),%eax
 475:	89 44 24 04          	mov    %eax,0x4(%esp)
 479:	c7 04 24 64 02 00 00 	movl   $0x264,(%esp)
 480:	e8 00 00 00 00       	call   485 <_main+0x485>
 485:	c7 04 24 8c 02 00 00 	movl   $0x28c,(%esp)
 48c:	e8 00 00 00 00       	call   491 <_main+0x491>
 491:	c7 04 24 b0 02 00 00 	movl   $0x2b0,(%esp)
 498:	e8 00 00 00 00       	call   49d <_main+0x49d>
 49d:	d9 ee                	fldz   
 49f:	dd 9c 24 98 02 00 00 	fstpl  0x298(%esp)
 4a6:	c7 84 24 94 02 00 00 	movl   $0x0,0x294(%esp)
 4ad:	00 00 00 00 
 4b1:	e9 97 00 00 00       	jmp    54d <_main+0x54d>
 4b6:	8b 84 24 94 02 00 00 	mov    0x294(%esp),%eax
 4bd:	8b 44 c4 70          	mov    0x70(%esp,%eax,8),%eax
 4c1:	dd 80 88 00 00 00    	fldl   0x88(%eax)
 4c7:	8b 84 24 94 02 00 00 	mov    0x294(%esp),%eax
 4ce:	8b 44 c4 74          	mov    0x74(%esp,%eax,8),%eax
 4d2:	89 44 24 3c          	mov    %eax,0x3c(%esp)
 4d6:	db 44 24 3c          	fildl  0x3c(%esp)
 4da:	de c9                	fmulp  %st,%st(1)
 4dc:	dd 9c 24 78 02 00 00 	fstpl  0x278(%esp)
 4e3:	8b 84 24 94 02 00 00 	mov    0x294(%esp),%eax
 4ea:	8b 44 c4 70          	mov    0x70(%esp,%eax,8),%eax
 4ee:	dd 80 88 00 00 00    	fldl   0x88(%eax)
 4f4:	8b 84 24 94 02 00 00 	mov    0x294(%esp),%eax
 4fb:	8b 44 c4 70          	mov    0x70(%esp,%eax,8),%eax
 4ff:	8d 50 14             	lea    0x14(%eax),%edx
 502:	8b 84 24 94 02 00 00 	mov    0x294(%esp),%eax
 509:	8b 44 c4 74          	mov    0x74(%esp,%eax,8),%eax
 50d:	dd 84 24 78 02 00 00 	fldl   0x278(%esp)
 514:	dd 5c 24 14          	fstpl  0x14(%esp)
 518:	dd 5c 24 0c          	fstpl  0xc(%esp)
 51c:	89 54 24 08          	mov    %edx,0x8(%esp)
 520:	89 44 24 04          	mov    %eax,0x4(%esp)
 524:	c7 04 24 eb 02 00 00 	movl   $0x2eb,(%esp)
 52b:	e8 00 00 00 00       	call   530 <_main+0x530>
 530:	dd 84 24 98 02 00 00 	fldl   0x298(%esp)
 537:	dc 84 24 78 02 00 00 	faddl  0x278(%esp)
 53e:	dd 9c 24 98 02 00 00 	fstpl  0x298(%esp)
 545:	83 84 24 94 02 00 00 	addl   $0x1,0x294(%esp)
 54c:	01 
 54d:	8b 84 24 94 02 00 00 	mov    0x294(%esp),%eax
 554:	3b 84 24 a4 02 00 00 	cmp    0x2a4(%esp),%eax
 55b:	0f 8c 55 ff ff ff    	jl     4b6 <_main+0x4b6>
 561:	c7 04 24 b0 02 00 00 	movl   $0x2b0,(%esp)
 568:	e8 00 00 00 00       	call   56d <_main+0x56d>
 56d:	dd 84 24 98 02 00 00 	fldl   0x298(%esp)
 574:	dd 5c 24 04          	fstpl  0x4(%esp)
 578:	c7 04 24 00 03 00 00 	movl   $0x300,(%esp)
 57f:	e8 00 00 00 00       	call   584 <_main+0x584>
 584:	c6 84 24 03 02 00 00 	movb   $0x6e,0x203(%esp)
 58b:	6e 
 58c:	c7 04 24 15 03 00 00 	movl   $0x315,(%esp)
 593:	e8 00 00 00 00       	call   598 <_main+0x598>
 598:	8d 84 24 03 02 00 00 	lea    0x203(%esp),%eax
 59f:	89 44 24 04          	mov    %eax,0x4(%esp)
 5a3:	c7 04 24 5f 02 00 00 	movl   $0x25f,(%esp)
 5aa:	e8 00 00 00 00       	call   5af <_main+0x5af>
 5af:	0f b6 84 24 03 02 00 	movzbl 0x203(%esp),%eax
 5b6:	00 
 5b7:	3c 73                	cmp    $0x73,%al
 5b9:	74 10                	je     5cb <_main+0x5cb>
 5bb:	0f b6 84 24 03 02 00 	movzbl 0x203(%esp),%eax
 5c2:	00 
 5c3:	3c 53                	cmp    $0x53,%al
 5c5:	0f 85 57 01 00 00    	jne    722 <_main+0x722>
 5cb:	c7 44 24 04 33 03 00 	movl   $0x333,0x4(%esp)
 5d2:	00 
 5d3:	c7 04 24 17 01 00 00 	movl   $0x117,(%esp)
 5da:	e8 00 00 00 00       	call   5df <_main+0x5df>
 5df:	89 84 24 74 02 00 00 	mov    %eax,0x274(%esp)
 5e6:	83 bc 24 74 02 00 00 	cmpl   $0x0,0x274(%esp)
 5ed:	00 
 5ee:	75 11                	jne    601 <_main+0x601>
 5f0:	c7 04 24 35 03 00 00 	movl   $0x335,(%esp)
 5f7:	e8 00 00 00 00       	call   5fc <_main+0x5fc>
 5fc:	e9 3b 01 00 00       	jmp    73c <_main+0x73c>
 601:	c7 84 24 90 02 00 00 	movl   $0x0,0x290(%esp)
 608:	00 00 00 00 
 60c:	e9 be 00 00 00       	jmp    6cf <_main+0x6cf>
 611:	8b 84 24 90 02 00 00 	mov    0x290(%esp),%eax
 618:	8b 44 c4 70          	mov    0x70(%esp,%eax,8),%eax
 61c:	8b 94 24 90 02 00 00 	mov    0x290(%esp),%edx
 623:	8b 54 d4 70          	mov    0x70(%esp,%edx,8),%edx
 627:	8b 4a 78             	mov    0x78(%edx),%ecx
 62a:	8b 94 24 90 02 00 00 	mov    0x290(%esp),%edx
 631:	8b 54 d4 74          	mov    0x74(%esp,%edx,8),%edx
 635:	29 d1                	sub    %edx,%ecx
 637:	89 ca                	mov    %ecx,%edx
 639:	89 50 78             	mov    %edx,0x78(%eax)
 63c:	8b 84 24 90 02 00 00 	mov    0x290(%esp),%eax
 643:	8b 44 c4 70          	mov    0x70(%esp,%eax,8),%eax
 647:	dd 80 88 00 00 00    	fldl   0x88(%eax)
 64d:	8b 84 24 90 02 00 00 	mov    0x290(%esp),%eax
 654:	8b 44 c4 70          	mov    0x70(%esp,%eax,8),%eax
 658:	dd 80 80 00 00 00    	fldl   0x80(%eax)
 65e:	d9 c9                	fxch   %st(1)
 660:	8b 84 24 90 02 00 00 	mov    0x290(%esp),%eax
 667:	8b 44 c4 74          	mov    0x74(%esp,%eax,8),%eax
 66b:	8b 94 24 90 02 00 00 	mov    0x290(%esp),%edx
 672:	8b 54 d4 70          	mov    0x70(%esp,%edx,8),%edx
 676:	8d 4a 14             	lea    0x14(%edx),%ecx
 679:	8b 94 24 90 02 00 00 	mov    0x290(%esp),%edx
 680:	8b 54 d4 70          	mov    0x70(%esp,%edx,8),%edx
 684:	89 d3                	mov    %edx,%ebx
 686:	8d 94 24 24 02 00 00 	lea    0x224(%esp),%edx
 68d:	89 54 24 28          	mov    %edx,0x28(%esp)
 691:	dd 5c 24 20          	fstpl  0x20(%esp)
 695:	dd 5c 24 18          	fstpl  0x18(%esp)
 699:	89 44 24 14          	mov    %eax,0x14(%esp)
 69d:	89 4c 24 10          	mov    %ecx,0x10(%esp)
 6a1:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
 6a5:	8b 84 24 84 02 00 00 	mov    0x284(%esp),%eax
 6ac:	89 44 24 08          	mov    %eax,0x8(%esp)
 6b0:	c7 44 24 04 4f 03 00 	movl   $0x34f,0x4(%esp)
 6b7:	00 
 6b8:	8b 84 24 74 02 00 00 	mov    0x274(%esp),%eax
 6bf:	89 04 24             	mov    %eax,(%esp)
 6c2:	e8 00 00 00 00       	call   6c7 <_main+0x6c7>
 6c7:	83 84 24 90 02 00 00 	addl   $0x1,0x290(%esp)
 6ce:	01 
 6cf:	8b 84 24 90 02 00 00 	mov    0x290(%esp),%eax
 6d6:	3b 84 24 a4 02 00 00 	cmp    0x2a4(%esp),%eax
 6dd:	0f 8c 2e ff ff ff    	jl     611 <_main+0x611>
 6e3:	8b 84 24 74 02 00 00 	mov    0x274(%esp),%eax
 6ea:	89 04 24             	mov    %eax,(%esp)
 6ed:	e8 00 00 00 00       	call   6f2 <_main+0x6f2>
 6f2:	8b 84 24 6c 02 00 00 	mov    0x26c(%esp),%eax
 6f9:	8b 94 24 88 02 00 00 	mov    0x288(%esp),%edx
 700:	89 54 24 08          	mov    %edx,0x8(%esp)
 704:	89 44 24 04          	mov    %eax,0x4(%esp)
 708:	c7 04 24 0f 00 00 00 	movl   $0xf,(%esp)
 70f:	e8 00 00 00 00       	call   714 <_main+0x714>
 714:	c7 04 24 6c 03 00 00 	movl   $0x36c,(%esp)
 71b:	e8 00 00 00 00       	call   720 <_main+0x720>
 720:	eb 1a                	jmp    73c <_main+0x73c>
 722:	c7 04 24 a3 03 00 00 	movl   $0x3a3,(%esp)
 729:	e8 00 00 00 00       	call   72e <_main+0x72e>
 72e:	eb 0c                	jmp    73c <_main+0x73c>
 730:	c7 04 24 b4 03 00 00 	movl   $0x3b4,(%esp)
 737:	e8 00 00 00 00       	call   73c <_main+0x73c>
 73c:	c7 04 24 e0 03 00 00 	movl   $0x3e0,(%esp)
 743:	e8 00 00 00 00       	call   748 <_main+0x748>
 748:	8d 84 24 2f 02 00 00 	lea    0x22f(%esp),%eax
 74f:	89 44 24 04          	mov    %eax,0x4(%esp)
 753:	c7 04 24 5f 02 00 00 	movl   $0x25f,(%esp)
 75a:	e8 00 00 00 00       	call   75f <_main+0x75f>
 75f:	0f b6 84 24 2f 02 00 	movzbl 0x22f(%esp),%eax
 766:	00 
 767:	3c 73                	cmp    $0x73,%al
 769:	0f 84 76 fa ff ff    	je     1e5 <_main+0x1e5>
 76f:	0f b6 84 24 2f 02 00 	movzbl 0x22f(%esp),%eax
 776:	00 
 777:	3c 53                	cmp    $0x53,%al
 779:	0f 84 66 fa ff ff    	je     1e5 <_main+0x1e5>
 77f:	c7 04 24 0c 04 00 00 	movl   $0x40c,(%esp)
 786:	e8 00 00 00 00       	call   78b <_main+0x78b>
 78b:	8b 84 24 70 02 00 00 	mov    0x270(%esp),%eax
 792:	89 04 24             	mov    %eax,(%esp)
 795:	e8 00 00 00 00       	call   79a <_main+0x79a>
 79a:	8b 84 24 6c 02 00 00 	mov    0x26c(%esp),%eax
 7a1:	89 04 24             	mov    %eax,(%esp)
 7a4:	e8 00 00 00 00       	call   7a9 <_main+0x7a9>
 7a9:	b8 00 00 00 00       	mov    $0x0,%eax
 7ae:	8b 5d fc             	mov    -0x4(%ebp),%ebx
 7b1:	c9                   	leave  
 7b2:	c3                   	ret    
 7b3:	90                   	nop
