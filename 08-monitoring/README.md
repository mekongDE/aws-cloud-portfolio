# 08 – Monitoring with Prometheus and Grafana

A local monitoring stack built with Docker Compose. Prometheus collects metrics,
node-exporter exposes host metrics, and Grafana visualizes them.

## Architecture

| Service | Image | Port | Purpose |
|---|---|---|---|
| Prometheus | `prom/prometheus:v3.13.1` | 9090 | Scrapes and stores metrics |
| node-exporter | `prom/node-exporter:v1.9.1` | 9100 | CPU, memory, disk and network metrics |
| Grafana | `grafana/grafana:13.3.2` | 3000 | Dashboards and visualization |

Prometheus scrapes two targets every 15 seconds (`prometheus.yml`):

| Job | Target |
|---|---|
| `prometheus` | `localhost:9090` |
| `node-exporter` | `node-exporter:9100` |

The hostname `node-exporter` is resolved through the Compose network.
Grafana gets its Prometheus data source (`http://prometheus:9090`) through
provisioning from `grafana/provisioning/datasources/prometheus.yml`.
Data is persisted in the Docker volumes `prometheus_data` and `grafana_data`.

## Project Structure

```text
08-monitoring/
├── docker-compose.yml
├── prometheus.yml
├── .env.example
├── .gitignore
├── grafana/provisioning/datasources/prometheus.yml
└── screenshots/
```

## Getting Started

```powershell
Copy-Item .env.example .env
# Set GRAFANA_ADMIN_PASSWORD in .env
docker compose config --quiet
docker compose up -d
docker compose ps
```

The `.env` file is excluded via `.gitignore`, so the password is not stored in the repository.

| URL | Purpose |
|---|---|
| http://localhost:9090/targets | Scrape target status |
| http://localhost:3000 | Grafana (login: `admin` and the password from `.env`) |

I imported the dashboard "Node Exporter Full" (Grafana ID 1860).

To stop the stack, run `docker compose down`. Add `-v` to also delete the volumes.

## Screenshots

### Prometheus targets
![Prometheus targets](screenshots/01-prometheus-targets.png)

### Grafana data source
![Data source configuration](screenshots/02-grafana-datasource-config.png)
![Data source test successful](screenshots/02b-grafana-datasource-ok.png)

### Node Exporter Full dashboard
![Grafana dashboard](screenshots/03-grafana-dashboard.png)

### Running containers
![docker compose ps](screenshots/04-compose-ps.png)

## Notes and Limitations

- The project runs on Docker Desktop with WSL2. The metrics describe the WSL2 VM,
  not the Windows host. This includes the uptime.
- node-exporter gets the host file system through `/:/host:ro` and
  `--path.rootfs=/host`. The `rslave` option is not supported on Docker Desktop
  and caused a container start error.
- The tiles "Root FS Used" and the one below it show `N/A` because the mount
  point `/` does not match the dashboard filter in this environment. The panel
  "Disk Space Used Basic" still shows the available mount points.
- This setup is meant for local testing: no TLS, no alerting, and no
  authentication for Prometheus.

## What I Learned

- Separating configuration and secrets (`.env`, `.env.example`, `.gitignore`)
- Provisioning Grafana data sources instead of creating them by hand
- Understanding volumes and bind mounts on Docker Desktop
- Troubleshooting mount propagation errors (`rslave`)