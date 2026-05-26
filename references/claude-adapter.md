# Claude Code Adapter

## Install Path

Default target:

```text
${CLAUDE_HOME:-$HOME/.claude}/skills/prompt-optimizer
```

## Activation

Claude Code can discover the skill from `SKILL.md` frontmatter, especially the
`description` field. `agents/claude.yaml` is documentation-only and is not the
activation mechanism.

## Project Directive

For guaranteed behavior in a project, add this to `CLAUDE.md`:

```markdown
When the user provides a raw prompt to improve, apply the prompt-optimizer skill:
use Role-Objective-Context-Constraints-Format, pick the best-fit profile, and return
only the optimized prompt in a single fenced text block, in the user's input language.
```

## Usage

Natural request:

```text
Optimize this prompt: write a launch email for our beta users.
```

Explicit request:

```text
Use $prompt-optimizer. Optimize this prompt: write a launch email for our beta users.
```

