# Aliwan Dev — zholab.xyz (Jekyll Portfolio)

Static single-page developer portfolio, per-app detail pages, dedicated per-app Privacy Policy URLs (`/privacy/<slug>/`), and engineering devlog (`/devlog/`).

## Menjalankan di Lokal (Windows PowerShell)

```powershell
bundle install
bundle exec jekyll serve --livereload
```

Buka `http://127.0.0.1:4000` di browser.

## Struktur Konten Utama

- `_config.yml` — Identitas studio, tautan Play Store/GitHub/YouTube, email dukungan, dan tech stack.
- `_apps/*.md` — Sumber data utama (*single source of truth*) tiap aplikasi/game.
  - Otomatis mengisi statistik homepage, kartu katalog, halaman detail `/apps/<slug>/`, dan metadata privasi.
- `_privacy/*.md` — Halaman privacy policy per aplikasi/extension dengan `app_id` (package ID) dan URL khusus `/privacy/<slug>/`. Kompatibel 100% dengan GitHub Pages tanpa plugin custom.
- `_posts/YYYY-MM-DD-judul.md` — Artikel devlog yang tertaut ke aplikasi melalui `app_slug`.
- `_scaffolds/` — Template siap salin saat menambah aplikasi, halaman privasi, atau artikel devlog baru.
