require "ipaddr"
BASE = []
File.foreach("evidencias/geo_didatico.csv") do |l|
  next if l.start_with?("#") || l.strip.empty?
  rede, pais, cidade, = l.chomp.split(",")
  BASE << { rede: IPAddr.new(rede), pais: pais, cidade: cidade }
end
["203.0.113.9", "198.51.100.7"].each do |ip|
  e = BASE.find { |x| x[:rede].include?(IPAddr.new(ip)) }
  puts "#{ip}: #{e ? e[:cidade] : 'desconhecido'}"
end

#203.0.113.9: Sao Paulo
#198.51.100.7: Moscovo

#  next if l.start_with?("#") || l.strip.empty? - Salta os comentários (#) e as linhas vazias
#  rede, pais, cidade, = l.chomp.split(",") - parte a linha pelas vírgulas. A vírgula a seguir a cidade deita fora a latitude e a longitude
#  BASE << { rede: IPAddr.new(rede), pais: pais, cidade: cidade } - Guarda a linha na BASE, com 3 gavetas. A rede passa a IPAddr, para poder responder ao include?
#  e = BASE.find { |x| x[:rede].include?(IPAddr.new(ip)) } - Procura a 1º linha cuja rede contém o endereço. Se nenhuma o contiver, e fica nil.
