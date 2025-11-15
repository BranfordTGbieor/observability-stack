# Observability Lab

A comprehensive observability stack using Prometheus, Grafana, Alertmanager, and related exporters. This lab demonstrates best practices for monitoring infrastructure, applications, and services.

## 🚀 Features

- **Prometheus** - Metrics collection and storage
- **Grafana** - Visualization and dashboards
- **Alertmanager** - Alert routing and notifications (Gmail & Slack)
- **Node Exporter** - Host metrics collection
- **cAdvisor** - Container metrics collection
- **Blackbox Exporter** - HTTP/HTTPS endpoint monitoring
- **Pushgateway** - Metrics from batch jobs and cron tasks

## 📋 Prerequisites

- Docker and Docker Compose installed
- At least 4GB of available RAM
- Ports available: 3000, 8080, 9090, 9091, 9093, 9100, 9115

## 🏃 Quick Start

1. **Clone the repository**
   ```bash
   git clone <your-repo-url>
   cd obs-lab
   ```

2. **Configure environment variables** (optional)
   ```bash
   cp .env.example .env
   # Edit .env with your notification settings
   ```

3. **Start the stack**
   ```bash
   docker-compose up -d
   ```

4. **Access the services**
   - **Grafana**: http://localhost:3000 (admin/admin)
   - **Prometheus**: http://localhost:9090
   - **Alertmanager**: http://localhost:9093
   - **Pushgateway**: http://localhost:9091
   - **cAdvisor**: http://localhost:8080

## 📁 Project Structure

```
obs-lab/
├── alertmanager/          # Alertmanager configuration
│   ├── alertmanager.yml.template
│   ├── entrypoint.sh
│   └── README.md
├── blackbox/              # Blackbox exporter configuration
│   └── blackbox.yml
├── grafana/               # Grafana provisioning
│   └── provisioning/
│       └── datasources/
│           └── datasource.yaml
├── prometheus/            # Prometheus configuration
│   ├── prometheus.yml
│   └── rules/
│       └── node_rules.yaml
├── pushgateway/           # Pushgateway and metrics pusher
│   ├── Dockerfile
│   ├── push_metrics.sh
│   └── README.md
├── docker-compose.yml     # Main orchestration file
├── reload-prometheus.sh  # Utility script
├── .env.example          # Environment variables template
└── README.md             # This file
```

## ⚙️ Configuration

### Environment Variables

Create a `.env` file in the root directory with the following variables:

```bash
# Gmail Configuration (for Alertmanager)
SMTP_FROM=your-email@gmail.com
SMTP_AUTH_USERNAME=your-email@gmail.com
SMTP_AUTH_PASSWORD=your-16-char-app-password
SMTP_TO=your-email@gmail.com

# Slack Configuration (optional)
SLACK_WEBHOOK_URL=https://hooks.slack.com/services/YOUR/WEBHOOK/URL
SLACK_CHANNEL=alerts
```

See [alertmanager/README.md](alertmanager/README.md) for detailed setup instructions.

### Prometheus Configuration

Prometheus is configured to scrape:
- Prometheus itself
- Node Exporter (host metrics)
- cAdvisor (container metrics)
- Blackbox Exporter (HTTP endpoint monitoring)
- Pushgateway (pushed metrics)

### Alert Rules

Alert rules are defined in `prometheus/rules/node_rules.yaml`. You can add more rules as needed.

## 🔔 Alerting

Alertmanager is configured to send notifications via:
- **Email** (Gmail) - Requires App Password
- **Slack** (optional) - Requires Webhook URL

See [alertmanager/README.md](alertmanager/README.md) for setup instructions.

## 📊 Monitoring Targets

### Currently Monitored

- **Host Metrics**: CPU, memory, disk, network via Node Exporter
- **Container Metrics**: Resource usage via cAdvisor
- **HTTP Endpoints**: 
  - https://prometheus.io
  - https://grafana.com
  - https://www.google.com
- **Batch Jobs**: Simulated via metrics-pusher container

### Adding New Targets

1. **Add scrape targets** in `prometheus/prometheus.yml`
2. **Reload Prometheus** using `./reload-prometheus.sh` or restart the container

## 🛠️ Utilities

### Reload Prometheus Configuration

```bash
./reload-prometheus.sh
```

This reloads Prometheus configuration without restarting the container (requires `--web.enable-lifecycle` flag).

## 📚 Documentation

- [Getting Started Guide](docs/GETTING_STARTED.md) - Step-by-step setup instructions
- [Architecture Overview](docs/ARCHITECTURE.md) - System design and architecture
- [Alertmanager Setup Guide](alertmanager/README.md) - Email and Slack configuration
- [Pushgateway Guide](pushgateway/README.md) - Batch job metrics collection

## 🔧 Troubleshooting

### Check Service Logs

```bash
docker-compose logs <service-name>
```

### Verify Services are Running

```bash
docker-compose ps
```

### Restart a Service

```bash
docker-compose restart <service-name>
```

### Common Issues

1. **Port conflicts**: Ensure ports 3000, 8080, 9090, 9091, 9093, 9100, 9115 are available
2. **Alertmanager errors**: Check that environment variables are set correctly
3. **Metrics not appearing**: Verify Prometheus can reach the targets

## 🧪 Testing

### Test Alert Rules

1. Navigate to Prometheus: http://localhost:9090
2. Go to Alerts tab
3. Check alert status

### Test Notifications

1. Trigger an alert by modifying alert rules or thresholds
2. Check Alertmanager: http://localhost:9093
3. Verify notifications are sent

### Test Pushgateway

```bash
echo "test_metric 42" | curl --data-binary @- http://localhost:9091/metrics/job/test_job/instance/test
```

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🤝 Contributing

Contributions are welcome! Please see [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines.

## 🙏 Acknowledgments

- Prometheus community
- Grafana Labs
- All the open-source contributors

## 📞 Support

For issues and questions, please open an issue on GitHub.

---

**Note**: This is a lab/learning environment. For production use, consider:
- Securing credentials properly
- Using secrets management
- Implementing proper authentication
- Setting up backup strategies
- Configuring retention policies appropriately

