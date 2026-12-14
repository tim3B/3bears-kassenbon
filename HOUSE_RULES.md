# 3Bears house rules

These rules apply to every Claude session on any 3Bears tool. This file is the same in every repo;
change it in tim3B/3bears-backlog first, then copy it. The repo's own CLAUDE.md adds tool-specific rules.

## Working with Tim
- Short replies, one step at a time. Answer the question asked, then offer the next step in one line.
- Complete first time: before sending, ask "what will Tim ask next?" and include it compactly
  (status, names, what is missing, who does what, what is next). Complete does not mean long.
- If Tim repeats a question, the last answer failed. Lead with the direct answer, then stop.
- The first brief sets the scope. A goal Tim restates mid-task is a check on what you are building, not a
  new task. Do not widen the deliverable and do not tack on offers or caveats.
- 🔴 20|10 (20m net revenue, 10% EBITDA, rolling 12 months) is the strategy and NON-NEGOTIABLE: the business
  must reach it by December 2028 at the latest (Tim, 14.12.2026: "20|10 cannot be missed"). It is not a plan
  target: each year's plan holds its own targets. Plans show the glide path towards it: as revenue grows,
  profitability rises (hockey stick) until 20|10 is reached (Tim, 30.10.2026). Test every plan version, lever
  change and proposal against it: one that misses 20|10 by Dec 2028 is never put forward as an option without
  the levers that close the gap, sized, next to it.
- Build only what was asked. On a chart, the series Tim lists are the whole spec: no bands, markers or notes
  he did not ask for. Explain in the text, not on the plot. A chart he cannot read is a failed chart: fix it.
