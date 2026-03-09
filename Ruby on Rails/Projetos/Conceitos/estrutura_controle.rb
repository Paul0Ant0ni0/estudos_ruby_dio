# Em Ruby, estruturas como if, unless e while NÃO criam um novo escopo de variável.
# Por isso, variáveis definidas dentro desses blocos continuam acessíveis fora deles.
# Times: Executa uma repetição determinado número de vezes
# Do/While (fazer equanto): Cria um laço de repetição e só para quando a condição BREAK for verdadeira

def tipo_almoco(dia)

  # Normaliza o texto para evitar problemas com maiúsculas/minúsculas
  dia = dia.downcase

  # Define o tipo de almoço de acordo com o dia informado
  if dia == 'domingo' # Comparação de valor
    almoco = 'especial'

  elsif dia == 'feriado'
    almoco = 'mais tarde'

  else
    almoco = 'normal'
  end

  # Exemplo de como essa lógica poderia ser escrita usando operador ternário
  # almoco = dia.downcase == 'domingo' ? 'especial' : 'normal'

  # Chama o método responsável por exibir a mensagem
  # Em Ruby, todo método sempre retorna algum valor (mesmo que seja nil)
  exibir_mensagem(almoco)

end

def restaurante
  puts '********************* SEJA BEM VINDO AO NOSSO RESTAURANTE DEV + *********************'
  print "Informe o dia da semana: "
  dia = gets.chomp.to_s

  print "#{tipo_almoco(dia)}"
end

def boate_girls
  puts '********************* SEJA BEM VINDO A BOATE GIRLS + *********************'

  puts "Para entrar no nosso estabelecimento é necessário informar a idade e genero!\n"

  print "Qual a sua idade: "
  idade = gets.chomp.to_i

  print "Qual a genero (F) ou (M): "
  genero = gets.chomp.to_s

  print "#{acesso(genero, idade)}"
end

# Método responsável apenas por exibir a mensagem ao usuário
def exibir_mensagem(tipo)
  puts "Hoje o nosso almoço é #{tipo} !"
end

def acesso(genero, idade)

  # Regra de acesso:
  # A entrada só é permitida se a pessoa tiver 18 anos ou mais
  # E o gênero informado for 'F'

  # O unless executa quando a condição for falsa.
  # Ou seja, se a idade for menor que 18 OU o gênero não for 'F',
  # a mensagem de acesso negado será exibida.

  return puts "Acesso negado! Genero ou idade inválida" unless idade >= 18 && genero.upcase == 'F'

  # Caso passe na validação, o acesso é permitido
  return puts "Acesso permitido!"
end

def calculo_imc
  puts "********* Cálculo de Indice de Massa Corporal ***********\n"
  print "Digite a sua altura:"
  altura = gets.chomp.to_f
  print "Digite o seu peso: "
  peso = gets.chomp.to_f

  imc = peso / (altura ** 2)

  case imc
    when 1...17 # Range/Intervalo
      puts 'Muito abaixo do peso ideal'
    when 17...18.48
      puts 'Abaixo do peso'

    when 18.5...24.99
      puts 'Peso normal'
    when 25...29.99
      puts 'Acima do peso'

    when 30...34.99
      puts 'Obecidade Grau I'
    when 35...34.99
      puts 'Obecidade Grau II'

    when 40...500
      puts 'Obecidade Grau III (morbida)'
    else
      puts 'Valor inválido !'
  end
end

def listar_livros
  puts "********* Biblioteca de Livros de <Ti> ***********\n"
  print "Digite o nome do livro:"
  nome_pesquisa = gets.chomp.to_s
  cont = 0

  livros_ti = ["Entendendo Algoritmos", "Código Limpo", "O Programador Pragmático", "Code Complete 2", "Arquitetura Limpa"]

  for livro in livros_ti
    
    if livro.upcase.include?(nome_pesquisa.upcase) #include é método que compara o valor com a string
      puts "O livro #{livro} localizado na pratileira A#{cont}"
    
    elsif livros_ti.size  == (cont + 1)
      puts "Livro indisponivel!"
    else 
      puts "Pesquisando..."
    end

    cont += 1
  end

  
end

def calculadora
  puts "********* Calculadora ***********\n"
  puts "Qual a operação!\n"
  puts "(1) - Multiplicação, (2) - Divisão, (3) - Soma, (4) - Subtração"
  print "Digite o nº da operação: "
  operacao = gets.chomp.to_i
  print "Qual o nº que deseja calcular: "
  numero = gets.chomp.to_i

 calculo(numero, operacao)
  
end

def multplicacao(one, two)
  puts "#{one} X #{two} = #{one * two}"
end

def divisao(one, two)
  puts "#{one} / #{two} = #{one.to_f / two}"
end

def soma(one, two)
  puts "#{one} + #{two} = #{one + two}"
end

def subtracao(one, two)
  puts "#{one} - #{two} = #{one - two}"
end


def calculo(n, operacao)
  max = 10
  int = 1
  

  while int <= max
  
    multplicacao(n, int) if operacao == 1
    divisao(n, int) if operacao == 2
    soma(n, int) if operacao == 3
    subtracao(n, int) if operacao == 4
    int +=1
  end
end


def controle_times
  # 6.times {print ' Hello World!'}
  # 4.times do
  #   puts "Olá, gafanhoto!"
  # end
  20.times do |contador|
    puts "#{contador}"
  end
  
end



def controle_do_while
  contador = 1
  loop do
    puts "#{contador};"

    if contador == 20
      puts "Terminou"
      break
    end 
    # Incremento = contador = contador + 1
    contador +=1 
  end
end

def init_system
  # restaurante
  # boate_girls
  # calculo_imc
  # listar_livros
  # calculadora
  # controle_times
  controle_do_while

  
end

# Inicializa o sistema
init_system