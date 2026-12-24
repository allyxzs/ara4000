# 🎂 ARA 4000 — Planner · Birthday — Guide / Guia / Guía

![Banner](banner.svg)

## English

ARA 4000 is the **Planner** agent for **Birthday** celebrations: a local-first, trilingual (EN/PT/ES) companion whose primary implementation language is **Crystal**. It turns a birthday idea into a dated plan: who is being celebrated, the theme, the guest count, the venue, a backwards timeline from the party day, a checklist with owners, and a budget envelope that keeps cake, food, decoration and favors in proportion.

### How the Planner thinks

1. **Anchor the date.** Fix the celebration day first, then schedule backwards: invitations 3–4 weeks ahead, cake and venue 2–3 weeks, shopping 1 week, decoration the day before, setup hours before guests arrive.
2. **Size the party.** Guest count drives everything: seating, cake servings, drinks and budget. Re-check the count after RSVPs close.
3. **Split the budget.** A practical envelope is roughly 35% food and cake, 20% venue, 15% decoration, 15% entertainment, 15% contingency. The Crystal core models these slices so a plan can be rebalanced when a quote changes.
4. **Assign owners.** Every checklist item gets a person and a deadline; unowned tasks are the ones that slip.
5. **Keep it local.** Plans live on your device. Nothing about guests, budgets or surprises leaves the browser unless you export it yourself.

### Run it

Open `index.html` in a browser (or the GitHub Pages site) and switch languages with the EN/PT/ES controls. The page is self-contained and works offline after first load.

### Crystal core

```sh
crystal spec          # run the spec suite in spec/
crystal run src/demo.cr   # print a sample birthday plan
node tests/run.mjs    # web checks for index.html
```

`src/ara4000.cr` holds the planning model (timeline, checklist, budget); `src/demo.cr` prints a worked example; `spec/ara4000_spec.cr` covers the rules. Crystal is the primary language: new logic lands in Crystal first, and the web page mirrors it.

### Privacy

Local-first by design: no accounts, no tracking, no network calls from the page. Export or share a plan only when you choose to.

## Português

O ARA 4000 é o agente **Planner** (planejador) para celebrações de **Birthday** (aniversário): um companheiro local-first e trilíngue (EN/PT/ES) cuja linguagem principal é **Crystal**. Ele transforma a ideia de uma festa em um plano com datas: quem é o aniversariante, o tema, o número de convidados, o local, uma linha do tempo regressiva a partir do dia da festa, uma lista de tarefas com responsáveis e um orçamento que mantém bolo, comida, decoração e lembrancinhas em proporção.

### Como o Planner pensa

1. **Fixe a data.** Defina o dia da celebração e planeje de trás para frente: convites com 3–4 semanas, bolo e local com 2–3 semanas, compras com 1 semana, decoração na véspera e montagem horas antes dos convidados.
2. **Dimensione a festa.** O número de convidados define lugares, fatias de bolo, bebidas e orçamento. Revise a contagem após o fechamento das confirmações.
3. **Divida o orçamento.** Uma divisão prática: cerca de 35% comida e bolo, 20% local, 15% decoração, 15% entretenimento e 15% reserva. O núcleo Crystal modela essas fatias para rebalancear o plano quando um preço muda.
4. **Atribua responsáveis.** Cada tarefa tem uma pessoa e um prazo; tarefa sem dono é a que atrasa.
5. **Mantenha local.** Os planos ficam no seu dispositivo. Nada sobre convidados, orçamento ou surpresas sai do navegador, a menos que você exporte.

### Como executar

Abra `index.html` no navegador (ou o site no GitHub Pages) e troque o idioma nos controles EN/PT/ES. A página é autossuficiente e funciona offline após o primeiro carregamento.

```sh
crystal spec              # executa as specs em spec/
crystal run src/demo.cr   # imprime um plano de aniversário de exemplo
node tests/run.mjs        # verificações web do index.html
```

`src/ara4000.cr` contém o modelo de planejamento (linha do tempo, tarefas, orçamento); `src/demo.cr` imprime um exemplo completo; `spec/ara4000_spec.cr` cobre as regras. Crystal é a linguagem principal: lógica nova entra primeiro em Crystal e a página web a espelha.

### Privacidade

Local-first por design: sem contas, sem rastreamento, sem chamadas de rede da página. Exporte ou compartilhe um plano apenas quando você decidir.

## Español

ARA 4000 es el agente **Planner** (planificador) para celebraciones de **Birthday** (cumpleaños): un compañero local-first y trilingüe (EN/PT/ES) cuyo lenguaje principal es **Crystal**. Convierte la idea de una fiesta en un plan con fechas: quién cumple años, el tema, el número de invitados, el lugar, una línea de tiempo regresiva desde el día de la fiesta, una lista de tareas con responsables y un presupuesto que mantiene pastel, comida, decoración y recuerdos en proporción.

### Cómo piensa el Planner

1. **Fija la fecha.** Define el día de la celebración y planifica hacia atrás: invitaciones con 3–4 semanas, pastel y lugar con 2–3 semanas, compras con 1 semana, decoración la víspera y montaje horas antes de que lleguen los invitados.
2. **Dimensiona la fiesta.** El número de invitados define asientos, porciones de pastel, bebidas y presupuesto. Revisa el conteo cuando cierren las confirmaciones.
3. **Divide el presupuesto.** Una división práctica: cerca de 35% comida y pastel, 20% lugar, 15% decoración, 15% entretenimiento y 15% reserva. El núcleo Crystal modela estas partes para rebalancear el plan cuando cambia un precio.
4. **Asigna responsables.** Cada tarea tiene una persona y una fecha límite; la tarea sin dueño es la que se retrasa.
5. **Mantén todo local.** Los planes viven en tu dispositivo. Nada sobre invitados, presupuesto o sorpresas sale del navegador salvo que tú lo exportes.

### Cómo ejecutarlo

Abre `index.html` en el navegador (o el sitio en GitHub Pages) y cambia el idioma con los controles EN/PT/ES. La página es autónoma y funciona sin conexión tras la primera carga.

```sh
crystal spec              # ejecuta las specs en spec/
crystal run src/demo.cr   # imprime un plan de cumpleaños de ejemplo
node tests/run.mjs        # comprobaciones web de index.html
```

`src/ara4000.cr` contiene el modelo de planificación (línea de tiempo, tareas, presupuesto); `src/demo.cr` imprime un ejemplo completo; `spec/ara4000_spec.cr` cubre las reglas. Crystal es el lenguaje principal: la lógica nueva llega primero a Crystal y la página web la refleja.

### Privacidad

Local-first por diseño: sin cuentas, sin rastreo, sin llamadas de red desde la página. Exporta o comparte un plan solo cuando tú lo decidas.
