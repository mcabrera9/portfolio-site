# 003: Serve only site files

**Type:** fix

## Why

As the site's maintainer, I want visitors to reach only the pages meant for them, so that working files stay out of the published site.

Netlify publishes the whole repository root, so files such as `README.md` open in a browser.

## Acceptance criteria

- [ ] `/README.md`, `/CHANGELOG.md`, `/package.json` and `/work/_template.html` return the not-found page.
- [x] The README covers how to run the project, without launch notes or personal checklists.
- [ ] Every public page, image and the resume still load.
