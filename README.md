# Copilot Enhancement Patterns

> 🤖 An M365 Copilot Declarative Agent that helps you write better prompts and get better results using Dialog Engineering methodology.

[![License: CC BY 4.0](https://img.shields.io/badge/License-CC%20BY%204.0-lightgrey.svg)](https://creativecommons.org/licenses/by/4.0/)
[![M365 Copilot](https://img.shields.io/badge/M365-Copilot%20Agent-purple)](https://learn.microsoft.com/microsoft-365-copilot/)

## 🎯 What is This?

An **M365 Copilot Declarative Agent** that runs directly inside Microsoft 365 Copilot and helps users:

- **Recommend patterns** — Suggests the best prompting approach for your task
- **Improve prompts** — Transforms weak one-shot prompts into effective multi-turn dialogues
- **Provide verification checklists** — Ensures accuracy for critical outputs
- **Teach methodology** — Explains Dialog Engineering principles with examples

### Who is this for?

- **Business Users** — Get more value from your Copilot license
- **IT Administrators** — Deploy best practices across your organization
- **Copilot Champions** — Train others with structured methodology

## 🚀 Quick Start

### Prerequisites

| Requirement | Details |
|-------------|---------|
| M365 Copilot License | Required for testing the agent |
| VS Code | With M365 Agents Toolkit extension |
| Node.js 18+ | For toolkit CLI operations |
| SharePoint Site | For hosting pattern knowledge |

### Setup

1. **Clone the repository**
   ```bash
   git clone https://github.com/fabioc-aloha/copilot-enhancement-patterns.git
   cd copilot-enhancement-patterns
   ```

2. **Install M365 Agents Toolkit**

   In VS Code, install extension: `TeamsDevApp.ms-teams-vscode-extension`

3. **Configure your tenant**

   Edit `m365-copilot-agent/env/.env.dev`:
   ```
   SHAREPOINT_TENANT=yourtenant
   ```

4. **Create SharePoint site**

   Create a site named "CopilotPatterns" and upload contents of `m365-copilot-agent/src/knowledge/`

5. **Provision the agent**

   In VS Code: `Ctrl+Shift+P` → `Teams Toolkit: Provision`

6. **Test in M365 Copilot**

   Go to [M365 Copilot](https://m365.cloud.microsoft/chat), select the agent, and try:
   > "What pattern should I use for drafting emails?"

## 📚 Five Core Patterns

| Pattern | Problem Solved | Key Idea |
|---------|---------------|----------|
| **Iterative Refinement** | One-shot prompts fail | Generate → Evaluate → Refine → Polish |
| **Context Priming** | Copilot lacks your context | RCCTF: Role, Context, Constraints, Task, Format |
| **Verification Loop** | AI can hallucinate | Generate → Verify → Correct cycle |
| **Task Decomposition** | Complex requests overwhelm | Break into sequential, manageable steps |
| **Output Structuring** | Unstructured outputs unusable | Explicitly specify format and structure |

## 🏗️ Project Structure

```
copilot-enhancement-patterns/
├── m365-copilot-agent/           # 🎯 PRIMARY: M365 Declarative Agent
│   ├── appPackage/
│   │   ├── manifest.json         # Teams/M365 app manifest
│   │   └── declarativeAgent.json # Agent instructions
│   ├── src/knowledge/            # Pattern content for SharePoint
│   │   └── patterns/foundational/
│   ├── env/                      # Environment configuration
│   └── teamsapp.yml              # M365 Agents Toolkit config
├── domain-knowledge/             # Project methodology
├── PLAN-*.md                     # Detailed project plan
└── README.md
```

## 📅 Roadmap (Agent-First)

| Phase | Timeline | Focus |
|-------|----------|-------|
| **MVP Agent** | Week 1 | 5 foundational patterns + working agent |
| **Expansion** | Weeks 2-3 | Word, Excel, Outlook patterns |
| **Templates** | Week 4 | Role templates + governance |
| **Deploy** | Week 5 | Team pilot + iteration |

See [PLAN-COPILOT-ENHANCEMENT-PATTERNS.md](PLAN-COPILOT-ENHANCEMENT-PATTERNS.md) for detailed timeline.

## 🎓 Methodology

This project applies **Dialog Engineering** — a structured approach to AI-assisted work that emphasizes:

- Multi-turn refinement over one-shot prompts
- Systematic context priming
- Verification loops for accuracy
- Task decomposition for complexity

> 📖 [Dialog Engineering: AI as Your Research Assistant](https://medium.com/@fabioc/dialog-engineering-ai-as-your-research-assistant-616a625e9853)

## 🤝 Contributing

Contributions welcome! See [CONTRIBUTING.md](CONTRIBUTING.md) (coming soon).

## 📄 License

Content is licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).

## 🔗 Resources

- [M365 Agents Toolkit Documentation](https://learn.microsoft.com/microsoft-365/developer/overview-m365-agents-toolkit)
- [Declarative Agent Schema](https://learn.microsoft.com/microsoft-365-copilot/extensibility/declarative-agent-manifest)
- [M365 Copilot Extensibility](https://learn.microsoft.com/microsoft-365-copilot/extensibility/)

---

*Built with ❤️ using the Alex Cognitive Architecture*
