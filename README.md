# interview-with-ryan

A Claude Code skill for conducting deep, critical requirements interviews.

Unlike typical requirement-gathering, this skill **aggressively challenges your assumptions**, probes blind spots, and stress-tests your decisions through 6 categories of critical questioning. It also maintains interview history across sessions so context is never lost.

## Features

- **Critical Probe System** — Every round includes mandatory devil's advocate questions from 6 categories: Assumption Challenge, Alternative Path, Failure Scenario, Scale/Load Pressure, User Abuse, Hidden Dependency
- **8+ Round Deep Interviews** — Minimum 8 rounds of 3-4 questions each (24-32 questions per interview)
- **Interview History** — Full Q&A transcripts with structured summaries saved to your project. Future interviews silently reference past context
- **Ambiguity Intolerance** — Vague answers get immediate follow-up probes, not a pass
- **Dual Output** — Generates both a clean spec (`docs/specs/`) and full interview history (`docs/interviews/`)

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

The interview follows 5 phases:

1. **Context & Problem Framing** — Understanding the problem while challenging whether it's the right problem
2. **Technical Deep Dive** — Architecture, data models, APIs with skepticism
3. **UI/UX Exploration** — User journeys including unhappy paths and edge cases
4. **Failure Modes & Adversarial Thinking** — What breaks, who exploits it, what's the blast radius
5. **Trade-offs & Priorities** — "If you cut 50% of scope, what survives?"

## Critical Probe Categories

Each round includes at least 2 critical probes, rotating through:

| Category | What it challenges |
|---|---|
| Assumption Challenge | Unstated assumptions in your reasoning |
| Alternative Path | Approaches you haven't considered |
| Failure Scenario | Specific, concrete failure modes |
| Scale/Load Pressure | What breaks at 10x/100x |
| User Abuse | How malicious users exploit the system |
| Hidden Dependency | Non-obvious coupling you don't see |

## Output

After the interview, two files are generated:

- `docs/specs/[name]-spec.md` — Clean specification for implementation
- `docs/interviews/[topic]-[date].md` — Full transcript with structured summary

The history file includes a summary with: Key Decisions, Open Issues, Changed Requirements, Risks & Concerns, and Next Steps.

## History Across Sessions

When you run `/interview` again on the same project, previous interviews are **silently loaded** for reference. The interviewer will:

- Detect contradictions with past decisions
- Challenge assumptions that were previously unchallenged
- Identify requirements that have evolved
- Ask sharper questions informed by prior context

## Requirements

- [Claude Code](https://docs.anthropic.com/en/docs/claude-code) CLI

## License

MIT
