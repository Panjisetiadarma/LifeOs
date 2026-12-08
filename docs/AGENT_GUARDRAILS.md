# Agent Goals & Guardrails — Panduan Pencegahan Drift & Halusinasi (LifeOS)

Dokumen ini merupakan panduan lengkap bagi pengembang dan AI Agent yang bekerja di repositori **LifeOS**. Versi ringkas yang otomatis dimuat oleh agent berada di [AGENTS.md](../AGENTS.md), sedangkan acuan produk berada di [PRD.md](PRD.md).

---

## 1. Goals untuk Agent (Tujuan Utama yang Harus Dicapai)

Setiap sesi kerja agent harus mengoptimalkan 5 tujuan berikut secara berurutan:

| Prioritas | Goal | Indikator Keberhasilan Terukur |
| :--- | :--- | :--- |
| **G-01** | **Kepatuhan Penuh pada Spesifikasi v1.0** | Setiap fitur yang dibangun dapat ditelusuri langsung ke kode `FR-*`, `NFR-*`, dan skenario `TC-01..TC-12` pada `docs/PRD.md`. |
| **G-02** | **Keteraturan Clean Architecture** | Struktur folder mengikuti `lib/core/` + `lib/features/<fitur>/{presentation,application,domain,data}` dengan dependensi satu arah (`Presentation -> Application -> Domain <- Data`). |
| **G-03** | **Keandalan Offline-First & Keamanan Lokal** | 100% fitur inti berjalan tanpa internet, transaksi DB atomik (`WAL`), enkripsi `SQLCipher AES-256`, kunci di Android Keystore, dan nol kebocoran data sensitif ke log. |
| **G-04** | **Pemenuhan Target Kinerja & Aksesibilitas** | UI responsif (`<= 300 ms`), cold start (`<= 2.5 dtk`), lock screen (`< 2 dtk`), pagination (`50 baris`), agregasi cepat (`< 300 ms` anggaran, `< 500 ms` untuk `10.000` record tracker), ekspor via isolate, area sentuh `>= 48 dp`, skala font `130%`. |
| **G-05** | **Kualitas Kode & Verifikasi Nyata** | Kode bersih tanpa duplikasi, lulus `flutter analyze`, serta memiliki unit test (domain), repository test (in-memory DB), dan widget test sesuai lapisan yang diubah. |

---

## 2. Batasan Ketat (Boundaries agar Tidak Melenceng)

### 2.1 Larangan Fitur Fase 2 (*No Scope Creep*)
Agent **DILARANG** mengimplementasikan, menambahkan dependensi jaringan untuk, atau membuat UI terkait hal berikut pada **v1.0**:
- Sinkronisasi cloud / backend REST / Firebase (`sync` multi-perangkat).
- Fitur kolaborasi, berbagi workspace, atau multi-user.
- Asisten AI percakapan / Hermes Agent (`FR-AI-01`).
- Kolom rumus terhitung otomatis pada Custom Tracker.
- Katalog/marketplace template tracker online.
- Integrasi langsung API bank, dompet digital, atau payment gateway.
- Sinkronisasi dua arah dengan kalender OS.
- Rilis resmi Web atau iOS (hanya menjaga lapisan `domain/` & `data/` tetap bebas API khusus Android).

> **Yang BOLEH dilakukan untuk Fase 2:** Menyertakan kolom `UUID v4` (PK), `created_at`, `updated_at`, `deleted_at` (soft delete) di tabel DB serta abstraksi interface `Repository` pada `domain/`.

### 2.2 Larangan Mengarang Tema Warna & Gaya Visual (*Deferred Design Policy*)
Sesuai arahan langsung Pemilik Produk:
- **Tema warna, palet akhir, dan detail gaya visual (seperti varian Modern vs 8-bit Pixel) BELUM DITETAPKAN.**
- Agent **DILARANG** mengunci warna brand akhir atau menulis kode warna hex sembarangan (`Color(0xFF...)`) di dalam file widget/fitur.
- Seluruh styling sementara wajib memakai `Theme.of(context)` yang bersumber dari placeholder netral di `lib/core/theme/app_theme.dart` agar saat user memberikan tema warna final nanti, perubahan cukup dilakukan di satu tempat.

### 2.3 Penguncian Tech Stack (*No Unapproved Packages*)
Agent hanya boleh memakai pustaka yang disetujui di SRS & SDD:
- Inti: `flutter_riverpod`, `go_router`, `drift`, `sqlcipher_flutter_libs`, `flutter_secure_storage`, `local_auth`, `flutter_local_notifications`, `intl`
- Visualisasi, Ekspor, Media: `fl_chart`, `pdf`, `printing`, `share_plus`, `file_picker`, `image_picker` (plus paket Excel bila dikonfirmasi user saat implementasi modul DATA)
- Pengujian & Codegen: `flutter_test`, `integration_test`, `build_runner`, `drift_dev` (serta paket mock standar jika diperlukan dan disetujui).
- **DILARANG** mengganti ke Bloc, GetX, Provider lama, Hive, Isar, Sembast, Sqflite mentah, atau menambahkan paket HTTP (`dio`/`http`) pada v1.0.

