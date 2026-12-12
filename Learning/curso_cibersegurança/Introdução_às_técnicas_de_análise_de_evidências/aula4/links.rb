require "uri"
texto = File.read("evidencias/evidencias/email/phishing.eml")
URI.extract(texto, ["http", "https"]).uniq.each do |u|
  puts "#{URI.parse(u).host} <- #{u}"
end

#secure-iefp-pt.com <- https://secure-iefp-pt.com/area-reservada/login?id=88213
#www.iefp.pt <- https://www.iefp.pt/

#URI.extract(texto, ["http", "https"]).uniq.each do |u| - encontra no texto tudo o que começa por http ou https, sem repetidos, e entrega um de cada vez (u)
#puts "#{URI.parse(u).host} <- #{u}" - desmonta cada um: o host é o servidor para onde o link leva. Escreve-o ao lado do link
