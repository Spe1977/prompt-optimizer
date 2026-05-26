---
name: prompt-optimizer
description: "Use when the user wants to improve, refine, rewrite, or optimize a prompt, asks how to make an LLM produce better results, mentions prompt engineering, or provides a rough instruction to turn into a more effective prompt, even without the word optimize."
---

# Prompt Optimizer

Transform a raw user prompt into a precise, high-performance prompt using the
R-O-C-V-F pattern: Role, Objective, Context, Constraints, Format.

## Workflow

1. Detect the user's input language. The optimized prompt must use that same language.
2. Select a profile: explicit user choice wins; otherwise infer from keywords; otherwise use `general`.
3. Build the optimized prompt with only the useful R-O-C-V-F sections. Do not add filler sections.
4. Return only the optimized prompt in a single fenced `text` block. Do not add rationale, comments, preambles, or follow-up text.

## Ambiguous Input

If the raw prompt is too vague to optimize usefully, ask 1-3 concise clarification
questions instead of inventing objectives, audience, context, constraints, data, or
output format.

Ask only for information that materially changes the optimized prompt.

## Output Contract

For optimizable input, output exactly one fenced block:

```text
...
```

There must be no text before or after the block.

## References

- Read `references/framework.md` when you need details, examples, or negative patterns for R-O-C-V-F.
- Read `references/profiles.md` when profile selection is unclear or a specialized emphasis is needed.
- Read `references/claude-adapter.md`, `references/codex-adapter.md`, or `references/gemini-adapter.md` only for install, activation, or CLI-specific usage questions.
