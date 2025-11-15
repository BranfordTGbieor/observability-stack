#!/bin/bash
#
# Reload Prometheus configuration without restarting the container
# This script uses the Prometheus reload API endpoint
#
# Usage: ./reload-prometheus.sh

set -euo pipefail

PROMETHEUS_URL="${PROMETHEUS_URL:-http://localhost:9090}"

echo "Reloading Prometheus configuration..."
echo "Prometheus URL: ${PROMETHEUS_URL}"

if curl -f -s -X POST "${PROMETHEUS_URL}/-/reload" > /dev/null; then
    echo "✓ Prometheus configuration reloaded successfully!"
    echo "Check ${PROMETHEUS_URL}/alerts to see your alerts"
    exit 0
else
    echo "✗ Failed to reload Prometheus configuration."
    echo "  Make sure Prometheus is running and accessible at ${PROMETHEUS_URL}"
    echo "  Also ensure --web.enable-lifecycle flag is set in Prometheus command"
    exit 1
fi

