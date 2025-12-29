# Quick Start Guide - 5 Minute Setup

Too busy to read the full docs? Here's the express version:

## Prerequisites (Install These First)

```bash
# Docker
https://docs.docker.com/get-docker/

# Tailscale (or use ngrok)
https://tailscale.com/download
```

## Setup Steps

### 1. Get Your Public URL

**Tailscale (Recommended):**
```bash
brew install tailscale  # or download installer
tailscale up
# Visit https://login.tailscale.com/admin/settings/features
# Enable "Funnel"
tailscale funnel --bg 5678
tailscale funnel status  # Copy this URL
```

**Or ngrok:**
```bash
brew install ngrok
ngrok http 5678  # Copy the HTTPS URL
```

### 2. Run Setup Script

```bash
chmod +x setup-n8n-credentials.sh
./setup-n8n-credentials.sh
```

**You'll need:**
- Your public HTTPS URL (from step 1)
- Slack app (create at https://api.slack.com/apps)
  - Client ID & Secret (from "Basic Information")
  - Channel ID (from Slack URL)
- Google Sheet ID (create sheet at https://sheets.google.com, copy ID from URL)
- Anthropic API key (get at https://console.anthropic.com/)

### 3. Start n8n

```bash
./start-n8n.sh
```

### 4. Configure in Browser

Open http://localhost:5678

**Add Google Sheets credential:**
- Credentials → Add → "Google Sheets OAuth2 API"
- Connect account → Authorize

**Add Slack credential:**
- Credentials → Add → "Slack OAuth2 API"
- Enter Client ID/Secret → Connect account

### 5. Import Workflow

- Workflows → Import → Select `manufacturing-workflow-mcp.json`
- Update credentials in nodes
- Activate (toggle in top-right)

### 6. Update Slack App URLs

Go to https://api.slack.com/apps → Your App

**OAuth & Permissions:**
```
YOUR_URL/rest/oauth2-credential/callback
```

**Interactivity:**
```
YOUR_URL/webhook/manufacturing-approval-webhook
```

Replace `YOUR_URL` with your public HTTPS URL.

## Done! 🎉

The workflow runs every 6 hours automatically.

## Common Issues

**"403 error on Google Sheets"**
```
Enable these APIs:
- https://console.cloud.google.com/apis/library/sheets.googleapis.com
- https://console.cloud.google.com/apis/library/drive.googleapis.com
```

**"Slack buttons don't work"**
```
Check Interactivity URL is correct in Slack app settings
```

**"Can't access public URL"**
```bash
# Restart your tunnel
tailscale funnel --bg 5678
# or
ngrok http 5678

# Update WEBHOOK_URL in .env if URL changed
# Restart: docker-compose restart
```

## Next Steps

Read the full README.md for customization options and detailed troubleshooting.
