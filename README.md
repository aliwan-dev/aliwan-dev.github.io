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
- `_privacy/*.md` — Stub 4 baris untuk menghasilkan URL privasi khusus per aplikasi (contoh: `/privacy/carrompool/`). Kompatibel 100% dengan GitHub Pages tanpa plugin custom.
- `_posts/YYYY-MM-DD-judul.md` — Artikel devlog yang tertaut ke aplikasi melalui `app_slug`.
- `_scaffolds/` — Template siap salin saat menambah aplikasi, halaman privasi, atau artikel devlog baru.

## Menambah Aplikasi Baru

1. Salin `_scaffolds/app-template.md` ke `_apps/<slug>.md` dan lengkapi metadata-nya.
2. Salin `_scaffolds/privacy-template.md` ke `_privacy/<privacy_slug>.md` dan isi `app_slug: <privacy_slug>`.
3. Simpan ikon (`128x128` px PNG/WebP) dan screenshot (`360x640` px WebP) di `assets/images/apps/<slug>/`, lalu masukkan path-nya di front matter `_apps/<slug>.md`.

## Sebelum Deploy ke Produksi

- Ganti `YOUR_DEV_ID` dan email dukungan di `_config.yml`.
- Perbarui Publisher ID AdMob di `app-ads.txt`.
- Perbarui `play_url` masing-masing aplikasi di `_apps/*.md`.
