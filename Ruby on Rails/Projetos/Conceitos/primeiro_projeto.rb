# Crie um programa que de a saída do nome e idade do usuário


puts "************** Biblioteca Digital Inovation One **************\n\n"

puts "Para acessar o sistema é nessário validar os seus dados, como nome e idade!"
print "Digite o seu nome completo:"
nome_user = gets.chomp
print "Digite a sua idade:"
idade_user = gets.chomp.to_i

puts "\n\nAcesso liberado ! "

puts "Dados validados com sucesso !\n\n"
puts "Nome: #{nome_user}; Idade: #{idade_user}! "

