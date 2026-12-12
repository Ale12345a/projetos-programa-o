# Solucao do passo 5 da ficha A5: o resolver.rb corrigido, com a MESMA lista.
#
# Sao duas linhas de diferenca — o begin/rescue a volta da consulta. Repara no
# que se ganha: a lista TODA e percorrida, e um dominio que nao resolve fica
# assinalado em vez de omitido. Um dominio que nao resolve e informacao, nao e
# falta de informacao.
require "resolv"

# O RESOLVEDOR DE DNS, E A LINHA COMENTADA E A LENTA.
#
# Por omissao o Resolv usa a lista de servidores de nomes que a TUA rede anuncia
# e tenta-os pela ordem em que la estao. E vulgar um router anunciar servidores
# que nao respondem, sobretudo servidores IPv6: nesse caso cada consulta espera
# pelo tempo limite de cada um antes de chegar ao que funciona. Medido num
# portatil ligado a uma rede dessas — dos cinco servidores anunciados so um
# respondia — DEZ segundos por dominio, e QUARENTA num dominio que nao existe.
#
# As tres linhas a seguir mandam perguntar a dois servidores publicos e poem um
# tempo limite de 3 segundos. A resposta e a mesma, a mensagem de erro e a mesma,
# e a consulta passa a 0,07 segundos. O tempo limite nao e enfeite: numa rede que
# bloqueie o DNS externo, sem ele sao 150 segundos ate desistir, com ele sao 6.
# Resolv::DefaultResolver.replace_resolvers([Resolv::Hosts.new, Resolv::DNS.new])
RESOLVEDOR = Resolv::DNS.new(nameserver: ["1.1.1.1", "8.8.8.8"])
RESOLVEDOR.timeouts = 3
Resolv::DefaultResolver.replace_resolvers([Resolv::Hosts.new, RESOLVEDOR])


SUSPEITOS = ["iefp.pt", "dominio-que-nao-existe-9191.pt", "www.google.com"]
SUSPEITOS.each do |d|
  begin
    puts "#{d.ljust(34)} #{Resolv.getaddress(d)}"
  rescue => e
    puts "#{d.ljust(34)} NAO RESOLVE — #{e.class}"
  end
end

#iefp.pt                            213.205.70.14
#dominio-que-nao-existe-9191.pt     NAO RESOLVE — Resolv::ResolvError
#www.google.com                     142.251.154.119
