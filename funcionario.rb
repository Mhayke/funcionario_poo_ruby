class Funcionario
  attr_accessor :id, :nome, :salario_base # atributos da classe Funcionario (como getters e setters)

  def initialize(id, nome, salario_base) # construtor da classe Funcionario
    @id = id
    @nome = nome
    @salario_base = salario_base
  end

  def calcular_salario # método para calcular o salário
    @salario_base
  end

end
