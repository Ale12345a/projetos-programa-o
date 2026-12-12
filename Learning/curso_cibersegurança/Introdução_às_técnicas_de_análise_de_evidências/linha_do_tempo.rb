# PROJETO FINAL DA UFCD 9191 — A LINHA DO TEMPO DO ATAQUE.
#
# Este programa vem PRONTO: corre-se e le-se. Nao tem nada de novo: e feito com
# os programas que fizeste nas sessoes 1 a 8, um bloco por sessao, pela ordem em
# que os fizeste. Cada bloco diz de que programa vem. Onde houve alguma mudanca,
# o comentario diz qual e porque.
#
# Corre-se dentro da pasta evidencias_9191 (a que tem a pasta evidencias, o
# geo_didatico.csv, o geo_funcoes.rb e o lev_funcao.rb):
#     ruby linha_do_tempo.rb
# Para guardar o que sai num ficheiro:
#     ruby linha_do_tempo.rb > linha_do_tempo.txt
require "time"
require "uri"
require "resolv"
require "ipaddr"

def sessao(numero, programa, o_que)
  puts
  puts "=" * 76
  puts "#{numero} — #{programa}"
  puts o_que
  puts "=" * 76
end

# ---------------------------------------------------------------- SESSAO 1
sessao "S01", "conta2.rb (ficha A1, passo 4)",
       "Os ficheiros da pasta evidencias, incluindo o escondido."
ficheiros = Dir.glob("evidencias/**/*", File::FNM_DOTMATCH)
            .select { |c| File.file?(c) }
puts ficheiros.size
puts ficheiros

# O ficheiro escondido que o conta2.rb encontrou, linha a linha.
puts
puts "O que tem o .bash_history (os comandos escritos no servidor; nao tem horas):"
File.foreach("evidencias/sistema/.bash_history").with_index(1) do |l, n|
  puts "   .bash_history:#{n}  #{l.chomp}"
end

# ---------------------------------------------------------------- SESSAO 2
sessao "S02", "campos.rb (ficha A2, passo 2)",
       "Cada linha do auth.log separada em hora | maquina | mensagem."
PADRAO = /^(?<mes>\w{3})\s+(?<dia>\d+)\s+(?<hora>[\d:]+)\s+(?<maquina>\S+)\s+(?<resto>.*)$/
File.foreach("evidencias/sistema/auth.log") do |l|
  m = PADRAO.match(l)
  puts m ? "#{m[:hora]} | #{m[:maquina]} | #{m[:resto]}" : "IGNORADA: #{l}"
end

# ---------------------------------------------------------------- SESSAO 3
sessao "S03", "juntar.rb (ficha A3, passo 5)",
       "A linha do tempo: tudo em UTC, por ordem de hora."
eventos = []
File.foreach("evidencias/web/fonte_a.log") do |l|
  epoch, ip, ev = l.split(" ")
  eventos << "#{Time.at(epoch.to_i).utc.iso8601}  fonte_a  #{ip} #{ev.chomp}"
end
File.foreach("evidencias/web/fonte_b.log") do |l|
  ts, resto = l.split(" ", 2)
  eventos << "#{Time.parse(ts).utc.iso8601}  fonte_b  #{resto.chomp}"
end
FUSOS = { "EDT" => "-04:00", "WEST" => "+01:00", "UTC" => "+00:00" }
ANO_DO_CASO = 2026
File.foreach("evidencias/web/fonte_c.log") do |l|
  m = l.match(/^(\w{3}\s+\d{1,2}\s\d{2}:\d{2}:\d{2})\s+(\S+)\s+(\w+)\s+(.*)$/)
  next unless m
  t = Time.strptime("#{m[1]} #{ANO_DO_CASO} #{FUSOS.fetch(m[3])}",
                    "%b %d %H:%M:%S %Y %z").utc
  eventos << "#{t.iso8601}  fonte_c  #{m[4].chomp}"
end

# O MESMO CODIGO, para mais tres evidencias. A unica coisa nova e o
# .with_index(1), que da o numero da linha: e a prova que o relatorio cita.
#
# auth.log — o ramo da fonte C, mas a linha nao escreve o fuso. O syslog5424.log
# regista os mesmos acontecimentos com Z (UTC) e as mesmas horas: e UTC.
File.foreach("evidencias/sistema/auth.log").with_index(1) do |l, n|
  m = l.match(/^(\w{3}\s+\d{1,2}\s\d{2}:\d{2}:\d{2})\s+(\S+)\s+(.*)$/)
  next unless m
  t = Time.strptime("#{m[1]} #{ANO_DO_CASO} #{FUSOS.fetch("UTC")}",
                    "%b %d %H:%M:%S %Y %z").utc
  eventos << "#{t.iso8601}  auth.log:#{n}  #{m[2]} #{m[3].chomp}"
