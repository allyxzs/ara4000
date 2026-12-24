# Contributing to ARA 4000 — Planner · Birthday

Thanks for helping the Birthday Planner grow. A few project rules keep it coherent:

## Crystal is the primary language

- New planning logic lands in Crystal first: `src/ara4000.cr`, exercised by `spec/ara4000_spec.cr` and shown in `src/demo.cr`.
- The web page (`index.html`) mirrors the Crystal model; it does not invent rules the core does not have.
- Run `crystal spec` and `node tests/run.mjs` before opening a pull request. CI runs both.

## i18n parity (EN / PT / ES)

- Every user-facing string exists in English, Portuguese and Spanish. A change that adds text in one language must add it in all three, or say explicitly in the PR why a translation is pending.
- Keep `README.md`, `README.pt-BR.md` and `README.es.md` in step, and mirror guide changes across the three sections of `docs/guide.md`.

## Local-first and privacy

- Plans, guest lists and budgets stay on the user's device. Do not add accounts, analytics, trackers or network calls to the page.
- Features that export or share data must be explicit, user-triggered actions.
- Never commit real guest data, addresses or budgets in examples or specs; use invented names.

## Style

- Small, focused commits with clear messages ("Add …", "Fix …", "Document …").
- Specs for new Crystal behavior; web checks in `tests/run.mjs` for new page behavior.
- Update `CHANGELOG.md` for user-visible changes.

## Português (resumo)

Crystal é a linguagem principal: lógica nova entra em `src/ara4000.cr` com specs, e a página apenas espelha o núcleo. Toda texto visível existe em EN, PT e ES (paridade i18n). O projeto é local-first: sem contas, rastreamento ou chamadas de rede; dados de convidados nunca vão para o repositório. Rode `crystal spec` e `node tests/run.mjs` antes do PR.

## Español (resumen)

Crystal es el lenguaje principal: la lógica nueva entra en `src/ara4000.cr` con specs, y la página solo refleja el núcleo. Todo texto visible existe en EN, PT y ES (paridad i18n). El proyecto es local-first: sin cuentas, rastreo ni llamadas de red; los datos de invitados nunca van al repositorio. Ejecuta `crystal spec` y `node tests/run.mjs` antes del PR.
