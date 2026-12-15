# Portfolio site

Michael Cabrera's portfolio, live at **https://mikey-cabrera.com**.

Plain HTML, CSS and JavaScript. There is no build step and no framework.
Netlify serves the files as they are and redeploys every time you push to `main`.

```
site/                    Everything visitors can open; Netlify publishes only this folder
  index.html             Home: intro, project cards, how I work, contact
  work/bookclub.html     Bookclub venue website (freelance, original Figma mockups)
  404.html               Not-found page (Netlify serves it for any missing URL)
  assets/styles.css      All styles (light and dark via prefers-color-scheme)
  assets/site.js         Shared script (copy email button)
  assets/img/<project>/  Images, one folder per project
  resume.pdf             Linked from the nav on every page; built from resume/
  robots.txt             Open to all crawlers
resume/                  Resume source (HTML) and the script that makes the PDF
project-template.html    Starting point for a new project page
tickets/                 Work board and one file per ticket
CHANGELOG.md             What changed in each version
netlify.toml             Netlify settings: no build, publish site/, headers
package.json             Holds the current version number only (no dependencies)
```

## Preview on your computer

```bash
python -m http.server 8000 --directory site
```

Open http://localhost:8000 and click through every page.

## Hosting

- **GitHub:** [mcabrera9/portfolio-site](https://github.com/mcabrera9/portfolio-site). Work reaches `main` through pull requests.
- **Netlify:** the `mcabrera-portfolio` project deploys `main` on every merge, and each pull request gets its own preview link. Settings are in `netlify.toml`.
- **Domain:** mikey-cabrera.com is registered at GoDaddy, which also runs its DNS. `www` redirects to the bare domain.
- **HTTPS:** Netlify issues and renews the Let's Encrypt certificate.

DNS records that point the domain at Netlify:

| Type  | Name | Value |
|-------|------|-------|
| A     | @    | `75.2.60.5` |
| CNAME | www  | `mcabrera-portfolio.netlify.app` |

Netlify publishes only the `site/` folder. Keep anything visitors shouldn't open outside it.

## Add a new project (for example, Lunali)

1. Copy `project-template.html` to `site/work/<project-slug>.html`, such as `site/work/lunali.html`.
2. Replace every CAPITALISED placeholder. Write real alt text for each image.
3. Put images in `site/assets/img/<project-slug>/`. Resize them to about 1200px wide and save as JPG (photos) or PNG (lettering, UI with flat color).
4. In `site/index.html`, add a card to the `#work` section, newest first. A finished project is a link:

   ```html
   <a class="card" href="work/lunali.html"><span class="label">Side project · Design and code</span><h3>Lunali: find your pattern in the sky</h3><p>One-sentence summary.</p><span class="more">Read the case study →</span></a>
   ```

   A project still in progress uses `<article class="card soon">` with `<span class="status">In progress</span>` instead of a link (Lunali is set up this way now).
5. Add `<link rel="canonical">` and `og:url` for the new page, matching its URL on mikey-cabrera.com.
6. Add a line under `## [Unreleased]` in `CHANGELOG.md`, with a link to the project's ticket.

The nav and footer are repeated in each page. If you change them, change them in every `.html` file (search for `<footer>`).

## Update the resume

1. Edit the text in `resume/resume.html`.
2. Build the PDF. This needs Windows, Microsoft Edge and PowerShell 7:

   ```powershell
   pwsh -File resume/build.ps1
   ```

3. Open `site/resume.pdf` and check that it still fits on one page.

## Track work

Every change starts as a ticket in [`tickets/`](tickets/README.md). The ticket's number goes in the branch name, commits, pull request and changelog, for example `feat/007-lunali-case-study`. The board there shows what's in progress, what's next and what's done.

## Versions and releases

The site uses [Semantic Versioning](https://semver.org/). The current version is in `package.json` and at the top of `CHANGELOG.md`.

- **Major** (2.0.0): a redesign, or a change to the site's structure or URLs.
- **Minor** (1.1.0): a new project or page, or a new section.
- **Patch** (1.0.1): typo fixes, copy edits, image swaps, small style fixes.

Day to day, work on a ticket branch and merge it to `main` through a pull request; Netlify redeploys on each merge. Note each change under `## [Unreleased]` in `CHANGELOG.md`, with a link to its ticket.

To cut a release:

1. In `CHANGELOG.md`, rename `## [Unreleased]` to `## [1.1.0] - YYYY-MM-DD`, add a fresh empty `## [Unreleased]` above it, and update the compare links at the bottom. On the ticket board, replace "Unreleased" with the version.
2. Set the same version in `package.json`.
3. Commit, tag and push:

   ```bash
   git add .
   git commit -m "Release 1.1.0"
   git tag -a v1.1.0 -m "1.1.0"
   git push && git push --tags
   ```

4. Optional: on GitHub, open **Releases → Draft a new release**, choose the tag, and paste the changelog section.

To roll back a bad deploy, open **Deploys** in Netlify, pick an earlier deploy and click **Publish deploy**.

## Check quality after each release

- Chrome DevTools → **Lighthouse** on the home page and one project page. Aim for 95+ on accessibility.
- Tab through every page with the keyboard. Every control should show a focus ring.
- Switch your OS to dark mode and check every page again.
- Open the site on your phone.
