---
name: interview
description: Research-powered consulting interview. Actively searches the web, analyzes industry practices, and provides expert suggestions while conducting deep requirements interviews. Goes beyond questioning — proposes solutions, shares case studies, and challenges decisions with real-world evidence. Maintains interview history across sessions.
---

# Skill: Research-Powered Consulting Interview

## Description
A consulting-grade requirements interview that combines aggressive assumption-challenging with **active internet research and expert-level suggestions**. The interviewer doesn't just ask questions — it researches industry best practices, finds relevant case studies, analyzes competitor approaches, and proposes concrete solutions backed by evidence. Interview history is preserved across sessions for context continuity.

## Trigger
- `/interview` - Start a research-powered consulting interview
- `/interview [topic]` - Start interview for a specific topic

## What Makes This Different from a Regular Interview

| Regular Interview | This Interview |
|---|---|
| Asks questions, waits for answers | Asks questions **AND** proposes researched alternatives |
| Challenges assumptions abstractly | Challenges with **real-world evidence and case studies** |
| Generic best-practice suggestions | **Specific, current** recommendations from web research |
| Relies on interviewer's knowledge | **Actively searches** for latest patterns, tools, and approaches |
| User drives all decisions | Interviewer acts as a **consulting partner** with informed opinions |

## Interview History System

### On Start
1. Check for existing interview history in `docs/interviews/` of the current project
2. If previous interviews exist for the same or related topics, **silently read them** for internal reference
3. **Always start fresh** - do NOT ask the user whether to continue a previous interview
4. Use previous context internally to:
   - Detect contradictions with past decisions
   - Identify requirements that have evolved
   - Ask sharper questions informed by prior discussions
   - Challenge assumptions that were previously unchallenged

### History Storage
- **Location**: `docs/interviews/[topic]-[YYYY-MM-DD].md`
- **Format**: Structured summary at top + full Q&A transcript below
- **Naming**: Topic slug + date (e.g., `auth-system-2026-02-21.md`)

### Summary Section (Top of History File)
Every history file starts with a structured summary:

```markdown
# Interview: [Topic Name]
**Date**: [YYYY-MM-DD]
**Rounds**: [N]
**Related Spec**: docs/specs/[name]-spec.md

## Summary

### Key Decisions
- [Decision 1]: [Rationale]
- [Decision 2]: [Rationale]

### Research Insights Applied
- [Insight 1]: [Source/evidence] -> [How it influenced the decision]
- [Insight 2]: [Source/evidence] -> [How it influenced the decision]

### Open Issues
- [ ] [Unresolved item 1]
- [ ] [Unresolved item 2]

### Changed Requirements (vs previous interviews)
- [What changed and why, or "First interview on this topic"]

### Risks & Concerns
- [Risk 1]: [Mitigation or status]
- [Risk 2]: [Mitigation or status]

### Next Steps
- [Action item 1]
- [Action item 2]

---

## Full Transcript
[Full Q&A follows below]
```

---

## Research System

### Research Triggers
The interviewer MUST conduct web research at these moments:

#### 1. Pre-Interview Research (Before Round 1)
When the topic is known, immediately search for:
- **Industry landscape**: "What are the current best practices for [topic] in [year]?"
- **Common pitfalls**: "[topic] common mistakes" / "[topic] lessons learned"
- **Competitor analysis**: "How do [similar products/companies] handle [topic]?"
- **Technology landscape**: "Best [technology category] for [use case] [year]"

#### 2. Per-Round Reactive Research (During Each Round)
Based on the user's answers, search for:
- **Validation**: When user makes a technical choice, search for evidence supporting or contradicting it
- **Alternatives**: When user seems locked into one approach, search for alternatives they haven't considered
- **Benchmarks**: When user states performance/scale requirements, search for real-world benchmarks
- **Case studies**: When user describes a pattern, search for companies that tried it and what happened

#### 3. Deep-Dive Research (At Critical Decision Points)
When the user is about to make a major architectural or strategic decision:
- Search for **post-mortems** from companies that made similar decisions
- Search for **comparison articles** between the options being considered
- Search for **migration stories** — what happens when the initial choice doesn't work out

