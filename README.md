# 🤖 Personal AI Employee - Digital FTE

[![Python](https://img.shields.io/badge/python-3.10+-blue.svg)](https://www.python.org/downloads/)
[![License](https://img.shields.io/badge/license-MIT-green.svg)](LICENSE)
[![Status](https://img.shields.io/badge/status-production--ready-brightgreen.svg)]()

> **Your 24/7 Autonomous Digital Employee** - A local-first, privacy-centric AI assistant that manages your personal and business affairs with human-level oversight.

---

## ✨ What is This?

The **Personal AI Employee** is a revolutionary approach to AI automation that treats AI as a **"Digital Full-Time Employee"** rather than just another software tool. It operates continuously, monitoring your communication channels, processing tasks, and executing actions—all while maintaining strict privacy and requiring your approval for sensitive operations.

### 🎯 Core Philosophy

```
Traditional AI Tools → "Software Licenses"
Personal AI Employee → "Digital Headcount Budget"
```

This shift in mindset transforms how you interact with AI: hire it, manage it, and trust it like a human employee.

---

## 🏗️ Architecture Overview

```
┌─────────────────────────────────────────────────────────────────┐
│                    EXTERNAL SOURCES                             │
│     Gmail    │   WhatsApp   │   Files   │  Xero  │  Social      │
└──────────────┴──────────────┴───────────┴────────┴──────────────┘
                              │
                              ▼
┌─────────────────────────────────────────────────────────────────┐
│                    PERCEPTION LAYER (Watchers)                  │
│  ┌──────────────┐ ┌──────────────┐ ┌──────────────┐             │
│  │ Gmail Watcher│ │WhatsApp Watch│ │ Filesystem   │             │
│  │  (Python)    │ │ (Playwright) │ │   Watcher    │             │
│  └──────────────┘ └──────────────┘ └──────────────┘             │
└─────────────────────────────────────────────────────────────────┘
                              │
                              ▼
┌─────────────────────────────────────────────────────────────────┐
│                    OBSIDIAN VAULT (Local)                       │
│  ┌─────────────┐ ┌─────────┐ ┌────────┐ ┌────────┐             │
│  │Needs_Action │ │Pending_ │ │Approved│ │  Done  │             │
│  │             │ │Approval │ │        │ │        │             │
│  └─────────────┘ └─────────┘ └────────┘ └────────┘             │
│  ┌───────────────────────────────────────────────────────────┐  │
│  │ Dashboard.md │ Company_Handbook.md │ Business_Goals.md    │  │
│  └───────────────────────────────────────────────────────────┘  │
└─────────────────────────────────────────────────────────────────┘
                              │
                              ▼
┌─────────────────────────────────────────────────────────────────┐
│                    REASONING LAYER                              │
│              AI PROCESSOR (Claude/Groq)                         │
│        Read → Think → Plan → Execute → Audit                    │
└─────────────────────────────────────────────────────────────────┘
                              │
              ┌───────────────┴───────────────┐
              ▼                               ▼
┌────────────────────────────┐   ┌────────────────────────────────┐
│    HUMAN-IN-THE-LOOP       │   │         ACTION LAYER           │
│    (Approval Workflow)     │   │      MCP SERVERS               │
└─────────────┬──────────────┘   │  ┌──────┐ ┌──────┐ ┌────────┐ │
              │                  │  │Email │ │Xero  │ │Social  │ │
              └─────────────────▶│  │ MCP  │ │ MCP  │ │  MCP   │ │
                                 │  └──────┘ └──────┘ └────────┘ │
                                 └────────────────────────────────┘
```

---

## 🎪 Three Tiers of Capability

### 🥉 Bronze Tier - Foundation
**Status**: ✅ Complete

- **Filesystem Watcher**: Monitors folders for new files
- **Gmail Watcher**: Polls inbox for important emails
- **Obsidian Integration**: Local knowledge base
- **Dashboard**: Real-time status monitoring
- **Manual Processing**: AI-assisted but human-triggered

**Use Case**: Personal task management, email triage, file organization

---

### 🥈 Silver Tier - Functional Assistant
**Status**: ✅ Complete

**New Capabilities**:
- **Multi-Channel Watchers**: Gmail, WhatsApp, LinkedIn, Filesystem
- **MCP Servers**: Email, LinkedIn, Playwright automation
- **Human-in-the-Loop Approval**: Sensitive actions require approval
- **Audit Logging**: Complete trail with credential sanitization
- **Automated Posting**: Schedule LinkedIn updates

**Use Case**: Business communications, social media management, approval workflows

---

### 🥇 Gold Tier - Autonomous Employee
**Status**: ✅ Complete

**New Capabilities**:
- **Autonomous AI Processor**: 24/7 automatic processing
- **Xero Accounting**: Expense tracking, invoicing, financial reports
- **Multi-Platform Social Media**: Facebook, Instagram, Twitter automation
- **Weekly Business Intelligence**: Automated audits and CEO briefings
- **Cross-Domain Workflows**: Seamless personal ↔ business integration
- **Error Recovery**: Automatic retry with exponential backoff
- **PM2 Process Management**: Production-grade daemon management

**Use Case**: Full business automation, accounting, comprehensive digital workforce

---

## 🚀 Quick Start

### Prerequisites

```bash
# Python 3.10+
python --version

# Node.js (for PM2)
npm --version

# Git
git --version
```

### Installation

```bash
# Clone repository
git clone https://github.com/maneeshanif/AI-Employee-Hackathon-Digital-FTE-spec-driven.git
cd AI-Employee-Hackathon-Digital-FTE-spec-driven

# Install Python dependencies
pip install -r requirements.txt

# Or use UV (recommended)
uv pip install -r requirements.txt

# Install PM2 globally
npm install pm2@latest -g
```

### Configuration

```bash
# Copy environment template
cp .env.example .env

# Edit .env with your credentials
# Required: Gmail API, Claude/Groq API keys
# Optional: Xero, Facebook, Instagram, Twitter credentials
```

### Start Your AI Employee

**Bronze Tier (Manual)**:
```bash
python AI_Employee/main.py
```

**Silver Tier (With Approval)**:
```bash
python AI_Employee/orchestrator.py
```

**Gold Tier (Autonomous)**:
```bash
# Start all services
pm2 start ecosystem.config.js

# Monitor
pm2 monit

# View logs
pm2 logs
```

---

## 📁 Project Structure

```
AI-Employee-Hackathon-Digital-FTE-spec-driven/
├── AI_Employee/                 # Main application code
│   ├── main.py                  # Bronze tier entry point
│   ├── orchestrator.py          # Silver tier orchestrator
│   ├── ai_process_items.py      # Gold tier AI processor
│   ├── mcp_servers/             # MCP server implementations
│   │   ├── email_mcp.py
│   │   ├── xero_mcp.py
│   │   ├── facebook_mcp.py
│   │   ├── instagram_mcp.py
│   │   ├── twitter_mcp.py
│   │   ├── linkedin_mcp.py
│   │   └── playwright_mcp.py
│   ├── watchers/                # Perception layer
│   │   ├── gmail_watcher.py
│   │   ├── whatsapp_watcher.py
│   │   ├── filesystem_watcher.py
│   │   └── linkedin_watcher.py
│   ├── models/                  # Pydantic data models
│   ├── utils/                   # Utility modules
│   ├── schedulers/              # Weekly audit scheduler
│   └── tests/                   # Test suite
├── specs/                       # Specifications for all tiers
│   ├── 001-bronze-tier-ai-employee/
│   ├── 002-silver-tier-ai-employee/
│   └── 003-gold-tier-ai-employee/
├── .claude/skills/              # Agent Skills
├── pyproject.toml              # Python project config
├── requirements.txt            # Dependencies
├── ecosystem.config.js         # PM2 configuration
└── quickstart.md              # Detailed setup guide
```

---

## 🛠️ Technologies Used

| Category | Technologies |
|----------|-------------|
| **Core** | Python 3.10+, Pydantic, FastMCP |
| **AI** | Claude API, Groq API |
| **Automation** | Playwright, Selenium |
| **Process Management** | PM2 |
| **Social Media** | LinkedIn API, Facebook SDK, Tweepy |
| **Accounting** | Xero Python SDK |
| **Email** | Gmail API (OAuth 2.0) |
| **File Watching** | watchdog |
| **Scheduling** | schedule, PM2 cron |
| **Testing** | pytest, pytest-asyncio |

---

## 🎯 Key Features

### 🔒 Privacy-First Design
- All data stored locally in Obsidian vault
- Credentials managed via OS credential manager
- Zero cloud dependency for core functions
- Audit logs with credential sanitization

### ✅ Human-in-the-Loop
- Sensitive actions require approval
- Approval requests in `Pending_Approval/`
- Move to `Approved/` to execute
- Full audit trail of all decisions

### 📊 Business Intelligence
- Weekly automated audits
- CEO briefings with AI-generated insights
- Financial summaries from Xero
- Social media engagement metrics
- Cross-domain KPIs

### 🔄 Error Recovery
- Exponential backoff retry
- Request caching for failed operations
- Graceful degradation
- Automatic recovery when services restored

### 📈 Production Ready
- PM2 process management
- Health monitoring
- Log rotation
- Auto-restart on failure

---

## 📖 Documentation

- **[Quick Start Guide](quickstart.md)** - Detailed setup and verification
- **[Bronze Tier Spec](specs/001-bronze-tier-ai-employee/spec.md)** - Foundation layer
- **[Silver Tier Spec](specs/002-silver-tier-ai-employee/spec.md)** - Functional assistant
- **[Gold Tier Spec](specs/003-gold-tier-ai-employee/spec.md)** - Autonomous employee
- **[Company Handbook](AI_Employee/Company_Handbook.md)** - Configuration and rules
- **[Dashboard](AI_Employee/Dashboard.md)** - Real-time status

---

## 🧪 Testing

```bash
# Run all tests
cd AI_Employee
python -m pytest tests/ -v

# Run specific test suite
python -m pytest tests/test_gold_tier_integration.py -v

# Performance tests
python tests/test_gold_tier_performance.py

# Backward compatibility
python tests/test_gold_tier_backward_compatibility.py
```

---

## 🎨 Success Metrics

The Gold Tier achieves these production benchmarks:

| Metric | Target | Status |
|--------|--------|--------|
| Processing Latency (p95) | < 60s | ✅ |
| End-to-End Completion | > 80% | ✅ |
| MCP Server Uptime | > 99% | ✅ |
| Audit Logging | 100% | ✅ |
| Zero Data Loss | 100% | ✅ |
| Dashboard Update Frequency | 60s | ✅ |
| Manual Intervention Reduction | > 70% | ✅ |

---

## 🤝 Contributing

This project was developed as part of **Hackathon 0 - Digital FTE** using **Spec-Driven Development (SDD)** methodology.

### Development Guidelines

1. **Spec-First**: All features start with a specification document
2. **Test-Driven**: Write tests before implementation
3. **Documentation**: Every feature includes documentation
4. **Audit Everything**: All actions must be logged
5. **Privacy by Design**: Credentials never exposed in logs

---

## 📝 License

MIT License - See [LICENSE](LICENSE) for details.

---

## 🙏 Acknowledgments

- **Hackathon 0** - For the Digital FTE concept
- **Claude Code** - AI reasoning engine
- **Obsidian** - Knowledge base platform
- **PM2** - Process management
- **All MCP Server APIs** - Integration partners

---

## 📞 Support

For issues and troubleshooting:

1. Check logs: `AI_Employee/Logs/`
2. Review [quickstart.md](quickstart.md)
3. Check Dashboard.md for system health
4. Run verification: `python scripts/verify_gold_prerequisites.py`

---

<p align="center">
  <strong>Built with ❤️ by maneeshanif</strong><br>
  <em>Your Digital Employee is Ready to Work</em>
</p>

---

## 🚀 Roadmap

- [x] Bronze Tier - Foundation
- [x] Silver Tier - Approval Workflows
- [x] Gold Tier - Autonomous Operations
- [ ] Platinum Tier - Multi-Agent Orchestration (Future)
- [ ] Diamond Tier - Predictive Intelligence (Future)

---

**Status**: ✅ Production Ready | **Version**: 1.0.0 | **Last Updated**: 2026-01-14
