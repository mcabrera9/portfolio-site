# 003: Serve only site files

**Type:** fix

## Why

As the site's maintainer, I want visitors to reach only the pages meant for them, so that working files stay out of the published site.

Netlify published the whole repository root, so files such as `README.md` opened in a browser.

## Acceptance criteria

- [ ] `/README.md`, `/CHANGELOG.md`, `/package.json` and `/work/_template.html` return the not-found page.
- [x] The README covers how to run the project, without launch notes or personal checklists.
- [ ] Every public page, image and the resume still load.

## Notes

The site moved into `site/`, and Netlify publishes only that folder. Page addresses did not change. Blocking files one at a time was tried first, but Netlify ignores letter case, so `/readme.md` still opened.
