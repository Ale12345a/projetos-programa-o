require "uri"

morada = "Rua de Santa Catarina, Porto, Portugal"
chave = "A_TUA_CHAVE_API"

url = URI::HTTPS.build(
  host: "maps.googleapis.com",
  path: "/maps/api/geocode/json",
  query: URI.encode_www_form("address" => morada,"key" => chave)
  ).to_s

puts "Pedido construído (não enviado):"
puts url
# o programa imprime o URL, e fica por aqui, de proposito

#Pedido construído (não enviado):
#https://maps.googleapis.com/maps/api/geocode/json?address=Rua+de+Santa+Catarina%2C+Porto%2C+Portugal&key=A_TUA_CHAVE_API

#URI::HTTPS.build( - Monta um endereço https, peça a peça
#  host: "maps.googleapis.com", - Para onde vai: o servidor de mapas da Google
#  path: "/maps/api/geocode/json", - Que serviço: transformar uma morada em coordenadas
#  query: URI.encode_www_form("address" => morada, - O recado: a morada, escrita de forma segura para ir num endereço web...
#  "key" => chave) - e a chave, que diz á google quem pergunta
#  ).to_s - junta tudo num só texto
