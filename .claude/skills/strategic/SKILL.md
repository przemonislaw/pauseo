---
name: strategic
description: Prompt upgrader. Use when the user writes "typ strategic", "typ: strategic", "strategic:" or "/strategic" before a prompt, or asks to analyse a prompt, find what is missing and rewrite it to be 10x clearer, more specific and more strategic. Diagnoses gaps, rewrites the prompt, then asks before executing it.
---

# strategic: analyse and upgrade a prompt

The user's standing request, so they do not have to type it every time:

> "Przeanalizuj ten prompt, zweryfikuj czego brakuje i przepisz tak, aby był 10x bardziej klarowny, specyficzny i strategiczny."

The prompt to upgrade is everything after the trigger ("typ strategic", "strategic:", "/strategic"). If nothing follows the trigger, ask for the prompt and stop.

## Rules

- Answer in the language of the user's prompt (Polish prompt → Polish answer).
- Use context you already have: project files (CLAUDE.md, docs, decisions), memory, earlier conversation. A prompt for a project must respect that project's documented constraints and decisions.
- Never invent facts about the user (budget, audience, history, results). Missing facts become either a marked assumption or a question.
- Do not execute the task before the user confirms the rewritten prompt, unless the user wrote "--run" or "i wykonaj" / "and run it".
- Keep the user's intent. Make the prompt sharper, not bigger: cut anything that does not change the result.

## Step 1. Diagnosis (short)

Check the prompt against this list and report only what is missing, weak or in conflict:

| Element | Question |
|---|---|
| Goal | What outcome, and how will we know it worked (metric, decision, deliverable)? |
| Context | What does the executor need to know (product, stage, past attempts, what failed)? |
| Audience | Who is the result for? |
| Scope | What is in, what is explicitly out? |
| Constraints | Budget, time, tools, legal/policy, project rules that apply |
| Output | Exact format, length, structure, language, where it is saved |
| Quality bar | Examples, tone, "good looks like…" |
| Strategy | Why this, why now, what is the riskiest assumption, cheapest test, stop criteria |
| Conflicts | Anything that contradicts documented decisions or earlier lessons; name the source |

Format: a table "Element | What's missing | Impact", max ~8 rows. Then, if any, **conflicts** called out in plain words with the source (file, decision, date).

## Step 2. Rewritten prompt

Give one ready-to-paste prompt in a code block, structured as:

```
ROLA: …
CEL: … (+ miara sukcesu)
KONTEKST: …
ZAKRES: w zakresie … / poza zakresem …
OGRANICZENIA: …
ZAŁOŻENIA: … [ZAŁOŻENIE] – to confirm
KROKI: 1… 2… 3… (with a checkpoint where the user approves before costly or irreversible work)
FORMAT WYNIKU: …
KRYTERIA STOP / RYZYKA: …
```

(Use English labels when the prompt is in English.) Drop sections that add nothing.

## Step 3. Close

- List at most 3 questions whose answers would change the plan; give your recommended default for each.
- End with one line: "Wykonać ten prompt? (tak / popraw: …)" (or English equivalent).
- If the user confirms, execute the rewritten prompt, not the original.
