o	.macro print_message msg, len
	movq $1, %rax	# sys_write
	movq $1, %rdi	# standard output
	leaq \msg(%rip), %rsi	# string address
	movq \len(%rip), %rdx	# string length
	syscall
	.endm

	.macro print_register reg
	movq \reg, reg_to_print(%rip)	# saving reg value
	movq $1, %rax	# sys_write
	movq $1, %rdi	# standard output
	leaq reg_to_print(%rip), %rsi	# string address
	movq $0x10, %rdx	# string length
	syscall
	.endm

	.macro print_error symbol
	movq $1, %rax	# sys_write
	movq $1, %rdi	# standard output
	leaq \symbol(%rip), %rsi	# Error address
	addq $0x08, %rsi	# Finding the size of the symbol
	movq (%rsi), %rdx	# Passing the size of the symbol
	subq $0x10, %rdx	# Substracting length of metadata
	addq $0x08, %rsi	# passing address of error string
	syscall
	.endm

	.macro exit_syscall
	movq $60, %rax
	xorq %rdi, %rdi
	syscall
	.endm
	
	.macro NEXT
	lodsq # loads address from rsi at rax and shifts rsi by 8
	jmp *(%rax) # hops to address stored at address rax points
	.endm

	.macro atom label, size, parent, precision, type_name
	.global \label
	.balign 8
\label\():
	.quad \size # This is the size of the descriptor itself
	.quad \parent
	.quad \precision
	.ascii "\type_name"
	.balign 8
	.endm

	# .macro amorph label, size,

	.macro product label, size, quotient_type, type_name
	.global \label
	.balign 8
\label\():
	.quad \size # This is the size of the descriptor itself
	.quad \quotient_type
	.ascii "\type_name"
	.balign 8
	.endm

	.macro symbol label, size, place, mutable, home, pointed_type
	.global \label
	.balign 8
\label\():
	.quad \size # This is the size of the symbol itself
	.quad \pointed_type
	.quad \place
	.quad \home
	.char \mutable
	.ascii "\label"
	.balign 8
	.endm
	
	.section .rodata

welcome_message:
	.ascii "Hi, Anon!. This is the Eccentric-Winter compiler.\nA "
	.ascii "compiler for the Eccentric programming language.\nI "
	.ascii "hope that you find this system interesting and "
	.ascii "someday useful.\nThe Eccentric-Winter compiler is "
	.ascii "free software under the GPL 3 licence.\nEnjoy! UwUr."
	.ascii "\nEccentric\n       	__\n      ¨¨)°\\\n     ./~~\\"
	.ascii "\\~~\\.\n     _///||\\\\\\_\n    //¨¨/¨/¨¨¨\\\\\n    "
	.ascii "---(`(`----- ::WVJ\nHacking with me, anon?.\n\n\n\n"
welcome_message_length:	.quad welcome_message_length - welcome_message

prompt_signal:
	.ascii "UwUr->"
prompt_signal_length:	.quad  prompt_signal_length - prompt_signal
	
	atom tibit, 0x1E, libit, 0x09, "tibit"
	atom libit, 0x1E, cobit, 0x0A, "libit"
	atom cobit, 0x1E, bibit, 0x0C, "cobit"
	atom bibit, 0x1E, hubit, 0x10, "bibit"
	atom hubit, 0x1E, hubit, 0x18, "hubit"

	atom cons, 0x1D, hubit, 0x18, "cons"
	atom pair, 0x1D, hubit, 0x18, "pair"

	atom char, 0x1D, tibit, 0x09, "char"

	atom bool, 0x1D, tibit, 0x09, "bool"
	
	atom tinat, 0x1E, tibit, 0x09, "tinat"
	atom linat, 0x1E, libit, 0x0A, "linat"
	atom conat, 0x1E, cobit, 0x0C, "conat"
	atom binat, 0x1E, bibit, 0x10, "binat"
	atom hunat, 0x1E, hubit, 0x18, "hunat"

	atom tinint, 0x1F, tibit, 0x09, "tinint"
	atom litint, 0x1F, libit, 0x0A, "litint"
	atom comint, 0x1F, cobit, 0x0C, "comint"
	atom bigint, 0x1F, bibit, 0x10, "bigint"
	atom hugint, 0x1F, hubit, 0x18, "hugint"

	product string, 0x1f, char, "string"
	product error, 0x1f, char, "error"

	.equ cons_desc, 0
	.equ cons_car, 8	
	.equ cons_cdr, 16
	.equ cons_end, 24

