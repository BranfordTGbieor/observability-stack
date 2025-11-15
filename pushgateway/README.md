# Pushgateway Setup

Pushgateway is used to collect metrics from batch jobs, cron jobs, and other short-lived processes that cannot be scraped by Prometheus directly.

## How It Works

1. **Short-lived jobs** push their metrics to Pushgateway when they complete
2. **Pushgateway** stores these metrics
3. **Prometheus** scrapes Pushgateway to collect the pushed metrics

## Components

### 1. Pushgateway Service
- Runs on port `9091`
- Receives metrics via HTTP POST requests
- Web UI available at http://localhost:9091

### 2. Metrics Pusher (Simulation)
- A container that simulates a cron job
- Pushes metrics every 30 seconds
- Demonstrates how batch jobs would push metrics

## Metrics Being Pushed

The `push_metrics.sh` script pushes the following metrics:

- `job_duration_seconds` - How long the job took to complete
- `job_success_rate` - Success rate percentage (90-100%)
- `job_processed_total` - Counter of items processed
- `job_last_run_timestamp` - Unix timestamp of last run
- `job_status` - Status indicator (1 = completed)

## Manual Testing

You can manually push metrics using curl:

```bash
# Push a simple metric
echo "test_metric 42" | curl --data-binary @- http://localhost:9091/metrics/job/test_job/instance/test_instance

# Push multiple metrics
cat <<EOF | curl --data-binary @- http://localhost:9091/metrics/job/my_job/instance/my_instance
# TYPE my_counter counter
my_counter 100
# TYPE my_gauge gauge
my_gauge 42.5
EOF
```

## Viewing Metrics

1. **Pushgateway UI**: http://localhost:9091
2. **Prometheus**: http://localhost:9090 (query `job_duration_seconds`, `job_success_rate`, etc.)
3. **Grafana**: Add Pushgateway metrics to dashboards

## Use Cases

- **Cron Jobs**: Push metrics when cron jobs complete
- **Batch Jobs**: Push metrics at the end of batch processing
- **One-off Scripts**: Push metrics from scripts that run infrequently
- **CI/CD Pipelines**: Push build/deployment metrics

## Customizing the Metrics Pusher

Edit `push_metrics.sh` to:
- Change the interval (modify the `sleep` value in Dockerfile)
- Add more realistic metrics
- Simulate different job types
- Add error scenarios

You can also create multiple pusher services with different `JOB_NAME` values to simulate multiple cron jobs.

