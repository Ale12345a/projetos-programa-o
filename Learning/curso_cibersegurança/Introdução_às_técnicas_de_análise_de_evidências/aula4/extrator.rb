texto = <<~TEXTO
  Contacto: ana@empresa.pt
  Servidor suspeito: 192.168.1.10
  Domínio observado: exemplo.pt
  O utilizador recebeu uma mensagem ontem.
TEXTO

emails = texto.scan(/[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}/)
ips = texto.scan(/\b(?:\d{1,3}\.){3}\d{1,3}\b/)
dominios = texto.scan(/\b(?:[A-Za-z0-9-]+\.)+[A-Za-z]{2,}\b/)

puts "Emails:"
p emails.uniq

puts "\nIPs:"
p ips.uniq

puts "\nDomínios:"
p dominios.uniq
