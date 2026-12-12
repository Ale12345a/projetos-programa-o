# "le o proxy.log e diz-me se ha beaconing, ou seja ligacoes a intervalos regulares"
require "time"

horas = []

File.foreach("evidencias/evidencias/proxy/proxy.log") do |linha|
  campos = linha.chomp.split(" ")
  horas << Time.parse(campos[1])
end

horas.sort!
intervalos = horas.each_cons(2).map { |a, b| b - a }

media  = intervalos.sum.to_f / intervalos.size
desvio = Math.sqrt(intervalos.map { |x| (x - media)**2 }.sum / intervalos.size)
cv     = desvio / media

puts "Ligacoes analisadas: #{horas.size}"
puts "Intervalo medio:     #{media.round(1)} segundos"
puts "Desvio padrao:       #{desvio.round(1)}"
puts "Coeficiente de variacao: #{cv.round(3)}"
puts
puts cv < 0.10 ? "BEACONING DETETADO" : "Sem periodicidade suficiente. Nada a assinalar."

#Ligacoes analisadas: 140
#Intervalo medio:     17.2 segundos
#Desvio padrao:       16.3
#Coeficiente de variacao: 0.949

#Sem periodicidade suficiente. Nada a assinalar.


#  campos = linha.chomp.split(" ") - Parte a linha pelos espaços: origem, hora, método, destino...
#  horas << Time.parse(campos[1]) - Guarda só a hora (campo 1). A origem (campo 0) e o destino (campo 3) ficam para trás.
#  horas.sort! - poe as horas todas em ordem
#  intervalos = horas.each_cons(2).map { |a, b| b - a } - segundos entre cada hora e a seguinte - de máquinas e destinos diferentes, misturados.
