
require "resolv"

def registos(dominio)
  r = Resolv::DNS.new(nameserver: ["1.1.1.1", "8.8.8.8"])
  r.timeouts = 3

  {
    "A" => r.getresources(dominio, Resolv::DNS::Resource::IN::A).map { |x| x.address.to_s },
    "MX" => r.getresources(dominio, Resolv::DNS::Resource::IN::MX).sort_by(&:preference).map { |x| "#{x.preference} #{x.exchange}" }
  }
ensure
  r.close if r
end

dominio = "google.com" # Substitui pelo domínio escolhido

puts "DOMÍNIO: #{dominio}"

registos(dominio).each do |tipo, valores|
  puts "#{tipo}: #{valores.empty? ? "(nenhum)" : valores.join(" | ")}"
end

#DOMÍNIO: google.com
#A: 216.58.205.174
#MX: 10 smtp.google.com
