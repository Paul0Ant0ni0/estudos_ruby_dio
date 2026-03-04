# Tipos de dados

# A tipagem em Ruby é dinãmica

# Os tipos são: Integer, Float, Boolean, String, 
# Array (Lista ordenada), Symbol (Imutável), Hash (Coleções de dados)

puts "Tipos de dados\n\n"

a = "Ruby" #String
b = 10 #Integer
c = 13.5 #Float
d = ["oi", "tudo", "bem"] #Array
e = :teste #Symbol
f = :teste #Symbol
g = {curso: "Ruby", nivel: "Junior", ponto: 50} #Hash/Objeto: Chave e Valor


puts "Tipos: #{a.class}, #{b.class}, #{c.class}, #{d.class}, #{e.class}, #{g.class}"
puts "Possição do Symbol: #{e.object_id} #{f.object_id}" #Sempre ocupa a mesma posição
puts "Curso: #{g[:curso]}, Nivel: #{g[:nivel]}"


# Operadores Matematicos

#Soma (+), Subtração (-), Multiplicação (*), Divisão (/), Modulo/Resto (%), Expoente (**)

puts "\nOperadores Matematicos\n\n"

puts "Soma: #{1 + 2}"
puts "Subtração: #{50 - 15}"
puts "Multiplicação: #{3 * 3}"
puts "Divisão: #{15 / 3}"
puts "Modulo: #{13 %  3}"
puts "Expoente: #{2 ** 2}"


# String e seus métodos

#upcase, downcase, reverse, capitalize, <<, + ou concat, #{} (Interporlação)

puts "\nString e seus métodos\n\n"

charada = "Olá, mundo !"
nome = "paulo antonio"
puts charada.upcase
puts charada.downcase
puts charada.reverse
puts nome.capitalize
puts nome.capitalize << charada #Concatenação
puts nome.capitalize + charada #Concatenação
puts charada.concat(nome.capitalize) #Concatenação
puts "2 + 2 é igual a #{2+2}" #Interporlação
puts charada.upcase.reverse

# Entradas e Saidas

#gets.chomp


print "Digite o seu nome: "
nome = gets.chomp

print "Digite o seu sobrenome: "
sobrenome = gets.chomp

print "Seja bem-vindo #{nome} #{sobrenome}\n\n"

puts "Calculadora soma"

print "Digite o primeiro numero:"
num_one = gets.chomp.to_i
print "Digite o segundo numero:"
num_two = gets.chomp.to_i

print "A soma de #{num_one} + #{num_two} é #{num_one + num_two}\n\n"
