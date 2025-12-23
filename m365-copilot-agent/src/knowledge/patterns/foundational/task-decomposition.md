# Task Decomposition Pattern

**Category**: Foundational Pattern
**Applies To**: All M365 Apps (especially for complex multi-part requests)

## The Problem

Complex requests overwhelm single prompts. Asking for too much at once leads to shallow, incomplete, or confused outputs.

## The Pattern

Break complex tasks into sequential, manageable steps:

```
┌─────────────────────────────────────────────────────────┐
│  TASK DECOMPOSITION PATTERN                             │
├─────────────────────────────────────────────────────────┤
│                                                         │
│  INSTEAD OF:                                            │
│  ┌─────────────────────────────────────────────────┐   │
│  │ "Create a complete project plan with timeline,  │   │
│  │  resources, risks, budget, and stakeholders"    │   │
│  └─────────────────────────────────────────────────┘   │
│                                                         │
│  USE DECOMPOSITION:                                     │
│  ┌─────────────────────────────────────────────────┐   │
│  │ Step 1: "List the key phases of this project"   │   │
│  │ Step 2: "For each phase, identify main tasks"   │   │
│  │ Step 3: "Estimate duration for each task"       │   │
│  │ Step 4: "Identify resources needed per phase"   │   │
│  │ Step 5: "List potential risks for each phase"   │   │
│  │ Step 6: "Compile into a project plan table"     │   │
│  └─────────────────────────────────────────────────┘   │
│                                                         │
└─────────────────────────────────────────────────────────┘
```

## Decomposition Strategies

### 1. Sequential Decomposition
Break tasks into a linear workflow.

**Use for**: Processes with clear order, document creation

**Example**: Report Writing
```
Step 1: "List the main sections this report needs"
Step 2: "Write an outline for each section"
Step 3: "Draft the executive summary"
Step 4: "Draft section 1: Background"
Step 5: "Draft section 2: Analysis"
Step 6: "Draft section 3: Recommendations"
Step 7: "Review and unify tone across sections"
```

### 2. Hierarchical Decomposition
Start broad, then drill into details.

**Use for**: Complex structures, presentations, documents with nested content

**Example**: Presentation Creation
```
Level 1: "What are the 5 main themes for this presentation?"
Level 2: "For theme 1, what are the 3 key points?"
Level 3: "For key point 1.1, what supporting data do I need?"
Level 4: "Create the slide content for point 1.1"
```

### 3. Parallel Decomposition
Handle independent components separately, then combine.

**Use for**: Multi-faceted analysis, documents with independent sections

**Example**: Competitive Analysis
```
Track A: "Analyze competitor pricing strategies"
Track B: "Analyze competitor product features"
Track C: "Analyze competitor market positioning"
Final: "Synthesize tracks A, B, C into a competitive summary"
```

### 4. Iterative Decomposition
Progressively refine through cycles.

**Use for**: Creative work, strategy development

**Example**: Strategy Document
```
Cycle 1: "Draft a rough strategy outline"
Cycle 2: "Strengthen the weakest section"
Cycle 3: "Add supporting evidence throughout"
Cycle 4: "Polish language and flow"
```

## When to Decompose

### Signs Your Task Needs Decomposition

✅ Request has multiple distinct deliverables
✅ You'd spend more than 30 minutes doing it manually
✅ Output quality matters significantly
✅ Task requires different types of thinking (analysis + creativity + synthesis)
✅ Single prompt produces shallow or incomplete results

### When Single Prompts Work Fine

❌ Simple, single-focus tasks ("Summarize this email")
❌ Quick transformations ("Make this more formal")
❌ Low-stakes outputs (internal brainstorming)

## Example: Document Creation

### Task: Create Quarterly Business Review

#### ❌ Single Complex Prompt (Likely to Fail)
```
Create a quarterly business review covering sales performance,
marketing campaigns, operations metrics, financial summary,
competitive landscape, and next quarter priorities with
executive summary and appendix.
```

#### ✅ Decomposed Approach
```
Step 1: "What sections should a quarterly business review include?"
        → Copilot suggests structure

Step 2: "Create an outline for the Sales Performance section with
         3-4 subsections"
        → Detailed outline for one section

Step 3: "Draft the Sales Performance section using this data:
         [paste relevant data]"
        → Quality content for one section

Step 4: [Repeat for each section]

Step 5: "Write an executive summary that highlights the top 3
         insights from each section"
        → Synthesis across sections

Step 6: "Review the full document for consistency in tone and
         format. Flag any inconsistencies."
        → Quality check
```

## Quick Decomposition Framework

When facing a complex task, ask yourself:

1. **What are the major components?** (List 3-7 parts)
2. **What order should I tackle them?** (Dependencies?)
3. **Which parts need Copilot vs. manual work?** (Right tool for each)
4. **How will I combine the pieces?** (Integration step)

## Prompt Templates for Decomposition

### Starting Decomposition
```
I need to [complex task]. Before we begin, help me break this into
5-7 logical steps. For each step, tell me:
- What we're trying to accomplish
- What input I'll need to provide
- What output we should expect
```

### Component Request
```
This is step [X] of [Y] in creating [overall task].

Previous step output: [summary or reference]
This step goal: [specific objective]
Input for this step: [relevant information]

[Specific request for this component]
```

### Integration Request
```
I now have these components:
1. [Summary of part 1]
2. [Summary of part 2]
3. [Summary of part 3]

Combine these into a cohesive [final deliverable] that:
- Maintains consistent tone
- Flows logically
- Highlights connections between parts
```

## Related Patterns

- **Context Priming**: Set context once, then decompose
- **Iterative Refinement**: Refine each component before moving on
- **Output Structuring**: Specify format for each decomposed step
