<!-- Written by Kone Tshivhinda & Claude -->
<!-- Visuals in /assets are self-hosted animated SVGs. Only the header badges come from a third-party image service (img.shields.io). -->

<div align="center">

<img src="assets/banner.svg" alt="Kone Tshivhinda, software engineer in South Africa building AI agents, MCP tools and practical automation" width="100%" />

<img src="assets/typing.svg" alt="Software engineer in South Africa. Founder of K-ONE IT SOLUTIONS. I build AI agents and MCP tools. Human-in-the-loop by design. Open to opportunities and collaborators." width="680" />

<br />

<a href="https://konethegreat.github.io/"><img src="https://img.shields.io/badge/Portfolio-konethegreat.github.io-22d3ee?style=for-the-badge&logo=githubpages&logoColor=05060d" alt="Portfolio" /></a>
<a href="https://github.com/konethegreat/agentos-studio"><img src="https://img.shields.io/badge/Latest-AgentOS%20Studio-fbbf24?style=for-the-badge&logo=rust&logoColor=05060d" alt="AgentOS Studio" /></a>
<a href="https://www.linkedin.com/in/kone-tshivhinda-32a760233"><img src="https://img.shields.io/badge/LinkedIn-Connect-0a66c2?style=for-the-badge&logo=linkedin&logoColor=white" alt="LinkedIn" /></a>
<a href="mailto:erictshivhinda@gmail.com"><img src="https://img.shields.io/badge/Email-Say%20hello-D14836?style=for-the-badge&logo=gmail&logoColor=white" alt="Email" /></a>

<sub><a href="#about">About</a> &nbsp;·&nbsp; <a href="#selected-projects">Projects</a> &nbsp;·&nbsp; <a href="#how-my-agents-are-built">Agents</a> &nbsp;·&nbsp; <a href="#how-i-work">How I work</a> &nbsp;·&nbsp; <a href="#earlier-work-and-learning">Earlier work</a> &nbsp;·&nbsp; <a href="#activity">Activity</a> &nbsp;·&nbsp; <a href="#connect">Connect</a></sub>

</div>

<img src="assets/divider.svg" width="100%" alt="" />

## About

**Software engineer building AI agents, practical automation, and civic tech
in South Africa. Founder of K-ONE IT SOLUTIONS.**

I build applications that connect a useful workflow with clear access controls,
reliable setup, and tests. My work spans agent-native services with MCP servers,
multi-agent developer tooling (AgentOS Studio), legal tech (TimeLex), desktop
and private AI assistants, civic reporting, and operational tools.

I am interested in engineering opportunities, collaborators, and people who want
to try these projects. Start with the repositories below; each one documents
its current scope and setup.

<img src="assets/focus.svg" width="100%" alt="Focus areas: AI agents and MCP tools; human-in-the-loop AI assistants; automation, operations and civic tech." />

<img src="assets/divider.svg" width="100%" alt="" />

## Selected projects

