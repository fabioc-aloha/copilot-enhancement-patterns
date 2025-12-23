# Verification Loop Pattern

**Category**: Foundational Pattern
**Applies To**: All M365 Apps (especially Excel, financial documents, factual content)

## The Problem

Copilot can hallucinate facts, make calculation errors, or misinterpret data. For high-stakes outputs, blind trust leads to embarrassing or costly mistakes.

## The Pattern

Implement a Generate → Verify → Correct cycle:

```
┌─────────────────────────────────────────────────────────┐
│  VERIFICATION LOOP PATTERN                              │
├─────────────────────────────────────────────────────────┤
│                                                         │
│  ┌──────────┐    ┌──────────┐    ┌──────────┐         │
│  │ Generate │ → │  Verify  │ → │ Correct  │          │
│  └──────────┘    └──────────┘    └──────────┘         │
│       ↑                               │                │
│       └───────────────────────────────┘                │
│                                                         │
│  Verification Prompts:                                  │
│  • "Check this against the data in [source]"           │
│  • "What assumptions did you make?"                    │
│  • "What sources did you use for [claim]?"             │
│  • "Is there anything you're uncertain about?"         │
│                                                         │
└─────────────────────────────────────────────────────────┘
```

## Example Dialogue

### Step 1: Generate
**User**: Summarize the key financial metrics from the Q3 report in my OneDrive.

**Copilot**: Here's the summary:
- Revenue: $2.4M (+12% YoY)
- Gross margin: 45%
- Operating expenses: $890K
- Net income: $180K

### Step 2: Verify
**User**: Check each number against the original document. List any you're uncertain about.

**Copilot**: I verified against the Q3 report:
- Revenue $2.4M: ✅ Confirmed (page 3)
- Gross margin 45%: ⚠️ I calculated this from revenue and COGS—please verify
- Operating expenses $890K: ✅ Confirmed (page 7)
- Net income: ⚠️ The report shows $178K, not $180K. I'll correct this.

### Step 3: Correct
**User**: Update with the correct net income and verify the margin calculation.

**Copilot**: [Corrected summary with verified figures]

## Verification Prompts by Scenario

### For Financial Data
- "Double-check all numbers against [source document]"
- "Show me where each figure comes from"
- "What calculations did you perform? Walk me through them"
- "Flag any numbers you estimated or inferred"

### For Factual Claims
- "What's your confidence level on each claim?"
- "Which statements are from the documents vs. general knowledge?"
- "Are there any assumptions I should verify?"
- "What sources would I check to confirm this?"

### For Analysis
- "What data did you include/exclude in this analysis?"
- "What alternative interpretations exist?"
- "What limitations should I be aware of?"
- "If you had to bet, what would you say you might have wrong?"

## High-Risk Output Checklist

Use this verification checklist before sharing high-stakes outputs:

### Financial Content
- [ ] All numbers traced to source documents
- [ ] Calculations independently verified
- [ ] Currency and time periods explicit
- [ ] Percentage changes calculated correctly
- [ ] Totals add up

### Legal/Compliance Content
- [ ] No fabricated citations or case law
- [ ] Dates and deadlines verified
- [ ] Names and titles correct
- [ ] No overstated claims or guarantees

### Customer-Facing Content
- [ ] Product names and features accurate
- [ ] Pricing information current
- [ ] No promises Copilot can't know about
- [ ] Brand voice and messaging aligned

### Data Analysis
- [ ] Data sources clearly identified
- [ ] Sample sizes and timeframes noted
- [ ] Limitations acknowledged
- [ ] Correlation vs. causation distinguished

## When Verification is Critical

| Scenario | Risk Level | Verification Depth |
|----------|------------|-------------------|
| Internal brainstorming | Low | Quick scan |
| Team email | Medium | Check key facts |
| Executive presentation | High | Full verification |
| Customer proposal | High | Full verification |
| Financial report | Critical | Line-by-line check |
| Legal document | Critical | Expert review required |
| Public communication | Critical | Multiple reviewers |

## Red Flags That Demand Verification

🚩 **Suspiciously precise numbers** — "Revenue increased by exactly 23.7%" (verify the math)

🚩 **Confident claims about the future** — Copilot can't predict; verify reasoning

🚩 **Specific dates or deadlines** — Cross-reference with authoritative sources

🚩 **Names of people or organizations** — Easy to hallucinate or confuse

🚩 **Legal or compliance statements** — Always verify with experts

🚩 **Statistics or research citations** — Check that sources actually exist

## Self-Verification Prompts

Add these to your workflow when generating critical content:

```
After generating this, please:
1. Rate your confidence in each major claim (High/Medium/Low)
2. List any numbers you calculated vs. found directly
3. Note any assumptions you made
4. Identify what you'd recommend I verify independently
```

## Related Patterns

- **Context Priming**: Good context reduces hallucination risk
- **Iterative Refinement**: Verification is a refinement step
- **Task Decomposition**: Verify each component separately
