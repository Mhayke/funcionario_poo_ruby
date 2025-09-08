class Gerente < Funcionario # Herda de Funcionario

  def calcular_salario # Sobrescreve o método calcular_salario
    @salario_base + 1500 # Adiciona um bônus fixo ao salário base
  end

end