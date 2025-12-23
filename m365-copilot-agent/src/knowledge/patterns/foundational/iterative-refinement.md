# Iterative Refinement Pattern

**Category**: Foundational Pattern
**Applies To**: All M365 Apps (Word, Excel, PowerPoint, Outlook, Teams, M365 Chat)

## The Problem

Single-shot prompts rarely produce optimal results. Users type one request, get an imperfect output, and give up—concluding that Copilot "doesn't work."

## The Pattern

Transform your interaction from a single request into a multi-step refinement dialogue:

```
┌─────────────────────────────────────────────────────────┐
│  ITERATIVE REFINEMENT PATTERN                           │
├─────────────────────────────────────────────────────────┤
│                                                         │
│  Step 1: Initial Request                                │
│  ┌─────────────────────────────────────────────────┐   │
│  │ "Draft an email to [recipient] about [topic]"   │   │
│  └─────────────────────────────────────────────────┘   │
│                    ↓                                    │
│  Step 2: Evaluate Output                                │
│  ┌─────────────────────────────────────────────────┐   │
│  │ Check: Tone? Length? Key points? Missing info?  │   │
│  └─────────────────────────────────────────────────┘   │
│                    ↓                                    │
│  Step 3: Specific Refinement                            │
│  ┌─────────────────────────────────────────────────┐   │
│  │ "Make it more formal and add [specific point]"  │   │
│  └─────────────────────────────────────────────────┘   │
│                    ↓                                    │
│  Step 4: Final Polish                                   │
│  ┌─────────────────────────────────────────────────┐   │
│  │ "Shorten to 3 paragraphs, emphasize urgency"    │   │
│  └─────────────────────────────────────────────────┘   │
│                                                         │
└─────────────────────────────────────────────────────────┘
```

## Example Dialogue

### Turn 1: Initial Request
**User**: Draft an email to the project team about the upcoming deadline.

**Copilot**: [Generates initial draft]

### Turn 2: Specific Refinement
**User**: Good start. Make the tone more urgent and add that we need status updates by Thursday. Also mention the client meeting on Friday.

**Copilot**: [Refined draft with requested changes]

### Turn 3: Final Polish
**User**: Perfect. Now make it more concise—aim for 150 words max.

**Copilot**: [Final polished version]

## Why This Works

1. **Lower cognitive load**: You don't need to specify everything upfront
2. **Better feedback loop**: You see what Copilot understands and can correct
3. **Incremental improvement**: Each turn gets you closer to the goal
4. **Discovery**: Sometimes Copilot suggests things you hadn't considered

## When to Use

- **Any output requiring quality**: Documents, emails, presentations
- **Complex tasks**: Where requirements aren't fully clear upfront
- **Creative work**: When exploring options and approaches
- **Learning Copilot**: Understand how it interprets your requests

## Quick Reference

| Stage | Purpose | Example Prompts |
|-------|---------|-----------------|
| **Generate** | Get initial output | "Draft a...", "Create a...", "Write a..." |
| **Evaluate** | Assess quality | (Mental check: tone, length, accuracy, completeness) |
| **Refine** | Make specific changes | "Make it more...", "Add...", "Remove...", "Change..." |
| **Polish** | Final adjustments | "Shorten to...", "Format as...", "Emphasize..." |

## Common Refinement Prompts

### Tone Adjustments
- "Make this more formal/casual/urgent/diplomatic"
- "Soften the language in paragraph 2"
- "Add more enthusiasm"

### Content Changes
- "Add a section about [topic]"
- "Remove the part about [topic]"
- "Expand on [specific point]"
- "Include [specific fact/number]"

### Structure Changes
- "Reorganize with the recommendation first"
- "Break this into bullet points"
- "Add headers for each section"
- "Combine paragraphs 2 and 3"

### Length Adjustments
- "Shorten to [X] words"
- "Expand this to fill a full page"
- "Make the introduction more concise"

## Anti-Patterns to Avoid

❌ **Giving up after one try**: Always refine at least once

❌ **Vague feedback**: "Make it better" → "Make it more concise and add urgency"

❌ **Rewriting from scratch**: Build on what's there instead of starting over

❌ **Over-specifying upfront**: Let the first output inform your requirements

## Related Patterns

- **Context Priming**: Set up the context before generating
- **Verification Loop**: Check accuracy of refined outputs
- **Output Structuring**: Specify format during refinement