<table>
<tr>
<td width="50%"><a href="https://github.com/konethegreat/clearcut"><img src="assets/card-clearcut.svg" alt="ClearCut: agent-native invoicing for South Africa, one Rust core behind a REST API, an MCP server and a Claude plugin. Alpha." width="100%" /></a></td>
<td width="50%"><a href="https://github.com/konethegreat/scratch"><img src="assets/card-sajas.svg" alt="SA Job Agent Suite (SA-JAS): three agents that find jobs, tailor CVs and cover letters, and guide applications. A human always submits." width="100%" /></a></td>
</tr>
<tr>
<td width="50%"><a href="https://github.com/konethegreat/Diary"><img src="assets/card-diary.svg" alt="Diary: a private AI diary with polish, mood scoring, a monthly coach and RAG search, using the Claude API or local Ollama. FastAPI, SQLite, PolyForm Noncommercial." width="100%" /></a></td>
<td width="50%"><a href="https://github.com/konethegreat/Vigil"><img src="assets/card-vigil.svg" alt="Vigil: sovereign operational intelligence for Africa, an ontology that people and AI agents act on through governed actions. In development." width="100%" /></a></td>
</tr>
<tr>
<td width="50%"><a href="https://github.com/konethegreat/munisolve-za"><img src="assets/card-munisolve.svg" alt="MuniSolve ZA: municipal fault reporting with citizen and admin workflows, authorization tests and a React frontend. Live." width="100%" /></a></td>
<td width="50%"><a href="https://github.com/konethegreat/server-health-monitor"><img src="assets/card-health.svg" alt="Server Health Monitor: CPU, memory and disk checks with configurable Slack and SMTP alerts, Windows and Linux tests, and Docker support." width="100%" /></a></td>
</tr>
<tr>
<td width="50%"><a href="https://github.com/konethegreat/agentos-studio"><img src="assets/card-agentos-studio.svg" alt="AgentOS Studio: one native desktop app and one Rust binary that turn Hermes, Claude Code, Qoder and Antigravity into one fleet. Rust, Tauri v2, React 19 and MCP. Release 2.9.0." width="100%" /></a></td>
<td width="50%"><a href="https://github.com/konethegreat/timelex"><img src="assets/card-timelex.svg" alt="TimeLex: practice management for South African law firms, built as Rust, Python and TypeScript services. Rust, Python, TypeScript and MCP. Pre-alpha." width="100%" /></a></td>
</tr>
</table>

<details>
<summary><b>What's inside each project</b></summary>
<br />

