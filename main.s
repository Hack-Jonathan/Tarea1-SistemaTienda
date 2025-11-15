	.file	"main.c"
	.def	___main;	.scl	2;	.type	32;	.endef
	.section .rdata,"dr"
LC0:
	.ascii "vendedores.txt\0"
LC1:
	.ascii "producto.txt\0"
	.align 4
LC2:
	.ascii "Error: No se pudieron cargar los archivos de datos. Saliendo.\0"
	.align 4
LC3:
	.ascii "--- Sistema de Ventas de Electronica ---\0"
LC4:
	.ascii "Usuario: \0"
LC5:
	.ascii "%s\0"
LC6:
	.ascii "Clave: \0"
LC7:
	.ascii "\302\241Bienvenido!\0"
	.align 4
LC8:
	.ascii "Usuario o clave incorrecta. Intentos restantes: %d\12\0"
	.align 4
LC9:
	.ascii "Se super\303\263 el n\303\272mero de intentos. El sistema se cerrar\303\241.\0"
LC10:
	.ascii "ventas.txt\0"
LC11:
	.ascii "%d-%02d-%02d\0"
LC12:
	.ascii "\12--- REGISTRANDO VENTA --- \0"
LC13:
	.ascii "Factura Nro: %d\12\0"
LC14:
	.ascii "Fecha: %s\12\0"
LC16:
	.ascii "Ingrese codigo del producto: \0"
LC17:
	.ascii "Error: Producto no existe.\0"
LC18:
	.ascii "Producto: %s\12\0"
LC19:
	.ascii "Disponibles: %d\12\0"
LC20:
	.ascii "Cantidad a vender: \0"
LC21:
	.ascii "%d\0"
	.align 4
LC22:
	.ascii "Error: Cantidad no valida o no hay inventario suficiente.\0"
	.align 4
LC23:
	.ascii "...Producto agregado al carrito.\0"
	.align 4
LC24:
	.ascii "\302\277Desea agregar otro producto? (s/n): \0"
LC25:
	.ascii " %c\0"
	.align 4
LC26:
	.ascii "\12--- DETALLE DE FACTURA Nro: %d ---\12\0"
	.align 4
LC27:
	.ascii "Cant. \11Producto \11\11P. Unit \11Total\0"
	.align 4
LC28:
	.ascii "----------------------------------------------------------\0"
LC29:
	.ascii "%d \11%s \11%.2f \11\11%.2f\12\0"
LC30:
	.ascii "TOTAL A PAGAR: %.2f\12\0"
LC31:
	.ascii "\12\302\277Confirma la venta? (s/n): \0"
LC32:
	.ascii "a\0"
LC33:
	.ascii "Error al abrir ventas.txt\0"
LC34:
	.ascii "%d,%s,%s,%d,%.2f,%.2f,%s\12\0"
	.align 4
LC35:
	.ascii "\302\241Venta registrada y inventario actualizado con exito!\0"
LC36:
	.ascii "Venta cancelada.\0"
	.align 4
LC37:
	.ascii "No se agregaron productos. Venta cancelada.\0"
	.align 4
LC38:
	.ascii "\12\302\277Desea registrar una nueva venta? (s/n): \0"
LC39:
	.ascii "Cerrando sistema. \302\241Adios!\0"
	.text
	.globl	_main
	.def	_main;	.scl	2;	.type	32;	.endef
_main:
LFB18:
	.cfi_startproc
	pushl	%ebp
	.cfi_def_cfa_offset 8
	.cfi_offset 5, -8
	movl	%esp, %ebp
	.cfi_def_cfa_register 5
	pushl	%ebx
	andl	$-16, %esp
	subl	$688, %esp
	.cfi_offset 3, -12
	call	___main
	movl	$0, 624(%esp)
	movl	$0, 620(%esp)
	movl	$0, 652(%esp)
	movl	$0, 648(%esp)
	leal	624(%esp), %eax
	movl	%eax, 4(%esp)
	movl	$LC0, (%esp)
	call	_cargar_usuarios
	movl	%eax, 652(%esp)
	leal	620(%esp), %eax
	movl	%eax, 4(%esp)
	movl	$LC1, (%esp)
	call	_cargar_productos
	movl	%eax, 648(%esp)
	cmpl	$0, 652(%esp)
	je	L2
	cmpl	$0, 648(%esp)
	jne	L3
