require "uri"
require "set"

EMAIL = /[A-Za-z0-9._%+\-]+@[A-Za-z0-9.\-]+\.[A-Za-z]{2,}/
URL   = /https?:\/\/[^\s<>"']+/

texto = File.read("evidencias/evidencias/email/phishing.eml", encoding: "UTF-8")
da_mensagem = (texto.scan(URL).map { |u| URI.parse(u).host } +
               texto.scan(EMAIL).map { |e| e.split("@").last }).compact.to_set

do_proxy = Set.new
File.foreach("evidencias/evidencias/proxy/proxy.log") do |l|
  destino = l.split(" ")[3]
  do_proxy << destino.split(":").first if destino
end

puts "DOMINIOS DA MENSAGEM (#{da_mensagem.size})"
da_mensagem.sort.each { |d| puts "   #{d}" }
puts
puts "DOMINIOS DO PROXY (#{do_proxy.size})"
do_proxy.sort.each { |d| puts "   #{d}" }
puts
puts "NOS DOIS"
comuns = (da_mensagem & do_proxy).sort
comuns.each { |d| puts "   #{d}" }
puts
puts "SO NA MENSAGEM — pedidos que esta maquina nunca fez"
(da_mensagem - do_proxy).sort.each { |d| puts "   #{d}" }
puts
puts "SO NO PROXY"
puts (do_proxy - da_mensagem).sort

#DOMINIOS DA MENSAGEM (5)
#   exemplo.pt
#   iefp.pt
#   mail.secure-iefp-pt.com
#   secure-iefp-pt.com
#   www.iefp.pt

#DOMINIOS DO PROXY (5)
#   cdn-update.example.net
#   teams.microsoft.com
#   www.google.com
#   www.iefp.pt
#   www.publico.pt

#NOS DOIS
#   www.iefp.pt

#SO NA MENSAGEM — pedidos que esta maquina nunca fez
#   exemplo.pt
#   iefp.pt
#   mail.secure-iefp-pt.com
#   secure-iefp-pt.com

#SO NO PROXY
#cdn-update.example.net
#teams.microsoft.com
#www.google.com
#www.publico.pt


#$grep -i 'spf\|dkim\|dmarc' evidencias/evidencias/email/phishing.eml
#        spf=fail (sender IP is 198.51.100.77) smtp.mailfrom=iefp.pt;
#        dkim=none;
#        dmarc=fail (p=quarantine) header.from=iefp.pt
