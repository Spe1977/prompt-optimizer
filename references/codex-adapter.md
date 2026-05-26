# Codex Adapter

## Install Paths

Default targets:

```text
${CODEX_HOME:-$HOME/.codex}/skills/prompt-optimizer
${AGENTS_HOME:-$HOME/.agents}/skills/prompt-optimizer
```

## Activation

Codex uses skill metadata and can also use `agents/openai.yaml` for product-facing UI
metadata such as display name, short description, and default prompt.

## Project Directive

For guaranteed behavior in a project, add this to `AGENTS.md`:

```markdown
When the user provides a raw prompt to improve, apply the prompt-optimizer skill:
use Role-Objective-Context-Constraints-Format, pick the best-fit profile, and return
only the optimized prompt in a single fenced text block, in the user's input language.
```

## Usage

```text
Use $prompt-optimizer. Take this raw prompt and optimize it: explain our API errors to customers.
```

