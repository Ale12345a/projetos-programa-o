require "ipaddr"
rede = IPAddr.new("192.168.1.0/24")
["192.168.1.50", "192.168.11.5", "203.0.113.9"].each do |ip|
  puts "#{ip}: #{ip.start_with?("192.168.1") ? 'DENTRO' : 'FORA'}"
end

#versão errada:
#192.168.1.50: DENTRO
#192.168.11.5: DENTRO
#203.0.113.9: FORA