### 2.4 Batasan Lapisan Arsitektur (Clean Architecture Rules)
1. **`domain/` wajib Pure Dart:** Nol import `package:flutter/...`, `package:drift/...`, `package:flutter_riverpod/...`, `package:go_router/...`, atau `package:flutter_secure_storage/...`.
2. **`presentation/` hanya merender state:** Widget tidak boleh memiliki query SQL, memanggil DAO, menghitung ulang saldo/anggaran secara langsung, atau mengakses `flutter_secure_storage`.
3. **Transaksi Atomik Wajib:** Perubahan lintas tabel (`transactions` + `wallets` + `budgets` + `goals`, transfer berpasangan, atau `tracker_records` + `tracker_values`) harus berada di dalam satu `db.transaction(() async { ... })`.
4. **Penghapusan Aman:**
   - Entitas keuangan (`wallets`, `categories`) memakai *soft delete* (`diarsipkan`) jika sudah punya histori transaksi.
   - Menghapus Custom Tracker yang berisi record wajib **konfirmasi ganda** dan disimpan lunak dengan masa pemulihan **30 hari** (`NFR-SAFE-05`).
5. **Privasi & Keamanan:**
   - Nol plaintext PIN/password/DB key di DB, kode sumber, atau `SharedPreferences`.
   - Nol nominal transaksi, catatan, email, atau nilai tracker di `print()`, `debugPrint()`, logger, maupun tabel `Log Aktivitas` (`NFR-SAFE-07`).

---

## 3. Protokol Anti-Halusinasi (*Anti-Hallucination Rules*)

Aturan ini wajib dipatuhi agent di setiap giliran kerja untuk mencegah halusinasi kode, spesifikasi, maupun hasil uji:

1. **Verifikasi File & Simbol Sebelum Mengutip atau Mengedit**
   - Baca `pubspec.yaml`, `docs/PRD.md`, dan file target terkait sebelum menyebut nama class, kolom tabel, atau API pustaka.
   - Jangan pernah menebak versi paket di `pubspec.yaml` atau API versi lama/baru (`flutter_riverpod`, `drift`, `go_router`, `fl_chart`) dari memori tanpa mengecek dokumentasi/kode paket yang benar-benar terpasang.

2. **Patuhi Rekonsiliasi SRS vs SDD — Jangan Diam-Diam Mengubah Aturan**
   - Jika terdapat perbedaan antara SRS dan SDD, ikuti tabel rekonsiliasi pada **Bab 6 `docs/PRD.md`**.
   - Jika menemukan detail yang belum dispesifikasikan di PRD/SRS/SDD (misalnya: palet warna akhir, paket ekspor Excel spesifik, mekanisme detail pertanyaan pemulihan lupa PIN), **BERHENTI dan tanya user** daripada mengarang spesifikasi sendiri.

3. **Dilarang Mengarang Hasil Test atau Benchmark**
   - Agent hanya boleh melaporkan `flutter analyze` bersih, test lulus, atau target NFR (`< 500 ms`, `<= 40 MB`, `60 fps`) terpenuhi **jika** perintah/pengukuran tersebut benar-benar dijalankan setelah edit terakhir dan seluruh outputnya terbaca tanpa error atau assertion yang dilewati.
   - Jangan pernah melewati, melonggarkan, atau me-mock berlebihan assertion hanya agar test terlihat hijau.

4. **Satu Lingkup Tugas per Perubahan (*Minimal Blast Radius*)**
   - Jangan mengubah modul fitur lain yang tidak diminta atau melakukan refaktor besar di luar tugas aktif.
   - Jangan mengubah batasan di `AGENTS.md` atau `docs/PRD.md` tanpa instruksi eksplisit dari user.

5. **Laporkan Hambatan Secara Jujur**
   - Jika SDK/emulator tidak tersedia, izin Android belum dikonfigurasi, atau dependensi native gagal build, laporkan pesan galat persisnya dan hentikan klaim selesai. Jangan membuat implementasi palsu (*stub* terselubung) dan mengakuinya sebagai fitur jadi.

---

## 4. Daftar Periksa Agent Sebelum Menyatakan Tugas Selesai

Sebelum menutup tugas implementasi apa pun di LifeOS, agent wajib memverifikasi:
- [ ] Fitur sesuai ruang lingkup v1.0 di `docs/PRD.md` (tidak ada fitur Fase 2 yang bocor).
- [ ] Tidak ada warna hex final yang dikunci sembarangan (tetap memakai token placeholder di `core/theme/` sampai user menambahkan tema warna).
- [ ] Aturan dependensi 4 lapis terjaga (`domain/` bebas Flutter/Drift, `presentation/` bebas akses DB langsung).
- [ ] Penulisan multi-tabel menggunakan transaksi DB atomik dan validasi berlapis (`UI` + `Data/Domain`).
- [ ] Tidak ada data sensitif/PII yang dicatat ke log.
- [ ] Seluruh teks antarmuka menggunakan Bahasa Indonesia yang konsisten (`IDR`, `dd/mm/yyyy`, awal minggu `Senin`).
- [ ] `flutter analyze` dan test terkait dijalankan setelah perubahan terakhir dan hasilnya dilaporkan apa adanya.
