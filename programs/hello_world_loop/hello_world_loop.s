.global _start
.intel_syntax noprefix

.text
_start:
	MOV r12, 5

loop_imprimir:
	MOV rax, 0x01
	MOV rdi, 0X01
	LEA rsi, [world_str]
	MOV rdx, 14
	SYSCALL

	DEC r12
	CMP r12, 0
	JNE loop_imprimir



exit:
	MOV rax, 0x3c
	MOV rdi, 0
	SYSCALL

.section .data
	world_str: .asciz "hello, world!\n"
