# Context Priming Pattern

**Category**: Foundational Pattern
**Applies To**: All M365 Apps (Word, Excel, PowerPoint, Outlook, Teams, M365 Chat)

## The Problem

Copilot lacks context about your specific situation, role, audience, and constraints. Without this context, it generates generic outputs that miss the mark.

## The Pattern

Prime Copilot with context using the **RCCTF structure** before making your request:

- **R**ole — Who you are or who Copilot should act as
- **C**ontext — Background situation and relevant facts
- **C**onstraints — Limitations, requirements, boundaries
- **T**ask — The specific action you want
- **F**ormat — How the output should be structured

## Template

```
As a [ROLE] working on [CONTEXT],
I need to [TASK] for [AUDIENCE].

Key facts:
- [Relevant fact 1]
- [Relevant fact 2]
- [Relevant fact 3]

Constraints:
- [Length/time constraint]
- [Tone requirement]
- [Other boundary]

Format the output as [FORMAT SPECIFICATION].
```

## Example: Before and After

### ❌ Without Context Priming

**Prompt**: "Write a project status update"

**Result**: Generic, unhelpful output that doesn't match your situation

### ✅ With Context Priming

**Prompt**:
```
As a senior project manager working on the Azure migration project,
I need to write a status update for executive leadership.

Key facts:
- Project is 2 weeks behind schedule due to vendor delays
- Budget is on track ($50K under)
- Team morale is low due to recent overtime
- Go-live date moved from Jan 15 to Jan 29

Constraints:
- Keep it under 200 words
- Tone should be optimistic but honest
- Executives have limited technical background

Format as bullet points with a brief intro paragraph.
```

**Result**: Targeted, actionable status update ready for executives

## RCCTF Elements Deep Dive

### Role
Sets the expertise level and perspective.

| Example | Effect |
|---------|--------|
| "As a financial analyst..." | Uses financial terminology, focuses on numbers |
| "As a customer service rep..." | Emphasizes empathy, solution-oriented |
| "As a technical architect..." | Includes technical depth, architectural considerations |
| "As someone new to this topic..." | Explains concepts simply, avoids jargon |

### Context
Provides situation awareness that shapes the output.

| Example | Effect |
|---------|--------|
| "We're in the middle of a merger..." | Considers sensitivity, change management |
| "This is for a first meeting with a new client..." | Sets appropriate formality, explains background |
| "The team is frustrated with recent changes..." | Addresses emotional tone, acknowledges concerns |

### Constraints
Bounds the output to make it usable.

| Example | Effect |
|---------|--------|
| "In 100 words or less" | Forces conciseness |
| "Use only publicly available information" | Avoids speculation |
| "Suitable for a non-technical audience" | Simplifies language |
| "Must align with our brand voice: professional but approachable" | Sets tone |

### Task
The specific action—be precise.

| Weak | Strong |
|------|--------|
| "Write something about sales" | "Create a sales performance summary highlighting top 3 wins and 2 areas for improvement" |
| "Help with this presentation" | "Generate 5 slide titles with key points for each, covering Q4 results" |

### Format
Specifies structure explicitly.

| Format | Best For |
|--------|----------|
| Bullet points | Quick scanning, action items |
| Numbered list | Sequential steps, priorities |
| Table | Comparisons, data summaries |
| Paragraphs | Narrative, executive summaries |
| Headers/sections | Long documents |

## Quick-Start Prompts

### Email Drafting
```
As a [your role], I need to write an email to [recipient/audience] about [topic].
Context: [2-3 relevant facts]
Tone should be [formal/casual/urgent/diplomatic].
Keep it under [X] sentences.
```

### Document Creation
```
As a [role] preparing a [document type] for [audience],
I need to cover [main topics].
Background: [key context]
Format: [structure specification]
Length: approximately [X] pages/words.
```

### Analysis Request
```
As a [role] analyzing [data/situation],
I need to identify [what you're looking for].
Consider: [relevant factors]
Present findings as [format] with [specific elements to include].
```

## When to Use

- **Always** for important outputs (documents, presentations, client communications)
- When Copilot's first output misses the mark
- For complex tasks with multiple requirements
- When accuracy and tone are critical

## Common Mistakes

❌ **Too much context**: Keep it relevant—don't overwhelm
❌ **Missing audience**: Always specify who will consume the output
❌ **Vague constraints**: "Short" vs. "Under 200 words"
❌ **Forgetting format**: Let Copilot guess = inconsistent results

## Related Patterns

- **Iterative Refinement**: Start with context, then refine
- **Output Structuring**: Deep dive on format specifications
- **Verification Loop**: Check that context was understood correctly
