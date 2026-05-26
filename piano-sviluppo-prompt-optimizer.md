# Piano di Sviluppo: Skill "prompt-optimizer" — Tri-CLI (Claude Code / Codex / Gemini CLI)

> **Paradigma:** Skill testuale pura, replicando l'architettura multi-CLI del repo
> `Spe1977/cli-collaboration`. Compatibilità reale (attivazione, non solo copia-incolla)
> su Claude Code, Codex e Gemini CLI tramite **adattatori dedicati per ogni CLI** +
> **file di guida nativi** + **installer multi-target**.
>
> **Differenza dal repo di riferimento:** `cli-collaboration` è un protocollo *stateful*
> (worktree, handoff, ownership, git). `prompt-optimizer` è *stateless* (input→output).
> Quindi NON servono: script di check-ownership, sentinel di pausa, lang.sh, gestione
> handoff. L'architettura tri-CLI viene replicata; la complessità di stato no.

---

## 1. Obiettivo della skill

Ricevere un prompt grezzo e trasformarlo in un prompt ingegnerizzato ad alte prestazioni
applicando il framework R-O-C-V-F e, se utile, un profilo specializzato.

**Comportamenti chiave:**
- **Output:** restituisce *sempre e solo* il prompt ottimizzato in un singolo blocco
  fenced `text`, modificabile e pronto da inviare. Nessun razionale, commento o preambolo.
- **Lingua:** file della skill in inglese (standard, miglior triggering cross-CLI); il
  **prompt prodotto segue la lingua dell'input dell'utente**.
- **Profilo:** se non specificato, auto-rilevamento da keyword; fallback → `general`.
- **Input ambiguo:** se troppo vago per ottimizzare in modo utile, porre **1-3 domande
  di chiarimento concise**; non inventare obiettivi, audience, contesto, vincoli o formato.

### Framework R-O-C-V-F

Includere solo le componenti che aggiungono valore reale (evitare riempitivi è esso
stesso buon prompt engineering):

1. **Role (R):** identità esperta per il LLM destinatario.
2. **Objective (O):** obiettivo preciso e d'azione.
3. **Context (C):** informazioni/presupposti necessari.
4. **Constraints (V):** limiti espliciti (cosa non fare, lunghezza, stile, tono).
5. **Format (F):** struttura dell'output richiesto.

---

## 2. Architettura dei file (replica tri-CLI)

```text
prompt-optimizer/
├── SKILL.md                      # Frontmatter (name, description, version) + workflow
├── agents/
│   ├── openai.yaml               # Metadata UI consumato da Codex/OpenAI
│   └── claude.yaml               # Solo simmetria (Claude NON lo consuma) — documentario
├── references/
│   ├── framework.md              # Metodo R-O-C-V-F + esempi worked + esempi negativi
│   ├── profiles.md               # Profili core + opzionali
│   ├── claude-adapter.md         # Attivazione/install per Claude Code
│   ├── codex-adapter.md          # Attivazione/install per Codex
│   └── gemini-adapter.md         # Attivazione/install per Gemini CLI
└── scripts/
    └── install-skill.sh          # Installer idempotente multi-target (3 CLI)

# File di guida nativi (nella ROOT del progetto in cui si usa la skill, non nel pacchetto):
#   CLAUDE.md / AGENTS.md / GEMINI.md  → directive "always-on" per ogni CLI
```

> Rispetto a `cli-collaboration` sono **omessi**: `scripts/check-ownership.sh`,
> `parse-ownership.py`, `sync-skill.sh`, `lang.sh`, `test-fixtures/`,
> `AGENT_HANDOFF.md`, sentinel di pausa. Non pertinenti a una skill stateless.

---

## 3. Specifiche dei file

### 3.1 SKILL.md

**Frontmatter** (campi osservati nel repo di riferimento: `name`, `description`,
`version`):

```yaml
---
name: prompt-optimizer
description: "Use when the user wants to improve, refine, rewrite, or optimize a prompt, asks how to make an LLM produce better results, mentions prompt engineering, or provides a vague/short instruction to turn into a more effective prompt — even without the word 'optimize'. Transforms a raw prompt into an engineered prompt via a Role-Objective-Context-Constraints-Format framework with optional profiles (developer, writer, analyst, general, + optional marketing/researcher/business)."
version: "1.0.0"
---
```