nil:
	.balign 8
	.quad cons
	.quad nil
	.quad nil
	.balign 8
	
yep_symbol:
	.quad yep
	.quad 0x14
	.ascii "yep\n"
yep:
	.balign 8
	.quad bool
	.byte 0xff
	.balign 8

nop_symbol:
	.quad nop
	.quad 0x14
	.ascii "nop\n"

nop:
	.balign 8
	.quad bool
	.byte 0x00
	.balign 8

input_buffer_length:
	.quad 0x1000
	
system_size:
	.balign 8
	.quad binat
	.quad 0xffffffffffffffff
	.balign 8

error_0:
	.quad error
	.quad 0x89
	.ascii "READ ERROR: Anon!. It seems that this coalgebra coughed\n"
	.ascii "because you wrote a non printable character in the\n"
	.ascii "input buffer.\n"

error_1:
	.quad error
	.quad 0xAE
	.ascii "READ ERROR!: Anon!: It seems that this coalgebra coughed\n"
	.ascii "because you used more close multi-line nested comment\n"
	.ascii "tokens that the open tokens that were present.\n"

error_2:
	.quad error
	.quad 0xAE
	.ascii "READ ERROR!: Anon!: It seems that this coalgebra coughed\n"
	.ascii "because you used more open multi-line nested comment\n"
	.ascii "tokens that the close tokens that were present.\n"

	.section .bss
	.balign 8
input_buffer:	.zero 0x1000
	.balign 8
used_buffer:	.zero 0x08
	.balign 8
reg_to_print:	.zero 0x10

	.section .data
	
	.section .text
	.globl _start
_start:
	cld	# Just clearing the direction flag
	print_message welcome_message, welcome_message_length
	print_message prompt_signal, prompt_signal_length
	call ingest
	leaq input_buffer(%rip), %rdi
	call flat_string
	print_message input_buffer, used_buffer
	call flattener_end
	subq %r12, %r13
	print_register %r13
	exit_syscall

ingest:
1:	
	xorq %rax, %rax
	xorq %rdi, %rdi
	leaq input_buffer(%rip), %rsi
	movq input_buffer_length(%rip), %rdx
	syscall
	# It turns out that when pressing intro you read a line feed
	cmpq $0x01, %rax
	jbe 1b
	# At this point rax holds the length of the string read
	# So we write that length to the used_buffer variable
	movq %rax, used_buffer(%rip)
	# We ignore the line feed character
	decq used_buffer(%rip)
	ret

is_printable:
	# Is this a tab?
	cmpb $0x09, (%rdi)
	je 3f
	# Is this a new line?
	cmpb $0x0A, (%rdi)
	je 3f
	# Is (%rdi) above 32 in the ascii table?
	cmpb $0x20, (%rdi)
	jae 1f
	jb 2f
1:
	# Is (%rdi) above 126 in the ascii table?
	cmpb $0x7E, (%rdi)
	jbe 3f
	ja 2f
2:
	# Return nop
	xorq %rax, %rax
	ret
3:
	# Return yep
	xorq %rax, %rax
	notq %rax
	ret

eat_semicolon_comments:
	# Setting an effective character index
	movq %rdi, %r9
	# Setting the length of the string
	movq used_buffer(%rip), %r8
	# Setting the end of the string address
	movq %rdi, %rdx
	addq %r8, %rdx
1:	
	call is_printable
	cmpb $0xFF, %al
	je 3f
	jne 2f
2:
	print_error error_0
	exit_syscall
3:
	# Eat semicolon comments
	cmpb $0x3B, (%rdi)
	je 12f
	jne 7f
12:
	incq %rdi
	cmpq %rdi, %rdx
	ja 13f
	jbe 11f
13:	
	cmpb $0x0A, (%rdi)
	je 4f
	jne 12b
4:
	incq %rdi
	cmpq %rdi, %rdx
	ja 1b
	jbe 11f
7:
	movb (%rdi), %r10b
	movb %r10b, (%r9)
	incq %r9
	incq %rdi
	cmpq %rdi, %rdx
	ja 1b
	jmp 11f
11:
	movq %rdx, %r8
	subq %r9, %r8
	subq %r8, used_buffer(%rip)
	ret