end
# autenticacoes.log — o ramo da fonte B: a hora ja traz o fuso (o Z).
File.foreach("evidencias/web/autenticacoes.log").with_index(1) do |l, n|
  ts, resto = l.split(" ", 2)
  eventos << "#{Time.parse(ts).utc.iso8601}  autenticacoes.log:#{n}  #{resto.chomp}"
end
# phishing.eml — as linhas de cabecalho que trazem data e fuso (Received e Date).
File.foreach("evidencias/email/phishing.eml").with_index(1) do |l, n|
  data = l[/\d{1,2} \w{3} \d{4} \d{2}:\d{2}:\d{2} [+-]\d{4}/]
  next unless data
  t = Time.strptime(data, "%d %b %Y %H:%M:%S %z").utc
  eventos << "#{t.iso8601}  phishing.eml:#{n}  #{l.strip}"
end

eventos.sort.each { |e| puts e }

# ---------------------------------------------------------------- SESSAO 4
sessao "S04", "emails.rb (passo 2), links.rb (passo 5) e o findstr do passo 6 (ficha A4)",
       "O que a mensagem de correio diz de si propria."
texto = File.read("evidencias/email/phishing.eml")
puts "EMAILS"
puts texto.scan(/[\w.+-]+@[\w-]+\.[\w.-]+/).uniq
puts
puts "LINKS"
URI.extract(texto, ["http", "https"]).uniq.each do |u|
  puts "#{URI.parse(u).host}   <-  #{u}"
end
puts
# O passo 6 era um comando (findstr / grep) as linhas com spf, dkim ou dmarc.
# Aqui faz-se o mesmo em Ruby, e juntam-se o Received (por onde a mensagem
# passou), o From (quem diz que a enviou) e o Reply-To (para onde vao as respostas).
puts "POR ONDE PASSOU, QUEM DIZ QUE A ENVIOU, PARA ONDE VAO AS RESPOSTAS, E AS VERIFICACOES"
File.foreach("evidencias/email/phishing.eml").with_index(1) do |l, n|
  puts "   phishing.eml:#{n}  #{l.strip}" if l =~ /^(Received|From|Reply-To):|spf|dkim|dmarc/i
end

# ---------------------------------------------------------------- SESSAO 5
sessao "S05", "lista.rb (ficha A5, passo 5) — precisa de Internet",
       "O que o DNS responde HOJE sobre os dominios do caso."
RESOLVEDOR = Resolv::DNS.new(nameserver: ["1.1.1.1", "8.8.8.8"])
RESOLVEDOR.timeouts = 3
Resolv::DefaultResolver.replace_resolvers([Resolv::Hosts.new, RESOLVEDOR])
# A lista e a dos dominios do caso, em vez da lista de exemplo da sessao.
SUSPEITOS = ["iefp.pt", "secure-iefp-pt.com", "mail.secure-iefp-pt.com",
             "cdn-update.example.net"]
SUSPEITOS.each do |d|
  begin
    puts "#{d.ljust(34)} #{Resolv.getaddress(d)}"
  rescue => e
    puts "#{d.ljust(34)} NAO RESOLVE — #{e.class}"
  end
end

# ---------------------------------------------------------------- SESSAO 6
sessao "S06", "classifica.rb (ficha A6, passo 3) e geo.rb",
       "Enderecos internos e externos; de onde entrou cada conta do portal."
PRIVADAS = ["10.0.0.0/8", "172.16.0.0/12", "192.168.0.0/16"].map { |r| IPAddr.new(r) }
enderecos = []
File.foreach("evidencias/web/acesso.log") { |l| enderecos << l.split(" ")[0] }
File.foreach("evidencias/proxy/proxy.log") { |l| enderecos << l.split(" ")[0] }
# Junta-se o autenticacoes.log, que o classifica.rb da sessao nao lia.
File.foreach("evidencias/web/autenticacoes.log") { |l| enderecos << l.split(" ")[2] }
internos, externos = enderecos.uniq.sort.partition do |ip|
  PRIVADAS.any? { |rede| rede.include?(IPAddr.new(ip)) }
