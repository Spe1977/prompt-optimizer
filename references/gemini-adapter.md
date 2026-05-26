# Gemini CLI Adapter

## Install Path

Default target:

```text
${GEMINI_HOME:-$HOME/.gemini}/skills/prompt-optimizer
```

## Activation

Gemini CLI is the weakest automatic activation target. Treat the installed skill as a
portable reference unless the project also has a native directive or the user forces
activation in the prompt.

## Project Directive

Add this to `GEMINI.md` in your project root:

```markdown
When the user provides a raw prompt to improve, read the skill definition at `~/.gemini/skills/prompt-optimizer/SKILL.md` (and its referenced files under `references/` in the same directory if needed) and apply it: use Role-Objective-Context-Constraints-Format, pick the best-fit profile, and return only the optimized prompt in a fenced text block in the user's input language.
```

## Forced Activation Prompt

```text
Activate the prompt-optimizer skill, then optimize the prompt I give you.
```

