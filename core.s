	.macro print_message msg, len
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
	.ascii "READ ERROR!: Anon!. It seems that this coalgebra coughed\n"
	.ascii "because you used more close multi-line nested comment\n"
	.ascii "tokens that the open tokens that were present.\n"

error_2:
	.quad error
	.quad 0xAE
	.ascii "READ ERROR!: Anon!. It seems that this coalgebra coughed\n"
	.ascii "because you used more open multi-line nested comment\n"
	.ascii "tokens that the close tokens that were present.\n"

error_3:
	.quad error
	.quad
	.ascii "READ ERROR!: Anon!. It seems that the source is\n"
	.ascii "equivalent to an empty string\n"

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
	je 4f
	# Characters not in a semicolon comment
	jne 6f
4:
	# We found a semicolon
	# We advance the scanning index a position
	incq %rdi
	# We compare the scanning index to the last position
	cmpq %rdi, %rdx
	# We are not at the last position
	ja 5f
	# We are at the last position
	jbe 8f
5:
	# Do we have non printable characters inside the comment?
	call is_printable
	cmpb $0xFF, %al
	jne 2b
	# If it's printable. Is it a line feed?
	cmpb $0x0A, (%rdi)
	# We found the line feed!
	je 7f
	# We didn't found the line feed so we keep searching
	jne 4b
6:
	# We have a normal character outside a semicolon comment.
	# So we use %r10 as scratch to copy into the effective
	# index %r9
	movb (%rdi), %r10b
	movb %r10b, (%r9)
	incq %r9
7:	
	# We advance the scanning index a position
	incq %rdi
	# We compare the scanning index to the last position
	cmpq %rdi, %rdx
	# We are not at the last position. So full turn back
	ja 1b
	# We are at the last position
	jmp 8f
8:
	# We use %r8 as scratch to calculate the difference
	# between the effective index and the end of the original
	# string
	movq %rdx, %r8
	subq %r9, %r8
	# We substract that difference to update the new end of
	# the string
	subq %r8, used_buffer(%rip)
	ret

eat_multiline_comments:
	# Setting an effective character index
	movq %rdi, %r9
	# Setting the length of the string
	movq used_buffer(%rip), %r8
	# Setting the end of the string address
	movq %rdi, %rdx
	addq %r8, %rdx
	# Setting a nestedness counter for multiline comments
	xorq %rcx, %rcx
1:
	# Closing multi-line comments?
	cmpw $0x3D23, (%rdi)
	je 2f
	# Opening multi-line comments?
	cmpw $0x233D, (%rdi)
	je 3f
	# Regular character outside a multiline comment
	jne 8f
2:
	# We decrease our nestedness indicator
	decq %rcx
	jmp 6f
3:
	# We increase our nestedness indicator
	incq %rcx
	jmp 6f
4:	
	print_error error_1
	exit_syscall
5:
	print_error error_2
	exit_syscall
6:
	# We advance our cursor 2 positions
	addq $0x02, %rdi
	# We check if we finished the string
	cmpq %rdi, %rdx
	jbe 9f
	# If not we check the nestedness balance
	cmpq $0x00, %rcx
	jl 7f
	jg 4b
7:
	# We check the nestedness balance
	cmpq $0x00, %rcx
	je 1b
	# Closing multi-line comments?
	cmpw $0x3D23, (%rdi)
	je 2b
	# Opening multi-line comments?
	cmpw $0x233D, (%rdi)
	je 3b
	# We advance the cursor a position
	incq %rdi
	# We check if we finished the string
	cmpq %rdi, %rdx
	ja 7b
	jbe 9f
8:
	# We use %r10 as a scratch register to move transcribe between
	# indices
	movb (%rdi), %r10b
	movb %r10b, (%r9)
	# We advance the effective index
	incq %r9
	# We advance the cursor
	incq %rdi
	# We check if we arrived to the end of the string
	cmpq %rdi, %rdx
	ja 1b
	jbe 9f
