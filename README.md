# 🔭 Vigil

> Open-source observability stack for teams at scale — Prometheus, Grafana & Jaeger, pre-wired and production-ready.

[![License: Apache 2.0](https://img.shields.io/badge/License-Apache%202.0-blue.svg)](LICENSE)
[![CI](https://github.com/nikhilt101/Vigil/actions/workflows/ci.yml/badge.svg)](https://github.com/nikhilt101/Vigil/actions)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg)](CONTRIBUTING.md)
[![GitHub Stars](https://img.shields.io/github/stars/nikhilt101/Vigil?style=social)](https://github.com/nikhilt101/Vigil/stargazers)

---

## Why Vigil?

Commercial APM tools (Datadog, New Relic, Dynatrace) charge **per GB of telemetry ingested**. At scale, this becomes an "observability tax" — the more traffic you serve, the more you pay just to *watch* it.

Companies like Razorpay, Swiggy, and Zerodha independently arrived at the same open-source stack and reported **90%+ cost reduction**. The problem? Assembling and operating that stack correctly is hard.

**Vigil is that stack, pre-assembled.**

| | Vigil | Datadog | New Relic |
|---|---|---|---|
| Cost at 100 hosts | Free (self-host) | ~$3,600/mo | ~$2,500/mo |
| Pricing model | Flat / per-node | Per GB ingested | Per GB ingested |
| Data ownership | You | Vendor | Vendor |
| On-prem support | ✅ Native | ❌ | ❌ |
| Open source | ✅ Apache 2.0 | ❌ | ❌ |

---

## Stack

| Component | Version | Role |
|---|---|---|
| [OpenTelemetry Collector](https://opentelemetry.io/) | 0.98 | Unified telemetry ingestion (metrics, traces, logs) |
| [Prometheus](https://prometheus.io/) | 2.51 | Metrics storage & PromQL |
| [Grafana](https://grafana.com/) | 10.4 | Dashboards & visualization |
| [Jaeger](https://www.jaegertracing.io/) | 1.56 | Distributed tracing |
| [Loki](https://grafana.com/oss/loki/) | 2.9 | Log aggregation |
| [Alertmanager](https://prometheus.io/docs/alerting/) | 0.27 | Alert routing (Slack, PagerDuty) |
| [Node Exporter](https://github.com/prometheus/node_exporter) | 1.8 | Host metrics |
| [cAdvisor](https://github.com/google/cadvisor) | 0.49 | Container metrics |
| [Promtail](https://grafana.com/docs/loki/latest/send-data/promtail/) | 2.9 | Log shipping |

---

## Quickstart

**Prerequisites:** Docker 24+, Docker Compose v2, 4GB RAM free.

```bash
git clone https://github.com/nikhilt101/Vigil.git
cd Vigil
make up
```

That's it. Open [http://localhost:3000](http://localhost:3000) — Grafana is live with pre-loaded dashboards.

| Service | URL | Credentials |
|---|---|---|
| Grafana | http://localhost:3000 | admin / vigil |
| Prometheus | http://localhost:9090 | — |
| Jaeger | http://localhost:16686 | — |
| Alertmanager | http://localhost:9093 | — |

---

## Pre-built dashboards

| Dashboard | File |
|---|---|
| Host overview (CPU, memory, disk, network) | `host-overview.json` |
| Docker containers | `docker-containers.json` |
| PostgreSQL _(coming soon — [help wanted](https://github.com/nikhilt101/Vigil/issues))_ | — |
| Redis _(coming soon)_ | — |
| Kubernetes nodes _(coming soon)_ | — |
| Node.js runtime _(coming soon)_ | — |

> Want to contribute a dashboard? See [CONTRIBUTING.md](CONTRIBUTING.md#contributing-a-dashboard) — it's a great first issue.

---

## Instrumenting your app

Send telemetry to Vigil via OpenTelemetry (recommended) or Prometheus scrape.

### OpenTelemetry (any language)

Point your OTel SDK at the collector:

```bash
# gRPC
OTEL_EXPORTER_OTLP_ENDPOINT=http://localhost:4317

# HTTP
OTEL_EXPORTER_OTLP_ENDPOINT=http://localhost:4318
```

### Prometheus scrape

Add your service to `configs/prometheus/prometheus.yml`:

```yaml
scrape_configs:
  - job_name: "my-service"
    static_configs:
      - targets: ["my-service:8080"]
```

Then `make reload-prometheus`. Full guide → [docs/adding-a-service.md](docs/adding-a-service.md)

---

## Alerting

Pre-built alerts for: host down, high CPU/memory, disk full, disk filling up, container restarts, Prometheus target down.

Configure Slack or PagerDuty in `.env`:

```env
SLACK_WEBHOOK_URL=https://hooks.slack.com/services/...
PAGERDUTY_KEY=your-key
```

Then `make reload-alertmanager`.

---

## Useful commands

```bash
make up                  # Start everything
make down                # Stop everything
make status              # See running containers
make logs                # Tail all logs
make logs-prometheus     # Tail a specific service
make reload-prometheus   # Hot-reload Prometheus config
make clean               # Remove containers + volumes (fresh start)
```

---

## Architecture

```
Your services (any language)
         │
         ▼
┌─────────────────────────┐
│  OpenTelemetry Collector │  ← single ingestion point
│  (metrics, traces, logs) │
└────┬──────────┬──────────┘
     │          │
     ▼          ▼
┌────────┐  ┌───────┐  ┌──────┐
│Promethe│  │Jaeger │  │ Loki │
│   us   │  │       │  │      │
└────┬───┘  └───┬───┘  └───┬──┘
     │          │           │
     └──────────┴───────────┘
                │
                ▼
          ┌─────────┐
          │ Grafana │  ← unified UI: dashboards + alerts
          └─────────┘
                │
                ▼
         ┌──────────────┐
         │ Alertmanager │  → Slack, PagerDuty, email
         └──────────────┘
```

---

## Roadmap

- [x] Docker Compose setup
- [x] CI with config validation
- [x] Host + container dashboards
- [x] Production alert rules
- [ ] Helm chart for Kubernetes
- [ ] PostgreSQL / Redis / Kafka dashboards
- [ ] Auto-instrumentation guides (Node.js, Python, Go, Java)
- [ ] Thanos for long-term storage
- [ ] High-availability mode

See the [project board](https://github.com/nikhilt101/Vigil/projects) for the full roadmap.

---

## Contributing

We welcome contributions of all kinds — see [CONTRIBUTING.md](CONTRIBUTING.md).

Browse [`good first issue`](https://github.com/nikhilt101/Vigil/labels/good%20first%20issue) to find something to work on.

---

## License

[Apache 2.0](LICENSE) — free to use in commercial products.

---

<p align="center">Built for engineering teams tired of paying the observability tax.<br>
Star ⭐ if this saves your team money.</p>
