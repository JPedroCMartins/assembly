.global _start
.intel_syntax noprefix

# A seção .bss é usada para alocar memória vazia (variáveis dinâmicas)
.section .bss
        buffer: .space 20       # Reserva 20 bytes de memória para montar a string do número

.section .text
_start:
        # Inicializando os primeiros números da sequência
        MOV r12, 0              # Atual (Fibonacci n-2)
        MOV r13, 1              # Próximo (Fibonacci n-1)
        MOV r14, 10             # Contador: Quantos números queremos gerar (10)

loop_fib:
        MOV rax, r12            # Coloca o número atual no rax para a função de impressão
        CALL print_num          # Chama a nossa função de imprimir número

        # Lógica matemática de Fibonacci: Novo = Atual + Próximo
        MOV r15, r12            # Salva o valor Atual temporariamente no r15
        ADD r15, r13            # r15 = Atual + Próximo
        MOV r12, r13            # O Próximo vira o Atual
        MOV r13, r15            # O resultado da soma vira o Novo Próximo

        DEC r14                 # Diminui nosso contador de loops
        CMP r14, 0
        JG loop_fib             # Se o contador for maior que 0 (Jump if Greater), repete

        # Encerrar o programa (sys_exit)
        MOV rax, 0x3c
        MOV rdi, 0
        SYSCALL

# -------------------------------------------------------------
# FUNÇÃO: print_num
# Recebe um número no registrador RAX e imprime no terminal
# -------------------------------------------------------------
print_num:
        MOV rcx, 10             # Base 10 (usaremos para dividir o número)
        LEA rsi, [buffer + 19]  # Aponta para o FINAL do buffer (vamos escrever de trás pra frente)
        MOV byte ptr [rsi], 10  # Coloca o código ASCII 10 ('\n' quebra de linha) no final
        DEC rsi                 # Move o ponteiro um passo para trás
        MOV r9, 1               # Contador do tamanho da string (já começa com 1 por causa do '\n')

convert_loop:
        XOR rdx, rdx            # Zera o registrador RDX (obrigatório antes da divisão)
        DIV rcx                 # Divide RDX:RAX por RCX (10). O Quociente fica em RAX, o Resto em RDX.
        ADD dl, '0'             # O resto (dígito de 0 a 9) está em DL. Somamos '0' (48) para virar texto
        MOV [rsi], dl           # Salva o caractere no nosso buffer de memória
        INC r9                  # Aumenta o contador de tamanho da string
        DEC rsi                 # Move o ponteiro de memória mais um passo para trás
        CMP rax, 0              # O quociente chegou a zero? (Acabaram os dígitos?)
        JNE convert_loop        # Se não, volta e divide de novo

        # Agora vamos imprimir (sys_write)
        INC rsi                 # Ajusta o ponteiro para apontar para o primeiro dígito gerado
        MOV rax, 0x01           # Função sys_write
        MOV rdi, 0x01           # stdout (tela)
        MOV rdx, r9             # Tamanho da string que calculamos
        SYSCALL                 # Chama o kernel para imprimir

        RET                     # Retorna para quem chamou (volta para a linha abaixo do CALL)
