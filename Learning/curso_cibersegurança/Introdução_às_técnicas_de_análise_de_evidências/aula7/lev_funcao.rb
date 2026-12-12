# A funcao de Levenshtein, para ser usada pelos outros programas.
# Esta escrita e testada. Nao e preciso perceber o que esta aqui dentro
# para a usar — usa-se escrevendo levenshtein("palavra1", "palavra2").
def levenshtein(a, b)
  return b.length if a.empty?
  return a.length if b.empty?

  anterior = (0..b.length).to_a

  a.each_char.with_index do |ca, i|
    atual = [i + 1]
    b.each_char.with_index do |cb, j|
      custo = ca == cb ? 0 : 1
      atual << [atual[j] + 1, anterior[j + 1] + 1, anterior[j] + custo].min
    end
    anterior = atual
  end

  anterior.last
end


#puts levenshtein("kitten", "sitting")
#puts levenshtein("iefp", "ieefp")

#3
#1

#puts levenshtein("kitten", "sitting") - quantas coorreçoes no minimo?
