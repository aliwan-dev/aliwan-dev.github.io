# Changelog

All notable changes to the **Aliwan Dev (`zholab.xyz`)** Jekyll portfolio website are documented in this file.

## [Unreleased] - 2026-12-15

### Changed
- **Homepage Catalog & Portrait Preview (`_apps/audia-online-radio.md`)**: Set `featured: false` on **Audia: Live AM FM Radio Online** so **Carrom Board: Classic Pool** remains the homepage Featured Release card while Audia displays in the **Our Apps & Games** catalog grid. Switched Audia's `cover_screenshot` from landscape `feature-graphic.png` to portrait `/assets/images/apps/audia-online-radio/ss-01-home.png` to match the portrait `.phone-frame` preview container.

## [Unreleased] - 2026-12-14

### Added
- **Full Per-App Privacy Policies (`_privacy/*.md`)**: Migrated all 10 existing Play Store & Chrome Web Store privacy policies (`arrow-run`, `billiards-board`, `brick-breaker-evolution`, `carrompool`, `qr-code-scanner`, `quickdismiss-for-youtube-extension`, `search-query-builder`, `smart-number-match`, `sudoku-lite`, `yarn-pop-bubble-shooter`) with exact URL filenames preserved and `app_id` standardized to Android package IDs (or extension IDs).
- **New Released App (`_apps/arrow-run.md` & `_privacy/arrow-run.md`)**: Added **Arrow Run: Escape Puzzle** (`com.aliwan.arrowrun`, v1.4.8) scraped from the live Google Play developer page, including icon, screenshots, features, and dedicated privacy policy route (`/privacy/arrow-run/`).
- **Live Play Store Production Data**: Configured real Play Store developer URL (`id=6957545511828590812`) in `_config.yml` and official AdMob Publisher ID (`pub-5869781908350516`) in `app-ads.txt`.
- **SVG Brand Favicon**: Added `assets/images/favicon.svg` matching the header brand mark and linked it in `_includes/head.html` with dark `#0b0f14` theme-color metadata.
- **XML Sitemap & Atom Feed**: Added zero-plugin Liquid-generated `sitemap.xml` (covering homepage, devlog, privacy index, `_apps`, `_privacy`, and `_posts`) and `feed.xml` (Atom 1.0 devlog feed) with auto-discovery `<link rel="alternate">` in `_includes/head.html`.
- **Dynamic `robots.txt`**: Added `Sitemap:` directive pointing to `{{ '/sitemap.xml' | absolute_url }}`.
- **Git & CI/CD Setup**: Initialized Git repository on `main`, added `.gitignore` for Jekyll/Bundler/OS artifacts, and added `.github/workflows/jekyll.yml` to build with Jekyll 4.3 (Ruby 3.3) and deploy to GitHub Pages.
- **Local Devlog Draft Queue & Approval-Gated Auto-Publisher**: Added `_scaffolds/devlog-draft-template.md`, `scripts/publish-approved-drafts.ps1` (supports `-ListOnly`, `-Approve`, `-Reject`, `-DryRun`, `-NoPush`, UTF-8 no-BOM front-matter stripping, and targeted `_posts/` git commit & push), and `scripts/watch-drafts.ps1` (local `FileSystemWatcher` for auto-publishing saved drafts marked `publish_status: "approved"`). Excluded `_drafts/` (gitignored, local-only) and `scripts/` from Jekyll builds in `_config.yml`.

### Changed
- **Removed "In Active Development & Labs" Section (`index.html`, `_layouts/default.html`)**: Removed the `#labs` section, "Labs / Beta" filter link, header/footer Labs links, and replaced the "In Development" stat counter with "Zero Forced Ads".
- **Primary Canonical URL & Contact (`_config.yml`)**: Switched `url` and `domain_label` to `https://aliwan-dev.github.io` and `author.email` to `aliwan.dev@gmail.com` while keeping `CNAME` (`zholab.xyz`) for domain-migration resilience across search engines and Play Store links.
- **Privacy Layout & Directory (`_layouts/privacy-app.html`, `privacy.md`, `_includes/head.html`)**: Upgraded layout to render full custom Markdown privacy policies directly while retaining auto-generated fallback for 4-line stubs, resolving linked apps by `package_id` (`app_id`), `privacy_slug`, or `slug`. Added "Other Apps & Browser Extensions" section to `/privacy/` and linked `qr-scanner-batch` → `/privacy/qr-code-scanner/` and `yarn-pop` → `/privacy/yarn-pop-bubble-shooter/` while keeping legacy alias stubs intact.
- **Synced All 7 Published Play Store Apps**: Updated `_apps/carrom-board.md`, `_apps/qr-scanner-batch.md`, `_apps/smart-number-match.md`, `_apps/sudoku-lite.md`, `_apps/brick-breaker-evolution.md`, and `_apps/yarn-pop.md` (promoted from Alpha to Released as **Bubble Shooter: Mosaic Pop**) with verified package IDs, Play Store URLs, versions, release/update dates, descriptions, changelogs, icons, and screenshot URLs.
- **External Image URL Guard (`_includes/head.html`)**: Ensured external `https://` `og:image` and `twitter:image` URLs are emitted directly without prepending `site.url`.
- **SEO Metadata (`_includes/head.html`)**: Dynamically resolves app titles and descriptions for `/privacy/<slug>/` pages from `site.apps`, sets `og:type="article"` and `article:published_time` for devlog posts, adds `og:site_name` and Twitter Card tags, and sanitizes meta values with `strip_html` + `normalize_whitespace`.
- **Filter URL Synchronization (`assets/js/main.js`)**: Homepage category filter clicks now sync `?filter=<category>` via `history.replaceState`, and `[data-nav-filter]` links apply filters and smooth-scroll to `#apps` without full-page reloads when already on the homepage. Mobile menu now closes when clicking any navigation link.
- **Filter Bar Accessibility (`index.html`, `devlog.html`)**: Switched filter containers from `role="tablist"` to `role="group"` with `type="button"` and `aria-pressed` state attributes.
- **Build Exclusions (`_config.yml`)**: Excluded `DOCS`, `vendor`, and `.github` from Jekyll site output.

### Bugs Found / Known Issues
- **Fixed (2026-12-14)**: Replaced placeholder Developer ID (`YOUR_DEV_ID`), placeholder AdMob ID (`pub-0000000000000000`), generic Play Store URLs, and mismatched placeholder package IDs (`qrscanner`, `smartnumbermatch`, `sudokulite`) with live verified Google Play Store data.
- **Fixed (2026-12-14)**: Per-app privacy policy pages (`/privacy/<slug>/`) previously rendered generic site `<title>` and `<meta name="description">` because `_privacy/*.md` stubs lacked explicit front matter titles.
