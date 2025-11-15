	.file	"productos.c"
	.section .rdata,"dr"
LC0:
	.ascii "r\0"
LC1:
	.ascii "Error al abrir producto.txt\0"
	.align 4
LC2:
	.ascii "Error al reservar memoria para productos\0"
LC3:
	.ascii "%[^,],%[^,],%d,%lf,%lf\12\0"
	.text
	.globl	_cargar_productos
	.def	_cargar_productos;	.scl	2;	.type	32;	.endef
_cargar_productos:
LFB17:
	.cfi_startproc
	pushl	%ebp
	.cfi_def_cfa_offset 8
	.cfi_offset 5, -8
	movl	%esp, %ebp
	.cfi_def_cfa_register 5
	pushl	%edi
	pushl	%esi
	pushl	%ebx
	subl	$332, %esp
	.cfi_offset 7, -12
	.cfi_offset 6, -16
	.cfi_offset 3, -20
	movl	$LC0, 4(%esp)
	movl	8(%ebp), %eax
	movl	%eax, (%esp)
	call	_fopen
	movl	%eax, -36(%ebp)
	cmpl	$0, -36(%ebp)
	jne	L2
	movl	$LC1, (%esp)
	call	_perror
	movl	$0, %eax
	jmp	L10
L2:
	movl	$0, -28(%ebp)
	jmp	L4
L5:
	addl	$1, -28(%ebp)
L4:
	movl	-36(%ebp), %eax
	movl	%eax, 8(%esp)
	movl	$256, 4(%esp)
	leal	-292(%ebp), %eax
	movl	%eax, (%esp)
	call	_fgets
	testl	%eax, %eax
	jne	L5
	movl	-28(%ebp), %edx
	movl	%edx, %eax
	sall	$3, %eax
	addl	%edx, %eax
	sall	$4, %eax
	movl	%eax, (%esp)
	call	_malloc
	movl	%eax, %edx
	movl	12(%ebp), %eax
	movl	%edx, (%eax)
	movl	12(%ebp), %eax
	movl	(%eax), %eax
	testl	%eax, %eax
	jne	L6
	movl	$LC2, (%esp)
	call	_puts
	movl	-36(%ebp), %eax
	movl	%eax, (%esp)
	call	_fclose
	movl	$0, %eax
	jmp	L10
L6:
	movl	-36(%ebp), %eax
	movl	%eax, (%esp)
	call	_rewind
	movl	$0, -32(%ebp)
	jmp	L7
L9:
	addl	$1, -32(%ebp)
L7:
	movl	-32(%ebp), %eax
	cmpl	-28(%ebp), %eax
	jge	L8
	movl	12(%ebp), %eax
	movl	(%eax), %ecx
	movl	-32(%ebp), %edx
	movl	%edx, %eax
	sall	$3, %eax
	addl	%edx, %eax
	sall	$4, %eax
	addl	%ecx, %eax
	leal	136(%eax), %edi
	movl	12(%ebp), %eax
	movl	(%eax), %ecx
	movl	-32(%ebp), %edx
	movl	%edx, %eax
	sall	$3, %eax
	addl	%edx, %eax
	sall	$4, %eax
	addl	%ecx, %eax
	leal	128(%eax), %esi
	movl	12(%ebp), %eax
	movl	(%eax), %ecx
	movl	-32(%ebp), %edx
	movl	%edx, %eax
	sall	$3, %eax
	addl	%edx, %eax
	sall	$4, %eax
	addl	%ecx, %eax
	leal	120(%eax), %ebx
	movl	12(%ebp), %eax
	movl	(%eax), %ecx
	movl	-32(%ebp), %edx
	movl	%edx, %eax
	sall	$3, %eax
	addl	%edx, %eax
	sall	$4, %eax
	addl	%ecx, %eax
	leal	20(%eax), %ecx
	movl	12(%ebp), %eax
	movl	(%eax), %eax
	movl	%eax, -300(%ebp)
	movl	-32(%ebp), %edx
	movl	%edx, %eax
	sall	$3, %eax
	addl	%edx, %eax
	sall	$4, %eax
	addl	-300(%ebp), %eax
	movl	%edi, 24(%esp)
	movl	%esi, 20(%esp)
	movl	%ebx, 16(%esp)
	movl	%ecx, 12(%esp)
	movl	%eax, 8(%esp)
	movl	$LC3, 4(%esp)
	movl	-36(%ebp), %eax
	movl	%eax, (%esp)
	call	_fscanf
	cmpl	$5, %eax
	je	L9
