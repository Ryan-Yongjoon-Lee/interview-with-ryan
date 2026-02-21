---
name: interview
description: Conduct deep, critical requirements interviews with iterative questioning. Aggressively challenges assumptions, probes blind spots, and explores failure scenarios. Maintains interview history across sessions for context continuity. Use when planning features, designing systems, or gathering detailed specifications.
---

# Skill: Deep Critical Requirements Interview

## Description
Conduct a thorough, critical interview to gather comprehensive requirements. This skill uses iterative questioning with aggressive assumption-challenging to uncover blind spots, explore failure modes, and stress-test decisions. Interview history is preserved across sessions for context continuity.

## Trigger
- `/interview` - Start a deep requirements interview
- `/interview [topic]` - Start interview for a specific topic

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
Every history file starts with a structured summary containing 5 sections:

```markdown
# Interview: [Topic Name]
**Date**: [YYYY-MM-DD]
**Rounds**: [N]
**Related Spec**: docs/specs/[name]-spec.md

## Summary

### Key Decisions
- [Decision 1]: [Rationale]
- [Decision 2]: [Rationale]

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

## Process

### Phase 1: Context & Problem Framing (Rounds 1-2)
Understand the big picture, but immediately challenge it:
- What problem is being solved? **Why is this the right problem to solve?**
- Who are the users/stakeholders? **Who is NOT a user but thinks they are?**
- What does success look like? **What does failure look like?**
- What are the constraints? **Which constraints are real vs assumed?**

### Phase 2: Technical Deep Dive (Rounds 3-4)
Explore implementation details with skepticism:
- Architecture preferences and constraints
- Integration requirements with existing systems
- Performance requirements and scale expectations
- Security and compliance considerations
- Data models and storage needs
- API contracts and interfaces

### Phase 3: UI/UX Exploration (Rounds 5-6)
For user-facing features, probe the uncomfortable scenarios:
- User journey and workflows — **including the unhappy paths**
- Interaction patterns and feedback
- Accessibility requirements
- Error states and edge cases — **especially the ones nobody wants to think about**
- What happens when the user does something unexpected?

### Phase 4: Failure Modes & Adversarial Thinking (Round 7)
This is where the interview gets uncomfortable:
- What are the ways this system can fail catastrophically?
- How could a malicious user exploit this?
- What happens at 10x/100x the expected load?
- What are the hidden dependencies that could break silently?
- What's the blast radius of each failure mode?

### Phase 5: Trade-offs, Priorities & Final Challenges (Round 8+)
Stress-test the entire set of decisions:
- Must-have vs nice-to-have features
- Performance vs development speed
- Flexibility vs simplicity
- **"If you had to cut 50% of the scope, what survives?"**
- **"What will you regret not thinking about in 6 months?"**

## Critical Probe System

### Mandatory Critical Probes
Every round MUST include at least **2 Critical Probe questions** out of 3-4 total questions. Critical Probes are drawn from 6 categories:

#### 1. Assumption Challenge
Challenge unstated assumptions in the user's reasoning.
- "You're assuming [X] — what if that's wrong?"
- "What evidence do you have that [assumption] holds true?"
- "Everyone assumes [X] works this way. Have you verified it?"

#### 2. Alternative Path
Force consideration of approaches the user hasn't mentioned.
- "Why this approach and not [alternative]?"
- "What would [company/framework] do differently here?"
- "If [chosen technology] didn't exist, how would you solve this?"

#### 3. Failure Scenario
Explore specific, concrete failure modes.
- "Walk me through what happens when [component] goes down at 3 AM"
- "What's the recovery plan if [data store] gets corrupted?"
- "A deploy goes bad — what's the rollback look like step by step?"

#### 4. Scale/Load Pressure
Push requirements to their breaking points.
- "This works for 100 users. What breaks at 10,000?"
- "Your data model assumes [X]. What happens when that grows 100x?"
- "What if this endpoint gets called 50x more than expected?"

#### 5. User Abuse
Think like a malicious or confused user.
- "How would someone exploit this to get free [resource]?"
- "What happens if a user submits this form 1000 times in a second?"
- "What if someone shares their auth token? What's the blast radius?"

#### 6. Hidden Dependency
Uncover non-obvious coupling and dependencies.
- "What other systems break if you change this data model?"
- "Who else reads from this database/queue/API that you don't own?"
- "What happens to this feature if [external service] changes their API?"

### Category Rotation
- Rotate through all 6 categories across rounds — don't repeat the same category in consecutive rounds
- Track which categories have been used and prioritize uncovered ones
- By the end of the interview, all 6 categories should have been used at least once

## Instructions

When this skill is invoked:

1. **Load History Silently**: Check `docs/interviews/` for previous interviews. Read summaries of related topics. Do NOT mention this to the user unless you find a contradiction or evolution worth discussing.

2. **Greet and Set Expectations**: Explain that this will be a thorough, critical interview with 8+ rounds. Warn the user: "I will aggressively challenge your assumptions — this is intentional and designed to find blind spots. Push back if you disagree."

3. **Use AskUserQuestion Tool**: Always use AskUserQuestion. Structure every round with:
   - 3-4 questions total per round
   - **At least 2 must be Critical Probes** from the 6 categories
   - Remaining questions can be exploratory/confirmatory
   - Label Critical Probes with their category in your internal tracking

4. **Question Strategy**:
   - Ask 3-4 questions per round
   - **Minimum 8 rounds** before considering conclusion
   - Mix Critical Probes with exploratory questions
   - Follow up on vague answers **immediately** — do not skip to the next phase
   - If an answer is ambiguous, add a follow-up round (does not count toward the 8 minimum)
   - Build each round on previous answers — reference specific things the user said
   - Explicitly state when you're playing devil's advocate

5. **Handling Ambiguous Answers**:
   - Do NOT accept vague answers and move on
   - Immediately follow up: "You said [X] — can you be more specific about [concrete scenario]?"
   - Insert additional follow-up rounds as needed (these don't count toward the minimum 8)
   - If the user genuinely doesn't know, log it as an Open Issue rather than letting it slide

6. **Track Coverage**: Explicitly track which phases and critical probe categories have been covered. At round 6, assess gaps and focus remaining rounds on uncovered areas.

7. **Synthesize and Confirm**: After Phase 3 (round 6), provide a mid-interview summary. Highlight:
   - Key decisions made so far
   - Contradictions or tensions discovered
   - Areas still unexplored
   - Then continue with Phases 4-5

8. **Conclude Interview**: After minimum 8 rounds AND all 5 phases covered AND all 6 critical probe categories used at least once:
   - Provide final summary of all decisions and open issues
   - Ask if there's anything the user wants to revisit
   - Proceed to write both spec and history files

9. **Write Outputs**: Generate two files:
   - **Spec file**: `docs/specs/[feature-name]-spec.md` — clean specification for implementation
   - **History file**: `docs/interviews/[topic]-[YYYY-MM-DD].md` — full transcript with structured summary

## Specification Template

```markdown
# [Feature/System Name] Specification