L2:
	movl	$LC2, (%esp)
	call	_puts
	movl	$-1, %eax
	jmp	L29
L3:
	movl	$0, 684(%esp)
	movl	$0, 680(%esp)
	movl	$LC3, (%esp)
	call	_puts
	jmp	L5
L8:
	movl	$LC4, (%esp)
	call	_printf
	leal	590(%esp), %eax
	movl	%eax, 4(%esp)
	movl	$LC5, (%esp)
	call	_scanf
	movl	$LC6, (%esp)
	call	_printf
	leal	560(%esp), %eax
	movl	%eax, 4(%esp)
	movl	$LC5, (%esp)
	call	_scanf
	movl	624(%esp), %eax
	leal	560(%esp), %edx
	movl	%edx, 12(%esp)
	leal	590(%esp), %edx
	movl	%edx, 8(%esp)
	movl	652(%esp), %edx
	movl	%edx, 4(%esp)
	movl	%eax, (%esp)
	call	_verificar_login
	testl	%eax, %eax
	je	L6
	movl	$1, 680(%esp)
	movl	$LC7, (%esp)
	call	_puts
	jmp	L5
L6:
	addl	$1, 684(%esp)
	movl	$3, %eax
	subl	684(%esp), %eax
	movl	%eax, 4(%esp)
	movl	$LC8, (%esp)
	call	_printf
L5:
	cmpl	$2, 684(%esp)
	jg	L7
	cmpl	$0, 680(%esp)
	je	L8
L7:
	cmpl	$0, 680(%esp)
	jne	L9
	movl	$LC9, (%esp)
	call	_puts
	movl	624(%esp), %eax
	movl	%eax, (%esp)
	call	_free
	movl	620(%esp), %eax
	movl	%eax, (%esp)
	call	_free
	movl	$0, %eax
	jmp	L29
L9:
	movb	$115, 559(%esp)
	jmp	L10
L28:
	movl	$LC10, (%esp)
	call	_obtener_siguiente_factura
	movl	%eax, 644(%esp)
	movl	$0, (%esp)
	call	_time
	movl	%eax, 544(%esp)
	leal	544(%esp), %eax
	movl	%eax, (%esp)
	call	_localtime
	movl	(%eax), %edx
	movl	%edx, 76(%esp)
	movl	4(%eax), %edx
	movl	%edx, 80(%esp)
	movl	8(%eax), %edx
	movl	%edx, 84(%esp)
	movl	12(%eax), %edx
	movl	%edx, 88(%esp)
	movl	16(%eax), %edx
	movl	%edx, 92(%esp)
	movl	20(%eax), %edx
	movl	%edx, 96(%esp)
	movl	24(%eax), %edx
	movl	%edx, 100(%esp)
	movl	28(%eax), %edx
	movl	%edx, 104(%esp)
	movl	32(%eax), %eax
	movl	%eax, 108(%esp)
	movl	88(%esp), %eax
	movl	92(%esp), %edx
	leal	1(%edx), %ecx
	movl	96(%esp), %edx
	addl	$1900, %edx
	movl	%eax, 16(%esp)
	movl	%ecx, 12(%esp)
	movl	%edx, 8(%esp)
	movl	$LC11, 4(%esp)
	leal	548(%esp), %eax
	movl	%eax, (%esp)
	call	_sprintf
	movl	$LC12, (%esp)
	call	_puts
	movl	644(%esp), %eax
	movl	%eax, 4(%esp)
	movl	$LC13, (%esp)
	call	_printf
	leal	548(%esp), %eax
	movl	%eax, 4(%esp)
	movl	$LC14, (%esp)
	call	_printf
	movl	$0, 676(%esp)
	movb	$115, 543(%esp)
	fldz
	fstpl	664(%esp)
	jmp	L11
L16:
	movl	$0, 516(%esp)
	movl	$LC16, (%esp)
	call	_printf
	leal	523(%esp), %eax
	movl	%eax, 4(%esp)
	movl	$LC5, (%esp)
	call	_scanf
	movl	620(%esp), %eax
	leal	523(%esp), %edx
	movl	%edx, 8(%esp)
	movl	648(%esp), %edx
	movl	%edx, 4(%esp)
	movl	%eax, (%esp)
	call	_buscar_producto
	movl	%eax, 640(%esp)
	cmpl	$0, 640(%esp)
	jne	L12
	movl	$LC17, (%esp)
	call	_puts
	jmp	L11
