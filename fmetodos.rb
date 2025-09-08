require_relative "gerente" 
require_relative "vendedor" 
require_relative "estagiario"

class Fmetodos # classe para definir os métodos do sistema de gerenciamento de funcionários

  def cadastrar_funcionario(lista_de_funcionarios) # método para cadastrar um novo funcionário

    id = lista_de_funcionarios.empty? ? 1 : lista_de_funcionarios.last.id + 1 # gera um ID único para cada funcionário baseado no último ID da lista ou 1 se a lista estiver vazia

    opt = 0
    while opt != 1 && opt != 2 && opt != 3 # loop para garantir que o usuário escolha uma opção válida

      puts " [1] Gerente [2] Vendedor [3] Estagiário"
      print " Escolha uma opção: " 
      opt = gets.chomp.to_i

      case opt # estrutura condicional para criar o tipo de funcionário escolhido
      when 1
        print " Digite o nome do gerente: "
        nome = gets.chomp
        print " Digite o salário do gerente: "
        salario = gets.chomp.to_f
        gerente = Gerente.new(id, nome, salario) # cria um novo objeto Gerente
        puts ""
        puts " Gerente cadastrado com sucesso!"
        print " Pressione Enter para continuar..."
        gets.chomp
        return gerente
        system "clear" # limpa a tela
      when 2
        print " Digite o nome do vendedor: "
        nome = gets.chomp
        print " Digite o salário do vendedor: "
        salario = gets.chomp.to_f
        print " Digite a comissão do vendedor: "
        comissao = gets.chomp.to_f
        vendedor = Vendedor.new(id, nome, salario, comissao) # cria um novo objeto Vendedor
        puts ""
        puts " Vendedor cadastrado com sucesso!"
        print " Pressione Enter para continuar..."
        gets.chomp
        return vendedor
        system "clear" 
      when 3
        print " Digite o nome do estagiário: "
        nome = gets.chomp
        print " Digite o salário do estagiário: "
        salario = gets.chomp.to_f
        estagiario = Estagiario.new(id, nome, salario) # cria um novo objeto Estagiario
        puts ""
        puts " Estagiário cadastrado com sucesso!"
        print " Pressione Enter para continuar..."
        gets.chomp
        return estagiario
        system "clear" 
      end
    end
  end

  def buscar_funcionario(parte_busca, lista_de_funcionarios) # método para buscar um funcionário
    
    part = parte_busca.downcase

     todos_os_funcionarios = lista_de_funcionarios.select do |func| 
      func.id.to_s.include?(part) || func.nome.downcase.include?(part)
    end

    if todos_os_funcionarios.empty?
      puts ""
      puts " Nenhum funcionário encontrado com: '#{part}'." # mensagem caso não haja funcionário encontrado
      print " Pressione Enter para continuar... "
      gets.chomp
      system "clear" 
      return
    end

    todos_os_funcionarios.each do |func|
      puts ""
      puts " ID: #{func.id}" 
      puts " Nome: #{func.nome}"
      puts " Salário R$: #{func.salario_base}"
      puts " Salário Calculado R$: #{func.calcular_salario}"
      puts " Cargo: #{func.class}"
    end
    puts ""
    print " Pressione Enter para continuar... "
    gets.chomp
    system "clear" 

  end

  def listar_funcionarios(lista_de_funcionarios) # método para listar todos os funcionários cadastrados
    if lista_de_funcionarios.empty? # verifica se a lista de funcionários está vazia
      puts " Nenhum funcionário cadastrado."
      print " Pressione Enter para continuar..."
      gets.chomp
      system "clear" 
    else
      lista_de_funcionarios.each do |funcionario| # itera sobre cada funcionário na lista
      puts " ID: #{funcionario.id} | Nome: #{funcionario.nome} | Salário: R$ #{funcionario.salario_base} | Cargo: #{funcionario.class}" # exibe as informações do funcionário
      end
      puts ""
      print " Pressione Enter para continuar..."
      gets.chomp
      system "clear" 
    end
  end

  def deletar_funcionario(id_deletar, lista_de_funcionarios)

   funcionario = lista_de_funcionarios.find { |func| func.id == id_deletar }

   if funcionario.nil? 
      puts ""
      puts " Nenhum funcionário encontrado com ID: #{id_deletar}"
      print " Pressione Enter para continuar..."
      gets.chomp
      system "clear"
   else
    lista_de_funcionarios.delete(funcionario)
      puts ""
      puts " Funcionário #{funcionario.nome} #{funcionario.class} deletado com sucesso!"
      print " Pressione Enter para continuar..."
      gets.chomp
      system "clear"
   end

  end

  def atualizar_funcionario(id_atualizar, lista_de_funcionarios)
  
    funcionario = lista_de_funcionarios.find { |func| func.id == id_atualizar}

    if funcionario.nil? 
      puts ""
      puts " Nenhum funcionário encontrado com ID: #{id_atualizar}"
      print " Pressione Enter para continuar..."
      gets.chomp
      system "clear"
    else
      opt = 0
      while opt != 1 && opt != 2 
        puts""
        puts" O que Deseja atualizar? [1] Nome [2] Salário "
        print " Escolha uma opção: " 
        opt = gets.chomp.to_i
        
        if opt == 1
          puts " Qual o nome para atualização? "
          print " Digite o nome: "
          nome = gets.chomp.to_s
          funcionario.nome = nome
          puts ""
          puts " Nome Atualizado com sucesso!"
          print " Pressione Enter para continuar..."
          gets.chomp
          system "clear"
        elsif opt == 2
          puts " Qual o Salário para atualização? "
          print " Digite o Salário: "
          salario = gets.chomp.to_f
          funcionario.salario_base = salario
          puts ""
          puts " Salário Atualizado com sucesso!"
          print " Pressione Enter para continuar..."
          gets.chomp
          system "clear"
        end
      end
    end

  end

  def calcular_salarios(lista_de_funcionarios)

    if lista_de_funcionarios.empty? # verifica se a lista de funcionários está vazia
      puts " Nenhum funcionário cadastrado."
      print " Pressione Enter para continuar..."
      gets.chomp
      system "clear" 
    else
      lista_de_funcionarios.each do |funcionario| # itera sobre cada funcionário na lista
      puts " ID: #{funcionario.id} | Cargo: #{funcionario.class} | Nome: #{funcionario.nome} | Salário Calculado: R$ #{funcionario.calcular_salario}" 
      end
      puts ""
      print " Pressione Enter para continuar..."
      gets.chomp
      system "clear" 
    end

  end


end # fim da classe Fmetodos
