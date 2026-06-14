# Contributing to Vigil

First off — thank you. Every contribution, however small, makes Vigil better for everyone trying to escape the observability tax.

## Ways to contribute

- **Bug reports** — found something broken? [Open an issue](https://github.com/nikhilt101/Vigil/issues/new?template=bug_report.md)
- **Dashboard contributions** — add a Grafana dashboard for a stack we don't cover yet
- **Alert rules** — battle-tested alert rules for common services
- **Documentation** — setup guides, runbooks, integration examples
- **Feature requests** — ideas for the roadmap
- **Code** — improvements to configs, Helm chart, scripts

## Good first issues

Look for issues tagged [`good first issue`](https://github.com/nikhilt101/Vigil/labels/good%20first%20issue). These are well-scoped tasks that don't require deep context. Some open ones:

- Add a PostgreSQL dashboard
- Add a Redis dashboard
- Write a Node.js auto-instrumentation guide
- Add a Kafka consumer lag alert rule
- Improve Helm chart default resource limits

## Development setup

```bash
# 1. Fork the repo on GitHub, then clone your fork
git clone https://github.com/YOUR_USERNAME/Vigil.git
cd Vigil

# 2. Copy env file
cp .env.example .env

# 3. Start the stack
make up

# 4. Verify everything is running
make status
```

Open http://localhost:3000 — Grafana should be live with pre-loaded dashboards.

## Contributing a dashboard

1. Build your dashboard in the running Grafana (http://localhost:3000)
2. Export it: **Dashboard settings → JSON Model → Copy to clipboard**
3. Save the JSON to `configs/grafana/dashboards/your-stack-name.json`
4. Add an entry to `DASHBOARDS.md` with a screenshot and description
5. Open a PR — include a screenshot of the dashboard in the PR description

Dashboard naming convention: `{service}-overview.json` (e.g. `postgres-overview.json`, `redis-overview.json`)

## Contributing alert rules

Add alert rules to `configs/prometheus/rules/`. Each file should cover one service category (e.g. `postgres.yml`, `kafka.yml`).

Format:
```yaml
groups:
  - name: postgres
    rules:
      - alert: PostgresDown
        expr: pg_up == 0
        for: 1m
        labels:
          severity: critical
        annotations:
          summary: "PostgreSQL is down on {{ $labels.instance }}"
          description: "..."
          runbook: "..."
```

Test your rules with `promtool check rules configs/prometheus/rules/your-file.yml`.

## Pull request process

1. **Branch naming**: `feat/your-feature`, `fix/issue-description`, `docs/what-you-changed`
2. **Keep PRs focused** — one thing per PR is much easier to review
3. **Update docs** if your change affects setup or usage
4. **Screenshots** for dashboard PRs — mandatory
5. PRs need at least one approval before merging

## Commit style

We follow [Conventional Commits](https://www.conventionalcommits.org/):

```
feat: add PostgreSQL dashboard
fix: correct node exporter scrape interval
docs: add Redis setup guide
chore: update Grafana to 10.5
```

## Questions?

Open a [GitHub Discussion](https://github.com/nikhilt101/Vigil/discussions) — we try to respond within 24 hours.
