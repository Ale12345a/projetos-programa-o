# Ficheiro do passo 3 da ficha A6 — RECEBES PELO CHAT.
# O classificador do capitulo 6, aplicado a lista COMPLETA de enderecos do
# caso: os do acesso.log e os do proxy.log juntos.
#
# Usa o include? do IPAddr e nao o start_with? — comparar redes e nao texto.
require "ipaddr"

PRIVADAS = ["10.0.0.0/8", "172.16.0.0/12", "192.168.0.0/16"].map { |r| IPAddr.new(r) }

enderecos = []
File.foreach("evidencias/evidencias/web/acesso.log") { |l| enderecos << l.split(" ")[0] }
File.foreach("evidencias/evidencias/proxy/proxy.log") { |l| enderecos << l.split(" ")[0] }

internos, externos = enderecos.uniq.sort.partition do |ip|
  PRIVADAS.any? { |rede| rede.include?(IPAddr.new(ip)) }
end

puts "INTERNOS (#{internos.size})"
internos.each { |ip| puts "   #{ip}" }
puts
puts "EXTERNOS (#{externos.size})"
externos.each { |ip| puts "   #{ip}" }
puts
puts "Os externos sao os que interessam ao incidente: #{externos.size}."

#INTERNOS (3)
#   10.0.0.55
#   192.168.1.10
#   192.168.1.22

#EXTERNOS (1)
#   203.0.113.9

#Os externos sao os que interessam ao incidente: 1.

#IPs não roteáveis pelo Internet:
#classe A: 10.x.x.x
#classe B: 172.16.x.x a 172.31.x.x
#classe C: 192.168.x.x
