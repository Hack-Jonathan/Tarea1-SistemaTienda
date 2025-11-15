	.file	"usuarios.c"
	.section .rdata,"dr"
LC0:
	.ascii "r\0"
LC1:
	.ascii "Error al abrir vendedores.txt\0"
	.align 4
LC2:
	.ascii "Error al reservar memoria para usuarios\0"
LC3:
	.ascii "%[^,],%[^,],%[^\12]\12\0"
	.text
	.globl	_cargar_usuarios
	.def	_cargar_usuarios;	.scl	2;	.type	32;	.endef
_cargar_usuarios:
LFB17:
	.cfi_startproc
	pushl	%ebp
	.cfi_def_cfa_offset 8
	.cfi_offset 5, -8
	movl	%esp, %ebp
	.cfi_def_cfa_register 5
	pushl	%esi
	pushl	%ebx
	subl	$256, %esp
	.cfi_offset 6, -12
	.cfi_offset 3, -16
	movl	$LC0, 4(%esp)
	movl	8(%ebp), %eax
	movl	%eax, (%esp)
	call	_fopen
	movl	%eax, -20(%ebp)
	cmpl	$0, -20(%ebp)
	jne	L2
	movl	$LC1, (%esp)
	call	_perror
	movl	$0, %eax
	jmp	L10
L2:
	movl	$0, -12(%ebp)
	jmp	L4
L5:
	addl	$1, -12(%ebp)
L4:
	movl	-20(%ebp), %eax
	movl	%eax, 8(%esp)
	movl	$200, 4(%esp)
	leal	-220(%ebp), %eax
	movl	%eax, (%esp)
	call	_fgets
	testl	%eax, %eax
	jne	L5
	movl	-12(%ebp), %edx
	movl	%edx, %eax
	sall	$2, %eax
	addl	%edx, %eax
	sall	$5, %eax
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
	movl	-20(%ebp), %eax
	movl	%eax, (%esp)
	call	_fclose
	movl	$0, %eax
	jmp	L10
L6:
	movl	-20(%ebp), %eax
	movl	%eax, (%esp)
	call	_rewind
	movl	$0, -16(%ebp)
	jmp	L7
L9:
	addl	$1, -16(%ebp)
L7:
	movl	-16(%ebp), %eax
	cmpl	-12(%ebp), %eax
	jge	L8
	movl	12(%ebp), %eax
	movl	(%eax), %ecx
	movl	-16(%ebp), %edx
	movl	%edx, %eax
	sall	$2, %eax
	addl	%edx, %eax
	sall	$5, %eax
	addl	%ecx, %eax
	leal	60(%eax), %ebx
	movl	12(%ebp), %eax
	movl	(%eax), %ecx
	movl	-16(%ebp), %edx
	movl	%edx, %eax
	sall	$2, %eax
	addl	%edx, %eax
	sall	$5, %eax
	addl	%ecx, %eax
	leal	30(%eax), %ecx
	movl	12(%ebp), %eax
	movl	(%eax), %esi
	movl	-16(%ebp), %edx
	movl	%edx, %eax
	sall	$2, %eax
	addl	%edx, %eax
	sall	$5, %eax
	addl	%esi, %eax
	movl	%ebx, 16(%esp)
	movl	%ecx, 12(%esp)
	movl	%eax, 8(%esp)
	movl	$LC3, 4(%esp)
	movl	-20(%ebp), %eax
	movl	%eax, (%esp)
	call	_fscanf
	cmpl	$3, %eax
	je	L9
L8:
	movl	-20(%ebp), %eax
	movl	%eax, (%esp)
	call	_fclose
	movl	-12(%ebp), %eax
L10:
	addl	$256, %esp
	popl	%ebx
	.cfi_restore 3
	popl	%esi
	.cfi_restore 6
	popl	%ebp
	.cfi_restore 5
	.cfi_def_cfa 4, 4
	ret
	.cfi_endproc
LFE17:
	.globl	_verificar_login
	.def	_verificar_login;	.scl	2;	.type	32;	.endef
_verificar_login:
LFB18:
	.cfi_startproc
	pushl	%ebp
	.cfi_def_cfa_offset 8
	.cfi_offset 5, -8
	movl	%esp, %ebp
	.cfi_def_cfa_register 5
	subl	$40, %esp
	movl	$0, -12(%ebp)
	jmp	L12
L15:
	movl	-12(%ebp), %edx
	movl	%edx, %eax
	sall	$2, %eax
	addl	%edx, %eax
	sall	$5, %eax
	movl	%eax, %edx
	movl	8(%ebp), %eax
	addl	%edx, %eax
	movl	%eax, %edx
	movl	16(%ebp), %eax
	movl	%eax, 4(%esp)
	movl	%edx, (%esp)
	call	_strcmp
	testl	%eax, %eax
	jne	L13
	movl	-12(%ebp), %edx
	movl	%edx, %eax
	sall	$2, %eax
	addl	%edx, %eax
	sall	$5, %eax
	movl	%eax, %edx
	movl	8(%ebp), %eax
	addl	%edx, %eax
	leal	30(%eax), %edx
	movl	20(%ebp), %eax
	movl	%eax, 4(%esp)
	movl	%edx, (%esp)
	call	_strcmp
	testl	%eax, %eax
	jne	L13
	movl	$1, %eax
	jmp	L14
L13:
	addl	$1, -12(%ebp)
L12:
	movl	-12(%ebp), %eax
	cmpl	12(%ebp), %eax
	jl	L15
	movl	$0, %eax
L14:
	leave
	.cfi_restore 5
	.cfi_def_cfa 4, 4
	ret
	.cfi_endproc
LFE18:
	.ident	"GCC: (MinGW.org GCC-6.3.0-1) 6.3.0"
	.def	_fopen;	.scl	2;	.type	32;	.endef
	.def	_perror;	.scl	2;	.type	32;	.endef
	.def	_fgets;	.scl	2;	.type	32;	.endef
	.def	_malloc;	.scl	2;	.type	32;	.endef
	.def	_puts;	.scl	2;	.type	32;	.endef
	.def	_fclose;	.scl	2;	.type	32;	.endef
	.def	_rewind;	.scl	2;	.type	32;	.endef
	.def	_fscanf;	.scl	2;	.type	32;	.endef
	.def	_strcmp;	.scl	2;	.type	32;	.endef
