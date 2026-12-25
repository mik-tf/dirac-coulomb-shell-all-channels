# Provenance

Paper: see the title of `paper.md`; named author Michaël Perreault. Dates are local time (UTC-5). Commits are those of the research repository.

## Timeline

| Date | Step | Commit |
|---|---|---|
| 2026-12-25 | Theorem for all channels, failure theorem, certified values, Lean check, figures, paper and introduction | `a04ae464` |
| 2026-12-25 | Major revision after AI referee round 1: k=1 status, two-shell variation and fraction lemmas, graphene digits, Lean scope, references, units | `69ef0ddd` |
| 2026-12-25 | Minor presentation fixes after AI referee round 2: half-open k=1 open window and scaled Macdonald tail pointer | this commit |

The certificate, the mpmath cross-check and the Lean build were rerun on 2026-12-25; the outputs are in `results/`.

## Authorship

- Named author: Michaël Perreault (ORCID 0009-0003-0017-7658).
- Exploratory computation, derivations, code, checks, figures, literature search and drafting were done by Claude (Anthropic), Gemini (Google) and Grok (xAI) under the author's direction, in December 2026. The paper states this in its "Use of AI" section. None of them is a named author.
- AI referee round 1 (Grok 4.7, 2026-12-25) returned major revisions (8.0/10, 0 Fatal / 1 Major / 7 Minor), addressed at `69ef0ddd`. AI referee round 2 (Grok 4.7, 2026-12-25) returned minor revisions (8.8/10, 0 Fatal / 0 Major / 2 Minor), addressed in this revision and verified in closing review. No human referee has reviewed it yet.
- The Lean files check steps of the hand proof. They do not cover the certified numerical values.
- The literature search used web search only. Google Scholar, MathSciNet and zbMATH were not searched.
- Prior work by others is cited in the paper.
