# DEMONSTRACAO do formador, sessao 6: a distancia entre dois pontos do globo.
# A conta (haversine) vem ja escrita no geo_funcoes.rb, que tem de estar ao lado,
# e e ANEXO OPCIONAL do capitulo 6: mostra-se a chamar, nao a explicar.
# Confere-se contra um caso cuja resposta se conhece: Lisboa-Porto, cerca de 274 km.
require_relative "geo_funcoes"

puts distancia_km(38.7223, -9.1393,   # Lisboa
                  41.1579, -8.6291)   # Porto


#274
