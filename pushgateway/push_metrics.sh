#!/bin/bash
#
# Script to simulate pushing metrics to Pushgateway
# This simulates a cron job or batch process that pushes metrics
#
# Environment Variables:
#   PUSHGATEWAY_URL - Pushgateway endpoint (default: http://pushgateway:9091)
#   JOB_NAME        - Job name for metrics (default: sample_job)
#   INSTANCE        - Instance identifier (default: hostname)
#
# Usage: ./push_metrics.sh

set -euo pipefail

PUSHGATEWAY_URL="${PUSHGATEWAY_URL:-http://pushgateway:9091}"

# Simulate different types of jobs
JOB_NAME="${JOB_NAME:-sample_job}"
INSTANCE="${INSTANCE:-$(hostname)}"

# Generate some sample metrics
TIMESTAMP=$(date +%s)
RANDOM_VALUE=$((RANDOM % 100))
SUCCESS_RATE=$((90 + RANDOM % 10))  # 90-100%
PROCESSING_TIME=$((100 + RANDOM % 200))  # 100-300ms

# Push metrics using the Prometheus text format
if ! cat <<EOF | curl -f -s --data-binary @- "${PUSHGATEWAY_URL}/metrics/job/${JOB_NAME}/instance/${INSTANCE}" > /dev/null; then
# TYPE job_duration_seconds gauge
job_duration_seconds{status="success"} ${PROCESSING_TIME}.0
# TYPE job_success_rate gauge
job_success_rate ${SUCCESS_RATE}.0
# TYPE job_processed_total counter
job_processed_total ${RANDOM_VALUE}
# TYPE job_last_run_timestamp gauge
job_last_run_timestamp ${TIMESTAMP}
# TYPE job_status gauge
job_status{status="completed"} 1
EOF
then
    echo "ERROR: Failed to push metrics to Pushgateway at ${PUSHGATEWAY_URL}" >&2
    exit 1
fi

echo "Metrics pushed to Pushgateway at $(date)"
echo "Job: ${JOB_NAME}, Instance: ${INSTANCE}"