end
puts "INTERNOS (#{internos.size})"
internos.each { |ip| puts "   #{ip}" }
puts
puts "EXTERNOS (#{externos.size})"
externos.each { |ip| puts "   #{ip}" }
puts

require_relative "geo_funcoes"
VELOCIDADE_MAXIMA = 900.0   # km/h — aviao comercial
sessoes = Hash.new { |h, k| h[k] = [] }
File.foreach("evidencias/web/autenticacoes.log") do |l|
  ts, utilizador, ip, evento = l.chomp.split(" ")
  next unless evento == "login_ok"
  sessoes[utilizador] << [Time.parse(ts), ip]
end
sessoes.each do |utilizador, lista|
  puts "UTILIZADOR: #{utilizador}"
  lista.sort_by(&:first).each_cons(2) do |(t1, ip1), (t2, ip2)|
    g1, g2 = localizar(ip1), localizar(ip2)
    next unless g1 && g2
    km    = distancia_km(g1[:lat], g1[:lon], g2[:lat], g2[:lon])
    horas = (t2 - t1) / 3600.0
    vel   = horas.zero? ? Float::INFINITY : km / horas
    puts "  #{t1.utc.iso8601} #{g1[:cidade]} (#{ip1})"
    puts "  #{t2.utc.iso8601} #{g2[:cidade]} (#{ip2})"
    puts "     #{km} km em #{(horas * 60).round} min  ->  #{vel.round} km/h"
    puts "     >>> DESLOCACAO IMPOSSIVEL" if vel > VELOCIDADE_MAXIMA
  end
  puts
end

# ---------------------------------------------------------------- SESSAO 7
sessao "S07", "typo2.rb",
       "Os dominios que imitam uma marca."
require_relative "lev_funcao"
MARCAS = { "iefp" => "iefp.pt", "cgd" => "cgd.pt",
           "ctt" => "ctt.pt", "millenniumbcp" => "millenniumbcp.pt" }
def sinais(dominio)
  d = dominio.sub(/\Awww\./, "")
  nome_sem_tld = d.sub(/\.[a-z.]+\z/, "")
  achados = []
  MARCAS.each do |marca, oficial|
    dist = levenshtein(d, oficial)
    achados << "erro de digitacao (distancia #{dist})" if dist.between?(1, 2)
    if nome_sem_tld.gsub(/[^a-z0-9]/, "").include?(marca) && d != oficial
      achados << "contem a marca '#{marca}' fora do dominio oficial (#{oficial})"
    end
  end
  achados.uniq
end
# A lista e a dos dominios da mensagem de correio, em vez da lista da sessao.
%w[iefp.pt www.iefp.pt secure-iefp-pt.com mail.secure-iefp-pt.com].each do |d|
  s = sinais(d)
  puts d.ljust(24) + (s.empty? ? "sem sinais" : "ALERTA: " + s.join("; "))
end

# ---------------------------------------------------------------- SESSAO 8
sessao "S08", "beacon_simples.rb e nxdomain.rb (ficha A8)",
       "Maquinas que contactam a Internet com regularidade demais."
MINIMO_LIGACOES = 10
ligacoes = Hash.new { |h, k| h[k] = [] }
File.foreach("evidencias/proxy/proxy.log") do |linha|
  origem, hora, _metodo, destino, _codigo, bytes = linha.chomp.split(" ")
  ligacoes[[origem, destino]] << [Time.parse(hora), bytes.to_i]
end
puts "LIGACOES POR PAR ORIGEM-DESTINO"
puts "-" * 76
puts
ligacoes.each do |(origem, destino), lig|
  next if lig.size < MINIMO_LIGACOES
  horas      = lig.map { |h, _b| h }.sort
  intervalos = horas.each_cons(2).map { |a, b| (b - a).to_i }
  tamanhos   = lig.map { |_h, b| b }.uniq
  puts "#{origem} -> #{destino}"
  puts "   #{lig.size} ligacoes"
  puts "   intervalos mais curtos: #{intervalos.uniq.sort.first(4).join(', ')} segundos"
  puts "   tamanhos diferentes:    #{tamanhos.size}"
  puts
end

linhas = File.readlines("evidencias/sistema/dns_queries.log")
falhas = linhas.count { |l| l.include?("NXDOMAIN") }
puts "Consultas de DNS a nomes que nao existem:"
puts "#{falhas} de #{linhas.size} = #{(100.0 * falhas / linhas.size).round(1)}%"
