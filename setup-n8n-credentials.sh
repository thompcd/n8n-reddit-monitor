#!/bin/bash

# Colors for better readability
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
MAGENTA='\033[0;35m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# Environment file path
ENV_FILE=".env"

echo -e "${CYAN}╔════════════════════════════════════════════════════════════════╗${NC}"
echo -e "${CYAN}║                                                                ║${NC}"
echo -e "${CYAN}║     Manufacturing Opportunity Workflow Setup Script           ║${NC}"
echo -e "${CYAN}║     For n8n Docker Configuration                               ║${NC}"
echo -e "${CYAN}║                                                                ║${NC}"
echo -e "${CYAN}╚════════════════════════════════════════════════════════════════╝${NC}"
echo ""

# Function to display instructions and get input
get_credential() {
    local var_name=$1
    local display_name=$2
    local instructions=$3
    local example=$4
    local is_secret=$5
    
    echo ""
    echo -e "${MAGENTA}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo -e "${GREEN}Setting up: ${YELLOW}$display_name${NC}"
    echo -e "${MAGENTA}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo ""
    echo -e "${CYAN}Instructions:${NC}"
    echo -e "$instructions"
    echo ""
    if [ -n "$example" ]; then
        echo -e "${BLUE}Example: ${NC}$example"
        echo ""
    fi
    
    # Read input (hide if secret)
    if [ "$is_secret" = "true" ]; then
        echo -e "${YELLOW}Enter $display_name (input will be hidden):${NC}"
        read -s value
        echo ""
    else
        echo -e "${YELLOW}Enter $display_name:${NC}"
        read value
    fi
    
    # Store in array
    credentials[$var_name]=$value
    
    echo -e "${GREEN}✓ $display_name saved${NC}"
}

# Function to confirm value
confirm_value() {
    local var_name=$1
    local display_name=$2
    
    echo ""
    echo -e "${YELLOW}Confirm $display_name:${NC} ${credentials[$var_name]}"
    echo -e "${YELLOW}Is this correct? (y/n):${NC}"
    read confirm
    
    if [ "$confirm" != "y" ] && [ "$confirm" != "Y" ]; then
        return 1
    fi
    return 0
}

# Declare associative array for credentials
declare -A credentials

echo ""
echo -e "${CYAN}════════════════════════════════════════════════════════════════${NC}"
echo -e "${YELLOW}Tailscale Funnel Setup${NC}"
echo -e "${CYAN}════════════════════════════════════════════════════════════════${NC}"
echo ""
echo -e "${BLUE}This workflow requires a public HTTPS URL for webhooks.${NC}"
echo -e "${BLUE}You can use Tailscale Funnel, ngrok, or deploy to cloud.${NC}"
echo ""
echo -e "${GREEN}Tailscale Funnel Setup (Recommended):${NC}"
echo -e "1. Install Tailscale: ${CYAN}https://tailscale.com/download${NC}"
echo -e "2. Run: ${YELLOW}tailscale up${NC}"
echo -e "3. Enable Funnel in admin: ${CYAN}https://login.tailscale.com/admin/settings/features${NC}"
echo -e "4. Run: ${YELLOW}tailscale funnel --bg 5678${NC}"
echo -e "5. Get URL: ${YELLOW}tailscale funnel status${NC}"
echo -e ""
echo -e "${GREEN}Alternative - ngrok:${NC}"
echo -e "1. Install ngrok: ${CYAN}https://ngrok.com/download${NC}"
echo -e "2. Run: ${YELLOW}ngrok http 5678${NC}"
echo -e "3. Copy the HTTPS URL shown"
echo ""

get_credential "WEBHOOK_URL" "Public HTTPS URL (Tailscale Funnel or ngrok)" \
"Enter your public HTTPS URL (e.g., https://your-machine.tail123.ts.net)" \
"https://my-machine.tail123abc.ts.net" \
"false"

# ============================================================================
# Slack Credentials
# ============================================================================

