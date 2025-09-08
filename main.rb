require_relative "funcionario" # importa a classe Funcionario do arquivo funcionario.rb
require_relative "fmetodos"   # importa a classe Fmetodos do arquivo fmetodos.rb

class Main

  def initialize
    @lista_de_funcionarios = [] # lista de funcionários vazia para armazenar os funcionários cadastrados
    @f = Fmetodos.new # cria um objeto da classe Metodos para usar os métodos definidos nela
    iniciar_sistema # chama o método iniciar_sistema para iniciar o programa
  end

  def iniciar_sistema  # método para iniciar o programa

      sair = true # variável para controlar o loop
      while sair # condição de loop para continuar o programa

          puts " --------------------------------------------------------"
          puts "         SISTEMA DE GERENCIAMENTO DE FUNCIONÁRIOS"
          puts " --------------------------------------------------------"
          puts " [1] Cadastrar Funcionário [2] Listar Funcionários "
          puts " [3] Buscar Funcionário    [4] Atualizar Informações "
          puts " [5] Deletar Funcionário   [6] Calcular Salários [7] Sair "

          print " Digite uma opção: "
          opt = gets.chomp.to_i # opção digitada pelo usuário
          system "clear" # limpa a tela
          
          if opt == 1 # Opção para cadastrar funcionário

              puts " ---------------------------------------------------"
              puts "               CADASTRO DE FUNCIONÁRIO"
              puts " ---------------------------------------------------"
              puts ""

              func = @f.cadastrar_funcionario(@lista_de_funcionarios) # chama a função cadastrar_funcionario passando a lista_de_funcionarios como argumento e armazena o retorno na variável func
              @lista_de_funcionarios << func # adiciona o funcionário cadastrado na lista de funcionários

          elsif opt == 2 # opção para listar todos os funcionários

              puts " ---------------------------------------------------"
              puts "              LISTAGEM DE FUNCIONÁRIOS"
              puts " ---------------------------------------------------"
              puts ""

              @f.listar_funcionarios(@lista_de_funcionarios) # chama a função listar_funcionarios passando a lista_de_funcionarios como argumento
              puts ""
          
          elsif opt == 3 # opção para buscar um funcionário pelo nome ou ID
              
              puts " ---------------------------------------------------"
              puts "                 BUSCA DE FUNCIONÁRIO"
              puts " ---------------------------------------------------"
              puts ""

              print " Digite o Nome ou ID do funcionário que deseja buscar: "
              parte_busca = gets.chomp # parte digitada pelo usuário
              @f.buscar_funcionario(parte_busca, @lista_de_funcionarios) # chama a função buscar_funcionario passando a parte da busca e a lista_de_funcionarios 
              puts ""
            
          elsif opt == 4 # opção para atualizar as informações de um funcionário
              
              puts " ---------------------------------------------------"
              puts "             ATUALIZAÇÃO DE FUNCIONÁRIO"
              puts " ---------------------------------------------------"
              puts ""

              print " Digite o ID do funcionário que deseja atualizar: "
              id_atualizar = gets.chomp.to_i # ID digitado pelo usuário
              @f.atualizar_funcionario(id_atualizar, @lista_de_funcionarios) # chama a função atualizar_funcionario passando o ID e a lista_de_funcionarios
              puts ""
          
          elsif opt == 5 # opção para deletar um funcionário

              puts " ---------------------------------------------------"
              puts "               DELETAR FUNCIONÁRIO"
              puts " ---------------------------------------------------"
              puts ""

              print " Digite o ID do funcionário que deseja deletar: "
              id_deletar = gets.chomp.to_i # ID digitado pelo usuário
              @f.deletar_funcionario(id_deletar, @lista_de_funcionarios) # chama a função deletar_funcionario passando o ID e a lista_de_funcionarios
              puts ""
          
          elsif opt == 6 # opção para calcular o salário de todos os funcionários

              puts " ---------------------------------------------------"
              puts "               CÁLCULO DE SALÁRIOS"
              puts " ---------------------------------------------------"
              puts ""

              @f.calcular_salarios(@lista_de_funcionarios) # chama a função calcular_salarios passando a lista_de_funcionarios
              puts ""
          
          elsif opt == 7 # opção para sair do programa

              system "clear"
              puts " ---------------------------------------------------"
              puts "           OBRIGADO POR USAR NOSSO SISTEMA"
              puts " ---------------------------------------------------"
              sair = false # altera a variável sair para false, encerrando o loop
              break
          end
      end
  end
end

Main.new # cria um objeto da classe Main para iniciar o programa

