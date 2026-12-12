
# 01 — Firewall com UFW

## 1. Objetivo

Configurar e testar uma firewall no Ubuntu através do UFW (Uncomplicated Firewall), controlando as ligações de entrada e saída e protegendo os serviços disponibilizados pelo sistema.

## 2. Ambiente e ferramentas

- Ubuntu através de WSL2.
- UFW (Uncomplicated Firewall).
- Apache2.
- PowerShell no Windows.
- curl e Test-NetConnection.

## 3. Consultar o estado da firewall

Para verificar se a firewall está ativa e consultar as regras configuradas:

```bash
sudo ufw status numbered
```

Este comando permite identificar as regras existentes, as portas abrangidas e os endereços IP aos quais se aplicam.

## 4. Configuração de regras

Durante o laboratório foram utilizadas regras para controlar o acesso a diferentes serviços.

Permitir ligações SSH:

```bash
sudo ufw allow 22/tcp
```

Permitir ligações HTTP:

```bash
sudo ufw allow 80/tcp
```

Permitir ligações HTTPS:

```bash
sudo ufw allow 443/tcp
```

Bloquear ligações SSH:

```bash
sudo ufw deny 22/tcp
```

Permitir acesso ao Dashboard do Wazuh:

```bash
sudo ufw allow 8443/tcp
```

Ativar a firewall:

```bash
sudo ufw enable
```

Consultar novamente as regras:

```bash
sudo ufw status numbered
```

Nota: a ordem das regras e a sua especificidade são importantes. Uma regra de bloqueio pode impedir o acesso mesmo quando existe uma regra de permissão mais abrangente.

## 5. Testar a conectividade

Para verificar se o Apache responde localmente:

```bash
curl -I http://localhost
```

Uma resposta `HTTP/1.1 200 OK` indica que o servidor Web respondeu com sucesso.

No PowerShell do Windows, obter o endereço IP do WSL:

```powershell
$IP = (wsl hostname -I).Trim().Split(" ")[0]
```

Testar a porta SSH:

```powershell
Test-NetConnection $IP -Port 22
```

Testar a porta HTTP:

```powershell
Test-NetConnection $IP -Port 80
```

O resultado permite verificar se a ligação à porta está disponível a partir do Windows.

## 6. Testar respostas HTTP

Foram realizados pedidos a caminhos inexistentes no servidor Apache para observar respostas HTTP 404.

No PowerShell:

```powershell
1..4 | ForEach-Object { curl.exe -s -o NUL -w "%{http_code}`n" "http://$IP/pagina-inexistente-$_" }
```

Resultado esperado:

```text
404
404
404
404
```

Este teste permite confirmar que o servidor recebe os pedidos e responde com o código HTTP correspondente a um recurso inexistente.

## 7. Problemas encontrados e resolução

Durante os exercícios foram identificadas algumas dificuldades:

- A firewall encontrava-se inicialmente inativa.
- Algumas regras de bloqueio impediam o acesso HTTP a partir do Windows.
- Foi necessário verificar a ordem das regras através de `ufw status numbered`.
- Foi necessário distinguir problemas de conectividade de respostas HTTP do próprio Apache.
- Os comandos UFW foram executados no Ubuntu, enquanto os testes de conectividade foram realizados no PowerShell.

## 8. Conhecimentos adquiridos

- Configuração e gestão de uma firewall Linux.
- Permissão e bloqueio de portas TCP.
- Utilização de regras UFW.
- Análise de conectividade entre Windows e WSL.
- Interpretação de respostas HTTP.
- Diagnóstico de problemas de acesso a serviços.
- Importância da aplicação de regras de segurança específicas.

## 9. Conclusão

O exercício permitiu compreender como uma firewall controla as ligações de rede e como regras incorretas ou demasiado restritivas podem afetar a disponibilidade dos serviços.

Através dos testes realizados, foi possível relacionar a configuração da firewall com o comportamento do servidor Apache e com a conectividade entre o Windows e o ambiente Ubuntu.
