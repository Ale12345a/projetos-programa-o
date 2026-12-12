
# 03 — Suricata: Sistema de Deteção de Intrusões (IDS)

## 1. Objetivo

Instalar, configurar e utilizar o Suricata como IDS (Intrusion Detection System), criando regras personalizadas para identificar padrões de tráfego potencialmente suspeitos.

O objetivo foi detetar pedidos ICMP, pedidos HTTP a caminhos específicos e determinadas tentativas de acesso à rede.

## 2. Ambiente e ferramentas

- Ubuntu através de WSL.
- Suricata 7.0.3.
- Interface de rede `eth0`.
- Apache2.
- PowerShell no Windows.
- curl.

## 3. Configuração das regras

As regras personalizadas foram configuradas no ficheiro:

```text
/etc/suricata/rules/local.rules
```

Foram criadas cinco regras com identificadores SID próprios.

### 3.1. Regras utilizadas

```text
alert icmp any any -> $HOME_NET any (msg:"9195 ping ao servidor"; itype:8; sid:9195001; rev:1;)
alert http any any -> $HOME_NET any (msg:"9195 pedido a pasta /backup"; flow:established,to_server; http.uri; content:"/backup"; nocase; sid:9195002; rev:1;)
alert http any any -> $HOME_NET any (msg:"9195 pedido a pasta .git"; flow:established,to_server; http.uri; content:"/.git"; nocase; sid:9195003; rev:1;)
alert http any any -> $HOME_NET any (msg:"9195 ferramenta de varrimento Nikto"; flow:established,to_server; http.user_agent; content:"Nikto"; nocase; sid:9195004; rev:1;)
alert tcp any any -> $HOME_NET 22 (msg:"9195 tentativa de entrada por SSH"; flags:S; sid:9195005; rev:1;)
```

### 3.2. Explicação das regras

| SID | Objetivo |
|---|---|
| 9195001 | Detetar pedidos ICMP Echo Request (ping). |
| 9195002 | Identificar pedidos HTTP ao caminho `/backup`. |
| 9195003 | Identificar pedidos HTTP ao caminho `/.git`. |
| 9195004 | Identificar pedidos HTTP com User-Agent Nikto. |
| 9195005 | Identificar pacotes TCP SYN dirigidos à porta 22. |

A opção `nocase` permite ignorar diferenças entre letras maiúsculas e minúsculas.

A opção `sid` identifica cada regra de forma única.

A opção `rev` identifica a versão da regra.

## 4. Validar as regras

Antes de iniciar o Suricata, foi utilizado o seguinte comando:

```bash
sudo suricata -T -c /etc/suricata/suricata.yaml -S /etc/suricata/rules/local.rules
```

A opção `-T` permite testar a configuração e identificar erros de sintaxe nas regras.

## 5. Executar o Suricata

O Suricata foi iniciado através da interface `eth0`, utilizando AF_PACKET:

```bash
sudo suricata -c /etc/suricata/suricata.yaml -S /etc/suricata/rules/local.rules --af-packet=eth0 -k none
```

A opção `-S` especifica o ficheiro de regras utilizado.

## 6. Consultar alertas

Para acompanhar os alertas em tempo real, foi utilizado outro terminal Ubuntu:

```bash
sudo tail -F /var/log/suricata/fast.log
```

Este ficheiro apresenta os alertas gerados pelas regras de deteção.

## 7. Testes práticos

### 7.1. Deteção de tráfego ICMP

No PowerShell do Windows, foi obtido o endereço IP do WSL:

```powershell
$IP = (wsl hostname -I).Trim().Split(" ")[0]
```

Depois foram enviados pedidos ping:

```powershell
ping -n 2 $IP
```

O Suricata identificou os pedidos através da regra SID 9195001.

### 7.2. Deteção de pedidos HTTP a /backup

Foi realizado um pedido HTTP:

```powershell
curl.exe -I --max-time 5 "http://$IP/backup/"
```

O Apache respondeu com HTTP 404 Not Found.

Apesar de o recurso não existir, o Suricata identificou o pedido através da regra SID 9195002.

### 7.3. Deteção de pedidos HTTP a /.git

Foi realizado o seguinte pedido:

```powershell
curl.exe -I --max-time 5 "http://$IP/.git/config"
```

O Apache respondeu com HTTP 403 Forbidden.

O Suricata identificou o pedido através da regra SID 9195003.

Este teste demonstra que um IDS pode detetar um pedido suspeito mesmo quando o servidor bloqueia o acesso.

Não se deve expor um diretório `.git` real num servidor Web para realizar este tipo de teste.

## 8. Exemplos de alertas observados

Foram observados alertas semelhantes aos seguintes:

```text
[1:9195001:1] 9195 ping ao servidor
[1:9195002:1] 9195 pedido a pasta /backup
[1:9195003:1] 9195 pedido a pasta .git
```

As três primeiras regras foram confirmadas através dos testes realizados.

As regras relativas ao User-Agent Nikto e ao tráfego SSH foram configuradas, mas os respetivos testes ainda necessitam de confirmação.

## 9. Problemas encontrados e resolução

Durante os exercícios foram identificadas algumas dificuldades:

- Erro na indicação do ficheiro `suricata.yaml`.
- Erros de sintaxe nas regras personalizadas.
- Problemas com regras divididas incorretamente em várias linhas.
- Necessidade de corrigir o comando de captura AF_PACKET.
- Avisos relacionados com a regra de deteção de tráfego SSH.

Os problemas foram resolvidos através da revisão das regras e da validação da configuração.

## 10. Conhecimentos adquiridos

- Conceito e funcionamento de um IDS.
- Configuração do Suricata.
- Criação de regras personalizadas.
- Identificação de tráfego ICMP e HTTP.
- Análise de pedidos Web potencialmente suspeitos.
- Interpretação de alertas e identificadores SID.
- Consulta de logs em tempo real.
- Validação e resolução de erros em regras de deteção.

## 11. Conclusão

O exercício permitiu compreender como um IDS pode analisar o tráfego de rede e identificar padrões de comunicação potencialmente suspeitos.

A criação de regras personalizadas e a análise dos alertas permitiram desenvolver competências práticas na monitorização e deteção de atividades de rede.