get_credential "SLACK_CLIENT_ID" "Slack Client ID" \
"1. Go to ${CYAN}https://api.slack.com/apps${NC}
2. Click on your app (or create new app)
3. In left sidebar, click ${GREEN}'Basic Information'${NC}
4. Scroll to ${GREEN}'App Credentials'${NC} section
5. Copy the ${YELLOW}'Client ID'${NC}" \
"1234567890.1234567890123" \
"false"

get_credential "SLACK_CLIENT_SECRET" "Slack Client Secret" \
"1. Same page as Client ID (${CYAN}https://api.slack.com/apps${NC})
2. Under ${GREEN}'App Credentials'${NC}
3. Click ${YELLOW}'Show'${NC} next to Client Secret
4. Copy the Client Secret" \
"a1b2c3d4e5f6g7h8i9j0k1l2m3n4o5p6" \
"true"

get_credential "SLACK_CHANNEL_ID" "Slack Channel ID" \
"1. Open Slack in your browser
2. Navigate to the channel you want to use
3. Look at the URL: ${CYAN}https://app.slack.com/client/T1234567/C9876543${NC}
4. The part after the last / is your Channel ID (starts with C)

${BLUE}Alternative method:${NC}
1. Right-click channel name in Slack
2. Click 'Copy link'
3. Paste - the ID is at the end" \
"C9876543210" \
"false"

# ============================================================================
# Google Sheets Credentials
# ============================================================================

echo ""
echo -e "${CYAN}════════════════════════════════════════════════════════════════${NC}"
echo -e "${YELLOW}Google Sheets Setup${NC}"
echo -e "${CYAN}════════════════════════════════════════════════════════════════${NC}"
echo ""
echo -e "${CYAN}You'll set up Google Sheets OAuth in n8n's web interface.${NC}"
echo -e "${CYAN}First, let's create the spreadsheet:${NC}"
echo ""
echo -e "1. Go to ${CYAN}https://sheets.google.com${NC}"
echo -e "2. Click ${GREEN}'Blank'${NC} to create new spreadsheet"
echo -e "3. Name it: ${YELLOW}'Manufacturing Opportunities'${NC}"
echo -e "4. Create a sheet named: ${YELLOW}'Manufacturing Opportunities'${NC}"
echo -e "5. Add these column headers in row 1:"
echo -e "   ${BLUE}Date Found | Reddit URL | Reddit Title | Subreddit | Post Score |"
echo -e "   Problem Summary | Target Audience | Demo Concept | Key Features |"
echo -e "   Tech Approach | Complexity | Opportunity Score | Status |"
echo -e "   Approved By | POC Sheet Link${NC}"
echo -e "6. Look at the URL: ${CYAN}https://docs.google.com/spreadsheets/d/SPREADSHEET_ID/edit${NC}"
echo -e "7. Copy the SPREADSHEET_ID from the URL"
echo ""

get_credential "MANUFACTURING_SHEET_ID" "Google Sheet ID" \
"Paste the Spreadsheet ID from the URL above" \
"1a2b3c4d5e6f7g8h9i0j1k2l3m4n5o6p7q8r9s0" \
"false"

# ============================================================================
# Anthropic API Key
# ============================================================================

get_credential "ANTHROPIC_API_KEY" "Anthropic API Key (for Claude)" \
"1. Go to ${CYAN}https://console.anthropic.com/${NC}
2. Sign in or create account
3. Click ${GREEN}'API Keys'${NC} in left sidebar
4. Click ${YELLOW}'Create Key'${NC}
5. Give it a name (e.g., 'n8n Manufacturing Workflow')
6. Copy the API key (starts with 'sk-ant-')" \
"sk-ant-api03-xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx" \
"true"

# ============================================================================
# Reddit Configuration Note
# ============================================================================

echo ""
echo -e "${CYAN}════════════════════════════════════════════════════════════════${NC}"
echo -e "${YELLOW}Reddit API Note${NC}"
echo -e "${CYAN}════════════════════════════════════════════════════════════════${NC}"
echo ""
echo -e "${GREEN}✓ No Reddit API credentials needed!${NC}"
echo -e ""
echo -e "The workflow uses Reddit's public JSON feeds, which don't require"
echo -e "authentication. This is simpler and avoids Reddit's API restrictions."
echo ""
echo -e "Reddit URLs accessed: ${CYAN}https://www.reddit.com/r/subreddit.json${NC}"
echo ""

