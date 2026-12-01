# Phases

The working plan for the konethegreat profile README. Phases run in order; the tasks for each
phase are in [TASKS.md](TASKS.md) under the same heading, and every merged task adds one line to
[REPORT.md](REPORT.md).

The owner's standing direction applies to every phase: keep the design exactly as it is on GitHub
now (the self-hosted animated SVGs in `assets/`, the banner, typing line, cards, dividers, footer,
section order and styling), add no third-party image services, and change content only. A new
project card is only ever a copy of an existing card SVG with the same size, colours, fonts and
animation, with its text changed. Facts come only from `gh repo list konethegreat`, each
repository's README and GitHub releases, and the live sites. Every link and image path must
resolve. Credit stays with Kone Tshivhinda and K-ONE IT SOLUTIONS.

## Phase 1: Fix broken links and unsourced claims

The README links to `https://k-oneitsolutions.live/` twice, and that domain does not resolve
(NXDOMAIN). The same sentence still calls the K-ONE IT SOLUTIONS site "static HTML, CSS and
JavaScript", while its README now describes an Astro and Tailwind CSS site on Cloudflare Workers.
Two test counts in the project details ("20 tests" for ClearCut, "65 server tests" for SA-JAS)
are not shown in those repositories' READMEs. Fix these first, so the link check in Phase 2 starts
from a clean profile.

Done when: README.md no longer contains `k-oneitsolutions.live`, "20 tests" or "65 server tests",
and every http(s) URL in README.md returns a 2xx or 3xx status to `curl -L`, except the LinkedIn
URL, which answers automated clients with HTTP 999.

## Phase 2: Add link and design checks to CI

The only workflow is `.github/workflows/snake.yml`, which regenerates the contribution snake.
Nothing checks that links and image paths resolve, or that a change keeps the owner's direction.
Add a link and path check, and a small guard that fails on em or en dashes and on image hosts
other than the ones the profile uses today.

Done when: `.github/workflows/links.yml` and `.github/workflows/profile-guard.yml` exist on main,
and the latest run of each on main is `success` in `gh run list -R konethegreat/konethegreat`.

## Phase 3: Add AgentOS Studio to the profile

AgentOS Studio (`konethegreat/agentos-studio`) is public, its latest GitHub release is v1.2.3, and
its download site is live, but the profile does not mention it. The header's "Latest" badge still
points to ClearCut. Add AgentOS Studio as a text-only copy of an existing card, give it a details
entry, point the "Latest" badge at it, and cite it in the agent principles table where its README
supports the claim.

Done when: README.md shows `assets/card-agentos-studio.svg` in Selected projects, the "Latest"
badge links to `https://github.com/konethegreat/agentos-studio`, the details entry names release
1.2.3 (matching the `Latest` row of `gh release list -R konethegreat/agentos-studio`), and
`diff assets/card-munisolve.svg assets/card-agentos-studio.svg` shows changes only in text, the
status dot's `cx` and the animation delays.

## Phase 4: Bring the rest of the project list up to date

TimeLex (`konethegreat/timelex`, pre-alpha) is one of the five dossiers on the K-ONE IT SOLUTIONS
site but is not on the profile, and UI Vault, Reservoir, TimeLex v2 and two demo applications are
public without a mention. The SA-JAS details also omit its published browser extension release.
Add these from their READMEs and releases, without changing the existing cards.

Done when: README.md shows `assets/card-timelex.svg` in the fourth row of the projects table, every
repository linked from README.md is listed as PUBLIC by `gh repo list konethegreat --limit 200`,
and the links workflow passes on the pull request that adds the last of these entries.

## Phase 5: Refresh stack, About and README notes

The stack text and the scrolling tools row predate AgentOS Studio, the K-ONE site rebuild and
TimeLex v2, so Tauri, Astro, Tailwind CSS, Next.js and Vite are missing. The About paragraph does
not mention legal tech or multi-agent developer tooling, and the README header comment says the
profile uses no third-party image services while the header badges come from img.shields.io.
Update the content to match the sources, then run a full fact check.

Done when: the tools sentence in README.md, the chips in `assets/skills.svg` and its `<desc>`, and
the skills image alt text in README.md list the same tools; the header comment matches the
images README.md actually loads; and the final fact check task is ticked with a REPORT.md line.

## Phase 6: Maintenance

Phases 1 through 5 are complete, the profile layout and self-hosted SVGs match the standing
direction, and both CI workflows (`Check links` and `Profile guard`) are passing on main. A review
of the shipped profile against `gh repo list konethegreat`, repository READMEs, GitHub releases and
`scripts/check-profile.sh` found two concrete gaps to address: AgentOS Studio has advanced to
release v2.0.0 while `assets/card-agentos-studio.svg` and `README.md` still state `1.3.0`, and
`scripts/test-check-profile.sh` does not yet exercise several edge-case branches in
`scripts/check-profile.sh` (backslash and `%2e` path-traversal checks, unquoted or empty `src`, the
`./assets/` allowed prefix, and a missing `README.md`).

Done when: `assets/card-agentos-studio.svg` and `README.md` match the `Latest` row of
`gh release list -R konethegreat/agentos-studio`, `scripts/test-check-profile.sh` covers all
branches of `scripts/check-profile.sh`, and both `Check links` and `Profile guard` pass on main.

## Phase 7: Maintenance