**[ClearCut](https://github.com/konethegreat/clearcut)** · Rust, Apache-2.0, alpha
- One Rust core exposed as a REST API (axum), a stdio MCP server (rmcp) and a Claude plugin, with a typed TypeScript client.
- Today: invoice calculation with integer-cent money, lifecycle rules and South African VAT thresholds. MCP tools: `calculate_invoice`, `za_required_tax_invoice`, `check_status_transition`.
- Designed but not built yet: document ingestion, narration and export, persistence, e-invoicing and payments. The roadmap says so up front.

**[SA Job Agent Suite](https://github.com/konethegreat/scratch)** · Electron, React, Express, MIT
- Three agents: a Job Hunter (Claude grounded web search, with job-board scrapers as a fallback), a Document Tailor (CVs and cover letters via Claude, rendered to PDF) and an Apply Copilot (a persistent browser assistant that fills forms).
- Safety by design: it never auto-submits, never solves CAPTCHAs, and scans pages for prompt injection. API keys stay in a separate store and are never sent to the client.
- Verified with the unit-test suites (`npm test`: the `@sajas/core` Anthropic layer, the server and the eval checks) and a repeatable synthetic walkthrough (`npm run demo`) with live searches and AI calls disabled. The public repo is a clean source snapshot.
- The SA-JAS Apply Assistant browser extension ([release `extension-v0.1.0`](https://github.com/konethegreat/scratch/releases/tag/extension-v0.1.0)) fills a packet sent from [sajas.pages.dev](https://sajas.pages.dev), shows what it filled and skipped, and leaves the final submit to the person.

**[Diary](https://github.com/konethegreat/Diary)** · FastAPI, SQLite, PolyForm Noncommercial
- A single-user diary where AI polishes notes and scores mood, writes a morning brief, a weekly review and a monthly coach that remembers context, and answers questions over your entries with RAG.
- Switch between the Claude API and local Ollama with one click. Entries stay in a local SQLite database, and only your own email can sign in.

**[Vigil](https://github.com/konethegreat/Vigil)** · Java, Python, TypeScript, PostgreSQL, in development
- "Sovereign operational intelligence for Africa": an ontology of real assets, people, places and events that operators, analysts and AI agents act on through governed, audited actions.
- The current local build connects a Java/PostgreSQL core, a Python intelligence service and a TypeScript cockpit. Analysts review quoted proposals from optional local models before anything is published, and the demonstrations use synthetic data.

**[MuniSolve ZA](https://github.com/konethegreat/munisolve-za)** · React, Express · [live app](https://munisolve-za.vercel.app/)
- Citizen and admin workflows for municipal fault reporting, with authorization tests and GitHub Actions checks.

**[Server Health Monitor](https://github.com/konethegreat/server-health-monitor)** · Python
- Configurable CPU, memory and disk checks with Slack and SMTP alerts, tests on Windows and Linux, and Docker support.

**[AgentOS Studio](https://github.com/konethegreat/agentos-studio)** · Rust, Tauri v2, React 19, MIT, release 2.9.0 · [download site](https://agentos-studio-website.erictshivhinda.workers.dev)
- One native desktop app and one Rust binary. Run with `--mcp-stdio`, the binary is `agentos-hub`, a native Rust MCP bus with 23 tools for a shared task queue, typed memory, ranked recall, agent identity, the agent registry, handoffs and asks between agents, and Programs (parallel threads with one shared memory ledger), plus six read tools over the Studio store, with no Python.
- A hot-swap provider switchboard: start on a Claude Pro or Max subscription, then move to OpenRouter, Gemini, the Anthropic or OpenAI APIs, DeepSeek, Nous Portal or a local Ollama model from a dropdown, and check every switch with a live test turn.
- Per-action permission policies (allow, ask, deny) enforced in the Rust core, approval prompts for anything destructive, and an audit log.

**[TimeLex](https://github.com/konethegreat/timelex)** · Rust, Python, TypeScript, Apache-2.0, pre-alpha
- A walking skeleton today: a tested billing-unit library, shared contract types, a gateway health endpoint, a Python redaction worker and a TypeScript SDK stub.
- The capture hub accepts and stores activity events idempotently, a person can record a call, meeting or note by hand at `/capture`, and firm-level privacy exclusions stop an excluded domain before it becomes an event.
- The gateway serves a versioned data-flow register with an admin privacy page at `/privacy`. No real connector exists yet, and no live capture, attribution, ledger, billing or trust-accounting code exists yet.

</details>

<img src="assets/divider.svg" width="100%" alt="" />

## How my agents are built

Agent projects fail in predictable ways: tools that do too much, no one accountable for the final action, and claims that outrun the code. These are the habits I build around, and where each one shows up.

<img src="assets/architecture.svg" width="100%" alt="ClearCut architecture: an agent calls the MCP server, which uses the Rust core for money, VAT and lifecycle rules; the same core is exposed through a REST API and TypeScript SDK. A human and policy approval step is planned." />

| Principle | What it looks like in practice | Where |
| --- | --- | --- |
| **Humans keep the final say** | The apply copilot fills the form and stops before Submit. ClearCut's design has agents draft while policy and people approve. AgentOS Studio enforces allow, ask and deny policies per action and asks before anything destructive. | [SA-JAS](https://github.com/konethegreat/scratch), [ClearCut](https://github.com/konethegreat/clearcut), [AgentOS Studio](https://github.com/konethegreat/agentos-studio) |
| **Narrow, tested tools** | MCP tools expose single rules, such as VAT checks and status transitions, backed by a deterministic Rust core with integer-cent money. | [ClearCut](https://github.com/konethegreat/clearcut) |
| **Private by default, provider by choice** | Claude or local Ollama are explicit choices, keys live outside the client, and personal data stays on your machine. | [Diary](https://github.com/konethegreat/Diary), [SA-JAS](https://github.com/konethegreat/scratch) |
| **Untrusted input stays untrusted** | Pages are scanned for prompt injection, CAPTCHAs are handed off to a person, and model proposals are quoted and reviewed before they are used. | [SA-JAS](https://github.com/konethegreat/scratch), [Vigil](https://github.com/konethegreat/Vigil) |
| **Honest about status** | Alpha means alpha. Simulated and verified behavior are documented separately, and unbuilt phases are listed as unbuilt. | [ClearCut](https://github.com/konethegreat/clearcut) |

<img src="assets/divider.svg" width="100%" alt="" />

## How I work

<img src="assets/skills.svg" width="100%" alt="Languages and frameworks: Rust, TypeScript, JavaScript, Python, Java, React, Next.js, Vite, Astro, Tailwind CSS, Express, FastAPI, Electron, Tauri, Playwright, SQLite, PostgreSQL, Docker, GitHub Actions. AI tooling: MCP, Claude API, Gemini, OpenRouter, Ollama, RAG, agent orchestration, human-in-the-loop. Practices: small pull requests, tests that exercise behavior, explicit AI provider calls, credentials kept out of source, simulated versus verified integrations documented, reproducible setup guides." />

- Use small pull requests with checks that exercise meaningful behavior.
- Keep AI provider calls explicit and protect local data and credentials.
- Document which integrations are simulated and which have been verified live.
- Improve setup guides and examples so another person can reproduce the work.

My current tools include Rust, TypeScript/JavaScript, Python, React, Next.js,
Vite, Astro, Tailwind CSS, Express, FastAPI, Electron, Tauri, SQL, Docker, and
GitHub Actions. I use AI coding tools as part
of the development process and review the resulting behavior and changes.

<img src="assets/divider.svg" width="100%" alt="" />

## Earlier work and learning

My IBM coursework and earlier experiments remain available with their upstream
attribution. Examples include the [plant-shop frontend](https://github.com/konethegreat/e-plantShopping),
[book-review API](https://github.com/konethegreat/expressBookReviews), and
[full-stack capstone](https://github.com/konethegreat/xrwvm-fullstack_developer_capstone).

Also public: the [K-ONE IT SOLUTIONS website source](https://github.com/konethegreat/k-one-it-solutions-website)
(Astro and Tailwind CSS, hosted on Cloudflare Workers; live at [k-one-it-solutions-website.erictshivhinda.workers.dev](https://k-one-it-solutions-website.erictshivhinda.workers.dev/)),
a historical [React/Express/MongoDB social-media prototype](https://github.com/konethegreat/k-one-solutions-media)
that needs further maintenance, [UI Vault](https://github.com/konethegreat/ui-vault) (a provenance-first index
of UI and UX patterns; live at [konethegreat.github.io/ui-vault](https://konethegreat.github.io/ui-vault/)),
[Reservoir](https://github.com/konethegreat/reservoir) (a community-grown memory of South African culture,
in planning; docs at [konethegreat.github.io/reservoir](https://konethegreat.github.io/reservoir/)),
and [Animation and Game Studio](https://github.com/konethegreat/animation-and-game-studio) (2D and 3D animation
plus playable games, built in public; live showcase at
[konethegreat.github.io/animation-and-game-studio](https://konethegreat.github.io/animation-and-game-studio/)).

Legal and engineering demos: [TimeLex v2](https://github.com/konethegreat/timelex-automated-time-tracking-v2)
(a legal time-review prototype with tenant-scoped drafts, approval into a time ledger and a simulated
Ghost Practice gateway), [performance-management-tool](https://github.com/konethegreat/performance-management-tool)
(a legal performance-management demo with quarterly reviews, 360 feedback and approval workflows) and
[systems-project-management-](https://github.com/konethegreat/systems-project-management-) (an engineering
workspace demo with projects, sprints and role-based dashboards).

<img src="assets/divider.svg" width="100%" alt="" />

## Activity

<div align="center">

<!-- Contribution snake: regenerated daily by .github/workflows/snake.yml (published to the `output` branch) -->
<picture>
  <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/konethegreat/konethegreat/output/github-contribution-grid-snake-dark.svg" />
  <source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/konethegreat/konethegreat/output/github-contribution-grid-snake.svg" />
  <img src="https://raw.githubusercontent.com/konethegreat/konethegreat/output/github-contribution-grid-snake.svg" alt="Contribution snake animation" width="100%" />
</picture>

</div>

<img src="assets/divider.svg" width="100%" alt="" />

## Connect

- [LinkedIn](https://www.linkedin.com/in/kone-tshivhinda-32a760233)
- [Email](mailto:erictshivhinda@gmail.com)
- [Credly profile](https://www.credly.com/users/kone-tshivhinda)
- [Portfolio](https://konethegreat.github.io/)
- [K-ONE IT SOLUTIONS](https://k-one-it-solutions-website.erictshivhinda.workers.dev/)

For bugs and contribution ideas, use the issue tracker on the relevant repository
and include reproduction steps without private data or credentials.

<img src="assets/footer.svg" width="100%" alt="Thanks for stopping by. Let's build something useful." />
