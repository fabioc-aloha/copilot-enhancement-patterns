# M365 Copilot Enhancement Patterns Agent

A Microsoft 365 Copilot Declarative Agent that provides pattern-based guidance for writing better prompts and getting better results from Copilot.

## What is This?

This agent runs directly inside Microsoft 365 Copilot (Word, Excel, PowerPoint, Outlook, Teams, M365 Chat) and helps users:

- **Recommend patterns** — Suggests the best approach for their task
- **Improve prompts** — Transforms weak prompts into effective ones
- **Provide verification checklists** — Ensures accuracy for critical outputs
- **Teach methodology** — Explains Dialog Engineering principles

## Prerequisites

| Requirement | Details |
|-------------|---------|
| M365 Copilot License | Required for testing the agent |
| M365 Agents Toolkit | VS Code extension for provisioning |
| SharePoint Site | For hosting pattern knowledge |
| Node.js 18+ | For toolkit CLI operations |

## Quick Start

### 1. Install M365 Agents Toolkit

In VS Code, install the extension: `TeamsDevApp.ms-teams-vscode-extension`

### 2. Configure Environment

Copy `.env.dev` and fill in your tenant details:

```bash
# In m365-copilot-agent/env/.env.dev
SHAREPOINT_TENANT=yourtenant
```

### 3. Create SharePoint Site

1. Go to SharePoint admin center
2. Create a new site: "CopilotPatterns"
3. Upload contents of `src/knowledge/` to Shared Documents

### 4. Provision the Agent

```bash
# In VS Code
# Open Command Palette (Ctrl+Shift+P)
# Run: Teams Toolkit: Provision
```

### 5. Test in M365 Copilot

1. Go to https://m365.cloud.microsoft/chat
2. Click the agent picker
3. Select "M365 Patterns"
4. Try: "What pattern should I use for drafting emails?"

## Project Structure

```
m365-copilot-agent/
├── appPackage/
│   ├── manifest.json           # Teams/M365 app manifest
│   ├── declarativeAgent.json   # Agent instructions + capabilities
│   ├── color.png               # App icon (192x192) - TODO
│   └── outline.png             # App icon outline (32x32) - TODO
├── src/
│   └── knowledge/              # Content for SharePoint upload
│       ├── patterns/
│       │   ├── foundational/   # 5 core patterns
│       │   ├── word/           # Word-specific patterns
│       │   ├── excel/          # Excel-specific patterns
│       │   └── ...
│       ├── templates/          # Role and task templates
│       └── governance/         # Security and verification
├── env/
│   ├── .env.dev               # Development environment
│   └── .env.local             # Local testing environment
├── teamsapp.yml               # Provisioning config
└── teamsapp.local.yml         # Local dev config
```

## Knowledge Sources

The agent is grounded on pattern content stored in SharePoint. When you update patterns:

1. Edit files in `src/knowledge/`
2. Upload updated files to SharePoint
3. Agent automatically uses new content (may take a few minutes to index)

## Development

### Updating Agent Instructions

Edit `appPackage/declarativeAgent.json` to change:
- Agent personality and behavior
- Conversation starters
- Knowledge source URLs

Then re-provision: `Teams Toolkit: Provision`

### Adding New Patterns

1. Create markdown file in appropriate `src/knowledge/patterns/` folder
2. Upload to SharePoint
3. Test that agent can find and reference it

## Troubleshooting

| Issue | Solution |
|-------|----------|
| Agent not appearing in M365 Copilot | Check provisioning succeeded, verify M365 Copilot license |
| Agent doesn't know about patterns | Verify SharePoint site URL in declarativeAgent.json |
| "No permission" errors | Check SharePoint site permissions |
| Outdated responses | SharePoint indexing may take time; wait 15-30 minutes |

## Related Resources

- [M365 Agents Toolkit Documentation](https://learn.microsoft.com/microsoft-365/developer/overview-m365-agents-toolkit)
- [Declarative Agent Schema](https://learn.microsoft.com/microsoft-365-copilot/extensibility/declarative-agent-manifest)
- [Dialog Engineering Methodology](https://medium.com/@fabioc/dialog-engineering-ai-as-your-research-assistant-616a625e9853)
