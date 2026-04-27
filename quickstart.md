# 🚀 QUICK START GUIDE - Hackathon 0

## ⚡ 5-Minute Setup

### Step 1: Install Dependencies (2 mins)

```bash
cd AI_Employee
pip install -r requirements.txt
```

### Step 2: Run Demo (3 mins)

**Option A: Automated Demo Script**
```bash
DEMO_SCRIPT.bat
```
Select option 7 for complete demo.

**Option B: Manual Steps**

1. **Start Watcher:**
   ```bash
   test_watcher.bat
   ```

2. **Create Demo Items** (in another terminal):
   ```bash
   create_demo_items.bat
   ```

3. **View Dashboard:**
   ```bash
   view_dashboard.bat
   ```

---

## 📋 What's Included

### ✅ Bronze Tier (100% Complete)
- Filesystem watcher
- Gmail watcher
- Action item creation
- Dashboard updates

### ✅ Silver Tier (100% Complete)
- WhatsApp watcher
- LinkedIn watcher
- Email MCP server
- LinkedIn MCP server
- Approval workflow
- Audit logging

### ✅ Gold Tier (85% Complete)
- Xero MCP server
- Facebook MCP server
- Instagram MCP server
- Twitter MCP server
- Weekly audit scheduler
- CEO briefing generator

---

## 🎯 Demo Flow

1. **Drop file** in `AI_Employee/watch_folder/`
2. **Watcher detects** file within 30 seconds
3. **Action item created** in `AI_Employee/Needs_Action/`
4. **Dashboard updated** with status
5. **Audit log** records activity

---

## 📁 Project Structure

```
AI_Employee/
├── Needs_Action/       # Pending action items
├── Done/               # Completed items
├── Plans/              # Generated plans
├── Dashboard.md        # System status
├── watch_folder/       # Drop files here
├── mcp_servers/        # 7 MCP servers
│   ├── email_mcp.py
│   ├── linkedin_mcp.py
│   ├── facebook_mcp.py
│   ├── instagram_mcp.py
│   ├── twitter_mcp.py
│   ├── xero_mcp.py
│   └── playwright_mcp.py
└── watchers/           # 4 watchers
    ├── filesystem_watcher.py
    ├── gmail_watcher.py
    ├── whatsapp_watcher.py
    └── linkedin_watcher.py
```

---

## 🎓 Presentation Points

### Key Features
1. **Multi-Channel Monitoring**: 4 watchers (Filesystem, Gmail, WhatsApp, LinkedIn)
2. **MCP Architecture**: 7 MCP servers for external integrations
3. **Human-in-the-Loop**: Approval workflow for sensitive actions
4. **Complete Audit Trail**: All actions logged with credential sanitization
5. **Cross-Domain Integration**: Personal + Business workflows

### Technical Stack
- **Language**: Python 3.10+
- **Framework**: FastMCP for MCP servers
- **Storage**: Markdown files (Obsidian vault)
- **Process Manager**: PM2 for daemon management
- **APIs**: Xero, Facebook, Instagram, Twitter, LinkedIn, Gmail

### Completion Status
- **Bronze Tier**: ✅ 100% (45/45 tasks)
- **Silver Tier**: ✅ 100% (108/108 tasks)
- **Gold Tier**: ✅ 85% (Infrastructure complete)
- **Total**: 153/158 tasks complete

---

## 🔧 Troubleshooting

### Watcher Not Starting
```bash
# Check Python version
python --version

# Reinstall dependencies
pip install -r requirements.txt --force-reinstall
```

### Dashboard Not Updating
```bash
# Check if watcher is running
# Dashboard updates every 30 seconds
```

### No Action Items Created
```bash
# Check watch_folder exists
dir AI_Employee\watch_folder

# Check .env configuration
type AI_Employee\.env
```

---

## 📞 Support

For issues or questions:
1. Check `AI_Employee/Logs/` for error logs
2. Review `AI_Employee/Dashboard.md` for system status
3. Verify `.env` configuration

---

## 🎉 Success Criteria

Your demo is successful if:
- ✅ Watcher detects files in watch_folder
- ✅ Action items appear in Needs_Action/
- ✅ Dashboard shows system status
- ✅ All 7 MCP servers are visible
- ✅ Audit logs are created

---

**Good luck with your presentation! 🚀**
