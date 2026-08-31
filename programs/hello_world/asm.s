.global _start
.intel_syntax noprefix

.text
_start:
	# Chamada write (sys_write)
	MOV rax, 0x01
	MOV rdi, 0x01		# File descriptor 1 (stdout)
	LEA rsi, [world_str] 	# Ponteiro para string
	MOV rdx, 14		# Tamanho da string
	SYSCALL

	# Chamada exit (sys_exit)
	MOV rax, 0x3c
	MOV rdi, 0		# Codigo de retorno (0 = sucesso)
	SYSCALL

.section .data
	world_str: .asciz "hello, world!\n"