**Corpo** (istruzioni imperative, sotto 500 righe):
1. **Workflow 4 passi:** (a) rileva lingua input → output in quella lingua; (b) seleziona
   profilo (utente > auto-keyword > `general`); (c) costruisci con R-O-C-V-F includendo
   solo sezioni utili; (d) restituisci solo il prompt nel blocco `text`.
2. **Regola input ambiguo:** 1-3 domande, niente invenzioni.
3. **Formato di consegna:** un singolo blocco fenced `text`, nessun testo prima/dopo.
4. **Puntatori:** leggere `references/framework.md` per metodo+esempi; `references/profiles.md`
   per i profili; gli adapter `references/{claude,codex,gemini}-adapter.md` **solo quando
   rilevante** per install/attivazione.

### 3.2 agents/openai.yaml

Schema osservato nel repo (consumato da Codex per la UI):

```yaml
interface:
  display_name: "Prompt Optimizer"
  short_description: "Turn a rough prompt into an engineered, high-performance prompt"
  default_prompt: "Use $prompt-optimizer. Take my raw prompt and return only the optimized prompt in a single fenced text block, applying Role-Objective-Context-Constraints-Format and the best-fit profile. Output in my input language."
```

### 3.3 agents/claude.yaml

**Documentario, NON funzionale.** Il repo di riferimento chiarisce che Claude Code non
consuma `agents/<name>.yaml`: esiste solo per simmetria con `openai.yaml` e perché
l'installer tratti i CLI allo stesso modo. Replicare lo stesso header esplicativo +
`metadata.documentation_only: true`, indicando che l'attivazione reale avviene via
frontmatter `description` + `CLAUDE.md`.

### 3.4 references/framework.md

Dettaglio R-O-C-V-F: per ogni componente cosa contiene e quando includerla/ometterla;
delimitatori strutturali consigliati nel prompt prodotto (`## ROLE`, `## OBJECTIVE`, …);
**formato di consegna** (singolo blocco `text`); **2-3 esempi worked** (input grezzo →
prompt ottimizzato, profili diversi); **1-2 esempi negativi** (prompt sovraccarico di
sezioni inutili; contesto inventato; output con razionale non richiesto). TOC se >300 righe.

### 3.5 references/profiles.md

**Profili core:**

| Profilo | Keyword trigger | Enfasi |
|---|---|---|
| `developer` | codice, funzione, bug, refactor, API, script | pulizia codice, pattern, gestione errori, edge case |
| `writer` | scrivi, articolo, email, post, racconto, tono | tono, stile, fluidità, struttura narrativa |
| `analyst` | analizza, dati, confronta, valuta, report | rigore logico, scomposizione, evidenze dai dati |
| `general` | (fallback) | chiarezza, specificità, struttura — auto-adattivo |

**Profili opzionali** (non obbligatori): `marketing` (ads/landing/funnel/copy →
persuasione, CTA, target), `researcher` (paper/fonti/metodo → rigore metodologico,
citazioni), `business` (strategia/pricing/mercato → trade-off, metriche).

### 3.6 references/{claude,codex,gemini}-adapter.md

Ogni adapter (caricato on-demand) documenta install path, triggering e limiti noti del
rispettivo CLI. **Asimmetria di attivazione** (punto critico osservato nel repo):

| CLI | Trigger | Install path | Guida nativa | Note |
|---|---|---|---|---|
| **Claude Code** | auto via `description` | `~/.claude/skills/prompt-optimizer/` | `CLAUDE.md` | hook SessionStart opzionale; `claude.yaml` non consumato |
| **Codex** | skill metadata + `agents/openai.yaml` | `~/.codex/skills/` + `~/.agents/skills/` | `AGENTS.md` | consuma `openai.yaml` |
| **Gemini CLI** | nessun auto-loader | `~/.gemini/skills/prompt-optimizer/` | `GEMINI.md` | **il più debole**: serve prompt di forzatura |

**Forced-activation Gemini** (da includere in `gemini-adapter.md`):
```text
Activate the prompt-optimizer skill, then optimize the prompt I give you.
```

Ogni adapter include anche la **directive "always-on"** da incollare nel file di guida
nativo del progetto (`CLAUDE.md`/`AGENTS.md`/`GEMINI.md`):
```markdown
When the user provides a raw prompt to improve, apply the prompt-optimizer skill:
use Role-Objective-Context-Constraints-Format, pick the best-fit profile, and return
only the optimized prompt in a single fenced text block, in the user's input language.
```

### 3.7 scripts/install-skill.sh

