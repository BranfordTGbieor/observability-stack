# Getting Started Guide

This guide will walk you through setting up and running the Observability Lab from scratch.

## Step 1: Prerequisites

Ensure you have the following installed:

- **Docker** (version 20.10 or later)
- **Docker Compose** (version 2.0 or later)

Verify installation:
```bash
docker --version
docker-compose --version
```

## Step 2: Clone the Repository

```bash
git clone <your-repo-url>
cd obs-lab
```

## Step 3: Configure Environment Variables (Optional)

If you want to enable email or Slack notifications:

1. Copy the example environment file:
   ```bash
   cp .env.example .env
   ```

2. Edit `.env` with your settings:
   ```bash
   nano .env  # or use your preferred editor
   ```

   For Gmail:
   - Enable 2-Step Verification on your Google Account
   - Generate an App Password at https://myaccount.google.com/apppasswords
   - Use the 16-character password in `SMTP_AUTH_PASSWORD`

   For Slack (optional):
   - Create a webhook at https://api.slack.com/apps
   - Copy the webhook URL to `SLACK_WEBHOOK_URL`

## Step 4: Start the Stack

Start all services:
```bash
docker-compose up -d
```

This will:
- Pull required Docker images
- Start all services in detached mode
- Create necessary volumes

## Step 5: Verify Services

Check that all services are running:
```bash
docker-compose ps
```

You should see all services with "Up" status.

## Step 6: Access the Services

Open your browser and navigate to:

- **Grafana**: http://localhost:3000
  - Username: `admin`
  - Password: `admin` (change this in production!)

- **Prometheus**: http://localhost:9090
  - No authentication required (add in production!)

- **Alertmanager**: http://localhost:9093
  - No authentication required (add in production!)

- **Pushgateway**: http://localhost:9091
  - View pushed metrics

- **cAdvisor**: http://localhost:8080
  - Container metrics UI

## Step 7: Explore Metrics

### In Prometheus

1. Go to http://localhost:9090
2. Click "Status" → "Targets" to see all scrape targets
3. Try some queries:
   - `up` - Check which targets are up
   - `node_cpu_seconds_total` - CPU metrics
   - `container_memory_usage_bytes` - Container memory

### In Grafana

1. Go to http://localhost:3000
2. Login with admin/admin
3. Navigate to "Explore"
4. Select "Prometheus" datasource
5. Try querying: `up`

## Step 8: Test Alerting (Optional)

1. Go to Prometheus → Alerts
2. Check alert status
3. If alerts fire, check Alertmanager at http://localhost:9093
4. Verify notifications (if configured)

## Step 9: View Pushed Metrics

The metrics-pusher container automatically pushes metrics every 30 seconds.

1. Go to Pushgateway: http://localhost:9091
2. You should see metrics for `sample_cron_job`
3. In Prometheus, query: `job_duration_seconds`

## Common Tasks

### Reload Prometheus Configuration

After modifying `prometheus/prometheus.yml`:
```bash
./reload-prometheus.sh
```

### View Logs

```bash
# All services
docker-compose logs

# Specific service
docker-compose logs prometheus
docker-compose logs alertmanager
```

### Stop Services

```bash
docker-compose down
```

### Stop and Remove Volumes

```bash
docker-compose down -v
```

⚠️ **Warning**: This will delete all stored metrics and data!

## Next Steps

- Read the [Architecture Documentation](ARCHITECTURE.md)
- Explore [Alertmanager Setup](../alertmanager/README.md)
- Learn about [Pushgateway](../pushgateway/README.md)
- Customize alert rules in `prometheus/rules/`
- Create Grafana dashboards

## Troubleshooting

### Port Already in Use

If you get port conflicts:
1. Check what's using the port: `sudo lsof -i :9090`
2. Stop conflicting services
3. Or modify ports in `docker-compose.yml`

### Services Won't Start

1. Check logs: `docker-compose logs <service-name>`
2. Verify Docker has enough resources
3. Check disk space: `df -h`

### Alertmanager Errors

1. Check environment variables are set correctly
2. Verify Gmail App Password is correct
3. Check logs: `docker-compose logs alertmanager`

### Metrics Not Appearing

1. Check Prometheus targets: http://localhost:9090/targets
2. Verify exporters are running: `docker-compose ps`
3. Check network connectivity between containers

## Getting Help

- Check the main [README](../README.md)
- Review service-specific documentation
- Open an issue on GitHub

Happy monitoring! 🎉