L8:
	movl	-36(%ebp), %eax
	movl	%eax, (%esp)
	call	_fclose
	movl	-28(%ebp), %eax
L10:
	addl	$332, %esp
	popl	%ebx
	.cfi_restore 3
	popl	%esi
	.cfi_restore 6
	popl	%edi
	.cfi_restore 7
	popl	%ebp
	.cfi_restore 5
	.cfi_def_cfa 4, 4
	ret
	.cfi_endproc
LFE17:
	.section .rdata,"dr"
LC4:
	.ascii "w\0"
	.align 4
LC5:
	.ascii "Error al guardar en producto.txt\0"
LC6:
	.ascii "%s,%s,%d,%.2f,%.2f\12\0"
	.text
	.globl	_guardar_productos
	.def	_guardar_productos;	.scl	2;	.type	32;	.endef
_guardar_productos:
LFB18:
	.cfi_startproc
	pushl	%ebp
	.cfi_def_cfa_offset 8
	.cfi_offset 5, -8
	movl	%esp, %ebp
	.cfi_def_cfa_register 5
	pushl	%ebx
	subl	$68, %esp
	.cfi_offset 3, -12
	movl	$LC4, 4(%esp)
	movl	8(%ebp), %eax
	movl	%eax, (%esp)
	call	_fopen
	movl	%eax, -16(%ebp)
	cmpl	$0, -16(%ebp)
	jne	L12
	movl	$LC5, (%esp)
	call	_perror
	jmp	L11
L12:
	movl	$0, -12(%ebp)
	jmp	L14
L15:
	movl	-12(%ebp), %edx
	movl	%edx, %eax
	sall	$3, %eax
	addl	%edx, %eax
	sall	$4, %eax
	movl	%eax, %edx
	movl	12(%ebp), %eax
	addl	%edx, %eax
	fldl	136(%eax)
	movl	-12(%ebp), %edx
	movl	%edx, %eax
	sall	$3, %eax
	addl	%edx, %eax
	sall	$4, %eax
	movl	%eax, %edx
	movl	12(%ebp), %eax
	addl	%edx, %eax
	fldl	128(%eax)
	fxch	%st(1)
	movl	-12(%ebp), %edx
	movl	%edx, %eax
	sall	$3, %eax
	addl	%edx, %eax
	sall	$4, %eax
	movl	%eax, %edx
	movl	12(%ebp), %eax
	addl	%edx, %eax
	movl	120(%eax), %ecx
	movl	-12(%ebp), %edx
	movl	%edx, %eax
	sall	$3, %eax
	addl	%edx, %eax
	sall	$4, %eax
	movl	%eax, %edx
	movl	12(%ebp), %eax
	addl	%edx, %eax
	leal	20(%eax), %ebx
	movl	-12(%ebp), %edx
	movl	%edx, %eax
	sall	$3, %eax
	addl	%edx, %eax
	sall	$4, %eax
	movl	%eax, %edx
	movl	12(%ebp), %eax
	addl	%edx, %eax
	fstpl	28(%esp)
	fstpl	20(%esp)
	movl	%ecx, 16(%esp)
	movl	%ebx, 12(%esp)
	movl	%eax, 8(%esp)
	movl	$LC6, 4(%esp)
	movl	-16(%ebp), %eax
	movl	%eax, (%esp)
	call	_fprintf
	addl	$1, -12(%ebp)
L14:
	movl	-12(%ebp), %eax
	cmpl	16(%ebp), %eax
	jl	L15
	movl	-16(%ebp), %eax
	movl	%eax, (%esp)
	call	_fclose
L11:
	addl	$68, %esp
	popl	%ebx
	.cfi_restore 3
	popl	%ebp
	.cfi_restore 5
	.cfi_def_cfa 4, 4
	ret
	.cfi_endproc
LFE18:
	.globl	_buscar_producto
	.def	_buscar_producto;	.scl	2;	.type	32;	.endef
_buscar_producto:
LFB19:
	.cfi_startproc
	pushl	%ebp
	.cfi_def_cfa_offset 8
	.cfi_offset 5, -8
	movl	%esp, %ebp
	.cfi_def_cfa_register 5
	subl	$40, %esp
	movl	$0, -12(%ebp)
	jmp	L17
