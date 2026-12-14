# Application Design Document — Aliwan Dev (`zholab.xyz`)

## 1. High Concept & Core Pillars
- **Overview**: Static indie Android developer portfolio, per-app product pages, Google Play compliant per-app Privacy Policy URLs, and engineering devlog hosted on GitHub Pages with canonical URL `https://aliwan-dev.github.io` (currently redirected via `CNAME` to `zholab.xyz`).
- **Target Audience**: Android users discovering Aliwan Dev apps, Google Play reviewers verifying privacy policies and `app-ads.txt`, and developers reading engineering devlogs.
- **Tech Stack**: Jekyll 4.3 (Ruby 3.3 via GitHub Actions), Liquid templates (zero custom plugins), vanilla HTML/CSS/JS, GitHub Pages.
- **Core Pillars**:
  1. Single source of truth in `_apps/*.md`.
  2. Zero external JS/CSS frameworks and zero custom Jekyll plugins.
  3. Built-in SEO (`sitemap.xml`, `feed.xml`, Open Graph, Twitter Cards, canonical URLs).

## 2. Primary User Flows
1. **App Discovery (`/`)**: Visitor lands on Hero -> Stats Strip -> Featured Release -> Filterable App Catalog (`All`, `Games`, `Tools`, URL-synced via `?filter=`) -> Labs/Prototypes -> Latest Devlogs.
2. **App Inspection (`/apps/<slug>/`)**: Specifications table, screenshot slots, feature highlights, permissions/privacy summary, changelog, and linked devlog articles.
3. **Privacy Verification (`/privacy/` & `/privacy/<privacy_slug>/`)**: Dedicated per-app privacy policy URL dynamically hydrated from `site.apps` metadata.
4. **Engineering Devlog (`/devlog/` & `/devlog/<title>/`)**: Filterable list of posts by `app_slug`, with Atom RSS feed at `/feed.xml`.

## 3. Core Modules & Data Models
- **Collections**:
  - `_apps/*.md` → `/apps/:name/` (`slug`, `privacy_slug`, `status`, `category`, `package_id`, `play_url`, `highlights`, `permissions`, `third_party_sdks`, `changelog`).
  - `_privacy/*.md` → `/privacy/:name/` (full custom Markdown privacy policies or 4-line stubs using `layout: privacy-app` and `app_id: <package_id>`, preserving all existing Play Store / Chrome Web Store URLs).
  - `_posts/YYYY-MM-DD-*.md` → `/devlog/:title/` (linked via `app_slug`).
- **SEO & Syndication**: `_includes/head.html`, `sitemap.xml`, `feed.xml`, `robots.txt`, `assets/images/favicon.svg`.
- **Client-Side Interactivity**: `assets/js/main.js` (catalog filtering with `history.replaceState` URL sync, devlog per-app filtering, mobile navigation drawer).
- **CI/CD**: `.github/workflows/jekyll.yml` builds with `bundle exec jekyll build` and deploys via official GitHub Pages Actions.
- **Devlog Draft & Approval Pipeline**: Local-only `_drafts/` queue (gitignored and excluded from Jekyll builds) populated by `auto-project-docs` with `publish_status: "draft"`. Approved drafts are filtered, stripped of internal control fields, moved to `_posts/`, committed selectively, and pushed via `scripts/publish-approved-drafts.ps1` (invoked by `devlog-gh-publisher` skill or automatically on save by `scripts/watch-drafts.ps1`).

## 4. Project Directory Map
```text
/
├── .github/workflows/jekyll.yml   # Jekyll 4.3 GitHub Pages deployment
├── _apps/                         # App catalog & metadata (single source of truth)
├── _includes/                     # head.html (SEO/meta), app-card.html
├── _layouts/                      # default.html, app.html, post.html, privacy-app.html
├── _posts/                        # Devlog articles
├── _privacy/                      # Per-app privacy policy URL stubs
├── _scaffolds/                    # Copy-ready templates for new content
├── assets/                        # css/style.css, js/main.js, images/favicon.svg
├── DOCS/                          # Internal project documentation (excluded from build)
├── _config.yml                    # Site configuration & collections
├── index.html, devlog.html, privacy.md, 404.html
├── sitemap.xml, feed.xml, robots.txt, CNAME, app-ads.txt
```

## 5. Roadmap & Next Milestones
- Optionally mirror Play Store icon and screenshot assets locally under `assets/images/apps/<slug>/` for offline/self-hosted resilience.
- Push `main` branch to GitHub and set GitHub Pages build source to **GitHub Actions**.
- Publish additional devlog articles for newer releases (`Bubble Shooter: Mosaic Pop`, `Brick Breaker Evolution`, `Arrow Run`).
