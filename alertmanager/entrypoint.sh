#!/bin/sh
#
# Alertmanager entrypoint script
# Substitutes environment variables in the configuration template
# and generates the final alertmanager.yml configuration file
#
# Environment Variables:
#   SMTP_FROM            - Email address to send from
#   SMTP_AUTH_USERNAME   - SMTP authentication username
#   SMTP_AUTH_PASSWORD   - SMTP authentication password
#   SMTP_TO              - Email address to send alerts to
#   SLACK_WEBHOOK_URL    - Slack webhook URL (optional)
#   SLACK_CHANNEL        - Slack channel name (optional, default: alerts)
#

set -e

# Set default values if not provided
SLACK_WEBHOOK_URL=${SLACK_WEBHOOK_URL:-}
SLACK_CHANNEL=${SLACK_CHANNEL:-alerts}

# Check if envsubst is available, if not use sed-based substitution
if command -v envsubst >/dev/null 2>&1; then
    envsubst < /etc/alertmanager/alertmanager.yml.template > /tmp/alertmanager.yml
else
    # Fallback: use sed to replace environment variables
    sed "s|\${SMTP_FROM}|${SMTP_FROM}|g; \
         s|\${SMTP_AUTH_USERNAME}|${SMTP_AUTH_USERNAME}|g; \
         s|\${SMTP_AUTH_PASSWORD}|${SMTP_AUTH_PASSWORD}|g; \
         s|\${SMTP_TO}|${SMTP_TO}|g; \
         s|\${SLACK_WEBHOOK_URL}|${SLACK_WEBHOOK_URL}|g" \
         /etc/alertmanager/alertmanager.yml.template > /tmp/alertmanager.yml
fi

# If SLACK_WEBHOOK_URL is empty, remove webhook_configs sections to avoid Alertmanager errors
if [ -z "$SLACK_WEBHOOK_URL" ]; then
    # Use awk to remove webhook_configs blocks - more reliable than sed for multiline patterns
    awk '
    /^    webhook_configs:/ { 
        skip=1
        next
    }
    skip && /^      - / { 
        skip=1
        next
    }
    skip && /^        / { 
        next
    }
    skip && /^$/ { 
        skip=0
        next
    }
    skip && !/^        / && !/^      / && !/^$/ {
        skip=0
    }
    !skip { 
        print
    }
    ' /tmp/alertmanager.yml > /tmp/alertmanager.yml.tmp && mv /tmp/alertmanager.yml.tmp /tmp/alertmanager.yml
fi

# Move the generated config to the final location
mv /tmp/alertmanager.yml /etc/alertmanager/alertmanager.yml

# Execute the original Alertmanager command
exec /bin/alertmanager "$@"

