# O servidor confirma uma password, como no inicio de sessao.
# Corre-se na pasta loja_9192, com o utilizador e a password:
#   ruby entrar.rb ana segredo123
# Precisa do ficheiro utilizadores_sal.txt na mesma pasta.
require "digest"

if ARGV.size < 2
  puts "Escreve o utilizador e a password:  ruby entrar.rb ana segredo123"
  exit
end
utilizador = ARGV[0]
password = ARGV[1]

# 1. Ir buscar a linha da conta a tabela de utilizadores.
linha = File.readlines("utilizadores_sal.txt").find { |l| l.start_with?("#{utilizador};") }
if linha.nil?
  puts "A conta #{utilizador} nao existe."
  exit
end
_nome, sal, guardado = linha.chomp.split(";")
puts "1. Na base de dados, a conta #{utilizador} tem:"
puts "   sal:             #{sal}"
puts "   valor guardado:  #{guardado}"

# 2. Juntar o sal a password que chegou do formulario, e dispersar.
calculado = Digest::SHA256.hexdigest(sal + password)
puts "2. O servidor junta o sal a password que chegou e dispersa:"
puts "   valor calculado: #{calculado}"

# 3. Comparar os dois valores.
if calculado == guardado
  puts "3. Os dois valores sao iguais: ENTRA."
else
  puts "3. Os dois valores sao diferentes: RECUSADO."
end
