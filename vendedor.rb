class Vendedor < Funcionario # Herda da classe Funcionario

  attr_accessor :comissao # comissão do vendedor
  
  def initialize(id, nome, salario_base, comissao)
    super(id, nome, salario_base) # Chama o construtor da classe pai -> Funcionario
    @comissao = comissao # Inicializa a comissão do vendedor
  end

  def calcular_salario # Sobrescreve o método calcular_salario da classe pai
    @salario_base + @comissao
  end
  
end