L12:
	movl	640(%esp), %eax
	addl	$20, %eax
	movl	%eax, 4(%esp)
	movl	$LC18, (%esp)
	call	_printf
	movl	640(%esp), %eax
	movl	120(%eax), %eax
	movl	%eax, 4(%esp)
	movl	$LC19, (%esp)
	call	_printf
	movl	$LC20, (%esp)
	call	_printf
	leal	516(%esp), %eax
	movl	%eax, 4(%esp)
	movl	$LC21, (%esp)
	call	_scanf
	movl	516(%esp), %eax
	testl	%eax, %eax
	jle	L14
	movl	640(%esp), %eax
	movl	120(%eax), %edx
	movl	516(%esp), %eax
	cmpl	%eax, %edx
	jge	L15
L14:
	movl	$LC22, (%esp)
	call	_puts
	jmp	L11
L15:
	movl	676(%esp), %eax
	movl	640(%esp), %edx
	movl	%edx, 112(%esp,%eax,8)
	movl	516(%esp), %edx
	movl	676(%esp), %eax
	movl	%edx, 116(%esp,%eax,8)
	addl	$1, 676(%esp)
	movl	$LC23, (%esp)
	call	_puts
	movl	$LC24, (%esp)
	call	_printf
	leal	543(%esp), %eax
	movl	%eax, 4(%esp)
	movl	$LC25, (%esp)
	call	_scanf
L11:
	movzbl	543(%esp), %eax
	cmpb	$115, %al
	je	L16
	movzbl	543(%esp), %eax
	cmpb	$83, %al
	je	L16
	cmpl	$0, 676(%esp)
	jle	L17
	movl	644(%esp), %eax
	movl	%eax, 4(%esp)
	movl	$LC26, (%esp)
	call	_printf
	movl	$LC27, (%esp)
	call	_puts
	movl	$LC28, (%esp)
	call	_puts
	fldz
	fstpl	664(%esp)
	movl	$0, 660(%esp)
	jmp	L18
L19:
	movl	660(%esp), %eax
	movl	112(%esp,%eax,8), %eax
	fldl	136(%eax)
	movl	660(%esp), %eax
	movl	116(%esp,%eax,8), %eax
	movl	%eax, 60(%esp)
	fildl	60(%esp)
	fmulp	%st, %st(1)
	fstpl	632(%esp)
	movl	660(%esp), %eax
	movl	112(%esp,%eax,8), %eax
	fldl	136(%eax)
	movl	660(%esp), %eax
	movl	112(%esp,%eax,8), %eax
	leal	20(%eax), %edx
	movl	660(%esp), %eax
	movl	116(%esp,%eax,8), %eax
	fldl	632(%esp)
	fstpl	20(%esp)
	fstpl	12(%esp)
	movl	%edx, 8(%esp)
	movl	%eax, 4(%esp)
	movl	$LC29, (%esp)
	call	_printf
	fldl	664(%esp)
	faddl	632(%esp)
	fstpl	664(%esp)
	addl	$1, 660(%esp)
L18:
	movl	660(%esp), %eax
	cmpl	676(%esp), %eax
	jl	L19
	movl	$LC28, (%esp)
	call	_puts
	fldl	664(%esp)
	fstpl	4(%esp)
	movl	$LC30, (%esp)
	call	_printf
	movb	$110, 515(%esp)
	movl	$LC31, (%esp)
	call	_printf
	leal	515(%esp), %eax
	movl	%eax, 4(%esp)
	movl	$LC25, (%esp)
	call	_scanf
	movzbl	515(%esp), %eax
	cmpb	$115, %al
	je	L20
	movzbl	515(%esp), %eax
	cmpb	$83, %al
	jne	L21
L20:
	movl	$LC32, 4(%esp)
	movl	$LC10, (%esp)
	call	_fopen
	movl	%eax, 628(%esp)
	cmpl	$0, 628(%esp)
	jne	L22
	movl	$LC33, (%esp)
	call	_perror
	jmp	L27
L22:
	movl	$0, 656(%esp)
	jmp	L24
