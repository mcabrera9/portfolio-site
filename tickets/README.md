# Tickets

Every piece of work gets a ticket (a product backlog item, or PBI): one Markdown file that says what is changing, why, and how to tell it's done.
This page is the board. It is the only place a ticket's status is recorded.

## In progress

| ID | Ticket | Type |
|----|--------|------|
| 005 | [Publish a general resume](005-general-resume.md) | feat |

## Backlog

Highest priority first.

| ID | Ticket | Type |
|----|--------|------|
| 006 | [Choose how visitors get in touch](006-contact-method.md) | feat |
| 007 | [Lunali case study](007-lunali-case-study.md) | feat |

## Done

| ID | Ticket | Type | Release |
|----|--------|------|---------|
| 004 | [Decide search engine visibility](004-search-visibility.md) | chore | Unreleased |
| 003 | [Serve only site files](003-serve-only-site-files.md) | fix | Unreleased |
| 002 | [Track work with tickets](002-ticket-workflow.md) | chore | Unreleased |
| 001 | [Launch the portfolio](001-launch-portfolio.md) | feat | 1.0.0 |

## How a ticket moves

1. **Write it.** Copy `_template.md` to `NNN-short-name.md` using the next free number, and add a row to Backlog. Numbers are never reused.
2. **Start it.** Create a branch from `main` and move the row to In progress.
3. **Build it.** Put the ID in each commit message. Tick acceptance criteria as they are met.
4. **Record it.** Add a line under `## [Unreleased]` in `CHANGELOG.md` that links the ticket, and move the row to Done with the release "Unreleased".
5. **Merge it.** Push the branch, open a pull request, check the Netlify preview, then merge.
6. **Release it.** When a version is cut, replace "Unreleased" on the board with the version number.

## Naming

The same ID follows the work everywhere:

| Where | Format | Example |
|-------|--------|---------|
| Ticket file | `NNN-short-name.md` | `007-lunali-case-study.md` |
| Branch | `type/NNN-short-name` | `feat/007-lunali-case-study` |
| Commit | `Summary (NNN)` | `Add Lunali case study (007)` |
| Pull request | `NNN: Ticket title` | `007: Lunali case study` |
| Changelog | Line ending in a ticket link | `- Lunali case study. ([007](tickets/007-lunali-case-study.md))` |

Types: `feat` (something new), `fix` (something broken), `docs` (documentation only), `chore` (settings and upkeep).

Write IDs without a `#`. GitHub reads `#7` as issue or pull request 7, which is a different number from ticket 007.

This repository is public, so leave personal details, employer names and private decisions out of tickets.