9:
	# We check our nestedness balance a last time
	cmpq $0x00, %rcx
	jg 4b
	jl 5b
	# We use %rcx as a scratchpad to calculate the difference
	# between the earlier and new strings
	movq %rdx, %rcx
	subq %r9, %rcx
	# With that we calculate the new string length
	subq %rcx, used_buffer(%rip)
	ret

eat_repeated_spaces:
	# Setting our spacing counter to zero
	xorq %rcx, %rcx
	# Setting an effective character index
	movq %rdi, %r9
	# Setting the length of the string
	movq used_buffer(%rip), %r8
	# Setting the end of the string address
	movq %rdi, %rdx
	addq %r8, %rdx
	# We place %r8 as a reference to the first position
	movq %rdi, %r8
1:
	# Did we encounter a tab space?
	cmpb $0x09, (%rdi)
	je 2f
	# Did we encounter a line feed?
	cmpb $0x0A, (%rdi)
	je 2f
	# Did we encounter a normal space?
	cmpb $0x20, (%rdi)
	je 2f
	jne 5f
2:
	# Are we at the start of the string
	cmpq %rdi, %r8
	je 4f
	# Do we have consecutive spacing characters
	cmpq $0x00, %rcx
	je 3f
	ja 4f
3:
	# We write a space character and we advance
	movb $0x20, (%r9)
	incq %r9
4:
	# We increment our consecutive spaces counter
	incq %rcx
	jmp 6f
5:
	# We found a normal character UwUr
	# We use %r10 as scratch to transcribe from %rdi to %r9
	movb (%rdi), %r10b
	movb %r10b, (%r9)
	# We reset our spacing character
	xorq %rcx, %rcx
	# We advance the effective cursor UwUr
	incq %r9
6:
	# We advance the cursor
	incq %rdi
	# We check if we finished the string
	cmpq %rdi, %rdx
	ja 1b
	# Checking for trailing spaces UwUr
	cmpb $0x20, -1(%r9)
	je 7f
	jmp 8f
7:
	# We decrement our effective character if there was a trailing
	# character
	decq %r9
8:
	# We use %r8 to calculate the difference between starting and
	# ending strings
	movq %rdx, %r8
	subq %r9, %r8
	# We use that value to set the used buffer
	subq %r8, used_buffer(%rip)
	ret

eat_space_next_to_paren:
	# Setting an effective character index
	movq %rdi, %r9
	# Setting the length of the string
	movq used_buffer(%rip), %r8
	# Setting the end of the string address
	movq %rdi, %rdx
	addq %r8, %rdx
1:
	# Did we found a space after to an open paren?
	cmpw $0x2820, (%rdi)
	je 2f
	# Did we found a space before to a close paren?
	cmpw $0x2029, (%rdi)
	je 3f
	jne 6f
2:
	# We write the open paren at effective index
	movb $0x28, (%r9)
	jmp 4f
3:
	# We write the close paren at effective index
	movb $0x29, (%r9)
	jmp 4f
4:
	# We increase the effective address
	incq %r9
	# We increase the cursor skipping the space
	addq $0x02, %rdi
5:	
	# We check if we finished the string
	cmpq %rdi, %rdx
	ja 1b
	jbe 7f
6:
	movb (%rdi), %r10b
	movb %r10b, (%r9)
	incq %rdi
	incq %r9
	jmp 5b
7:
	# We use %r8 to calculate the difference between starting and
	# ending strings
	movq %rdx, %r8
	subq %r9, %r8
	# We use that value to set the used buffer
	subq %r8, used_buffer(%rip)
	ret

	/*I used to have a large string flattener that was shorter
	in code. But that mess was increasingly hard to fully
	comprehend. So I broke it into a cummulative larger codebase
	but with more comprehensible chunks. Sorry*/
	
flat_string:
	movq %rdi, %rsi
	call eat_semicolon_comments
	movq %rsi, %rdi
	call eat_multiline_comments
	movq %rsi, %rdi
	call eat_repeated_spaces	
	movq %rsi, %rdi
	call eat_space_next_to_paren
	ret
	
/*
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
*/
