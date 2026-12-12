require "resolv"

["iefp.pt", "secure-iefp-pt.com"].each do |d|
  puts "#{d}: #{Resolv.getaddress(d)}"
end
#iefp.pt: 213.205.70.14
#/usr/lib/ruby/3.2.0/resolv.rb:94:in `getaddress': no address for secure-iefp-pt.com (Resolv::ResolvError)
#        from /usr/lib/ruby/3.2.0/resolv.rb:44:in `getaddress'
#        from dns.rb:4:in `block in <main>'
#        from dns.rb:3:in `each'
#        from dns.rb:3:in `<main>'

#  puts "#{d}: #{Resolv.getaddress(d)}" - pergunta o endereço do nome e escreve-o. Se o nome não existir, não escreve "nada": o programa pára com o Resolv::ResolvError