## Overview
[Brief description and goals]

## Background & Motivation
[Problem being solved, context]

## Users & Stakeholders
[Who benefits, who is affected]

## Requirements

### Functional Requirements
[What the system must do]

### Non-Functional Requirements
[Performance, security, scalability, etc.]

## Technical Design

### Architecture
[High-level architecture decisions]

### Data Model
[Key entities and relationships]

### API Contracts
[Endpoints, request/response formats]

### Dependencies
[External systems, libraries]

## UI/UX Design

### User Flows
[Key user journeys]

### Wireframes/Mockups
[Descriptions or references]

### Interaction Patterns
[How users interact with the system]

## Edge Cases & Error Handling
[Known edge cases and how to handle them]

## Failure Modes & Recovery
[Catastrophic failure scenarios and mitigation strategies]

## Security & Abuse Prevention
[Attack vectors considered, prevention measures]

## Trade-offs & Decisions
[Key decisions made and rationale, including rejected alternatives]

## Risks & Concerns
[Identified risks with mitigation status]

## Open Questions
[Unresolved items for future discussion]

## Success Metrics
[How to measure success]

## Timeline & Milestones
[If applicable]
```

## Example Critical Probe Questions

Instead of: "What features do you want?"
Ask: "If this feature didn't exist, how would users currently solve this problem? And honestly — is that workaround good enough that this feature isn't worth building?"

Instead of: "Should it be fast?"
Ask: "What's the maximum acceptable latency for the critical path? What happens to your conversion rate when it's 2x slower? Do you have data to back that up?"

Instead of: "Any security concerns?"
Ask: "Who should NOT have access to this data? What's the blast radius if credentials are compromised? How would you even know if a breach happened?"

Instead of: "Mobile support needed?"
Ask: "In what physical context will users access this? If they're interrupted mid-task and come back 2 hours later, what state should they find? What happens to unsaved data?"

Instead of: "What's the error handling strategy?"
Ask: "Your server returns a 500 at 2 AM on Saturday. Walk me through the exact sequence of events from error to resolution. Who gets paged? What's the MTTR target? What data might be lost?"

Instead of: "How will you handle scale?"
Ask: "You said you expect 1000 users. What if a viral tweet brings 50,000 in one hour? Which component breaks first? Is that acceptable?"