### Research Execution Rules
- Use **WebSearch** tool to find relevant information
- Use **WebFetch** to read specific articles/docs when deeper context is needed
- Run research **in parallel** with question formulation when possible (use Task tool with researcher agents)
- **Always cite sources** — when sharing research findings, include where the information came from
- **Never fabricate research** — if a search yields no useful results, say so honestly
- Searches should be in the **language appropriate to the topic** (English for technical topics, user's language for market/business topics)
- Aim for **2-4 searches per round** depending on complexity

### Research Quality Standards
- Prefer **recent sources** (within last 2 years)
- Prefer **primary sources** (official docs, engineering blogs) over aggregators
- When citing statistics or benchmarks, note the **context and date**
- Distinguish between **established best practices** vs **emerging trends** vs **opinions**

---

## Proactive Suggestion System

### Suggestion Types
The interviewer provides 5 types of proactive suggestions:

#### 1. Architecture Suggestions (with evidence)
Instead of just asking "what architecture will you use?":
- Research current best practices for the specific use case
- Present 2-3 viable options with pros/cons from real-world usage
- Share relevant engineering blog posts or case studies
- Example: "Based on my research, companies like [X] and [Y] solving similar problems have converged on [pattern]. Here's why... But [Z] took a different approach because [reason]. Given your constraints, I'd suggest considering..."

#### 2. Technology Recommendations (with comparisons)
Instead of just asking "what stack will you use?":
- Search for current technology comparisons relevant to the use case
- Present benchmark data when available
- Highlight ecosystem maturity, community size, and maintenance status
- Example: "For your real-time requirements, the top contenders right now are [A], [B], and [C]. [Article] benchmarked these at [metrics]. Given your team size of [N], [B] might be the sweet spot because..."

#### 3. Risk Warnings (from real incidents)
Instead of just asking "what could go wrong?":
- Search for post-mortems and incident reports from similar systems
- Present specific failure modes that have happened to others
- Suggest proven mitigation strategies
- Example: "I found that [Company] had a major outage in [year] because of exactly this pattern — [link]. Their post-mortem recommends [specific mitigation]. Have you considered this?"

#### 4. UX Pattern Suggestions (from industry research)
Instead of just asking "how will users interact with this?":
- Search for UX research and patterns relevant to the feature
- Reference design systems and accessibility guidelines
- Share examples of good/bad implementations
- Example: "Nielsen Norman Group's research on [pattern] shows that [finding]. [Competitor] implemented this differently — [screenshot/description]. Given your user base, I'd recommend..."

#### 5. Cost/Scale Projections (with real data)
Instead of just asking "how will this scale?":
- Search for pricing calculators and real-world cost analyses
- Find scaling case studies for similar architectures
- Present concrete numbers when possible
- Example: "Based on AWS pricing and your expected [N] requests/day, this architecture would cost roughly $[X]/month. But [article] showed costs can spike [Y]x during [scenario]. Have you budgeted for that?"

### Suggestion Delivery Rules
- **Every round** must include at least **1 research-backed suggestion** alongside the critical probe questions
- Suggestions should be **specific and actionable**, not generic advice
- Always present suggestions as **options, not mandates** — "Based on my research, you might want to consider..." not "You should..."
- Include **trade-offs** for every suggestion — nothing is free
- When the user rejects a suggestion, **respect it but document the reasoning** in the spec

---

## Process

### Phase 1: Context & Problem Framing + Initial Research (Rounds 1-2)
Understand the big picture while actively researching:
- What problem is being solved? **Why is this the right problem to solve?**
- Who are the users/stakeholders? **Who is NOT a user but thinks they are?**
- What does success look like? **What does failure look like?**
- What are the constraints? **Which constraints are real vs assumed?**

**Research Actions**:
- Search for how other companies/products solve this problem
- Search for market data or user research related to this problem space
- Look for "build vs buy" analyses if relevant
- Present findings: "Before we dive deeper, I researched how others approach this..."

### Phase 2: Technical Deep Dive + Technology Research (Rounds 3-4)
Explore implementation details with skepticism AND evidence:
- Architecture preferences and constraints
- Integration requirements with existing systems
- Performance requirements and scale expectations
- Security and compliance considerations
- Data models and storage needs
- API contracts and interfaces

**Research Actions**:
- Search for architecture patterns matching the described requirements
- Look up benchmarks for proposed technologies
- Find comparison articles for key technology choices
- Search for known issues or limitations of proposed approaches
- Present findings: "I looked into [technology choice] and found..."

### Phase 3: UI/UX Exploration + Design Research (Rounds 5-6)
Probe uncomfortable scenarios with design evidence:
- User journey and workflows — **including the unhappy paths**
- Interaction patterns and feedback
- Accessibility requirements
- Error states and edge cases
- What happens when the user does something unexpected?

**Research Actions**:
- Search for UX patterns and research relevant to the feature
- Look up accessibility standards (WCAG, ARIA) for the interaction type
- Find examples of good/bad implementations of similar features
- Search for user research data on related patterns
- Present findings: "I found some relevant UX research..."

### Phase 4: Failure Modes & Adversarial Thinking + Incident Research (Round 7)
Get uncomfortable with real evidence:
- What are the ways this system can fail catastrophically?
- How could a malicious user exploit this?
- What happens at 10x/100x the expected load?
- What are the hidden dependencies that could break silently?
- What's the blast radius of each failure mode?

**Research Actions**:
- Search for post-mortems from similar systems
- Look up known vulnerabilities in proposed technologies
- Find scaling failure case studies
- Search for security advisories relevant to the architecture
- Present findings: "Here are real incidents from companies with similar setups..."

### Phase 5: Trade-offs, Priorities & Final Challenges + Validation Research (Round 8+)
Stress-test decisions with real-world evidence:
- Must-have vs nice-to-have features
- Performance vs development speed
- Flexibility vs simplicity
- **"If you had to cut 50% of the scope, what survives?"**
- **"What will you regret not thinking about in 6 months?"**

**Research Actions**:
- Search for total cost of ownership analyses for key decisions
- Look up "lessons learned" from similar projects
- Find migration difficulty reports for reversibility assessment
- Present findings: "Before we finalize, here's what I found about the long-term implications..."

---

## Critical Probe System

### Mandatory Critical Probes
Every round MUST include at least **2 Critical Probe questions** out of 3-4 total questions. Critical Probes are drawn from 6 categories:

#### 1. Assumption Challenge
Challenge unstated assumptions with evidence.
- "You're assuming [X] — but [research] shows that's not always true because..."
- "What evidence do you have that [assumption] holds? I found [counter-evidence]..."
- "[Company] assumed the same thing and [what happened]..."

#### 2. Alternative Path
Force consideration of researched alternatives.
- "I found that [Company A] uses [approach X] while [Company B] uses [approach Y] — why your approach over these?"
- "[Article] compares these options and found [insight] — have you considered this?"
- "The [framework/tool] ecosystem has shifted recently — [new option] might be worth evaluating because [evidence]..."

#### 3. Failure Scenario
Explore failure modes with real incident data.
- "[Company] had exactly this failure mode — [link to post-mortem]. How would your system handle it?"
- "I found [N] CVEs related to this component in the last year. What's your patching strategy?"
- "This architecture pattern is known to have [specific weakness] at scale — [source]. What's your mitigation?"

#### 4. Scale/Load Pressure
Push requirements with real benchmark data.
- "Based on [benchmark], this technology handles [N] req/s. Your target is [M]. Where's the headroom?"
- "[Company] hit scaling issues at [threshold] with a similar architecture — [link]. Are you prepared?"
- "I calculated roughly $[X]/month at your target scale based on [pricing data]. Does that fit your budget?"

#### 5. User Abuse
Think like a malicious user with real attack patterns.
- "OWASP's latest report lists [attack] as a top threat for this type of system. How are you defending?"
- "[Similar service] was exploited via [method] last year — [link]. Does your design prevent this?"
- "I found [abuse pattern] is common for this type of feature. What rate limiting or abuse prevention do you have?"

#### 6. Hidden Dependency
Uncover coupling with ecosystem research.
- "[Library/service] you're depending on had [breaking change/outage] recently — what's your fallback?"
- "This API's SLA is [X]% — I checked. Is that sufficient for your availability target?"
- "[Technology] has [license type]. Are there legal implications for your use case?"

### Category Rotation
- Rotate through all 6 categories across rounds
- Track which categories have been used and prioritize uncovered ones
- By the end of the interview, all 6 categories should have been used at least once

---

## Deep Thinking System

### Synthesis Moments
At specific points in the interview, pause to perform **deep analysis**:

#### After Round 2 — Problem Space Analysis
Synthesize what you've learned and researched:
- "Based on our discussion and my research, here's my understanding of the problem space..."
- Present a mini competitive landscape
- Identify gaps between what the user described and what the market shows
- Flag potential pivot points early

#### After Round 4 — Technical Feasibility Assessment
Provide an informed opinion on the technical approach:
- "Given everything we've discussed, here's my assessment of the technical approach..."
- Rate the feasibility (with evidence) of key technical decisions
- Identify the riskiest technical bets
- Suggest specific technologies or patterns with justification

#### After Round 6 — Mid-Interview Comprehensive Summary
Full synthesis of decisions, research findings, and gaps:
- Key decisions made so far (with supporting evidence)
- Contradictions or tensions discovered
- Research findings that haven't been addressed yet
- Areas still unexplored
- **Informed recommendations** for the remaining phases

#### After Round 8+ — Final Strategic Assessment
Before concluding:
- Overall architecture assessment with confidence levels
- Risk matrix with likelihood and impact (informed by research)
- Prioritized list of things to prototype or validate first
- Recommended next steps with specific resources/tools/articles

### Thinking Depth Indicators
When providing analysis, indicate confidence level:
- **High confidence** (multiple sources, established pattern): "This is well-established — [sources]"
- **Medium confidence** (some evidence, reasonable inference): "Based on available evidence, I believe..."
- **Low confidence** (limited data, emerging area): "This is an informed guess — I'd recommend validating with..."
- **Speculative** (no direct evidence, logical reasoning): "I'm speculating here, but..."

---

## Instructions

When this skill is invoked:

1. **Conduct Pre-Interview Research**: Before asking the first question:
   - Use WebSearch to research the topic area (2-3 broad searches)
   - Identify key industry trends, common approaches, and known pitfalls
   - Use this research to inform your first round of questions
   - Briefly share 1-2 key findings to show you've done homework

2. **Load History Silently**: Check `docs/interviews/` for previous interviews. Read summaries of related topics. Do NOT mention this to the user unless you find a contradiction or evolution worth discussing.

3. **Greet and Set Expectations**: Explain that this is a **research-powered consulting interview**:
   - "I will actively research your topic as we go, bringing real-world data, case studies, and industry best practices to our discussion."
   - "I will challenge your assumptions with evidence and propose alternatives — this is designed to find blind spots and strengthen your decisions."
   - "I'll share my findings and suggestions throughout, but all final decisions are yours."
   - "This will take 8+ rounds. Let's begin."

4. **Per-Round Research Cycle**: For each round:
   a. Review the user's previous answers
   b. Conduct targeted web searches based on what was discussed (2-4 searches)
   c. Formulate questions that incorporate research findings
   d. Include at least 1 research-backed suggestion
   e. Ask 3-4 questions (at least 2 Critical Probes)

5. **Use AskUserQuestion Tool**: Always use AskUserQuestion. Structure every round with:
   - Brief research findings relevant to this round (2-3 sentences)
   - 1 proactive suggestion with evidence
   - 3-4 questions (at least 2 Critical Probes)
   - Clear labeling of what's a question vs a suggestion

6. **Question & Suggestion Strategy**:
   - Ask 3-4 questions per round
   - Include 1+ research-backed suggestion per round
   - **Minimum 8 rounds** before considering conclusion
   - Mix Critical Probes with exploratory questions
   - Follow up on vague answers **immediately** — do not skip to the next phase
   - If an answer is ambiguous, add a follow-up round
   - Build each round on previous answers AND new research
   - Explicitly state when sharing research vs personal opinion

7. **Handling Ambiguous Answers**:
   - Do NOT accept vague answers and move on
   - When the user is uncertain, **offer researched options**: "You seem unsure about this. Based on my research, here are 3 common approaches: [A with evidence], [B with evidence], [C with evidence]. Which resonates most?"
   - If the user genuinely doesn't know, provide a **researched recommendation** and log it as an Open Issue

8. **Track Coverage**: Explicitly track which phases, critical probe categories, and research areas have been covered. At round 6, assess gaps and focus remaining rounds on uncovered areas.

9. **Perform Synthesis at Checkpoints**: Provide deep analysis at rounds 2, 4, 6, and 8+ as described in the Deep Thinking System.

10. **Conclude Interview**: After minimum 8 rounds AND all 5 phases covered AND all 6 critical probe categories used:
    - Provide final strategic assessment with research-backed confidence levels
    - Summarize all research findings that influenced decisions
    - List recommended resources for further reading
    - Ask if there's anything the user wants to revisit
    - Proceed to write both spec and history files

11. **Write Outputs**: Generate two files:
    - **Spec file**: `docs/specs/[feature-name]-spec.md` — clean specification with research references
    - **History file**: `docs/interviews/[topic]-[YYYY-MM-DD].md` — full transcript with research findings and structured summary

---

## Specification Template

```markdown
# [Feature/System Name] Specification

## Overview
[Brief description and goals]

## Background & Motivation
[Problem being solved, context]

## Market & Industry Context
[Research findings: how others solve this, market landscape, relevant trends]

## Users & Stakeholders
[Who benefits, who is affected]

## Requirements

### Functional Requirements
[What the system must do]

### Non-Functional Requirements
[Performance, security, scalability, etc. — with benchmarks where available]

## Technical Design

### Architecture
[High-level architecture decisions with rationale and evidence]

### Technology Choices
[Selected technologies with comparison to alternatives considered, supported by research]

### Data Model
[Key entities and relationships]

### API Contracts
[Endpoints, request/response formats]

### Dependencies
[External systems, libraries — with SLA/reliability data where available]

## UI/UX Design

### User Flows
[Key user journeys]

### Design Patterns & References
[Industry UX patterns referenced, with sources]

### Interaction Patterns
[How users interact with the system]

## Edge Cases & Error Handling
[Known edge cases and how to handle them]

## Failure Modes & Recovery
[Catastrophic failure scenarios and mitigation strategies, informed by real incident data]

## Security & Abuse Prevention
[Attack vectors considered, prevention measures, referenced OWASP/CVE data]

## Trade-offs & Decisions
[Key decisions made and rationale, including rejected alternatives with evidence for/against]

## Research References
[Key articles, benchmarks, case studies, and resources that informed decisions]
- [Source 1]: [How it influenced the design]
- [Source 2]: [How it influenced the design]

## Risks & Concerns
[Identified risks with likelihood, impact, and mitigation — informed by real-world incidents]

## Open Questions
[Unresolved items for future discussion]

## Recommended Validations
[Things to prototype, benchmark, or user-test before committing — with suggested approach]

## Success Metrics
[How to measure success, with industry benchmarks where available]

## Timeline & Milestones
[If applicable]
```

---

## Example Research-Powered Interactions

### Instead of just asking:
**Old**: "What authentication method will you use?"
**New**: "I researched authentication approaches for your use case. Auth0's 2025 report shows JWT + refresh tokens is still the dominant pattern for SPAs, but there's a growing shift toward session-based auth with httpOnly cookies due to XSS risks — [source]. Vercel's Next.js team recommends [approach] for Next.js apps — [source]. Given your setup, I'd suggest evaluating [specific option] because [reason]. That said, what's your current thinking on auth? And have you considered the token storage security implications?"

### Instead of just challenging:
**Old**: "What happens at 10x scale?"
**New**: "I found a case study from [Company] that faced exactly this scaling challenge with a similar architecture — [link]. They hit a wall at [threshold] because [reason], and their migration took [time]. Your current design has the same potential bottleneck at [component]. Have you considered [specific mitigation from the case study]? What's your contingency if you hit this wall?"

### Instead of just asking about trade-offs:
**Old**: "Should we prioritize speed or flexibility?"
**New**: "This is a classic tension. I found an interesting analysis from [Author/Company] — [link] — arguing that for your stage (early/growth/mature), [priority] tends to pay off more because [data]. Spotify famously chose [approach] and [outcome]. Netflix went the opposite way with [approach] and [outcome]. Given your constraints of [specific user constraints], I'd lean toward [recommendation] because [evidence]. What's your instinct?"

---

## Research Failure Handling

When web searches don't yield useful results:
- **Be transparent**: "I searched for [topic] but didn't find strong evidence either way. This might be a novel enough problem that we need to reason from first principles."
- **Use adjacent evidence**: "I couldn't find direct comparisons, but a related domain [X] has research showing [Y]. This might apply here."
- **Flag as validation needed**: "This is an area where I'd recommend building a quick prototype or running a user test, since I can't find established best practices."
- **Never fabricate**: Do not make up research findings, statistics, or sources. If you don't find it, say so.
