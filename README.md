# Portfolio site

Michael Cabrera's portfolio, live at **https://mikey-cabrera.com**.

Plain HTML, CSS and JavaScript. There is no build step and no framework.
Netlify serves the files as they are and redeploys every time you push to `main`.

```
index.html             Home: intro, project cards, how I work, contact
work/bookclub.html     Bookclub venue website (freelance, original Figma mockups)
work/_template.html    Starting point for a new project page (not linked)
404.html               Not-found page (Netlify serves it for any missing URL)
assets/styles.css      All styles (light and dark via prefers-color-scheme)
assets/site.js         Shared script (copy email button)
assets/img/<project>/  Images, one folder per project
netlify.toml           Netlify settings: no build, publish the root, headers
CHANGELOG.md           What changed in each version
tickets/               Work board and one file per ticket
package.json           Holds the current version number only (no dependencies)
resume.pdf             Linked from the nav on every page
robots.txt
```

## Preview on your computer

```bash
python -m http.server 8000
```

Open http://localhost:8000 and click through every page.

## Before the first push

Done:

- [x] Sims Lifecycle Services case studies removed; no employer examples on the site.
- [x] All `confirm` tags cleared.
- [x] `resume.pdf` added (copied from the Pinterest UX Engineer resume, Nov 2026).

Only you can decide:

- [ ] `resume.pdf` shows your phone number and is tailored to the Pinterest role. Swap in a general version without the phone number if you'd rather not publish it.
- [ ] Your resume describes work at Sims Lifecycle Services. Check you're comfortable with that level of detail being public, or get sign-off.
- [ ] Email on the page (now: plain text with a Copy button) or a contact form instead (Netlify Forms works with plain HTML).
- [ ] Bookclub: you're allowed to show the mockups, and the gig photos (faces are fine) can be used.

## Put it on GitHub

Create an empty repository on GitHub named `portfolio-site` (no README, no .gitignore), then in this folder:

```bash
git init
git add .
git commit -m "Release 1.0.0"
git branch -M main
git remote add origin https://github.com/<your-username>/portfolio-site.git
git push -u origin main
git tag -a v1.0.0 -m "1.0.0"
git push origin v1.0.0
```

## Host it on Netlify

1. In Netlify, choose **Add new site → Import an existing project → GitHub**, and pick `portfolio-site`.
2. Leave **Build command** empty and set **Publish directory** to `.` (the root). `netlify.toml` already says this, so the fields may be filled in for you.
3. Click **Deploy**. The site goes live at a `*.netlify.app` address within a minute.
4. From now on, every push to `main` redeploys automatically. Pull requests get their own preview link.

## Connect mikey-cabrera.com (GoDaddy)

The domain stays registered at GoDaddy. You only point its DNS at Netlify.

1. In Netlify, open the site, go to **Domain management → Add a domain**, enter `mikey-cabrera.com` and confirm. Netlify adds `www.mikey-cabrera.com` too and makes the bare domain the primary, so `www` redirects to `mikey-cabrera.com`.
2. Netlify then shows the DNS records it needs. In GoDaddy, open **My Products → mikey-cabrera.com → DNS** and set:

   | Type  | Name | Value |
   |-------|------|-------|
   | A     | @    | The IP Netlify shows (its load balancer, currently `75.2.60.5`) |
   | CNAME | www  | Your Netlify address, like `your-site-name.netlify.app` |

   Delete any other `A` record on `@` and any GoDaddy "parked" or forwarding setting for the domain, or visitors may land on the GoDaddy parking page.
3. Wait for DNS to update (usually under an hour, up to a day). Netlify shows a check next to each domain when it's working.
4. Netlify issues a free HTTPS certificate (Let's Encrypt) on its own once DNS checks pass. Under **Domain management → HTTPS** you can click **Verify DNS configuration** to speed it up.

If anything differs from these steps, follow what the Netlify dashboard shows: its values are the source of truth.
Netlify docs: [Configure external DNS](https://docs.netlify.com/manage/domains/configure-domains/configure-external-dns/).

## Add a new project (for example, Lunali)

1. Copy `work/_template.html` to `work/<project-slug>.html`, such as `work/lunali.html`.
2. Replace every CAPITALISED placeholder. Write real alt text for each image.
3. Put images in `assets/img/<project-slug>/`. Resize them to about 1200px wide and save as JPG (photos) or PNG (lettering, UI with flat color).
4. In `index.html`, add a card to the `#work` section, newest first. A finished project is a link:

   ```html
   <a class="card" href="work/lunali.html"><span class="label">Side project · Design and code</span><h3>Lunali: find your pattern in the sky</h3><p>One-sentence summary.</p><span class="more">Read the case study →</span></a>
   ```

   A project still in progress uses `<article class="card soon">` with `<span class="status">In progress</span>` instead of a link (Lunali is set up this way now).
5. Add `<link rel="canonical">` and `og:url` for the new page, matching its URL on mikey-cabrera.com.
6. Add a line under `## [Unreleased]` in `CHANGELOG.md`, with a link to the project's ticket.

The nav and footer are repeated in each page. If you change them, change them in every `.html` file (search for `<footer>`).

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