Phases 1 through 6 are complete, open issues are empty, and all three CI workflows (`Check links`,
`Profile guard`, and `Generate contribution snake`) are passing on main. A follow-up review against
`gh release list -R konethegreat/agentos-studio`, `.github/workflows/`, and `scripts/check-profile.sh`
found three maintenance items to address: AgentOS Studio has published `v2.0.1` as `Latest` while
`assets/card-agentos-studio.svg` and `README.md` still state `2.0.0`; `.github/workflows/snake.yml`
still uses `crazy-max/ghaction-github-pages@v4` while `v5.0.0` is available and all workflow
actions are pinned by major tag rather than commit SHA; and `scripts/check-profile.sh` does not yet
verify that local `assets/` paths referenced in `README.md` exist on disk or that `README.md`
retains its expected section headings and order.

Done when: `assets/card-agentos-studio.svg` and `README.md` match the `Latest` row of
`gh release list -R konethegreat/agentos-studio`, `.github/workflows/` action upgrades or SHA
pins are evaluated and verified green on main, and `scripts/check-profile.sh` plus
`scripts/test-check-profile.sh` validate local `assets/` references and section order cleanly.

## Phase 8: Maintenance

Phases 1 through 7 are complete, open issues are empty, and all three CI workflows (`Check links`,
`Profile guard`, and `Generate contribution snake`) are passing on main with commit-SHA-pinned
actions. A follow-up review against `gh release list -R konethegreat/agentos-studio`, the
`agentos-studio` README, `gh repo list konethegreat`, and `scripts/test-check-profile.sh` found
three maintenance items to address: AgentOS Studio has published `v2.6.7` as `Latest` while
`assets/card-agentos-studio.svg` and `README.md` still state `2.0.1`; the AgentOS Studio entry in
`README.md` still states `13 tools` for `agentos-hub` while the `agentos-studio` README now
documents `19 tools` (plus six read tools over the Studio store); and `scripts/test-check-profile.sh`
does not yet cover the extra-argument usage error (`exit 2` when `$# -gt 1`) in
`scripts/check-profile.sh`.

Done when: `assets/card-agentos-studio.svg` and `README.md` match the `Latest` row of
`gh release list -R konethegreat/agentos-studio` and the current `agentos-studio` README, all
README links and statuses pass verification, and `scripts/test-check-profile.sh` plus
`scripts/check-profile.sh` pass locally and in CI.

## Phase 9: Maintenance

Phases 1 through 8 are complete, open issues are empty, and all three CI workflows (`Check links`,
`Profile guard`, and `Generate contribution snake`) are passing on main with commit-SHA-pinned
actions. A follow-up review of `docs/agentos/REPORT.md`, `.github/workflows/`, `scripts/check-profile.sh`,
`scripts/test-check-profile.sh`, `gh repo list konethegreat`, GitHub releases, and live sites found
three maintenance items to address: `agentos-studio` and active repositories continue to receive
pushes so `assets/card-agentos-studio.svg` and `README.md` must stay synced to the `Latest` row of
`gh release list -R konethegreat/agentos-studio` and current upstream READMEs; `scripts/check-profile.sh`
does not yet reject duplicate expected `## ` section headings or verify that the AgentOS Studio
release string matches across `assets/card-agentos-studio.svg` and `README.md`; and
`.github/workflows/links.yml` still pins `lycheeVersion: v0.18.1` (because 0.19.0 removed
`--exclude-mail`) while `lycheeverse/lychee` is at `lychee-v0.24.2`.

Done when: `assets/card-agentos-studio.svg` and `README.md` match the `Latest` row of
`gh release list -R konethegreat/agentos-studio` and current upstream READMEs, `scripts/check-profile.sh`
and `scripts/test-check-profile.sh` cover duplicate section headings and AgentOS Studio release
consistency, and `.github/workflows/` (`links.yml`, `profile-guard.yml`, `snake.yml`) are audited
and passing on main.

## Phase 10: Maintenance

Phases 1 through 9 are complete, open issues are empty, and all three CI workflows (`Check links`
with `lycheeVersion: v0.24.2`, `Profile guard`, and `Generate contribution snake`) are passing on
main with 40-char commit-SHA-pinned actions. A follow-up review of `docs/agentos/REPORT.md`,
`gh repo list konethegreat`, upstream READMEs, `gh release list`, live sites, and
`scripts/test-check-profile.sh` found three maintenance items to address: the `agentos-studio`
README now documents `23 tools` in `agentos-hub` (adding Programs: parallel threads with one
shared memory ledger) while `README.md` still states `19 tools`, and `assets/card-agentos-studio.svg`
plus `README.md` must stay synced to the `Latest` row of `gh release list -R konethegreat/agentos-studio`;
`konethegreat/animation-and-game-studio` is public with a live showcase at
`https://konethegreat.github.io/animation-and-game-studio/` and is not yet linked under
"Earlier work and learning"; and `scripts/test-check-profile.sh` does not yet exercise the four
missing-token error branches in `check_agentos_release` of `scripts/check-profile.sh`.

Done when: `assets/card-agentos-studio.svg` and `README.md` match the `Latest` row of
`gh release list -R konethegreat/agentos-studio` and current upstream READMEs (including the 23-tool
`agentos-hub` count), `Earlier work and learning` links `animation-and-game-studio` and its live
showcase with verifiable facts, `scripts/test-check-profile.sh` covers the missing-token branches
in `check_agentos_release`, and `Check links` plus `Profile guard` pass on main.