Replica dell'installer del repo: idempotente, esegue backup dei target divergenti prima
di copiare, supporta `--dry-run`, `--source`, `--target`. Target di default:
```bash
${CLAUDE_HOME:-$HOME/.claude}/skills/prompt-optimizer
${CODEX_HOME:-$HOME/.codex}/skills/prompt-optimizer
${AGENTS_HOME:-$HOME/.agents}/skills/prompt-optimizer
${GEMINI_HOME:-$HOME/.gemini}/skills/prompt-optimizer
```
> **Scelta intenzionale (divergenza dal repo):** l'installer di `cli-collaboration` NON
> include Claude nei default (solo codex/agents/gemini; Claude via `--target` esplicito).
> Qui Claude è incluso di default perché `prompt-optimizer` è stateless: nessun rischio
> di stato condiviso o conflitti, quindi installarlo ovunque di default è sicuro.

Exit codes: `0` ok/invariato, `2` errore uso/sorgente mancante, `3` install fallito
(con rollback automatico del backup).

---

## 4. Guida passo-passo per il LLM realizzatore

**Fase 1 — Core skill:** scrivere `SKILL.md` (frontmatter + workflow + puntatori),
`references/framework.md`, `references/profiles.md`.
**Fase 2 — Adattatori tri-CLI:** scrivere i tre adapter in `references/` con tabella di
attivazione, install path, directive always-on e (per Gemini) prompt di forzatura.
**Fase 3 — Metadata:** scrivere `agents/openai.yaml` (funzionale) e `agents/claude.yaml`
(documentario, con header esplicativo).
**Fase 4 — Installer:** scrivere `scripts/install-skill.sh` multi-target idempotente con
backup/rollback; testare con `--dry-run`.
**Fase 5 — Validazione qualitativa:** test prompt (no pytest, output soggettivo):
auto-selezione profilo corretta; fallback `general`; input italiano → output italiano;
input vago → 1-3 domande; presenza blocco `text` e delimitatori strutturali.
**Fase 6 — Packaging:** impacchettare in `prompt-optimizer.skill` **quando lo strumento
skill-creator è disponibile**. Nota: il `.skill` è utile per Claude, ma per l'uso tri-CLI
il percorso di distribuzione operativo principale resta `scripts/install-skill.sh`, perché
Codex/Gemini non sono garantiti come consumatori nativi dello stesso pacchetto `.skill`.

---

## 5. Deployment e uso per CLI

**Installazione (tutti e tre):**
```bash
bash prompt-optimizer/scripts/install-skill.sh          # tutti i target di default
bash prompt-optimizer/scripts/install-skill.sh --dry-run # anteprima senza scrivere
```

**Claude Code:** dopo l'install, invocazione naturale — es. *"ottimizza questo prompt:
scrivimi una mail di scuse per un ritardo"*. Il match avviene via `description`. Per
attivazione garantita, incollare la directive in `CLAUDE.md` del progetto.

**Codex:** dopo l'install (in `~/.codex/skills/` e `~/.agents/skills/`), Codex carica via
metadata + `agents/openai.yaml`. Aggiungere la directive in `AGENTS.md` del progetto.

**Gemini CLI:** dopo l'install in `~/.gemini/skills/`, l'attivazione **non è automatica**.
Incollare la directive in `GEMINI.md`, oppure usare il prompt di forzatura
*"Activate the prompt-optimizer skill, then optimize the prompt I give you."*

> **Nota di onestà tecnica:** l'attivazione automatica non è uniforme. Claude Code è la
> più affidabile (description-matching nativo); Codex usa i propri metadata; Gemini è la
> più debole e spesso richiede forzatura manuale. La cartella della skill è identica per
> tutti; cambiano solo i meccanismi di attivazione, gestiti dagli adapter.

---

## 6. Riepilogo correzioni vs. piano originale e analisi ChatGPT

- **Architettura:** da MCP/Python → skill testuale pura tri-CLI (pattern `cli-collaboration`).
- **`agents/openai.yaml`:** REINTEGRATO. Confermato reale nel repo, consumato da Codex.
  (La mia obiezione iniziale era basata sullo skill-creator del mio ambiente, che non lo
  documenta; il repo prova che esiste e serve lato Codex/OpenAI.)
- **`agents/claude.yaml`:** aggiunto come documentario, non funzionale.
- **Packaging:** `.skill` confermato (NON `skill.zip`).
- **Adattatori per-CLI + installer multi-target:** aggiunti, sono la chiave della
  compatibilità reale.
