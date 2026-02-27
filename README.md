<div align="center">

# 🔍 Blackbox Monitoring Stack

**Monitoramento sintético de URLs, portas, DNS e ICMP — tudo em Docker**

[![Docker](https://img.shields.io/badge/Docker-Compose-2496ED?logo=docker&logoColor=white)](https://docs.docker.com/compose/)
[![Blackbox Exporter](https://img.shields.io/badge/Blackbox-Exporter-E6522C?logo=prometheus&logoColor=white)](https://github.com/prometheus/blackbox_exporter)
[![VictoriaMetrics](https://img.shields.io/badge/VictoriaMetrics-Storage-4FC1E8)](https://victoriametrics.com/)
[![Grafana](https://img.shields.io/badge/Grafana-Dashboards-F46800?logo=grafana&logoColor=white)](https://grafana.com/)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

</div>

---

## 📖 Sobre

Stack completa de **monitoramento sintético** — monitora o que o usuário sente:

- ✅ URLs respondem?
- ✅ DNS resolve?
- ✅ Porta TCP abre?
- ✅ Latência está ok?
- ✅ Certificado SSL vai vencer?

Base perfeita para **SLI/SLO** e alertas orientados a sintoma.

## 🏗️ Arquitetura

```
Blackbox Exporter  ──→  VictoriaMetrics  ──→  Grafana
(HTTP/TCP/DNS/ICMP)        (storage)         (dashboards)
                               │
                           vmalert
                        (regras PromQL)
                               │
                         Alertmanager
                    (roteia → email/Slack/webhook)
```

## 🧩 Serviços

| Serviço | Imagem | Porta | Função |
|---|---|---|---|
| `blackbox` | `prom/blackbox-exporter` | **9115** | Realiza probes |
| `victoriametrics` | `victoriametrics/victoria-metrics` | **8428** | Armazena métricas |
| `vmalert` | `victoriametrics/vmalert` | **8880** | Avalia regras de alerta |
| `alertmanager` | `prom/alertmanager` | **9093** | Roteia notificações |
| `grafana` | `grafana/grafana` | **3000** | Dashboards |

## 📁 Estrutura

```
├── docker-compose.yml
├── .env                              # Credenciais
├── blackbox/
│   └── blackbox.yml                  # Módulos de probe
├── victoriametrics/
│   └── scrape.yml                    # ← Adicione seus targets aqui
├── vmalert/
│   └── alerts.yml                    # Regras PromQL (11 alertas)
├── alertmanager/
│   └── alertmanager.yml              # ← Configure email/Slack aqui
├── grafana/
│   └── provisioning/
│       ├── datasources/datasource.yml
│       └── dashboards/blackbox.json  # Dashboard auto-provisionado
├── start.bat  /  stop.bat  /  logs.bat
└── README.md
```

## ⚡ Início Rápido

**Pré-requisito:** [Docker Desktop](https://www.docker.com/products/docker-desktop/) instalado.

```bash
# 1. Clone o repositório
git clone https://github.com/seu-usuario/blackbox-monitoring.git
cd blackbox-monitoring

# 2. Suba a stack
docker compose up -d

# 3. Acesse o Grafana
# http://localhost:3000  →  admin / blackbox123
```

**Windows:** use os `.bat` com duplo clique.

| Script | Ação |
|---|---|
| `start.bat` | Sobe a stack e exibe as URLs |
| `stop.bat` | Para a stack (com confirmação) |
| `logs.bat` | Menu para ver logs por serviço |

## 🌐 URLs de Acesso

| Interface | URL |
|---|---|
| 📈 **Grafana** | http://localhost:3000 → `admin` / `blackbox123` |
| 🔍 Blackbox Exporter | http://localhost:9115 |
| 📊 VictoriaMetrics | http://localhost:8428/vmui |
| 🔔 vmalert | http://localhost:8880/vmalert |
| 🚨 Alertmanager | http://localhost:9093 |

## ⚙️ Configuração

### Adicionando Targets

Edite **`victoriametrics/scrape.yml`**:

```yaml
# Monitoramento HTTP
- job_name: "blackbox_http"
  static_configs:
    - targets:
        - https://minha-aplicacao.com
        - https://api.meuservico.com/health

# Verificação de portas TCP
- job_name: "blackbox_tcp"
  static_configs:
    - targets:
        - meu-servidor:3306   # MySQL
        - meu-servidor:5432   # PostgreSQL

# DNS
- job_name: "blackbox_dns"
  static_configs:
    - targets:
        - 8.8.8.8
        - 1.1.1.1
```

Aplique sem reiniciar:
```bash
docker compose kill -s SIGHUP victoriametrics
```

### Configurando Notificações

Edite **`alertmanager/alertmanager.yml`** e descomente o receiver desejado:

<details>
<summary>📧 Email</summary>

```yaml
receivers:
  - name: "email"
    email_configs:
      - to: "equipe@suaempresa.com"
        from: "alertmanager@suaempresa.com"
        smarthost: "smtp.gmail.com:587"
        auth_username: "..."
        auth_password: "..."
        send_resolved: true
```
</details>

<details>
<summary>💬 Slack</summary>

```yaml
receivers:
  - name: "slack"
    slack_configs:
      - api_url: "https://hooks.slack.com/services/XXX/YYY/ZZZ"
        channel: "#alertas"
        send_resolved: true
```
</details>

Após editar:
```bash
docker compose restart alertmanager
```

### Testando um Probe Manualmente

```
http://localhost:9115/probe?target=google.com&module=http_2xx
```

Procure por `probe_success 1` na resposta.

## 🔔 Alertas Incluídos

| Alerta | Condição | Severidade |
|---|---|---|
| `ProbeFailed` | probe falhou por 1 min | 🔴 critical |
| `ProbeIntermittent` | sucesso < 50% em 5 min | 🟡 warning |
| `SlowResponse` | latência > 2s por 5 min | 🟡 warning |
| `VerySlowResponse` | latência > 5s por 2 min | 🔴 critical |
| `SSLCertExpiringSoon` | SSL < 30 dias | 🟡 warning |
| `SSLCertExpiringCritical` | SSL < 7 dias | 🔴 critical |
| `SSLCertExpired` | SSL expirado | 🔴 critical |
| `HTTPStatusCodeUnexpected` | status != 200 por 5 min | 🟡 warning |
| `HTTPServerError` | 5xx por 2 min | 🔴 critical |
| `DNSResolutionFailed` | DNS falhou por 2 min | 🔴 critical |
| `DNSHighLatency` | DNS > 1s por 5 min | 🟡 warning |

## 📊 Dashboard Grafana

O dashboard **"Blackbox Monitoring"** é provisionado automaticamente com:

- **Status Geral** — contagem UP/DOWN, taxa de sucesso, menor SSL, latência média
- **Tabela Consolidada** — todos os targets em uma view com status colorido
- **Latência Histórica** — gráfico de tempo de resposta por target
- **SSL Expiry** — barra com dias até expiração de cada certificado
- **HTTP Status Codes** — distribuição de códigos de resposta
- **TCP** — status de portas e latência de conexão
- **DNS** — latência de resolução e status dos resolvers

> Filtros por **Job** e **Target** no topo do dashboard.

## 🛠️ Gerenciamento

```bash
# Parar (preserva dados)
docker compose down

# Remover tudo incluindo dados
docker compose down -v

# Ver status dos containers
docker compose ps

# Reiniciar serviço específico
docker compose restart grafana
```

## 📝 Variáveis de Ambiente

Edite o arquivo **`.env`**:

```env
GF_ADMIN_USER=admin
GF_ADMIN_PASSWORD=blackbox123
VM_RETENTION=30d
```

## 📌 Notas

- **ICMP (ping):** Pode requerer permissões elevadas dependendo da configuração do Docker. Se falhar, remova o job `blackbox_icmp` do `scrape.yml`.
- **Retenção de dados:** Padrão 30 dias no VictoriaMetrics. Ajuste `--retentionPeriod` no `docker-compose.yml`.
- **Alertmanager padrão:** Vem com receiver `null` — alertas chegam mas não disparam notificações até você configurar um receptor real.

## 📄 Licença

MIT © 2026