flat_string:
	# Setting our spacing counter to zero
	xorq %rcx, %rcx
	# Setting an effective character index
	movq %rdi, %r9
	# Setting the length of the string
	movq used_buffer(%rip), %r8
	# Setting the end of the string address
	movq %rdi, %rdx
	addq %r8, %rdx
	# Setting a flag to check if there are leading space chars
	xorq %r8, %r8
	# Setting a counter to check nestedness for multiline comments
	xorq %r11, %r11
1:	
	call is_printable
	cmpb $0xFF, %al
	je 3f
	jne 2f
2:
	print_error error_0
	exit_syscall
3:
	# Eat semicolon comments
	cmpb $0x3B, (%rdi)
	je 12f
	# Closing multi-line comments?
	cmpw $0x3D23, (%rdi)
	je 14f
	# Opening multi-line comments?
	cmpw $0x233D, (%rdi)
	je 15f
	# Are we dealing with an open parenthesis?
	cmpb $0x28
	je 20f
	cmpb $0x09, (%rdi)
	je 4f
	cmpb $0x0A, (%rdi)
	je 4f
	cmpb $0x20, (%rdi)
	je 4f
	jne 7f
4:
	cmpq $0x00, %r8
	je 6f
	cmpq $0x00, %rcx
	je 5f
	ja 6f
5:
	movb $0x20, (%r9)
	incq %rcx
	incq %r9
	incq %rdi
	cmpq %rdi, %rdx
	ja 1b
	# Checking for trailing spaces UwUr
	cmpb $0x20, -1(%r9)
	je 10f
	jmp 11f
6:
	incq %rcx
	incq %rdi
	cmpq %rdi, %rdx
	ja 1b
	# Checking for trailing spaces UwUr
	cmpb $0x20, -1(%r9)
	je 10f
	jmp 11f
7:
	cmpq $0x00, %r8
	jne 8f
	incq %r8
8:
	movb (%rdi), %r10b
	movb %r10b, (%r9)
	# Casing normalization
	cmpb $0x5A, (%r9)
	ja 9f
	cmpb $0x41, (%r9)
	jb 9f
	addb $0x20, (%r9)
	
9:
	xorq %rcx, %rcx
	incq %r9
	incq %rdi
	cmpq %rdi, %rdx
	ja 1b
	# Checking for trailing spaces UwUr
	cmpb $0x20, -1(%r9)
	je 10f
	jmp 11f
10:
	decq %r9
11:
	cmpq $0x00, %r11
	jg 16f
	jl 17f
	movq %rdx, %r8
	subq %r9, %r8
	subq %r8, used_buffer(%rip)
	ret
12:
	incq %rdi
	cmpq %rdi, %rdx
	ja 13f
	jbe 11b
13:	
	cmpb $0x0A, (%rdi)
	je 4b
	jne 12b
14:
	cmpq $0x00, %r11
	jg 16f
	decq %r11
	addq $0x02, %rdi
	cmpq %rdi, %rdx
	ja 18f
	jbe 11b
16:	
	print_error error_1
	exit_syscall
15:	
	incq %r11
	addq $0x02, %rdi
	cmpq %rdi, %rdx
	ja 18f
	cmpq $0x00, %r11
	jg 16b
	je 11b
	jl 17f
17:
	print_error error_2
	exit_syscall
18:
	call is_printable
	cmpb $0xFF, %al
	je 19f
	jne 2b
19:
	cmpq $0x00, %r11
	je 3b
	# Closing multi-line comments?
	cmpw $0x3D23, (%rdi)
	je 14b
	# Opening multi-line comments?
	cmpw $0x233D, (%rdi)
	je 15b
	incq %rdi
	cmpq %rdi, %rdx
	ja 18b
	jbe 11b
20:
	cmpb $0x09, 1(%rdi)
	je 21f
	cmpb $0x0A, 1(%rdi)
	je 21f
	cmpb $0x20, 1(%rdi)
	je 21f
	jne 7b
21:
	movw $0x, (%r9)
	
	
syntactic_analysis:
	# Setting our parenthesis counter up
	xorq %rcx, %rcx
	# quasi quotation flag
	xorq %rcx, %rcx
	# Setting the length of the string
	movq used_buffer(%rip), %r8
	# Setting the end of the string address
	movq %rdi, %rdx
	addq %r8, %rdx