# ============================================================================
# Summary and Confirmation
# ============================================================================

echo ""
echo -e "${CYAN}╔════════════════════════════════════════════════════════════════╗${NC}"
echo -e "${CYAN}║                  Configuration Summary                         ║${NC}"
echo -e "${CYAN}╚════════════════════════════════════════════════════════════════╝${NC}"
echo ""

echo -e "${GREEN}Webhook URL:${NC} ${credentials[WEBHOOK_URL]}"
echo -e "${GREEN}Slack Client ID:${NC} ${credentials[SLACK_CLIENT_ID]}"
echo -e "${GREEN}Slack Client Secret:${NC} ${credentials[SLACK_CLIENT_SECRET]:0:10}..."
echo -e "${GREEN}Slack Channel ID:${NC} ${credentials[SLACK_CHANNEL_ID]}"
echo -e "${GREEN}Google Sheet ID:${NC} ${credentials[MANUFACTURING_SHEET_ID]}"
echo -e "${GREEN}Anthropic API Key:${NC} ${credentials[ANTHROPIC_API_KEY]:0:15}..."

echo ""
echo -e "${YELLOW}Is this information correct? (y/n):${NC}"
read final_confirm

if [ "$final_confirm" != "y" ] && [ "$final_confirm" != "Y" ]; then
    echo -e "${RED}Setup cancelled. Please run the script again.${NC}"
    exit 1
fi

# ============================================================================
# Generate .env file
# ============================================================================

echo ""
echo -e "${GREEN}Generating .env file...${NC}"

cat > $ENV_FILE << EOF
# n8n Manufacturing Opportunity Workflow Configuration
# Generated on $(date)

# ============================================================================
# Webhook Configuration
# ============================================================================
WEBHOOK_URL=${credentials[WEBHOOK_URL]}

# ============================================================================
# Slack Configuration
# ============================================================================
SLACK_CLIENT_ID=${credentials[SLACK_CLIENT_ID]}
SLACK_CLIENT_SECRET=${credentials[SLACK_CLIENT_SECRET]}
SLACK_CHANNEL_ID=${credentials[SLACK_CHANNEL_ID]}

# ============================================================================
# Google Sheets Configuration
# ============================================================================
MANUFACTURING_SHEET_ID=${credentials[MANUFACTURING_SHEET_ID]}

# ============================================================================
# Anthropic (Claude) API Configuration
# ============================================================================
ANTHROPIC_API_KEY=${credentials[ANTHROPIC_API_KEY]}

# ============================================================================
# Reddit Configuration
# ============================================================================
# Uses public JSON feeds - no authentication required
# Example: https://www.reddit.com/r/manufacturing/new.json

