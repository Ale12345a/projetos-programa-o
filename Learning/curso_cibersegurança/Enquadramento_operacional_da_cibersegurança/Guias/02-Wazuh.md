
# 02 — Wazuh: Monitorização de Segurança

## 1. Objetivo

Instalar e configurar o Wazuh para monitorizar eventos de segurança, recolher logs do sistema e detetar alterações em ficheiros através do File Integrity Monitoring (FIM).

## 2. Ambiente e componentes

A instalação foi realizada em Ubuntu através de WSL.

A arquitetura utilizada inclui:

- **Wazuh Manager:** analisa os eventos e gere a monitorização.
- **Wazuh Indexer:** armazena e indexa os dados recolhidos.
- **Wazuh Dashboard:** disponibiliza uma interface Web para consultar eventos e alertas.

## 3. Acesso ao Dashboard

O Dashboard foi disponibilizado através da porta TCP 8443.

Endereço utilizado:

```text
https://IP_DO_WSL:8443
```

Para identificar o endereço IP do Ubuntu:

```bash
hostname -I
```

O acesso através de HTTPS pode apresentar um aviso de certificado, devido à utilização de um certificado local.

A autenticação foi realizada com a conta administrativa e as credenciais geradas durante a instalação. As palavras-passe não devem ser partilhadas nem incluídas na documentação.

## 4. Gestão e verificação dos serviços

Para consultar o estado do Dashboard:

```bash
sudo systemctl status wazuh-dashboard --no-pager
```

Para consultar o Manager:

```bash
sudo systemctl status wazuh-manager --no-pager
```

Para consultar o Indexer:

```bash
sudo systemctl status wazuh-indexer --no-pager
```

Para verificar as portas em utilização:

```bash
sudo ss -ltnp | grep -E ':443|:8443'
```

Também foi utilizado o seguinte comando para testar a resposta local do Dashboard:

```bash
curl -kI https://localhost:8443
```

Foi obtida uma resposta HTTP 302 Found, indicando o redirecionamento para a página de autenticação.

## 5. Recolha e monitorização de logs

Foi configurada a recolha de logs de diferentes serviços e componentes do sistema.

Entre os ficheiros monitorizados encontram-se:

- `/var/log/apache2/access.log`
- `/var/log/apache2/error.log`
- `/var/log/suricata/eve.json`
- `/var/ossec/logs/active-responses.log`
- `/var/log/dpkg.log`

Para consultar os registos de inicialização e análise dos ficheiros:

```bash
sudo grep -E "Analyzing file|scan ended" /var/ossec/logs/ossec.log | tail -n 20
```

As mensagens `Analyzing file` permitem confirmar que o Wazuh está a analisar os ficheiros de log configurados.

## 6. File Integrity Monitoring (FIM)

O File Integrity Monitoring permite identificar alterações em ficheiros e diretórios importantes.

A configuração foi realizada no ficheiro:

```text
/var/ossec/etc/ossec.conf
```

Na secção `syscheck`, foi adicionada a seguinte diretiva:

```xml
<directories realtime="yes" report_changes="yes">/var/www/html</directories>
```

Significado dos parâmetros:

- `realtime="yes"`: ativa a monitorização em tempo real.
- `report_changes="yes"`: permite registar alterações ao conteúdo dos ficheiros.

A diretiva foi integrada no bloco `syscheck` original, mantendo a estrutura XML válida.

## 7. Validar e reiniciar a configuração

Para validar a estrutura XML:

```bash
sudo xmllint --noout /var/ossec/etc/ossec.conf
```

Se não forem apresentados erros, reiniciar o Manager:

```bash
sudo systemctl restart wazuh-manager
```

Verificar se o serviço está ativo:

```bash
sudo systemctl is-active wazuh-manager
```

O resultado esperado é:

```text
active
```

## 8. Testes práticos de FIM

Para testar a deteção de alterações, foi utilizado o diretório `/var/www/html`.

### 8.1. Criação de um ficheiro

```bash
echo "Teste FIM Wazuh" | sudo tee /var/www/html/teste-fim.txt
```

O Wazuh gerou o seguinte evento:

```text
File '/var/www/html/teste-fim.txt' added
```

### 8.2. Alteração do conteúdo

```bash
echo "Conteudo alterado" | sudo tee /var/www/html/teste-fim.txt
```

O Wazuh identificou a modificação:

```text
File '/var/www/html/teste-fim.txt' modified
```

### 8.3. Eliminação do ficheiro

```bash
sudo rm /var/www/html/teste-fim.txt
```

A eliminação deve ser confirmada através da consulta dos alertas:

```bash
sudo grep -i "teste-fim.txt" /var/ossec/logs/alerts/alerts.log | tail -n 10
```

## 9. Problemas encontrados e resolução

Durante a configuração foram identificadas algumas dificuldades:

- Erros de estrutura XML no ficheiro `ossec.conf`.
- Existência de blocos `ossec_config` adicionais.
- Necessidade de integrar a diretiva de monitorização no bloco `syscheck` original.
- Necessidade de validar a configuração antes de reiniciar o Manager.
- Aviso de segurança do navegador devido ao certificado HTTPS local.

Os problemas foram resolvidos através da revisão do ficheiro de configuração, da validação com `xmllint` e do reinício do serviço.

## 10. Conhecimentos adquiridos

- Arquitetura básica do Wazuh.
- Gestão de serviços Linux através de `systemctl`.
- Consulta e análise de logs.
- Configuração de recolha de logs.
- File Integrity Monitoring.
- Deteção de criação e alteração de ficheiros.
- Configuração de monitorização em tempo real.
- Validação de ficheiros XML.
- Resolução de problemas de configuração.

## 11. Conclusão

O exercício permitiu compreender como uma plataforma SIEM pode centralizar informação de segurança e como o FIM ajuda a identificar alterações em ficheiros importantes.

A integração de logs do Apache e do Suricata permite ainda reunir diferentes fontes de informação para melhorar a monitorização do ambiente.
