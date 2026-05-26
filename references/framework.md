# R-O-C-V-F Framework

Use R-O-C-V-F to convert a rough prompt into an instruction the target model can
execute with less ambiguity.

## Components

| Component | Include when | Omit when |
|---|---|---|
| Role | Expertise changes the answer quality | A role would be generic or decorative |
| Objective | Always, unless asking clarifying questions | Never for an optimized prompt |
| Context | The task depends on background, audience, inputs, assumptions, or source material | The user gave no reliable context |
| Constraints | Quality depends on limits, exclusions, tone, length, source rules, or risk controls | Limits would be invented or obvious |
| Format | The desired output structure matters | The user clearly wants free-form output |

Prefer section headers such as:

```text
## ROLE
...

## OBJECTIVE
...

## CONTEXT
...

## CONSTRAINTS
...

## FORMAT
...
```

Include only sections that add real value. A short prompt with three strong sections is
better than a long prompt padded with invented context.

## Delivery Rule

When optimizing a prompt, return only the optimized prompt inside one fenced `text`
block. Do not explain the changes unless the user explicitly asks for analysis instead
of the optimized prompt.

## Worked Examples

Raw input:

```text
scrivimi una mail per chiedere scusa per un ritardo
```

Optimized output:

```text
## ROLE
Agisci come un assistente di scrittura professionale specializzato in comunicazioni email concise e rispettose.

## OBJECTIVE
Scrivi una mail di scuse per un ritardo, con tono sincero, responsabile e non eccessivamente formale.

## CONTEXT
Il messaggio deve riconoscere il disagio causato dal ritardo e trasmettere l'intenzione di rimediare.

## CONSTRAINTS
- Non usare giustificazioni lunghe o difensive.
- Mantieni il testo breve e naturale.
- Evita formule troppo fredde o burocratiche.

## FORMAT
Restituisci oggetto e corpo dell'email.
```

Raw input:

```text
help me debug this api timeout
```

Optimized output:

```text
## ROLE
Act as a senior backend engineer experienced with API reliability, observability, and timeout debugging.

## OBJECTIVE
Help diagnose the likely causes of an API timeout and propose a practical debugging path.

## CONTEXT
I will provide the endpoint behavior, relevant logs, timeout values, recent changes, and any client/server traces I have.

## CONSTRAINTS
- Start by separating client-side, network, gateway, and server-side causes.
- Ask for missing evidence before assuming a root cause.
- Prefer concrete checks, commands, metrics, and log fields over general advice.
- Flag high-risk production actions before recommending them.

## FORMAT
Return:
1. Most likely cause categories
2. Evidence to collect
3. Step-by-step debugging plan
4. Possible fixes ranked by confidence
```

Raw input:

```text
analyze our sales data
```

Clarification output, because critical context is missing:

```text
What business question should the analysis answer?
What data columns or files are available?
Who is the audience for the final output?
```

## Negative Patterns

Do not invent context:

```text
## CONTEXT
You work at a SaaS company with 500 employees...
```

unless the user supplied it.

Do not explain the optimization:

```text
I improved your prompt by adding a role and constraints...
```

The skill's normal output is only the optimized prompt.

Do not over-section trivial tasks. If the user asks for a simple rewrite, a concise
Role, Objective, and Format may be enough.

