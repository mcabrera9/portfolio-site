# Changelog

All notable changes to the portfolio site are listed here. The format follows
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and versions follow
[Semantic Versioning](https://semver.org/).

## [Unreleased]

### Added

- Ticket board and workflow for tracking changes. ([002](tickets/002-ticket-workflow.md))

### Changed

- General resume for UX engineer and design technologist roles, built from `resume/resume.html`. ([005](tickets/005-general-resume.md))
- Site files moved into `site/`, the only folder Netlify publishes. ([003](tickets/003-serve-only-site-files.md))
- README trimmed to how the project runs today. ([003](tickets/003-serve-only-site-files.md))

### Fixed

- Working files such as the README no longer open on the live site. ([003](tickets/003-serve-only-site-files.md))
- Version links at the bottom of this file. ([002](tickets/002-ticket-workflow.md))

## [1.0.0] - 2026-12-15

First public version, hosted on Netlify at mikey-cabrera.com.

### Added

- Home page with intro, projects, how I work and contact.
- Bookclub case study: freelance website design for a Chicago music venue.
- Lunali listed as an in-progress project.
- Page template for new projects (`work/_template.html`).
- `netlify.toml` with security headers and image caching.
- Not-found page.
- Resume download (`resume.pdf`).

[Unreleased]: https://github.com/mcabrera9/portfolio-site/compare/v1.0.0...HEAD
[1.0.0]: https://github.com/mcabrera9/portfolio-site/releases/tag/v1.0.0