L20:
	movl	-12(%ebp), %edx
	movl	%edx, %eax
	sall	$3, %eax
	addl	%edx, %eax
	sall	$4, %eax
	movl	%eax, %edx
	movl	8(%ebp), %eax
	addl	%edx, %eax
	movl	%eax, %edx
	movl	16(%ebp), %eax
	movl	%eax, 4(%esp)
	movl	%edx, (%esp)
	call	_strcmp
	testl	%eax, %eax
	jne	L18
	movl	-12(%ebp), %edx
	movl	%edx, %eax
	sall	$3, %eax
	addl	%edx, %eax
	sall	$4, %eax
	movl	%eax, %edx
	movl	8(%ebp), %eax
	addl	%edx, %eax
	jmp	L19
L18:
	addl	$1, -12(%ebp)
L17:
	movl	-12(%ebp), %eax
	cmpl	12(%ebp), %eax
	jl	L20
	movl	$0, %eax
L19:
	leave
	.cfi_restore 5
	.cfi_def_cfa 4, 4
	ret
	.cfi_endproc
LFE19:
	.section .rdata,"dr"
LC8:
	.ascii "%d,\0"
	.text
	.globl	_obtener_siguiente_factura
	.def	_obtener_siguiente_factura;	.scl	2;	.type	32;	.endef
_obtener_siguiente_factura:
LFB20:
	.cfi_startproc
	pushl	%ebp
	.cfi_def_cfa_offset 8
	.cfi_offset 5, -8
	movl	%esp, %ebp
	.cfi_def_cfa_register 5
	pushl	%edi
	subl	$548, %esp
	.cfi_offset 7, -12
	movl	$LC0, 4(%esp)
	movl	8(%ebp), %eax
	movl	%eax, (%esp)
	call	_fopen
	movl	%eax, -12(%ebp)
	cmpl	$0, -12(%ebp)
	jne	L22
	movl	$1001, %eax
	jmp	L28
L22:
	movl	$0, -524(%ebp)
	leal	-520(%ebp), %edx
	movl	$0, %eax
	movl	$63, %ecx
	movl	%edx, %edi
	rep stosl
	jmp	L24
L25:
	leal	-268(%ebp), %eax
	movl	%eax, 4(%esp)
	leal	-524(%ebp), %eax
	movl	%eax, (%esp)
	call	_strcpy
L24:
	movl	-12(%ebp), %eax
	movl	%eax, 8(%esp)
	movl	$256, 4(%esp)
	leal	-268(%ebp), %eax
	movl	%eax, (%esp)
	call	_fgets
	testl	%eax, %eax
	jne	L25
	movl	-12(%ebp), %eax
	movl	%eax, (%esp)
	call	_fclose
	leal	-524(%ebp), %eax
	movzbl	(%eax), %eax
	testb	%al, %al
	jne	L26
	movl	$1001, %eax
	jmp	L28
L26:
	leal	-528(%ebp), %eax
	movl	%eax, 8(%esp)
	movl	$LC8, 4(%esp)
	leal	-524(%ebp), %eax
	movl	%eax, (%esp)
	call	_sscanf
	cmpl	$1, %eax
	jne	L27
	movl	-528(%ebp), %eax
	addl	$1, %eax
	jmp	L28
L27:
	movl	$1001, %eax
L28:
	addl	$548, %esp
	popl	%edi
	.cfi_restore 7
	popl	%ebp
	.cfi_restore 5
	.cfi_def_cfa 4, 4
	ret
	.cfi_endproc
LFE20:
	.ident	"GCC: (MinGW.org GCC-6.3.0-1) 6.3.0"
	.def	_fopen;	.scl	2;	.type	32;	.endef
	.def	_perror;	.scl	2;	.type	32;	.endef
	.def	_fgets;	.scl	2;	.type	32;	.endef
	.def	_malloc;	.scl	2;	.type	32;	.endef
	.def	_puts;	.scl	2;	.type	32;	.endef
	.def	_fclose;	.scl	2;	.type	32;	.endef
	.def	_rewind;	.scl	2;	.type	32;	.endef
	.def	_fscanf;	.scl	2;	.type	32;	.endef
	.def	_fprintf;	.scl	2;	.type	32;	.endef
	.def	_strcmp;	.scl	2;	.type	32;	.endef
	.def	_strcpy;	.scl	2;	.type	32;	.endef
	.def	_sscanf;	.scl	2;	.type	32;	.endef
