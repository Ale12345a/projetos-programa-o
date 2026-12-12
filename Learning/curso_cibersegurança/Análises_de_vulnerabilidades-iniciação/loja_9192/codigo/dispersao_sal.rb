# Demonstração do formador, passo 5 da ficha A6: a mesma password, com sal.
# Não vai para a turma. Corre-se na pasta loja_9192:  ruby dispersao_sal.rb
require "digest"
require "securerandom"

password = "segredo123"

# Duas contas, a mesma password, cada uma com o seu sal.
["Ana", "Rui"].each do |conta|
  sal = SecureRandom.hex(3)
  valor = Digest::SHA256.hexdigest(sal + password)
  puts "#{conta}: sal #{sal} -> #{valor[0, 16]}..."
end
