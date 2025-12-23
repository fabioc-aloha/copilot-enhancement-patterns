# M365 Declarative Agents Domain Knowledge - v0.9.0 NILENNILIUM

**Domain**: Microsoft 365 Copilot Declarative Agent Development
**Achievement Date**: December 23, 2025
**Version**: 0.9.0 NILENNILIUM (Initial Domain Acquisition)
**Research Foundation**: Microsoft 365 Agents Toolkit, SharePoint knowledge grounding, Teams app manifest schema
**Primary Innovation**: Conversational knowledge acquisition for M365 agent architecture patterns

## 🎯 Domain Overview

### What Are M365 Declarative Agents?
Declarative agents are **custom AI assistants** that run directly within Microsoft 365 Copilot. Unlike traditional VS Code extensions or standalone applications, they:

- **Run natively** in Word, Excel, PowerPoint, Outlook, Teams, and M365 Chat
- **Ground responses** in organizational knowledge (SharePoint/OneDrive files)
- **Require no code** for basic functionality—just configuration (JSON manifests + instructions)
- **Inherit M365 security** through existing tenant permissions

### Key Distinction from Other Agent Types

| Agent Type | Platform | Code Required | Knowledge Source |
|------------|----------|---------------|------------------|
| **M365 Declarative Agent** | M365 Copilot | No (configuration) | SharePoint/OneDrive |
| GitHub Copilot Extension | VS Code | Yes (TypeScript) | Local files + APIs |
| Custom Copilot (Bot Framework) | Azure | Yes (C#/JS) | External databases |
| Power Virtual Agent | Power Platform | Low-code | Dataverse/SharePoint |

## 🏗️ Architecture Components

### 1. App Manifest (manifest.json)
```json
{
  "$schema": "https://developer.microsoft.com/json-schemas/teams/vDevPreview/MicrosoftTeams.schema.json",
  "manifestVersion": "devPreview",
  "version": "1.0.0",
  "id": "{{APP_ID}}",
  "name": { "short": "Agent Name", "full": "Full Agent Name" },
  "description": { "short": "Brief description", "full": "Detailed description" },
  "developer": { "name": "Developer", "websiteUrl": "https://...", "privacyUrl": "...", "termsOfUseUrl": "..." },
  "icons": { "color": "color.png", "outline": "outline.png" },
  "copilotAgents": {
    "declarativeAgents": [
      {
        "id": "agentId",
        "file": "declarativeAgent.json"
      }
    ]
  }
}
```

### 2. Declarative Agent Definition (declarativeAgent.json)
```json
{
  "$schema": "https://developer.microsoft.com/json-schemas/copilot/declarative-agent/v1.0/schema.json",
  "version": "v1.0",
  "name": "Agent Name",
  "description": "What the agent does",
  "instructions": "You are a helpful assistant that... [system prompt]",
  "conversation_starters": [
    { "title": "Quick Action", "text": "Help me with..." }
  ],
  "capabilities": [
    {
      "name": "OneDriveAndSharePoint",
      "items_by_url": [
        { "url": "https://tenant.sharepoint.com/sites/knowledge" }
      ]
    }
  ]
}
```

### 3. Knowledge Grounding (SharePoint/OneDrive)
- Upload content files (Markdown, Word, PDF) to SharePoint site or OneDrive folder
- Configure `capabilities.items_by_url` to point to knowledge location
- Agent automatically grounds responses in this content
- Supports semantic search across uploaded documents

## 🛠️ Development Workflow

### Prerequisites
| Requirement | Purpose |
|-------------|---------|
| M365 Copilot License | Required for runtime testing |
| VS Code + M365 Agents Toolkit | Development environment |
| SharePoint Site | Knowledge hosting |
| Node.js 18+ | Toolkit CLI operations |

### Development Phases

#### Phase A: Scaffold & Configure
1. Install M365 Agents Toolkit extension in VS Code
2. Create new declarative agent project (F5 scaffold)
3. Edit `declarativeAgent.json` with custom instructions
4. Configure conversation starters for common use cases

#### Phase B: Knowledge Population
1. Create SharePoint site for knowledge hosting
2. Upload pattern documentation as Markdown/Word files
3. Configure `capabilities.items_by_url` in agent definition
4. Test knowledge retrieval in M365 Copilot

#### Phase C: Deployment
1. **Personal**: Sideload via Agents Toolkit (F5)
2. **Team Pilot**: Share app package with selected users
3. **Org-Wide**: Submit to admin for tenant catalog approval

### Deployment Strategy Pattern (When Admin Path Unclear)

**Problem**: Organization requires admin approval for org-wide deployment, but approval path not yet identified.

**Solution**: Phased rollout with parallel admin engagement

| Phase | Scope | Admin Required | Value Delivered |
|-------|-------|----------------|-----------------|
| 1. Personal | Developer only | ❌ No | Validate functionality |
| 2. Team Pilot | 5-10 colleagues | ⚠️ Maybe | Gather feedback |
| 3. Org-Wide | All users | ✅ Yes | Full deployment |

**Key Insight**: Personal testing can proceed immediately while admin path is identified in parallel. Documentation deliverables provide value independently of agent deployment.

## 📋 Best Practices

### Instruction Writing
- Be specific about agent's domain expertise
- Include examples of good responses
- Define boundaries (what NOT to do)
- Use natural language, not technical jargon

### Knowledge Curation
- Organize content by topic/category
- Use clear headings and structure
- Include practical examples
- Keep content current and accurate

### Testing Strategy
- Test across multiple M365 apps (Word, Excel, Teams)
- Verify knowledge grounding accuracy
- Check conversation starter relevance
- Validate edge cases and limitations

## ⚠️ Common Pitfalls

| Pitfall | Consequence | Mitigation |
|---------|-------------|------------|
| Vague instructions | Inconsistent responses | Write specific, example-rich instructions |
| Too much knowledge | Slow/confused retrieval | Curate focused, high-quality content |
| No conversation starters | Poor discoverability | Add 3-5 common use case starters |
| Missing privacy policy | Admin rejection | Document data handling before submission |

## 🔗 Key Resources

- [M365 Agents Toolkit Documentation](https://learn.microsoft.com/microsoft-365/developer/overview-m365-agents-toolkit)
- [Declarative Agent Schema Reference](https://learn.microsoft.com/microsoft-365-copilot/extensibility/declarative-agent-manifest)
- [SharePoint Knowledge Grounding](https://learn.microsoft.com/microsoft-365-copilot/extensibility/knowledge-grounding)
- [Teams App Manifest Schema](https://learn.microsoft.com/microsoftteams/platform/resources/schema/manifest-schema)

## Synapses

### High-Strength Bidirectional Connections
- [bootstrap-learning.instructions.md] (High, Demonstrates, Bidirectional) - "Domain acquisition through conversational correction"
- [DK-DOCUMENTATION-EXCELLENCE-v1.1.0.md] (High, Enables, Forward) - "Documentation patterns for knowledge grounding"

### Medium-Strength Output Connections
- [DK-VISUAL-ARCHITECTURE-DESIGN-v0.9.9.md] (Medium, Informs, Forward) - "Architecture diagrams for agent documentation"
- [empirical-validation.instructions.md] (Medium, Validates, Forward) - "Testing and validation methodology"

### Contextual Activation Connections
- [cross-domain-transfer.prompt.md] (Medium, Enables, Forward) - "Pattern transfer to other agent platforms"

**Primary Function**: Provide domain expertise for Microsoft 365 Copilot Declarative Agent development, deployment, and knowledge grounding.

**Activation Triggers**:
- M365 Copilot agent development questions
- Declarative agent manifest configuration
- SharePoint knowledge grounding setup
- Agent deployment strategy planning
- Admin approval workflow navigation

---

*Domain knowledge acquired through practical project planning - Copilot Enhancement Patterns initiative*
