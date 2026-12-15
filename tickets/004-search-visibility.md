# 004: Decide search engine visibility

**Type:** chore

## Why

As the site's maintainer, I want to choose when the site appears in search results, so that people find it when it's ready.

## Acceptance criteria

- [ ] Decision made: visible now, or hidden until a chosen point.
- [ ] If hidden, every page has a `noindex` tag and `robots.txt` still lets crawlers read the pages.
- [ ] If hidden, a follow-up ticket exists to remove the tag.

## Notes

The site is currently open to search engines. A crawler has to load a page to see `noindex`, so blocking it in `robots.txt` as well would stop the tag from working.
