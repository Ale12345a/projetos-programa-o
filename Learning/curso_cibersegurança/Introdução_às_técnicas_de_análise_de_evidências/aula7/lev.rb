# Solucao do passo 1 da ficha A7. A funcao vem ja escrita do ficheiro ao lado
# e nao e preciso perceber-lhe o interior para a usar.
#
# Os dois numeros tem de ser exatamente os que a turma contou a mao no inicio
# da sessao: 1 e 3. Se batem certo, acabaste de verificar um algoritmo.
require_relative "lev_funcao"

[["iefp", "ieefp"], ["kitten", "sitting"]].each do |a, b|
  puts "#{a} -> #{b}: #{levenshtein(a, b)}"
end
