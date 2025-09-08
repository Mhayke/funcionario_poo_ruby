class Estagiario < Funcionario # herda de Funcionario

  def calcular_salario # sobreescreve o método da superclasse
    @salario_base / 2       # estagiários recebem metade do salário base
  end
  
end
