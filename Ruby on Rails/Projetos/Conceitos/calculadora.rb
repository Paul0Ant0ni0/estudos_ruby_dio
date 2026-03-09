def menu
  puts "\n\n********* Calculadora ***********\n\n"
  puts "Qual a operação!\n"
  puts "(0) - Sair, (1) - Multiplicação, (2) - Divisão, (3) - Soma, (4) - Subtração"

  print "Digite o nº da operação: "
  operacao = gets.chomp.to_i

  # se escolher sair, retorna 0
  return 0 if operacao == 0

  print "Digite o 1º número: "
  primeiro = gets.chomp.to_i

  print "Digite o 2º número: "
  segundo = gets.chomp.to_i

  calculadora(operacao, primeiro, segundo)
end


def calculadora(operacao, one, two)
  case operacao
  when 1
    puts "#{one} X #{two} = #{one * two}"
  when 2
    puts "#{one} / #{two} = #{one.to_f / two}"
  when 3
    puts "#{one} + #{two} = #{one + two}"
  when 4
    puts "#{one} - #{two} = #{one - two}"
  else
    puts "Operação inválida!"
  end
end


def init_system
  loop do
    resultado = menu
    break if resultado == 0
  end

  system "clear"
  puts "Sistema encerrado!"
end


init_system