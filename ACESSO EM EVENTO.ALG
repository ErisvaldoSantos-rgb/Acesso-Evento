Algoritmo "Acesso em Evento"
// Disciplina   : [Linguagem e Lógica de Programação]
// Professor   : Antonio Carlos Nicolodi
// Descrição   : Aqui você descreve o que o programa faz! (função)
// Autor(a)    : Nome do(a) aluno(a)
// Data atual  : 04/05/2026
Var
   // Seção de Declarações das variáveis
   Nome, acompanhante :Caractere

   idade, opcao, tipoIngresso, totalp, qtdInteira , qtdMeia, qtdVip, qtdNegado:Inteiro

Inicio
   // Seção de Comandos, procedimento, funções, operadores, etc...
   totalp <- 0
   qtdInteira <- 0
   qtdMeia  <- 0
   qtdVip <- 0
   qtdNegado <- 0

   Repita

      escreval("==== Controle De Acessos Em Eventos ====")

      escreval("MENU")

      escreval("1 - Cadastrar Participante ")

      escreval("2 - Exibir relatório parcial ")

      escreval("3 - Encerrar sistema ")

      leia(opcao)

      escolha opcao

      caso 1

         escreval("Cadastrar Participante")

         escreval("Digite seu nome: ")

         leia(nome)

         Repita
            escreval("Digite sua idade: ")

            leia(idade)

            se idade <= 0 Entao

               escreval("Idade inválida tente novamente ")

            fimse

         ate idade > 0

         repita

            escreval("Tipo de ingresso")

            escreval(" 1 - Inteira ")

            escreval(" 2 - Meia")

            escreval(" 3 - Vip")

            leia(tipoIngresso)

            se (tipoIngresso < 1) ou (tipoIngresso > 3) Entao

               escreval("Tipo inválido tente novamente ")

            fimse

         ate (tipoIngresso >= 1) e (tipoIngresso <= 3)

         se tipoIngresso = 3 Entao

            qtdVip <- qtdVip + 1

            totalp <- totalp + 1

            escreval("Acesso vip permitido ")

         senao

            se idade < 12 Entao

               escreva("Possui acompanhante ?(S/N)")

               leia(acompanhante)

               se (acompanhante = "S") ou (acompanhante = "s")entao

                  totalp <- totalp + 1

                  se tipoIngresso = 1 Entao

                     qtdInteira <- qtdInteira + 1

                     escreval("Acesso permitido inteira ")

                  senao

                     se (idade <= 21) ou (idade >= 60)entao

                        qtdMeia <- qtdMeia + 1

                        escreval("Acesso permitido Meia entrada ")

                     senao

                        totalp <- totalp - 1
                        qtdNegado <- qtdNegado + 1

                        escreval("Acesso negado meia entrada não permitido ")

                     fimse

                  fimse

               senao

                  qtdNegado <- qtdNegado + 1

                  escreval("Acesso negado menor sem acompanhante ")

               fimse

            senao

               se tipoIngresso = 1 Entao

                  qtdInteira <- qtdInteira + 1

                  totalp <- totalp + 1

                  escreval("Acesso permitido inteira ")

               senao

                  se (idade <= 21) ou (idade >= 60)entao

                     qtdMeia <- qtdMeia + 1

                     totalp <- totalp + 1

                     escreval("Acesso permitido Meia entrada ")

                  senao

                     qtdNegado <- qtdNegado + 1

                     escreval("Entrada inválida acesso não permitido para esta idade ")

                  fimse

               fimse

            fimse

         fimse

      Caso 2

         escreval("==== Relatório do evento ====")

         escreval("Total de participantes : ", totalp)

         se totalp > 0 Entao

            escreval("Inteira: ",qtdInteira ,"(", (qtdInteira * 100)/ totalp:3:0,"%)" )

            escreval("Meia: ",qtdMeia ,"(", (qtdMeia * 100)/ totalp:3:0,"%)" )

            escreval("Vip: ",qtdVip ,"(", (qtdVip * 100)/ totalp:3:0,"%)" )

         senao

            escreval("Inteira: 0 (0%)")

            escreval("Meia: 0 (0%)")

            escreval("Vip: 0 (0%)")

         fimse

         escreval("Entradas negadas: ",qtdNegado )

      Caso 3


         escreval("Sistema encerrado ")

      Outrocaso

         escreval("Opção inválida tente novamente ")

      fimescolha

   ate opcao = 3

Fimalgoritmo