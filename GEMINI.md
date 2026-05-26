# Prompt Optimizer - Gemini Guide

Questo file fornisce il contesto e la configurazione per la CLI di Gemini in questo workspace.

## Informazioni sul Progetto

Il progetto realizza una **skill testuale pura** e stateless chiamata `prompt-optimizer`, compatibile con **Claude Code, Codex e Gemini CLI** tramite adattatori dedicati e un installer unico.

- **Framework di Ottimizzazione:** R-O-C-V-F (Role, Objective, Context, Constraints, Format) descritto in [framework.md](file:///home/leospe/PROGETTI/SKILLS/Skill%20Project/prompt-optimizer/references/framework.md).
- **Profili supportati:** core — `developer`, `writer`, `analyst`, `general` (fallback); opzionali — `marketing`, `researcher`, `business`. Descritti in [profiles.md](file:///home/leospe/PROGETTI/SKILLS/Skill%20Project/prompt-optimizer/references/profiles.md).

## Comandi Utili

### Installazione della Skill
Installa la skill nelle cartelle utente per tutte le CLI supportate (idempotente):
```bash
bash scripts/install-skill.sh
```

### Dry-run dell'installazione
Mostra cosa verrebbe fatto senza scrivere nulla:
```bash
bash scripts/install-skill.sh --dry-run
```

---

## Direttiva Always-On (Gemini Directive)

> [!IMPORTANT]
> Quando agisci come assistente Gemini in questo workspace, o quando ti viene richiesto di ottimizzare un prompt, applica sempre la direttiva seguente.

When the user provides a raw prompt to improve, read the skill definition at `~/.gemini/skills/prompt-optimizer/SKILL.md` (and its referenced files under `references/` in the same directory if needed) and apply it: use Role-Objective-Context-Constraints-Format, pick the best-fit profile, and return only the optimized prompt in a fenced text block in the user's input language.
