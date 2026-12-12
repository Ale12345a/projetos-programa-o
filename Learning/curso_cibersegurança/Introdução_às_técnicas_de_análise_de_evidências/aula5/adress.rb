require "resolv"

["iefp.pt", "secure-iefp-pt.com"].each do |d|
  puts "#{d}: #{Resolv.getaddress(d)}"
end

#  puts "#{d}: #{Resolv.getaddress(d)}" - pergunta o endereço do nome e escreve-o. Se o nome não existir, não escreve "nada": o programa pára com o Resolv::ResolvError
