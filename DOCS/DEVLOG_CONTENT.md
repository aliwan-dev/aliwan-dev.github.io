# Devlog & Content Bank — Aliwan Dev (`zholab.xyz`)

## Dev Journey Log

### 2026-12-14 — Zero-Plugin SEO & GitHub Actions Pipeline for an Indie Android Portfolio
- **What was built**: Added pure-Liquid `sitemap.xml`, Atom `feed.xml`, dynamic per-app SEO metadata for `/privacy/<slug>/` pages, an SVG brand favicon, URL-synced catalog filtering without page reloads, and a Jekyll 4.3 GitHub Actions deployment workflow.
- **Why it matters**: Google Play requires a clean, indexable Privacy Policy URL for every published app. Hydrating `<title>` and `<meta description>` dynamically from `_apps/*.md` keeps each privacy page distinct for search engines and reviewers while keeping `_privacy/*.md` stubs at 4 lines—with zero custom Ruby plugins.

## Post Hooks & Angles
- **X / Dev Community Hook**: *"Built our indie Android studio site (zholab.xyz) on Jekyll 4.3 with zero plugins: one Markdown file per app automatically powers the homepage catalog, app detail page, devlog cross-links, XML sitemap, Atom feed, and Google Play privacy policy URLs."*