# ============================================================================
# n8n Configuration
# ============================================================================
N8N_PORT=5678
N8N_PROTOCOL=https
N8N_HOST=${credentials[WEBHOOK_URL]#https://}
EXECUTIONS_DATA_SAVE_ON_ERROR=all
EXECUTIONS_DATA_SAVE_ON_SUCCESS=all
EXECUTIONS_DATA_SAVE_MANUAL_EXECUTIONS=true
EOF

echo -e "${GREEN}✓ .env file created successfully!${NC}"
echo ""

# ============================================================================
# Create docker-compose.yml
# ============================================================================

echo -e "${GREEN}Generating docker-compose.yml...${NC}"

cat > docker-compose.yml << 'EOF'
version: '3.8'

services:
  n8n:
    image: n8nio/n8n:latest
    container_name: n8n-manufacturing-workflow
    restart: unless-stopped
    ports:
      - "5678:5678"
    environment:
      - N8N_PORT=${N8N_PORT}
      - N8N_PROTOCOL=${N8N_PROTOCOL}
      - N8N_HOST=${N8N_HOST}
      - WEBHOOK_URL=${WEBHOOK_URL}
      - EXECUTIONS_DATA_SAVE_ON_ERROR=${EXECUTIONS_DATA_SAVE_ON_ERROR}
      - EXECUTIONS_DATA_SAVE_ON_SUCCESS=${EXECUTIONS_DATA_SAVE_ON_SUCCESS}
      - EXECUTIONS_DATA_SAVE_MANUAL_EXECUTIONS=${EXECUTIONS_DATA_SAVE_MANUAL_EXECUTIONS}
    volumes:
      - n8n_data:/home/node/.n8n
      - ./workflows:/home/node/.n8n/workflows
    env_file:
      - .env

volumes:
  n8n_data:
    driver: local
EOF

echo -e "${GREEN}✓ docker-compose.yml created successfully!${NC}"
echo ""

# ============================================================================
# Create startup script
# ============================================================================

echo -e "${GREEN}Generating startup script...${NC}"

cat > start-n8n.sh << 'EOF'
#!/bin/bash

# Load environment variables
if [ -f .env ]; then
    export $(cat .env | grep -v '^#' | xargs)
else
    echo "Error: .env file not found!"
    echo "Please run setup-n8n-credentials.sh first"
    exit 1
fi

echo "Starting n8n Manufacturing Workflow..."
echo ""

# Check if using Tailscale
if [[ "$WEBHOOK_URL" == *"ts.net"* ]]; then
    echo "Checking Tailscale Funnel status..."
    
    if command -v tailscale &> /dev/null; then
        tailscale funnel status | grep "5678"
        
        if [ $? -ne 0 ]; then
            echo "Tailscale Funnel not detected on port 5678"
            echo "Starting Tailscale Funnel..."
            tailscale funnel --bg 5678
            echo "✓ Tailscale Funnel started"
        else
            echo "✓ Tailscale Funnel already running"
        fi
    else
        echo "Warning: Tailscale not found. Make sure your public URL is accessible."
    fi
fi

echo ""
echo "Starting n8n with Docker Compose..."
docker-compose up -d

echo ""
echo "════════════════════════════════════════════════════════════════"
echo "n8n is starting up!"
echo "════════════════════════════════════════════════════════════════"
echo ""
echo "Access n8n at:"
echo "  Local:  http://localhost:5678"
echo "  Public: $WEBHOOK_URL"
echo ""
echo "View logs with: docker-compose logs -f"
echo "Stop with:      docker-compose down"
echo ""
echo "Next steps:"
echo "1. Open n8n in your browser"
echo "2. Set up Google Sheets credentials in n8n UI"
echo "3. Set up Slack OAuth credentials in n8n UI"
echo "4. Import the workflow JSON"
echo "5. Activate the workflow"
echo ""
EOF

chmod +x start-n8n.sh

echo -e "${GREEN}✓ start-n8n.sh created successfully!${NC}"
echo ""

# ============================================================================
# Create README
# ============================================================================

echo -e "${GREEN}Generating README...${NC}"

cat > SETUP-README.md << 'EOF'
# Manufacturing Opportunity Workflow - Setup Complete!

## Files Created

- `.env` - Environment variables for Docker
- `docker-compose.yml` - Docker Compose configuration
- `start-n8n.sh` - Startup script
- `SETUP-README.md` - This file

## Prerequisites

Before starting, ensure you have:

1. **Docker & Docker Compose** installed
   - macOS: https://docs.docker.com/desktop/install/mac-install/
   - Linux: https://docs.docker.com/engine/install/
   - Windows (WSL2): https://docs.docker.com/desktop/install/windows-install/

2. **A public HTTPS URL** (choose one):
   - **Tailscale Funnel** (recommended for development)
   - **ngrok** (quick testing)
   - **Cloud deployment** (production)

## Next Steps

### 1. Start n8n

```bash
./start-n8n.sh
```

Or manually:
```bash
docker-compose up -d
```

### 2. Access n8n

- **Local**: http://localhost:5678
- **Public**: [Your WEBHOOK_URL from .env]

### 3. Set Up Credentials in n8n UI

#### Google Sheets (Method 1 - OAuth - Recommended for Personal Use):
1. In n8n, go to **Credentials** → **Add Credential**
2. Search for "Google Sheets"
3. Select **Google Sheets OAuth2 API**
4. Click **"Connect my account"**
5. Authorize with Google
6. Save the credential

**If you get a 403 error:**
- Enable Google Sheets API: https://console.cloud.google.com/apis/library/sheets.googleapis.com
- Enable Google Drive API: https://console.cloud.google.com/apis/library/drive.googleapis.com
- Try Method 2 below

#### Google Sheets (Method 2 - Service Account - Recommended for Automation):
1. Go to: https://console.cloud.google.com/iam-admin/serviceaccounts
2. Create Service Account → Download JSON key
3. In n8n: **Credentials** → **Google Sheets (Service Account)**
4. Upload the JSON file
5. Save credential
6. **Important**: Share your Google Sheet with the service account email

#### Slack OAuth:
1. In n8n, go to **Credentials** → **Add Credential**
2. Search for "Slack"
3. Select **Slack OAuth2 API**
4. Enter your Client ID and Client Secret (from .env file or Slack app)
5. Click **"Connect my account"**
6. Authorize in the popup
7. Save the credential

### 4. Update Slack App Settings

Make sure your Slack app has these URLs configured (replace YOUR_WEBHOOK_URL):

**OAuth Redirect URL:**
```
YOUR_WEBHOOK_URL/rest/oauth2-credential/callback
```

Example:
```
https://my-machine.tail123abc.ts.net/rest/oauth2-credential/callback
```

**Interactivity Request URL:**
```
YOUR_WEBHOOK_URL/webhook/manufacturing-approval-webhook
```

Example:
```
https://my-machine.tail123abc.ts.net/webhook/manufacturing-approval-webhook
```

### 5. Import Workflow

1. In n8n, go to **Workflows**
2. Click **Import from File**
3. Select `manufacturing-workflow-mcp.json`
4. The workflow will open in the editor
5. Update credential references in the nodes:
   - Google Sheets nodes → Select your Google Sheets credential
   - Slack nodes → Select your Slack credential
6. Save the workflow

### 6. Activate Workflow

1. Open the imported workflow
2. Click **"Active"** toggle in top-right
3. The workflow will now run every 6 hours automatically!

## Workflow Overview

**What it does:**
1. **Every 6 hours**: Searches Reddit (r/manufacturing, r/AskEngineers, r/IndustrialEngineering)
2. **Analyzes posts**: Uses Claude to identify software opportunities
3. **Filters quality**: Only opportunities scoring 6+ out of 10
4. **Stores in Google Sheets**: Logs all opportunities
5. **Sends to Slack**: Posts for approval with buttons
6. **On approval**: Claude creates detailed POC plan in new Google Sheet
7. **Notifies completion**: Sends link to POC documentation

## Useful Commands

```bash
# Start n8n
./start-n8n.sh

# View logs
docker-compose logs -f

# Stop n8n
docker-compose down

# Restart n8n
docker-compose restart

# View environment variables
cat .env

# Check if n8n is running
docker-compose ps
```

## Troubleshooting

### Can't access n8n at public URL

**If using Tailscale Funnel:**
```bash
# Check if Funnel is running
tailscale funnel status

# Restart Funnel
tailscale funnel --bg 5678
```

**If using ngrok:**
```bash
# Restart ngrok
ngrok http 5678

# Update WEBHOOK_URL in .env with new URL
# Restart n8n: docker-compose restart
```

### Slack OAuth not working
- Verify redirect URL in Slack app matches: `YOUR_WEBHOOK_URL/rest/oauth2-credential/callback`
- Check that n8n is accessible at public URL: `curl YOUR_WEBHOOK_URL`
- Make sure WEBHOOK_URL is set correctly in .env

### Google Sheets 403 Error
- Enable Google Sheets API in Google Cloud Console
- Enable Google Drive API in Google Cloud Console
- Try using Service Account method instead of OAuth
- Make sure to share the sheet with the service account email

### Workflow not triggering
- Check that workflow is activated (green toggle in top-right)
- Verify schedule trigger is configured (every 6 hours)
- Check execution logs in n8n (click clock icon in sidebar)
- Look at Docker logs: `docker-compose logs -f`

### Reddit MCP not working
- Verify Reddit MCP server is connected in n8n
- Check that `$tools.mcp_server_reddit` is available
- Try manually running the workflow to see error messages

### Claude API errors
- Verify ANTHROPIC_API_KEY is correct in .env
- Check API key has sufficient credits
- Ensure you're using the right model: `claude-sonnet-4-20250514`

## Google Sheets Setup

Your main tracking sheet should have these columns in the first row:

```
Date Found | Reddit URL | Reddit Title | Subreddit | Post Score | 
Problem Summary | Target Audience | Demo Concept | Key Features |
Tech Approach | Complexity | Opportunity Score | Status |
Approved By | POC Sheet Link
```

The workflow will automatically populate these fields.

## Security Notes

- **Never commit .env file to git!** (Add it to .gitignore)
- Keep your API keys secure
- Rotate credentials periodically
- Use environment-specific .env files for different deployments
- The service account JSON should also never be committed

## Customization

### Change search frequency:
Edit the Schedule Trigger node in the workflow (default: every 6 hours)

### Add more subreddits:
Edit the `Search Reddit via MCP` code node and add to the `subreddits` array

### Change keyword filters:
Edit the `keywords` array in the `Search Reddit via MCP` code node

### Adjust opportunity threshold:
Change the filter in `Filter Quality Opportunities` node (default: score >= 6)

## Support Resources

For issues with:
- **n8n**: https://community.n8n.io/
- **Slack API**: https://api.slack.com/docs
- **Anthropic API**: https://docs.anthropic.com/
- **Google Sheets API**: https://developers.google.com/sheets/api
- **Tailscale**: https://tailscale.com/kb/
- **Reddit MCP**: Check n8n's MCP server documentation

## What's Next?

Once your workflow is running:

1. Monitor Slack for opportunities
2. Review and approve interesting ones
3. Claude will generate POC plans automatically
4. Use the POC sheets to guide development
5. Build demos and iterate!

Happy automating! 🚀
EOF

echo -e "${GREEN}✓ SETUP-README.md created successfully!${NC}"
echo ""

# ============================================================================
# Final Instructions
# ============================================================================

echo -e "${CYAN}╔════════════════════════════════════════════════════════════════╗${NC}"
echo -e "${CYAN}║                    Setup Complete! 🎉                          ║${NC}"
echo -e "${CYAN}╚════════════════════════════════════════════════════════════════╝${NC}"
echo ""
echo -e "${GREEN}Files created:${NC}"
echo -e "  ✓ .env"
echo -e "  ✓ docker-compose.yml"
echo -e "  ✓ start-n8n.sh"
echo -e "  ✓ SETUP-README.md"
echo ""
echo -e "${YELLOW}Next steps:${NC}"
echo ""
echo -e "1. ${CYAN}Start n8n:${NC}"
echo -e "   ${BLUE}./start-n8n.sh${NC}"
echo ""
echo -e "2. ${CYAN}Access n8n:${NC}"
echo -e "   Local:  ${BLUE}http://localhost:5678${NC}"
echo -e "   Public: ${BLUE}\$WEBHOOK_URL${NC} (from your .env file)"
echo ""
echo -e "3. ${CYAN}Set up OAuth credentials in n8n UI${NC}"
echo -e "   - Google Sheets OAuth2"
echo -e "   - Slack OAuth2"
echo ""
echo -e "4. ${CYAN}Import the workflow JSON${NC}"
echo ""
echo -e "5. ${CYAN}Activate the workflow${NC}"
echo ""
echo -e "${YELLOW}Important:${NC}"
echo -e "  • Read ${GREEN}SETUP-README.md${NC} for detailed instructions"
echo -e "  • Add ${RED}.env${NC} to .gitignore (never commit secrets!)"
echo -e "  • Verify Tailscale Funnel is running: ${BLUE}tailscale funnel status${NC}"
echo ""
echo -e "${GREEN}Happy automating! 🚀${NC}"
echo ""
