# interview-with-ryan

A Claude Code skill for conducting **research-powered consulting interviews**.

Unlike typical requirement-gathering, this skill **actively searches the web**, analyzes industry practices, and provides expert suggestions — while aggressively challenging your assumptions, probing blind spots, and stress-testing your decisions. It also maintains interview history across sessions so context is never lost.

## Features

- **Active Web Research** — Searches for industry best practices, case studies, benchmarks, and competitor approaches in real-time during the interview
- **Proactive Suggestions** — Doesn't just ask questions — proposes concrete solutions backed by evidence (architecture patterns, technology recommendations, risk warnings, UX patterns, cost projections)
- **Critical Probe System** — Every round includes mandatory devil's advocate questions from 6 categories: Assumption Challenge, Alternative Path, Failure Scenario, Scale/Load Pressure, User Abuse, Hidden Dependency
- **Deep Thinking Checkpoints** — Structured synthesis at rounds 2, 4, 6, and 8+ with feasibility assessments and strategic analysis
- **8+ Round Deep Interviews** — Minimum 8 rounds of 3-4 questions each (24-32 questions per interview)
- **Interview History** — Full Q&A transcripts with structured summaries saved to your project. Future interviews silently reference past context
- **Ambiguity Intolerance** — Vague answers get researched alternatives and immediate follow-up probes, not a pass
- **Dual Output** — Generates both a clean spec (`docs/specs/`) and full interview history (`docs/interviews/`)

## What Makes This Different

| Regular Interview | This Interview |
|---|---|
| Asks questions, waits for answers | Asks questions **AND** proposes researched alternatives |
| Challenges assumptions abstractly | Challenges with **real-world evidence and case studies** |
| Generic best-practice suggestions | **Specific, current** recommendations from web research |
| Relies on interviewer's knowledge | **Actively searches** for latest patterns, tools, and approaches |
| User drives all decisions | Interviewer acts as a **consulting partner** with informed opinions |

## Install

```bash
curl -sL https://raw.githubusercontent.com/Ryan-Yongjoon-Lee/interview-with-ryan/main/install.sh | bash
```

## Uninstall

```bash
rm -rf ~/.claude/skills/interview
```

## Usage

In Claude Code:

```
/interview              # Start a new interview
/interview auth system  # Start with a specific topic
```

The interview follows 5 phases, each with active research:

1. **Context & Problem Framing + Initial Research** — Understanding the problem while researching how others solve it
2. **Technical Deep Dive + Technology Research** — Architecture, data models, APIs with benchmarks and comparisons
3. **UI/UX Exploration + Design Research** — User journeys with UX research and accessibility standards
4. **Failure Modes + Incident Research** — What breaks, with real post-mortems and security advisories
5. **Trade-offs & Validation Research** — "If you cut 50% of scope, what survives?" backed by TCO analyses

## Research System

The interviewer conducts web research at three levels:

| When | What | Example |
|---|---|---|
| **Pre-Interview** | Industry landscape, common pitfalls, competitor analysis | "Best practices for real-time auth 2026" |
| **Per-Round** | Validation, alternatives, benchmarks based on user answers | "Redis vs Memcached latency benchmarks" |
| **Critical Decisions** | Post-mortems, comparison articles, migration stories | "Company X auth migration post-mortem" |

## Proactive Suggestion Types

| Type | Instead of asking... | The interviewer says... |
|---|---|---|
| **Architecture** | "What architecture?" | "Companies solving this use [pattern]. Here's why, and here's a case study..." |
| **Technology** | "What stack?" | "I benchmarked [A] vs [B] vs [C]. Given your constraints, [B] because..." |
| **Risk Warning** | "What could go wrong?" | "[Company] had this exact failure — [link]. Their post-mortem recommends..." |
| **UX Pattern** | "How will users interact?" | "NNG research shows [finding]. [Competitor] does it this way..." |
| **Cost/Scale** | "How will this scale?" | "At your volume, this costs ~$X/month. But [article] shows spikes of Y..." |

## Critical Probe Categories

Each round includes at least 2 critical probes, rotating through:

| Category | What it challenges |
|---|---|
| Assumption Challenge | Unstated assumptions — with counter-evidence |
| Alternative Path | Approaches you haven't considered — with real comparisons |
| Failure Scenario | Concrete failure modes — with real incident data |
| Scale/Load Pressure | What breaks at 10x/100x — with benchmark data |
| User Abuse | How malicious users exploit — with OWASP/CVE references |
| Hidden Dependency | Non-obvious coupling — with SLA and ecosystem research |

## Deep Thinking Checkpoints

| Round | Analysis |
|---|---|
| After 2 | Problem Space Analysis — competitive landscape, gap identification |
| After 4 | Technical Feasibility Assessment — risk rating with evidence |
| After 6 | Mid-Interview Summary — decisions, contradictions, unexplored areas |
| After 8+ | Final Strategic Assessment — risk matrix, validation priorities |

## Output

After the interview, two files are generated:

- `docs/specs/[name]-spec.md` — Clean specification with research references
- `docs/interviews/[topic]-[date].md` — Full transcript with research findings and structured summary

The spec includes new sections: Market & Industry Context, Technology Choices (with alternatives compared), Research References, and Recommended Validations.

## History Across Sessions

When you run `/interview` again on the same project, previous interviews are **silently loaded** for reference. The interviewer will:

- Detect contradictions with past decisions
- Challenge assumptions that were previously unchallenged
- Identify requirements that have evolved
- Ask sharper questions informed by prior context and new research

## Requirements

- [Claude Code](https://docs.anthropic.com/en/docs/claude-code) CLI

## License

MIT
