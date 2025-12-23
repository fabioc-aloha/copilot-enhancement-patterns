# Output Structuring Pattern

**Category**: Foundational Pattern
**Applies To**: All M365 Apps

## The Problem

When you don't specify format, Copilot chooses one for you—often not what you need. Outputs are hard to use, require reformatting, or bury key information.

## The Pattern

Explicitly specify the structure, format, and organization of outputs:

```
┌─────────────────────────────────────────────────────────┐
│  OUTPUT STRUCTURING PATTERN                             │
├─────────────────────────────────────────────────────────┤
│                                                         │
│  INSTEAD OF:                                            │
│  "Summarize the meeting"                                │
│                                                         │
│  SPECIFY STRUCTURE:                                     │
│  "Summarize the meeting as:                             │
│                                                         │
│   ## Key Decisions (bullet list)                        │
│   ## Action Items (table: Item | Owner | Due Date)      │
│   ## Open Questions (numbered list)                     │
│   ## Next Steps (2-3 sentences)"                        │
│                                                         │
└─────────────────────────────────────────────────────────┘
```

## Common Structures and When to Use Them

| Structure | Best For | Example |
|-----------|----------|---------|
| **Bullet list** | Quick scanning, key points, features | Meeting highlights, pros/cons |
| **Numbered list** | Sequential steps, priorities, rankings | Instructions, top 10 lists |
| **Table** | Comparisons, multi-attribute data | Vendor comparison, status tracking |
| **Headings + paragraphs** | Long-form documents, reports | Business cases, proposals |
| **Executive summary + details** | Busy readers, varied audiences | Reports for leadership |

## Structure Templates

### Meeting Summary
```
Format the output as:

## Meeting Summary
One paragraph overview (3-4 sentences)

## Decisions Made
- Decision 1
- Decision 2

## Action Items
| Action | Owner | Due Date |
|--------|-------|----------|

## Parking Lot (items for future discussion)
- Item 1
- Item 2

## Next Meeting
Date, time, and proposed agenda topics
```

### Status Report
```
Format the output as:

## Status: [Green/Yellow/Red]

### Accomplishments This Period
- Accomplishment 1
- Accomplishment 2

### In Progress
| Task | % Complete | Expected Completion |
|------|------------|---------------------|

### Blockers/Risks
- Blocker 1 (impact: X, mitigation: Y)

### Next Period Plans
- Plan 1
- Plan 2
```

### Comparison Analysis
```
Format as a comparison table:

| Criteria | Option A | Option B | Option C |
|----------|----------|----------|----------|
| Cost | | | |
| Timeline | | | |
| Risk Level | | | |
| Recommendation | | | |

Then provide a 2-3 sentence recommendation with rationale.
```

### Email Response
```
Format the response as:
1. Opening acknowledgment (1 sentence)
2. Direct answer to their question (2-3 sentences)
3. Any necessary context or caveats (1-2 sentences)
4. Clear next step or call to action (1 sentence)
5. Professional closing

Total length: under 150 words
```

### Executive Brief
```
Structure this as a one-page executive brief:

**Headline**: [One-sentence summary of recommendation/finding]

**The Situation** (2-3 sentences)
**The Analysis** (3-4 sentences)
**The Recommendation** (2-3 sentences)
**The Ask** (1-2 sentences: what you need from them)
```

## Format Specifications

### Length Control
```
- "In exactly 3 bullet points"
- "Under 200 words"
- "One paragraph, maximum 5 sentences"
- "Fit on a single PowerPoint slide"
- "Elevator pitch: 30 seconds to read"
```

### Hierarchy Control
```
- "Use H2 headers for main sections, H3 for subsections"
- "Maximum 2 levels of nesting in bullet points"
- "Flat list, no sub-bullets"
- "Three-level outline: main points, supporting points, examples"
```

### Visual Elements
```
- "Include a summary table at the top"
- "Use bold for key terms on first use"
- "Highlight recommendations with > blockquote formatting"
- "Use ✅ and ❌ to indicate yes/no in comparison"
```

## App-Specific Structuring

### Word Documents
```
Structure with:
- Table of contents (auto-generated headings)
- Executive summary on page 1
- Numbered sections with clear headings
- Appendix for detailed data
```

### Excel Outputs
```
Format the analysis as:
- Summary metrics in cells A1:D3
- Detailed data starting row 5
- Formulas visible for verification
- Notes in a "Methodology" section below
```

### PowerPoint
```
Structure as a 5-slide narrative:
1. Title + key message
2. Current situation / problem
3. Analysis / evidence
4. Recommendation
5. Next steps + ask
Each slide: headline, 3 bullets max, one visual element
```

### Outlook Emails
```
Format for scanning:
- Subject line: [Action Required/FYI/Decision Needed] + topic
- TL;DR in first line (bold)
- Details in bullets
- Clear call to action at end
```

## Combining with Other Patterns

### With Context Priming
```
As a [role] creating a [document type] for [audience]...

Format the output as:
[Structure specification]
```

### With Iterative Refinement
```
Turn 1: Generate initial content
Turn 2: "Now restructure this as a table with columns for..."
Turn 3: "Add a one-paragraph executive summary above the table"
```

### With Task Decomposition
```
Step 1: "Generate the content for section 1"
Step 2: "Format section 1 as bullet points with bold lead-ins"
Step 3: "Generate content for section 2..."
```

## Related Patterns

- **Context Priming**: Format is part of the RCCTF structure
- **Iterative Refinement**: Restructure outputs during refinement
- **Task Decomposition**: Specify format for each component
