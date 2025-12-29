# Manufacturing Opportunity Workflow - Start Here! 👋

Welcome! This package contains everything you need to set up an automated workflow that monitors Reddit for manufacturing software opportunities and generates proof-of-concept plans.

## 🚀 Quick Start (Choose Your Path)

### Path 1: "Just Get It Running!" (5 minutes)
→ Read **QUICKSTART.md**

### Path 2: "I Want to Understand Everything" (15 minutes)  
→ Read **README.md**

### Path 3: "Show Me What This Does First"
→ Read **FILE-MANIFEST.md** for details

## 📦 What's in This Package

| File | Purpose | Size |
|------|---------|------|
| **README.md** | Complete documentation | 9.5KB |
| **QUICKSTART.md** | Express 5-min setup | 2.5KB |
| **setup-n8n-credentials.sh** | Interactive setup wizard | 25KB |
| **manufacturing-workflow-mcp.json** | n8n workflow | 27KB |
| **.gitignore** | Protects your secrets | 491B |
| **FILE-MANIFEST.md** | Package details | 4.5KB |
| **READY-TO-SHARE.md** | Distribution notes | 4.0KB |

**Total:** ~73KB of automation goodness!

## ⚡ Super Quick Start

If you just want to run it NOW:

```bash
# 1. Make setup script executable
chmod +x setup-n8n-credentials.sh

# 2. Run it (it will guide you)
./setup-n8n-credentials.sh

# 3. Start n8n
./start-n8n.sh

# 4. Open browser and follow prompts
open http://localhost:5678
```

Done! The workflow will run automatically every 6 hours.

## 🎯 What This Does

Automatically:
1. 🔍 **Searches Reddit** - Monitors manufacturing communities
2. 🤖 **AI Analysis** - Claude identifies software opportunities
3. ✅ **Quality Filter** - Only keeps the good ones (score 6+/10)
4. 📊 **Logs Everything** - Stores in Google Sheets
5. 💬 **Slack Approval** - Sends opportunities for review
6. 📝 **Generates POCs** - Creates detailed plans when approved

## ⚙️ What You'll Need

Before starting, have ready:
- [ ] Docker installed
- [ ] A public HTTPS URL (Tailscale Funnel or ngrok)
- [ ] Slack workspace access
- [ ] Google account
- [ ] Anthropic API key

**Don't have these?** The setup script will guide you!

## 📚 Recommended Reading Order

1. **This file** (you are here!)
2. **QUICKSTART.md** - Get running fast
3. **README.md** - When you want more details
4. **FILE-MANIFEST.md** - Technical details

## 🆘 Need Help?

### Common Questions

**"What is n8n?"**
- Workflow automation tool (like Zapier, but self-hosted)

**"Do I need coding skills?"**
- Nope! Just follow the setup script prompts

**"How much does this cost?"**
- n8n: Free (self-hosted)
- Anthropic API: Pay per use (~$0.01-0.10 per analysis)
- Everything else: Free

**"Is this secure?"**
- Yes! All secrets stay in your `.env` file (never committed)

**"Can I customize it?"**
- Absolutely! Edit subreddits, keywords, frequency, etc.

### Still Stuck?

Check these sections in README.md:
- Troubleshooting (page 6)
- Detailed Setup (page 2)
- Support Resources (page 8)

## 🎓 Learning Path

**Week 1: Get it running**
- Follow QUICKSTART.md
- Watch it work for a few days
- Review opportunities in Slack

**Week 2: Understand it**
- Read README.md fully
- Check n8n workflow in browser
- Look at Google Sheets structure

**Week 3: Customize it**
- Add your favorite subreddits
- Adjust keywords
- Tweak the AI prompts

**Week 4: Master it**
- Build POCs from opportunities
- Share your results
- Contribute improvements!

## 🌟 Why This Is Awesome

- ✅ **Zero Reddit API setup** - Uses MCP (no OAuth needed!)
- ✅ **Fully automated** - Runs 24/7 without you
- ✅ **AI-powered** - Claude does the analysis
- ✅ **Production-ready** - Professional quality
- ✅ **Well documented** - You won't get lost
- ✅ **Customizable** - Make it yours
- ✅ **Free** - Open source (MIT license)

## 🚦 Ready to Begin?

1. **First time?** → Open **QUICKSTART.md**
2. **Want details?** → Open **README.md**
3. **Just run it!** → Execute `./setup-n8n-credentials.sh`

---

**Let's build something awesome!** 🚀

Questions? Check README.md or the n8n community forum.

Happy automating!
