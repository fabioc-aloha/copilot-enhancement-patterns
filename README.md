# Copilot Enhancement Patterns

> 📚 A comprehensive pattern library and M365 Copilot Declarative Agent for maximizing productivity with Microsoft 365 Copilot.

[![License: CC BY 4.0](https://img.shields.io/badge/License-CC%20BY%204.0-lightgrey.svg)](https://creativecommons.org/licenses/by/4.0/)
[![MkDocs](https://img.shields.io/badge/docs-MkDocs%20Material-blue)](https://squidfunk.github.io/mkdocs-material/)
[![M365 Copilot](https://img.shields.io/badge/M365-Copilot%20Agent-purple)](https://learn.microsoft.com/microsoft-365-copilot/)

## 🎯 Overview

This project provides **practical, tested patterns** for getting real value from Microsoft 365 Copilot across all M365 applications. It combines:

1. **📖 Documentation Site** — Searchable pattern library with templates, examples, and training
2. **🤖 M365 Copilot Agent** — AI assistant that helps users apply patterns in context

### Who is this for?

- **Business Users** — Get more from your Copilot license with proven prompting strategies
- **IT Administrators** — Deploy best practices across your organization
- **Copilot Champions** — Train others with structured methodology

## 🚀 Quick Start

### Documentation Site (Coming Soon)

```bash
# Local development
pip install mkdocs-material
mkdocs serve
```

### M365 Copilot Agent (Coming Soon)

Requires Microsoft 365 Copilot license. See [Agent Documentation](docs/agent/README.md).

## 📚 What's Included

### Core Pattern Categories

| Category | Description | Status |
|----------|-------------|--------|
| **Foundational Patterns** | Applies across all M365 apps | 🏗️ In Progress |
| **Word Patterns** | Document creation, analysis, editing | 📋 Planned |
| **Excel Patterns** | Data analysis, formulas, insights | 📋 Planned |
| **PowerPoint Patterns** | Presentation design and content | 📋 Planned |
| **Outlook Patterns** | Email management and communication | 📋 Planned |
| **Teams Patterns** | Collaboration and meeting productivity | 📋 Planned |
| **M365 Chat Patterns** | Cross-app synthesis and research | 📋 Planned |

### Training Tracks

- **Beginner** — First-time Copilot users (under 2 hours)
- **Intermediate** — Power users seeking advanced techniques
- **Role-Based** — Tailored tracks for executives, managers, analysts

## 🏗️ Project Structure

```
copilot-enhancement-patterns/
├── docs/                          # MkDocs documentation source
│   ├── patterns/                  # Pattern library
│   │   ├── foundational/         # Core patterns
│   │   ├── word/                 # Word-specific
│   │   ├── excel/                # Excel-specific
│   │   └── ...
│   ├── training/                  # Training tracks
│   ├── governance/                # Security & compliance
│   └── agent/                     # Agent usage guide
├── m365-copilot-agent/           # M365 Declarative Agent
│   ├── appPackage/
│   │   ├── manifest.json         # Teams/M365 app manifest
│   │   └── declarativeAgent.json # Agent instructions
│   └── src/knowledge/            # SharePoint knowledge files
├── templates/                     # Downloadable templates
├── domain-knowledge/              # Project methodology (Alex architecture)
├── mkdocs.yml                     # Site configuration
└── PLAN-COPILOT-ENHANCEMENT-PATTERNS.md  # Detailed project plan
```

## 🎓 Methodology

This project applies the **Dialog Engineering** methodology — a structured approach to AI-assisted research and knowledge work.

> 📖 Read more: [Dialog Engineering: AI as Your Research Assistant](https://medium.com/@fabioc/dialog-engineering-ai-as-your-research-assistant-616a625e9853)

## 📅 Roadmap

| Phase | Timeline | Focus |
|-------|----------|-------|
| **MVP** | Weeks 1-2 | 5 foundational patterns + basic agent |
| **Expansion** | Weeks 3-4 | Word, Excel, Chat patterns |
| **Training** | Weeks 5-6 | Beginner track + agent polish |
| **Complete** | Weeks 7-8 | All apps + governance |

See [PLAN-COPILOT-ENHANCEMENT-PATTERNS.md](PLAN-COPILOT-ENHANCEMENT-PATTERNS.md) for detailed timeline.

## 🛠️ Development

### Prerequisites

- Node.js 18+
- Python 3.8+ (for MkDocs)
- VS Code with [Microsoft 365 Agents Toolkit](https://marketplace.visualstudio.com/items?itemName=TeamsDevApp.ms-teams-vscode-extension)
- M365 Copilot license (for agent testing)

### Local Setup

```bash
# Clone repository
git clone https://github.com/fabioc-aloha/copilot-enhancement-patterns.git
cd copilot-enhancement-patterns

# Install documentation dependencies
pip install mkdocs-material mkdocs-minify-plugin

# Start local docs server
mkdocs serve

# Open http://localhost:8000
```

### Agent Development

```bash
# Install M365 Agents Toolkit in VS Code
# Open m365-copilot-agent folder
# F5 to launch in Teams/M365
```

## 🤝 Contributing

Contributions welcome! See [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines.

### Ways to Contribute

- 🐛 Report issues or suggest patterns
- 📝 Submit new patterns or improvements
- 🌍 Help with translations
- ⭐ Star the repo if you find it useful!

## 📄 License

This work is licensed under [Creative Commons Attribution 4.0 International (CC BY 4.0)](https://creativecommons.org/licenses/by/4.0/).

You are free to:
- **Share** — copy and redistribute the material
- **Adapt** — remix, transform, and build upon the material

Under the following terms:
- **Attribution** — Give appropriate credit and link to the license

## 📬 Contact

**Author**: Fabio Correa
**Project**: Part of the Copilot Enhancement initiative

---

*Built with ❤️ using the Alex Cognitive Architecture*
