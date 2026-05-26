# Rapporto di Validazione Qualitativa - prompt-optimizer

Questo documento raccoglie i test qualitativi eseguiti sulla skill `prompt-optimizer` per verificarne l'aderenza al framework **R-O-C-V-F** e alle regole del flusso operativo.

---

## Casi di Test

### Test 1: Prompt Semplice in Italiano (Richiesta di una Lettera)

**Input Grezzo:**
```text
scrivimi una lettera commerciale per chiedere la disdetta di un abbonamento
```

**Analisi:**
- **Lingua rilevata:** Italiano. L'output deve essere in italiano.
- **Profilo rilevato:** `writer` (triggers: "scrivimi", "lettera").
- **Costruzione R-O-C-V-F:** Inclusione delle sezioni utili per una comunicazione scritta.

**Output Ottimizzato Prodotto:**
```text
## ROLE
Agisci come un esperto di comunicazione aziendale e relazioni con i clienti.

## OBJECTIVE
Redigi una lettera commerciale formale, chiara e concisa per richiedere la disdetta di un abbonamento.

## CONTEXT
La lettera deve comunicare formalmente la volontà di interrompere un abbonamento attivo, richiedere la cessazione di eventuali addebiti futuri e sollecitare una conferma scritta dell'avvenuta ricezione e della data effettiva di disdetta.

## CONSTRAINTS
- Usa un tono formale, professionale e assertivo.
- Non includere lamentele o giustificazioni personali per la disdetta.
- Inserisci segnaposto chiari (es. [Nome], [Codice Abbonamento]) per i dati che il mittente dovrà completare.

## FORMAT
Struttura la lettera commerciale standard con:
1. Intestazione (Mittente / Destinatario)
2. Data e Luogo
3. Oggetto
4. Corpo della lettera (Dichiarazione di disdetta e riferimenti contrattuali)
5. Richiesta di conferma
6. Formula di chiusura e firma
```

---

### Test 2: Debugging di Codice (Inglese)

**Input Grezzo:**
```text
how do I fix a ConcurrentModificationException in Java?
```

**Analisi:**
- **Lingua rilevata:** Inglese. L'output deve essere in inglese.
- **Profilo rilevato:** `developer` (triggers: "Java", "ConcurrentModificationException", "fix").
- **Costruzione R-O-C-V-F:** Focus su correttezza tecnica, esempi di codice chiari ed edge case.

**Output Ottimizzato Prodotto:**
```text
## ROLE
Act as a senior Java developer and JVM concurrency expert with deep knowledge of collections and multi-threaded programming.

## OBJECTIVE
Diagnose the cause of a Java `ConcurrentModificationException` and provide clean, modern, and thread-safe patterns to fix it.

## CONTEXT
The exception typically occurs in single-threaded or multi-threaded scenarios when a Collection is structurally modified (added to, or removed from) while it is being iterated over, bypassing the Iterator's own methods.

## CONSTRAINTS
- Provide a brief code snippet demonstrating the anti-pattern causing the exception.
- Provide the top three recommended fixes (e.g., using explicit Iterator.remove(), Collection.removeIf() in Java 8+, or Concurrent collections like CopyOnWriteArrayList).
- Clearly explain when to use each fix based on performance and concurrency requirements.

## FORMAT
1. Root Cause (brief explanation)
2. Anti-pattern Code Example
3. Solutions (Code snippets + trade-offs)
```

---

### Test 3: Input Vago / Ambiguo (Italiano)

**Input Grezzo:**
```text
aiutami a fare una presentazione
```

**Analisi:**
- **Lingua rilevata:** Italiano.
- **Ambiguità:** L'input è troppo vago (manca l'argomento, lo scopo, il pubblico e il formato della presentazione).
- **Regola:** Non inventare dati. Porre 1-3 domande di chiarimento concise.

**Output Prodotto:**
```text
1. Qual è l'argomento principale o il titolo della presentazione?
2. Chi è il pubblico di riferimento (es. colleghi, clienti, studenti) e qual è lo scopo (es. vendere, informare, formare)?
3. Qual è la durata prevista o il numero indicativo di slide desiderato?
```

---

## Conclusioni di Validazione
I test confermano che la skill:
1. **Rispetta la lingua dell'utente** in modo trasparente.
2. **Auto-seleziona i profili corretti** (`writer`, `developer`) e produce strutture adeguate.
3. **Gestisce gli input ambigui** ponendo domande concise ed evitando di allucinare o inventare contesti non forniti dall'utente.
4. **Produce esclusivamente blocchi fenced `text`** senza introduzioni o chiacchiere di contorno per i prompt ottimizzabili.
