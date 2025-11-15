# Architecture Overview

This document describes the architecture and design decisions of the Observability Lab.

## System Architecture

```
┌─────────────────┐
│   Prometheus    │◄─── Scrapes metrics from all exporters
│   Port: 9090    │
└────────┬────────┘
         │
         ├──► Sends alerts to
         │
┌────────▼────────┐
│  Alertmanager   │◄─── Receives alerts from Prometheus
│   Port: 9093    │     Sends notifications (Email/Slack)
└─────────────────┘

┌─────────────────┐
│    Grafana      │◄─── Queries Prometheus for visualization
│   Port: 3000    │
└─────────────────┘

Exporters:
┌──────────────┐  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐
│ Node Exporter│  │   cAdvisor   │  │Blackbox Expr │  │ Pushgateway  │
│  Port: 9100  │  │  Port: 8080  │  │  Port: 9115  │  │  Port: 9091  │
└──────────────┘  └──────────────┘  └──────────────┘  └──────────────┘
```

## Components

### Prometheus
- **Role**: Metrics collection, storage, and alerting engine
- **Configuration**: `prometheus/prometheus.yml`
- **Storage**: 15-day retention
- **Features**: Lifecycle API enabled for hot reload

### Grafana
- **Role**: Visualization and dashboards
- **Configuration**: Auto-provisioned datasource
- **Default Credentials**: admin/admin (change in production!)

### Alertmanager
- **Role**: Alert routing and notification
- **Configuration**: Template-based with environment variable substitution
- **Notifications**: Email (Gmail) and Slack webhooks

### Node Exporter
- **Role**: Host system metrics
- **Metrics**: CPU, memory, disk, network, filesystem

### cAdvisor
- **Role**: Container metrics
- **Metrics**: Container CPU, memory, network, filesystem usage

### Blackbox Exporter
- **Role**: HTTP/HTTPS endpoint monitoring
- **Probes**: External websites (prometheus.io, grafana.com, etc.)

### Pushgateway
- **Role**: Metrics gateway for batch jobs
- **Use Case**: Collect metrics from short-lived processes

## Data Flow

1. **Metrics Collection**
   - Exporters expose metrics on their respective ports
   - Prometheus scrapes exporters at configured intervals (15s)

2. **Alert Evaluation**
   - Prometheus evaluates alert rules defined in `prometheus/rules/`
   - When conditions are met, alerts are sent to Alertmanager

3. **Alert Routing**
   - Alertmanager receives alerts from Prometheus
   - Routes alerts based on severity and labels
   - Sends notifications via configured channels

4. **Visualization**
   - Grafana queries Prometheus for metrics
   - Displays data in dashboards

## Configuration Management

### Environment Variables
- Stored in `.env` file (not committed to git)
- Used for sensitive data (passwords, API keys)
- Substituted into configuration templates at runtime

### Configuration Files
- YAML files for Prometheus, Alertmanager, Grafana
- Templates for dynamic configuration (Alertmanager)
- Provisioned automatically (Grafana datasources)

## Security Considerations

⚠️ **This is a lab environment. For production:**

1. **Authentication**: Add authentication to all services
2. **TLS**: Enable TLS for all communications
3. **Secrets**: Use proper secrets management (not .env files)
4. **Network**: Use internal networks, limit exposed ports
5. **Credentials**: Change default passwords
6. **Access Control**: Implement proper RBAC

## Scalability

Current setup is designed for:
- Single-node deployment
- Lab/development environments
- Learning and experimentation

For production scaling:
- Consider Prometheus federation
- Use remote write for long-term storage
- Implement high availability for Alertmanager
- Use Grafana Cloud or self-hosted with HA

## Monitoring Strategy

### Infrastructure Monitoring
- Host metrics via Node Exporter
- Container metrics via cAdvisor

### Application Monitoring
- HTTP endpoint monitoring via Blackbox Exporter
- Batch job metrics via Pushgateway

### Alerting Strategy
- Critical alerts: Immediate notification
- Warning alerts: Grouped and throttled
- Alert inhibition: Prevent alert storms

## Future Enhancements

Potential additions:
- Service discovery
- Additional exporters (Redis, PostgreSQL, etc.)
- Custom Grafana dashboards
- Alert rule templates
- Multi-environment support