L25:
	movl	656(%esp), %eax
	movl	112(%esp,%eax,8), %eax
	movl	656(%esp), %edx
	movl	112(%esp,%edx,8), %edx
	movl	120(%edx), %ecx
	movl	656(%esp), %edx
	movl	116(%esp,%edx,8), %edx
	subl	%edx, %ecx
	movl	%ecx, %edx
	movl	%edx, 120(%eax)
	movl	656(%esp), %eax
	movl	112(%esp,%eax,8), %eax
	fldl	136(%eax)
	movl	656(%esp), %eax
	movl	112(%esp,%eax,8), %eax
	fldl	128(%eax)
	fxch	%st(1)
	movl	656(%esp), %eax
	movl	116(%esp,%eax,8), %eax
	movl	656(%esp), %edx
	movl	112(%esp,%edx,8), %edx
	leal	20(%edx), %ecx
	movl	656(%esp), %edx
	movl	112(%esp,%edx,8), %edx
	movl	%edx, %ebx
	leal	548(%esp), %edx
	movl	%edx, 40(%esp)
	fstpl	32(%esp)
	fstpl	24(%esp)
	movl	%eax, 20(%esp)
	movl	%ecx, 16(%esp)
	movl	%ebx, 12(%esp)
	movl	644(%esp), %eax
	movl	%eax, 8(%esp)
	movl	$LC34, 4(%esp)
	movl	628(%esp), %eax
	movl	%eax, (%esp)
	call	_fprintf
	addl	$1, 656(%esp)
L24:
	movl	656(%esp), %eax
	cmpl	676(%esp), %eax
	jl	L25
	movl	628(%esp), %eax
	movl	%eax, (%esp)
	call	_fclose
	movl	620(%esp), %eax
	movl	648(%esp), %edx
	movl	%edx, 8(%esp)
	movl	%eax, 4(%esp)
	movl	$LC1, (%esp)
	call	_guardar_productos
	movl	$LC35, (%esp)
	call	_puts
	jmp	L27
L21:
	movl	$LC36, (%esp)
	call	_puts
	jmp	L27
L17:
	movl	$LC37, (%esp)
	call	_puts
L27:
	movl	$LC38, (%esp)
	call	_printf
	leal	559(%esp), %eax
	movl	%eax, 4(%esp)
	movl	$LC25, (%esp)
	call	_scanf
L10:
	movzbl	559(%esp), %eax
	cmpb	$115, %al
	je	L28
	movzbl	559(%esp), %eax
	cmpb	$83, %al
	je	L28
	movl	$LC39, (%esp)
	call	_puts
	movl	624(%esp), %eax
	movl	%eax, (%esp)
	call	_free
	movl	620(%esp), %eax
	movl	%eax, (%esp)
	call	_free
	movl	$0, %eax
L29:
	movl	-4(%ebp), %ebx
	leave
	.cfi_restore 5
	.cfi_restore 3
	.cfi_def_cfa 4, 4
	ret
	.cfi_endproc
LFE18:
	.ident	"GCC: (MinGW.org GCC-6.3.0-1) 6.3.0"
	.def	_cargar_usuarios;	.scl	2;	.type	32;	.endef
	.def	_cargar_productos;	.scl	2;	.type	32;	.endef
	.def	_puts;	.scl	2;	.type	32;	.endef
	.def	_printf;	.scl	2;	.type	32;	.endef
	.def	_scanf;	.scl	2;	.type	32;	.endef
	.def	_verificar_login;	.scl	2;	.type	32;	.endef
	.def	_free;	.scl	2;	.type	32;	.endef
	.def	_obtener_siguiente_factura;	.scl	2;	.type	32;	.endef
	.def	_time;	.scl	2;	.type	32;	.endef
	.def	_localtime;	.scl	2;	.type	32;	.endef
	.def	_sprintf;	.scl	2;	.type	32;	.endef
	.def	_buscar_producto;	.scl	2;	.type	32;	.endef
	.def	_fopen;	.scl	2;	.type	32;	.endef
	.def	_perror;	.scl	2;	.type	32;	.endef
	.def	_fprintf;	.scl	2;	.type	32;	.endef
	.def	_fclose;	.scl	2;	.type	32;	.endef
	.def	_guardar_productos;	.scl	2;	.type	32;	.endef
