require "ipaddr"

rede = IPAddr.new("192.168.1.0/24")

["192.168.1.50", "192.168.11.5", "203.0.113.9"].each do |ip|
  puts "#{ip}: #{rede.include?(ip) ? 'DENTRO' : 'FORA'}"
end

#192.168.1.50: DENTRO
#192.168.11.5: FORA
#203.0.113.9: FORA

#rede = IPAddr.new("192.168.1.0/24") - A rua: os endereços de 192.168.1.0 a 192.168.1.255. O /24 diz que os 3 primeiros números são o nome da rua
