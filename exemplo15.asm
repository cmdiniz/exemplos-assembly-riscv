# Programa baseado em exemplo do livro RISC-V Assembly Programming, de Edson Borin.
# https://riscv-programming.org/book/riscv-book.html

.globl main             	# Indica que a função principal é main

.data
msg_entrada:  .string "Digite n: "

.text                   	# Muda para a seção .text (código)

main:                   	# Programa principal          
    la a0, msg_entrada      # Mensagem "Digite n: "
	li a7, 4				# Configura chamada de sistema para imprimir string na tela
	ecall					# Chamada de sistema
	li a7, 5                # Configura chamada de sistema para ler um inteiro do teclado (resultado em a0)
	ecall					# Chamada de sistema
	jal fatorial			# Chama a função fatorial, o valor n estará em a0
	li a7, 1				# Configura chamada de sistema para imprimir um inteiro na tela (inteiro em a0)
	ecall					# Chamada de sistema
	li a7, 10	        	# Configura chamada de sistema para terminar programa
	ecall	        		# Chamada de sistema

fatorial:					# Função fatorial recursiva
	addi sp, sp, -8 		# Ajusta a pilha para ter espaço para 2 palavras (8 bytes)
	sw ra, 4(sp) 			# Salva na pilha endereço de retorno (return address, ra)
	li a1, 1				# Carrega a constante no registrador a1
	ble a0, a1, else 		# se n <= 1 vai para o else
	sw a0, 0(sp) 			# Salva na pilha o n (que está no a0)
	addi a0, a0, -1 		# Calcula o n-1, resultado em a0
	jal fatorial 			# Faz a chamada recursiva ao fatorial
	lw a1, 0(sp) 			# Carrega o n da pilha no registrador a1
	mul a0, a0, a1 			# a0 = fatorial(n-1) * n
	j fact_end 				# Desvia para fact_end
else:
	li a0, 1 				# Caso base, retorna 1 no a0 (registrador padrão para retorno)
fact_end:					# Finalização da função
	lw ra, 4(sp) 			# Restaura o endereço de retorno da pilha para ra
	addi sp, sp, 8 			# Ajusta o topo da pilha para deleter as 2 palavras (8 bytes)
	ret 					# Retorna da subrotina