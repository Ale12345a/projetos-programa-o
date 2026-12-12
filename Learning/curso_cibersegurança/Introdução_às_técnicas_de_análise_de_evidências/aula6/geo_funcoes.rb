# As duas funcoes de apoio da sessao 6, para serem usadas pelo geo.rb.
# Estao escritas e testadas. Nao e preciso perceber o que esta aqui dentro
# para as usar: localizar("203.0.113.9") e distancia_km(lat1, lon1, lat2, lon2).
require "ipaddr"

BASE = []
File.foreach("evidencias/geo_didatico.csv") do |l|
  next if l.start_with?("#") || l.strip.empty?
  rede, pais, cidade, lat, lon = l.chomp.split(",")
  BASE << { rede: IPAddr.new(rede), pais: pais, cidade: cidade,
            lat: lat.to_f, lon: lon.to_f }
end

def localizar(ip)
  alvo = IPAddr.new(ip)
  BASE.find { |e| e[:rede].include?(alvo) }
end

# Formula de haversine. Explicada no anexo OPCIONAL do capitulo 6 do manual.
def distancia_km(lat1, lon1, lat2, lon2)
  r   = 6371.0
  rad = Math::PI / 180
  dlat = (lat2 - lat1) * rad
  dlon = (lon2 - lon1) * rad
  a = Math.sin(dlat / 2)**2 +
      Math.cos(lat1 * rad) * Math.cos(lat2 * rad) * Math.sin(dlon / 2)**2
  (2 * r * Math.asin(Math.sqrt(a))).round
end

#dlat e dlon - As diferenças de latitude e de longitude, já convertidas para radianos.
#(2 * r *Math.asin(Math.sqrt(a))).round - O resultado em quilómetros, arredondado ao inteiro.

#Math::PI - O valor de pi, dentro do módulo Math.
#Math.sin .cos.asin .sqrt - Seno, cosseno, arco-seno e raiz quadrada.
#x**2 - Eleva ao quadrado.
#.round - Arredonda ao inteiro mais próximo; com argumento, ao número de casas indicado.
