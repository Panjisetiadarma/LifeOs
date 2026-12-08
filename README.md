# LifeOS

**LifeOS** adalah aplikasi mobile **offline-first** dan **single-user** berbasis Flutter untuk manajemen keseharian dan pengeluaran pribadi dengan fitur unggulan **Custom Tracker** (skema kolom dinamis berbasis pola Entity-Attribute-Value di atas SQLite terenkripsi SQLCipher).

> **Status Proyek:** Setup Awal (Fase 0 — PRD, Agent Guardrails, & Kerangka Clean Architecture).  
> **Catatan:** Tema warna dan gaya visual akhir akan ditambahkan pada tahap berikutnya oleh Pemilik Produk.

---

## Dokumen Utama Proyek

- [Product Requirements Document (PRD)](docs/PRD.md) — Spesifikasi produk v1.0 hasil konsolidasi SRS & SDD beserta rekonsiliasi teknisnya.
- [Agent Goals & Guardrails](docs/AGENT_GUARDRAILS.md) — Tujuan utama, batasan ruang lingkup, dan protokol anti-halusinasi untuk agent/pengembang.
- [AGENTS.md](AGENTS.md) — Aturan kerja otomatis yang dibaca langsung oleh AI coding agent di repositori ini.

---

## Struktur Direktori (`lib/`)

Mengikuti Clean Architecture 4 lapis dengan organisasi berbasis fitur (SDD Bab 2.1 & 2.4):

```text
lib/
├── main.dart                 # Entry point aplikasi
├── app.dart                  # Konfigurasi MaterialApp & routing (placeholder awal)
├── core/
│   ├── theme/                # Design system & token tema (placeholder netral; warna final menyusul)
│   ├── database/             # Koneksi Drift + SQLCipher AES-256, migrasi skema, EAV helpers
│   ├── error/                # Abstraksi Failure & pemetaan galat
│   ├── utils/                # Utilitas format mata uang (IDR), tanggal (dd/mm/yyyy), validasi
│   └── di/                   # Provider global (Riverpod)
└── features/                 # Setiap fitur terpisah menjadi: presentation/, application/, domain/, data/
    ├── auth/                 # Onboarding, PIN 6 digit, biometrik, auto-lock
    ├── dashboard/            # Ringkasan harian & tombol aksi cepat
    ├── finance/              # Transaksi pemasukan/pengeluaran, multi-dompet, transfer, kategori
    ├── budget/               # Anggaran kategori bulanan & BudgetGuard (ambang 80%/100%)
    ├── schedule/             # Jadwal kegiatan sekali/berulang, timetable, kalender
    ├── goal/                 # Target numerik, milestone, kebiasaan & progres otomatis
    ├── tracker/              # Custom Tracker dinamis (builder skema, pengisian, filter, agregasi)
    ├── report/               # Laporan periodik, grafik analitik, & ekspor PDF/CSV/JSON/Excel
    ├── notification/         # Pengingat lokal, ringkasan pagi/malam, mode Jangan Ganggu
    └── settings/             # Profil, preferensi lokal, keamanan, impor/ekspor & backup terenkripsi
```

---

## Perintah Pengembangan Dasar

```bash
flutter analyze
flutter test
```