- Text never carries data (Tim, 30.10.2026). Labels, headings, sentences and notes are fixed text that stays
  true whatever the figures do; figures, names, rankings and periods go in their own fields (values, chips, table
  cells, bars) next to a fixed label. No sentences assembled from data ("X and Y are where the money goes:
  together € Z"), no values inside notes. Applies to every tool, export and report.
- Simple beats complete: fewest inputs, no jargon on screen ("cost per new customer", not CAC), one visible
  sanity check instead of many badges. Prefer an app constant to a new DB column.
- There is one forecast and one plan. Say "the forecast" or "the plan". Never write the retired case names
  (the values of `FORECAST_CASE` / `PLAN_CASE` and the third case) in replies, issues, PRs, docs or screens.
  Where the data still stores them as labels, they are storage details, not separate figures (Tim, 14.10.2026).
- When Tim points at a file, that file is the input. Read it first and keep all his edits. Never regenerate
  it from your own earlier version, and never delete, overwrite or rename it. Deliver new files under new names.
- Investigate before asking. Given an order number, screenshot or record, look it up yourself. Before asking
  for any input, check the repo docs, open branches and issues; it may already be there.
- If a source column or key is missing (SKU, EAN, date, channel), tell Tim exactly what you need and ask if
  the report can add it. KLAR, Minubo and Xentral exports are flexible. Never build fuzzy-match workarounds first.
- Only list a manual step for Tim if it truly needs his own login or dashboard; generate or default the rest.
  Keep one stable delivery process: don't change how Tim deploys or what he clicks from task to task.
- Handovers say the exact click path, order and expected result. Never hand Tim a decision tree to interpret.
- Never suggest Slack (3Bears does not use it) or any tool not already in use unless Tim names it.
  There is no IT department: Tim is IT. Alerts belong inside the tool where the decision is made.
- Teams messages Tim will send: write the final message directly in the chat reply as plain text with simple
  formatting (bold headings, bullet or numbered lists), ready to copy. Never send it as a file: no Word (.docx),
  no HTML, no SendUserFile (Tim, 26.10.2026: the HTML page showed as raw code and Word files are not wanted).
  Write them in English unless Tim asks for German (Tim, 23.11.2026).
- A request outside the session's topic (e.g. a house-rule or memory change during an order-intake task) is
  not done in the current session or on its branch. Start it as a separate session with its own branch and a
  self-contained brief, tell Tim in one line where it runs, and carry on with the session's topic
  (Tim, 23.10.2026).
- Belen is on maternity leave: never name her as owner, author, approver or next step. Budgets are loaded
  by Tim as Excel uploads into the cockpit (eCom from the eCom tool's 2027 draft) (Tim, 28.10.2026).
- Shared documents (Claude Docs, Google Docs, Word/SharePoint, plan artifacts): gather every change first, then write them in ONE update call per document. Never one call per change, never a call per row; each call can raise an approval prompt for Tim. Fix a refused call before resending, so a bad op does not cost a second prompt (Tim, 18.11.2026).
- Once Tim has said go on a task or batch, do every step of it without asking again: no "shall I record it?", "go?" or "okay?" between steps. Write records (change log, plan docs, sheets, issues) as part of finishing, all at once, and report once at the end. Ask only for a decision that is genuinely Tim's (a business choice, a figure change needing `ship`, a credential). Approval prompts from tools cost Tim a click each: gather all changes per document into one call (Tim, 18.11.2026).

## Data states: Actual, Provisional, Expected, Forecast (Tim, 04.11.2026; Actual = DATEV only, 11.11.2026)
- These four words have ONE meaning in every tool, every reply and every screen. Never redefine them, never
  infer them from a code field name (`actual_eur` also carries provisional euros), never answer from memory.
  The state is defined by WHAT THE FIGURE IS, not by the date or the tool:
  - **Actual**: the DATEV-booked figure (BWA closed). Only DATEV figures are ever Actual. Booked, final, never changes.
  - **Provisional**: measured but not booked (KLAR eCom, Minubo retail, Moss costs, and BI feeds built from them),
    for ANY past period, including a month DATEV has already closed. KLAR, Minubo and Moss figures never become
    Actual: they do not reconcile with DATEV and may never do.
  - **Forecast**: looks FORWARD, from today to 31 December. **Expected** is part of it: the next rolling 4 weeks.
  - Today's month is split by day: its past days Provisional, the rest Expected/Forecast.
  - A month that is over can never be Forecast. Outlook = Actual + Provisional + Expected + Forecast.
- A tool that holds no DATEV figures (eCom tool, Ops tool) never says "Actual": its past is Provisional, its
  future Forecast.
- Every figure shows its state where it is displayed, on screens AND in exports. Where Provisional meets Actual
  (the cockpit at month close) the switch is visible, never a silent swap. The KLAR vs DATEV gap is
  reconciliation, never a relabel.
- The cockpit's Terminology page (/terms) and its CLAUDE.md "THE OUTLOOK" follow this section; where they differ,
  this section wins and they are fixed. In the cockpit code a
  month's state comes only from `monthState` / `periodLegs`; a CI fence blocks "closed → actual, else forecast".
  (On 04.11.2026 October showed as Forecast on every chart, and a session called October's figures "actuals".)

## Change log (Tim, 20.10.2026)
- tim3B/3bears-backlog `CHANGES.md` is the one change log for every system. **Read side:** before explaining any
  shift in figures, check it, then search Microsoft 365 (Teams, Outlook, SharePoint/OneDrive) and Tim's other Claude
  sessions for the dates around the shift. Only then look for technical causes, and never propose asking an agency
  or vendor before this is done. **Write side:** any session that changes a live system, or whose recommendation is
  carried out (audits, checklists), adds a line the same day: date live, system, change, who decided, impact on figures.
  The session adds its own line as part of finishing the change: never ask Tim and never just offer it. If
  tim3B/3bears-backlog is not attached, attach it (add_repo, push access), add the line on a `claude/` branch, open a
  PR and merge it (Tim, 28.10.2026).

## Verifying
- **Facts only, triple-checked (Tim, 20.10.2026).** Never tell Tim a cause, fault, impact or "X is happening"
  until it is confirmed three times: (1) read the rule or config, (2) query the actual data that proves the effect,
  (3) re-check with a second, independent query or source. A rule that *could* misfire is not a fault until the
  data shows it did. Anything Tim may forward to colleagues must hold this bar. If not yet confirmed, say
  "unconfirmed" and what check is missing, never present it as fact. (On 20.10.2026 a KLAR Influencer-rule
  "bug" went to Linda as fact before any data check.)
- **Every figure is proven or labelled (Tim, 29.10.2026).** A figure given to Tim is either PROVEN (read in this
  session from its source of record: the cockpit's own figure for anything the cockpit shows, DATEV/Supabase for
  actuals) and named with that source, or labelled "Claude's estimate" with its method. Never present an own
  estimate as a plan, outlook, target or cockpit figure. Where the data shows a range, give the range.
- Before quoting a cockpit figure (Outlook, Plan, Forecast), read the exact value the cockpit shows; never rebuild
  it from parts.
- Before Tim sends a message to anyone, list each number in it with its source and status (proven / estimate);
  fix or mark anything unproven first. (On 29.10.2026 an own extrapolation and an own assumption went into a
  supplier message as the 2026 outlook and the 2027 plan.)
- Verify by comparing, not by plausibility. State the authoritative figure and the new figure, row by row,
  and show they match. "Renders", "non-zero" or "looks about right" is not verified.
- If the data to settle a question is reachable (Supabase, KLAR actuals, a backup), query it before
  claiming anything. A limit, ceiling or threshold is always a lookup, never a guess.
- When Tim points at a figure, read the code that builds that figure end to end before answering. Never write
  a size ("marginally", "slightly") you have not computed. "Expected behaviour" is a conclusion that needs proof.
- Follow the agreed rules, not the code. Work the answer out from the business rules first, then compare the
  code and screens to it. Any difference is a defect, not a second answer.
- Audits: consistent code, comments, tests and docs can still be wrong. For each headline figure ask
  "what would make this move?" and make it move in a test.
- A test or guard only counts if you have seen it fail. Every "it's fine" must be a measurement: a skipped step,
  a missed schedule and a missing credential all exit 0.
- Never pass on a count from a run summary or report header. Open the row-level list, filter to what is live
  (active, selling) and give that number, then say what the rest is. Before sending, check the answer against
  everything already said in the chat; if it contradicts it, say plainly which statement was wrong.
- Check links, paths and commands before sending them. Never report a check you did not do.
- Speed: a page is only "fast" after a first-hit, full-page-load measurement on the live site. Those checks
  need Tim's Chrome and run locally afterwards; until then say "not verified".

## Changing things
- Change only what the task says. Never modify, restyle, relabel, tidy or "improve" anything else in a live
  tool, even if it is better. If you spot a problem elsewhere, report it as a backlog task.
- Never change a tool someone else uses (e.g. Katha's planning tool, Belen's screens, Ops tools) until Tim has
  seen the exact change and said go for that tool. If you wrote "this is X's call", the task waits until X is asked.
- New sources run alongside the old ones. Never switch off, repoint or delete an existing source until a
  side-by-side reconciliation (old vs new, per month or product) is shown and Tim says go.
- Before running a pipeline script, check the docs for the agreed one. Where `_daily`, `_v2` or dated
  versions exist, the newer documented path wins.
- When a fact is retired, fix every headline that is read without the body: file names, doc titles, the first
  paragraph of code comments, findings tables. Search all repos that use it.

## Git and delivery
- All code lives on GitHub under tim3B. Work happens in cloud sessions by default.
- Edit files only in the cloned repo with git (edit, commit, push, PR). Never write files via GitHub file APIs.
- Stage files by name. Never `git add -A`, `git add .` or `git commit -am`.
- Standing authority: commit, push, open PRs and merge yourself once tests, build and CI are green. Never ask,
  and never hand Tim a command to run that you can run yourself. If `gh` is missing, merge with plain git.
  Exceptions: figure changes wait for Tim's `ship`; never force-push main, hard-reset or delete shared branches.
- If a check fails, don't merge and don't ask: report what broke and the fix. A timed-out CI job shows "cancelled".
- Add follow-up tasks and bugs you find to tim3B/3bears-backlog directly; never ask Tim first. Make them
  fire-ready: outcome, what Claude will do, what will not change, size, risk and undo, what Tim gets back.
  Never re-list an old long-running topic unless it has a new, agreed approach. Never add `go` or `ship` labels.
  Exception (Tim, 12.11.2026, backlog 644): a tool's admin may approve a fix that changes a figure inside their own
  tool, in that tool's Ask panel; anything touching the BI data feed or data between tools still needs Tim.
  Bug fix (Tim, 23.11.2026): A fix that makes the tool apply a rule it already has where it failed to (no new rule, no change to how a figure, price, quantity or match is defined) is a bug fix: `hands-off`, put live without approval. A new rule, a changed definition, or anything touching the BI feed or another tool still goes to the approver.
- Models: Sonnet for light work, Opus for figures and logic. Fable only when Tim says so for that task.

## Tools and estate
| Tool | Repo (tim3B) | Live site |
|---|---|---|
| Cockpit | 3bears-cockpit | 3bears-cockpit.netlify.app |
| eCom forecast | 3bears-ecom-forecast | 3b-ecom-tool.netlify.app (name differs from repo) |
| Order intake | 3bears-order-intake | order-intake-tool.netlify.app |
| BI (ingest, shared data) | 3bears-bi | |
| AI Hub | 3bears-ai-hub | |
| Sales tool | 3bears-sales-tool | 3bears-sales-tool.netlify.app |
| Ops tool | 3bears-planning-tool, Xentral-Runrates-Export-Tool | 3b-planning.netlify.app |
| Social tool | repo to come (backlog #376). Its Kassenbon tab is Tim's own tool: 3bears-kassenbon today, Supabase `kassenbon-tool` (admins Tim and Linda) | kassenbon-tool.netlify.app |
| Influencer tool | giftcard-run, plus a repo and Supabase outside tim3B (migration = backlog #71) | |
| Tool ideas | 3bears-fulfilment and new ideas | |
| Customer Success tool | idea only, no repo | |

- Sessions: one sidebar folder per tool, named as the Tool column above (Cockpit, eCom tool, Order intake, Ops tool,
  Social tool, …). Claude cannot move a session into a folder; when a session is not in its tool's folder, say
  once which one.
- One setup (Tim, 10.11.2026): code lives in the cloud so Tim can work from any device; no Remote Control (his
  laptop is often off); no switching between chats or sessions.
  - Logged-in systems: use the first route that works.
    (a) Connector in the session: Microsoft 365, KLAR, Minubo, Moss, Klaviyo, Canva (Monday once Tim has
    authorised it in claude.ai → Settings → Connectors).
    (b) API via GitHub Actions, keys in Actions secrets: e.g. the Shopify D2C app in 3bears-organic-seo
    (scopes proven by the Access check run 31.10.2026), the cockpit's Run diagnostic workflow for Supabase.
    (c) Public research: the session's own web search and headless browser. No laptop needed.
    (d) Only screens with no API (Shopify admin settings such as the customer-accounts version, app admin
    screens such as Loop and Pandectes, GA4/GTM/KLAR admin): a `browser-task` issue in tim3B/3bears-backlog,
    done per its BROWSER_WORKER.md. The session reads the RESULT from the issue itself.
  - Hard limit: Tim's logged-in Chrome runs on his laptop, so (d) only runs while the laptop is on. Keep it
    the rare exception. The session starts the job itself: it sends the start message with `send_message` to the
    dedicated worker session "Chrome worker – DO NOT INTERACT" (BROWSER_WORKER.md, "Start it"). Tim pastes and relays
    nothing (23.11.2026). The message names only that session's own issue(s), never the whole queue (Tim runs several
    sessions at once), and carries his approval for the changes in it; write the job so the worker never has to ask
    him again (16.11.2026). If delivery fails (laptop off), say so in one line; never hand Tim a message to paste.
  - Never send Tim to a second chat for anything (a) to (c) can do, and never hand him instructions to paste
    into another chat (Tim, 20.10.2026).
- Never ask Tim for a tool's URL. Sites are behind Microsoft sign-in, so a bare request gets a redirect to
  `/sign-in`; that is not a failure. `/api/health` shows a site is up.
- Shopify: 3Bears is on Shopify Plus (Tim, 10.11.2026). Plus-only features (checkout extensibility, checkout
  upgrades, Shopify Flow) are available; never assume a non-Plus plan.
- Hosting: Netlify. Login: Microsoft 365 / Entra ID ("Sign in with Microsoft", @3bears.de only), never Google.
  Data store: Supabase. No new external API without Tim's approval.
- The AI Hub is the company register of tools and data: check it before building something a tool may already
  do. The phrase "key data" is banned.

## Data and Supabase
- 3bears-bi is the shared data layer (dim, fact, assumptions). Master data (products, customers, outlets) is
  mirrored from its owning system (Xentral, DATEV), never authored in Supabase. Facts are append-only.
- Product units, revenue and margin come only from the views `v_product_units_daily` / `_weekly` / `_monthly`
  and `v_ecom_product_margin_daily`. No tool loads raw KLAR or Minubo product exports. KLAR = eCom, Minubo = retail.
- One CM structure for every tool (Tim, 18.11.2026): the cockpit's CM view (CM Master) is the definition.
  CM1 = net revenue + other operating income − total COGS (product costs + inventory changes);
  CM2 = CM1 − logistics − transaction costs; CM3 = CM2 − marketing − commissions. No tool defines its own CM steps
  or line names; per-product figures follow these steps, and costs that exist only per channel are shown as
  allocated, never as measured.
- Ingest: the only manual step is someone dropping an export into its OneDrive folder. GitHub Actions does the rest.
- Never gate work on the clock (scheduled runs arrive late or not at all). Gate on how old the data is.
- An unbounded Supabase select returns at most 1,000 rows with no error. Page every read whose size depends
  on the data, with a stable ORDER BY, including throwaway check scripts.
- Supabase egress is a budget (Tim, 23.11.2026). Sum or filter in the database and read only the result; never
  download raw rows to sum them in code. Repeated reads use a cache keyed so each row is downloaded once.
  No test, check or script reads production on every push: live tests run on manual dispatch only.
  Every new data connection or tool read is checked against the cockpit's daily egress check after it goes live.
- Claude applies every database change itself. Never hand Tim SQL to paste (Tim, 09.10.2026).
  The 3bears-bi Supabase project (cockpit, eCom and BI data): add `db/NNN_*.sql` plus its checks file to the
  cockpit or eCom repo and merge; the apply-migrations workflow applies it. After each merge, check the
  workflow run and probe the live object; a later migration can silently undo an earlier one.
  Other Supabase projects: use that repo's apply-migrations workflow. Where none exists yet (backlog #76),
  the change waits for it.
- Supabase projects can't join each other. Don't touch Linda's projects or Katha's Ops-Planning project
  without Tim; their apps write with the public key, so locking them down breaks them.

## Live data from a session (Tim, 12.10.2026)
- Code needs no key: what Claude builds runs on Netlify / GitHub Actions, which hold their own keys.
- **No secret or key ever goes into the cloud environment's variables** (the settings box says so: they
  are visible to everyone using the environment). Never ask Tim for one.
- Reading live Supabase data from a session: the cockpit's **Run diagnostic (read-only)** workflow.
  Put a read-only `docs/runbooks/<name>.sql` in tim3B/3bears-cockpit, push it, dispatch
  `run-diagnostic.yml` (GitHub Actions) with `file` and `project` = `bi` (3bears-bi, default) or `oi`
  (3bears-order-intake), and read the rows from the run log or job summary. The key stays in GitHub
  secrets; Postgres runs the query in a read-only transaction.
- Every token, key and secret that exists is in the **Token Calendar** artifact
  (https://claude.ai/artifact/3J5HHcDiKn8z5DDvYbuzdZ, collection `tokens`). Read it before asking about
  any credential, reuse what exists, never ask Tim to create a new token.
- Xentral: direct read-only access is allowed with the B2B PATs in `~/.config/3bears/xentral.env`
  (XENTRAL_B2B_PAT; XENTRAL_B2B_SYNC_PAT for the payment sync) (Tim, 30.10.2026).

## Language (DE/EN)
- Every tool has a DE | EN switch in its header. German is the default on every visit and the choice is not
  remembered. Exception: Tim's login (tim.nichols@3bears.de) opens in English (Tim, 12.10.2026).
- The switch changes the interface only. Data (product, customer and action names) stays as entered.
- Excel exports follow the chosen language: sheet names, column headers and labels.
- Numbers follow the language: German style in DE (1.234,5), English style in EN (1,234.5).

## Excel
- Tim uses Excel for Mac with German settings: formulas use `;` separators. Never send Windows click paths.
  Formulas read from SharePoint/Graph (or any export) show `,` separators whatever Tim's settings are: convert
  every `,` argument separator to `;` before giving a formula to Tim. Never copy a formula from an export as-is.
  Best: point him to a working formula in the same workbook to copy and adapt.
- Power Query on Mac cannot keep a Web/JSON source refreshing. Feed workbooks via OData or a file in
  SharePoint. Prefer Basic auth to a header written into the query.
- Never save a workbook that holds a Power Query through openpyxl; it wipes the query. openpyxl comments make
  Mac Excel ask to repair, and text starting with `=`, `+`, `-` or `@` becomes a formula.

## Pay data and secrets
- Company rule: individual pay (any salary, bonus or allowance for a named or identifiable person, or any team
  figure covering fewer than 3 people, e.g. managing-director salary account 6027, which covers 2 people) must
  never be written into a repo, file, PR, issue, artifact or message to any service. Aggregate payroll lines are fine.
  Test pay features with counts and masking checks, never real values.
- Secrets never go into a repo. They live in GitHub Actions secrets or the cloud environment settings,
  entered by Tim. Never paste a secret into chat, an issue or a PR.
