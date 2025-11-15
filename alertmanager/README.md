# Alertmanager Configuration Guide

This guide covers setting up both Gmail and Slack notifications for Alertmanager.

## Gmail Setup

### 1. Create a Gmail App Password

Alertmanager requires an App Password (not your regular Gmail password):

1. **Enable 2-Step Verification** on your Google Account (if not already enabled)
   - Go to: https://myaccount.google.com/security
   - Enable 2-Step Verification

2. **Generate App Password**:
   - Go to: https://myaccount.google.com/apppasswords
   - Select "Mail" as the app and "Other" as the device
   - Enter "Alertmanager" as the custom name
   - Click "Generate"
   - Copy the 16-character password (no spaces)

## Slack Setup

### 1. Create a Slack Webhook

1. **Go to Slack Apps**:
   - Visit: https://api.slack.com/apps
   - Click "Create New App" → "From scratch"
   - Name your app (e.g., "Alertmanager") and select your workspace

2. **Enable Incoming Webhooks**:
   - In your app settings, go to "Incoming Webhooks"
   - Toggle "Activate Incoming Webhooks" to ON
   - Click "Add New Webhook to Workspace"
   - Select the channel where you want alerts (e.g., `#alerts`)
   - Click "Allow"
   - Copy the Webhook URL (starts with `https://hooks.slack.com/services/...`)

## Configuration

### Set Environment Variables

Create a `.env` file in the root directory with:

```bash
# Gmail Configuration (Required for email notifications)
SMTP_FROM=your-email@gmail.com
SMTP_AUTH_USERNAME=your-email@gmail.com
SMTP_AUTH_PASSWORD=your-16-char-app-password
SMTP_TO=your-email@gmail.com

# Slack Configuration (Optional - leave empty to disable Slack)
SLACK_WEBHOOK_URL=https://hooks.slack.com/services/YOUR/WEBHOOK/URL
SLACK_CHANNEL=alerts
```

**Note:** 
- If `SLACK_WEBHOOK_URL` is not set or empty, Slack notifications will be automatically disabled
- You can use either Gmail, Slack, or both together
- The `SLACK_CHANNEL` defaults to `alerts` if not specified

### Start Docker Compose

The entrypoint script will automatically substitute the environment variables into the Alertmanager configuration:

```bash
docker-compose up -d
```

### Verify Configuration

- Check Alertmanager logs: `docker-compose logs alertmanager`
- Access Alertmanager UI: http://localhost:9093
- Send a test alert to verify notifications

## Notification Behavior

- **Email**: All alerts are sent to the configured Gmail address
- **Slack**: All alerts are posted to the configured Slack channel
- **Critical alerts**: Include 🚨 emoji and additional instance information
- **Warning alerts**: Include ⚠️ emoji
- **Resolved alerts**: Both email and Slack will notify when alerts are resolved

## Alternative: Manual Configuration

If you prefer not to use environment variables, you can manually edit `alertmanager/alertmanager.yml.template` and replace the `${VARIABLE}` placeholders with your actual values, then copy it to `alertmanager/alertmanager.yml`.

