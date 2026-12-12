require_relative "lev_funcao"

marca = "iefp"
oficial = "iefp.pt"

dominios = [
  "secure-iefp-pt.com",
  "iefp.pt",
  "www.iefp.pt",
  "iefp.com"
]

dominios.each do |d|
  # 1. Verificar se o domínio contém a marca fora do domínio oficial
  nome_sem_tld = d.downcase.sub(/\Awww\./, "").split(".")[0...-1].join(".")
  nome_sem_tld = d.downcase.sub(/\Awww\./, "") unless d.count(".") >= 1
  nome_sem_tld = nome_sem_tld.gsub(/[^a-z0-9]/, "")

  contem_marca = nome_sem_tld.include?(marca) && d != oficial

  # 2. Verificar erros de digitação
  dist = levenshtein(d, oficial)
  erro_digitacao = dist.between?(1, 2)

  if contem_marca
    puts "#{d} ALERTA: contém a marca '#{marca}' fora do domínio oficial (#{oficial})"
  elsif erro_digitacao
    puts "#{d} ALERTA: possível erro de digitação do domínio oficial"
  else
    puts "#{d} OK"
  end
end

#secure-iefp-pt.com ALERTA: contém a marca 'iefp' fora do domínio oficial (iefp.pt)
#iefp.pt OK
#www.iefp.pt ALERTA: contém a marca 'iefp' fora do domínio oficial (iefp.pt)
#iefp.com ALERTA: contém a marca 'iefp' fora do domínio oficial (iefp.pt)

#  dist = levenshtein(d, oficial) - conta as correções entre o domínio (d) e o oficial. Uma ou duas: erro de digitação
#nome_sem_tld = nome_sem_tld.gsub(/[^a-z0-9]/, "") contem_marca = nome_sem_tld.include?(marca) && - tira o .pt ou .com e tudo o que não é letra ou algarismo, e procura a marca lá dentro...
#d != oficial - confirma que não é o próprio oficial. O && exige as duas coisas.
