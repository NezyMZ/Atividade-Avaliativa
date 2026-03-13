programa
{
	inclua biblioteca Util
	cadeia nomes[9999]
	cadeia telefones[9999]
	inteiro total_matriculados = 0 
    inteiro total_aulas = 0
	inteiro faturamento_matricula = 0, faturamentoAulas = 0
	logico armarios[30]
	
    funcao inicio()
    {
		  menu()
    }

    funcao menu()
    {
      para(inteiro i=0; i < 30; i++){
          armarios[i] = falso
		}
        inteiro opcao = 0

        faca{
        	  limpa()
            exibirMenu()
            leia(opcao)
            escolha(opcao){

            caso 1: limpa()
            novaMatricula()
            Util.aguarde(2000)
            pare
            caso 2: limpa()
            aulaPersonal()
            Util.aguarde(2000)
            pare
            caso 3: limpa()
            listarArmario()
            Util.aguarde(2000)
            pare
            caso 4: limpa()
            faturamento()
            Util.aguarde(2000)
            pare
            caso 5: limpa()
            escreva("Saindo do programa...")
            		Util.aguarde(2000)
            pare
            caso contrario: escreva("Opção invalida! Tente novamente")
            pare
        }

        }enquanto(opcao != 5)
    }
    funcao exibirMenu(){
        escreva("---------------------\n")
        escreva("     Força Total        ")
        escreva("\n---------------------\n")
        escreva("1- Nova matricula\n")
        escreva("2- Aula personal\n")
        escreva("3- Listar armario\n")
        escreva("4- Faturamento\n")
        escreva("5- Sair do programa\n")
        escreva("\n---------------------\n")
        escreva("Escolha uma opção: ")
    }

    funcao novaMatricula(){
     
        inteiro indice = total_matriculados
	   inteiro nova_matricula = total_matriculados ++ 
        caracter armario 
        inteiro num_armario =0

        escreva("---- Nova matricula ----\n")
        escreva(" Sua matricula é: ", nova_matricula) 
        escreva("\n Digite seu nome: ")
        leia (nomes[indice])

        escreva("Digite seu telefone: ")
        leia (telefones[indice])

        escreva("Deseja utilizar armário? (s/n) " )
        leia (armario)

        se (armario == 's' ou armario == 'S' ){
            escreva ("Digite o número do armário: ")
            leia (num_armario)
            
            enquanto (verificarNumeroArmario(num_armario) == falso){ 
                escreva("Número inválido digite novamente: ")
                leia (num_armario)
                
            }

            se (verificarArmarioOcupado(num_armario) == falso){
                armarios[num_armario - 1] = verdadeiro 
                escreva ("\n Armário reservado: \n")
            }senao {
                escreva ("\n Armário ocupado: \n")  
            }
        }
        faturamento_matricula = faturamento_matricula + 200
        escreva ("Matrícula realizada com sucesso! valor R$ 200,00\n")
    }

    funcao logico verificarNumeroArmario (inteiro num){
        retorne (num >= 1 e num <= 30)
    }

    funcao logico verificarArmarioOcupado (inteiro num){
        retorne armarios[num - 1]
    }
    funcao aulaPersonal(){
    	inteiro matricula, tipoAula, musculacao = 0, personal = 0
    	cadeia data
    	
    	faca{ 
    		escreva("Digite sua matricula: ")
    		leia(matricula)
    		se(matricula < 1 ou matricula > total_matriculados){
    			escreva("Matricula Invalida\n")
    		}
    		
		}enquanto(matricula < 1 ou matricula > total_matriculados)
        escreva("Deseja marcar em qual data? DD/MM/AAAA")
        leia(data)

        escreva("Escolha uma opção:\n")
        escreva("1 - Musculação personal R$100\n")
        escreva("2 - Aula funcional R$80\n Digite sua opção: ")
        leia(tipoAula)

        escolha(tipoAula){

        caso 1: escreva("Aula de musculação personal marcada! ")
            musculacao++
            faturamentoAulas+=100
        pare
        caso 2: escreva("Aula funcional marcada! ")
            personal++
            faturamentoAulas+=80
        pare
        caso 3: escreva("Saindo... ")
            Util.aguarde(2000)
            menu()
        pare
        caso contrario: escreva("Opção Invalida! ")
        pare
      }
      total_aulas = musculacao + personal
    }

    funcao listarArmario()
    {
    		para(inteiro i=0; i < 30; i++)
    		{
			se(armarios[i] == verdadeiro){
				escreva("Armário ",i+1,": Ocupado!\n")
			}senao{
				escreva("Armário ",i+1,": Livre!\n")
			}
			
		}
    }

    funcao faturamento()
    {
    	escreva(" ------ FATURAMENTO -----\n")
    	escreva("\n Numero de matrículas realizadas: ", total_matriculados,"\n")
    	escreva("\n Numero de aulas personal: ", total_aulas,"\n")
    	escreva("\n Total faturado com matriculas: ", faturamento_matricula,"\n")
    	escreva("\n Total faturado com aulas: ", faturamentoAulas,"\n")
    	escreva("\n Total geral arrecadado: ", faturamento_matricula + faturamentoAulas,"\n")
    }
}


/* $$$ Portugol Studio $$$ 
 * 
 * Esta seção do arquivo guarda informações do Portugol Studio.
 * Você pode apagá-la se estiver utilizando outro editor.
 * 
 * @POSICAO-CURSOR = 4488; 
 * @PONTOS-DE-PARADA = ;
 * @SIMBOLOS-INSPECIONADOS = ;
 * @FILTRO-ARVORE-TIPOS-DE-DADO = inteiro, real, logico, cadeia, caracter, vazio;
 * @FILTRO-ARVORE-TIPOS-DE-SIMBOLO = variavel, vetor, matriz, funcao;
 */