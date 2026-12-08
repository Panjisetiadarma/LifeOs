# Product Requirements Document (PRD) — LifeOS

> **Status Dokumen:** Draft Setup Awal (v1.0 Baseline)  
> **Sumber Referensi Tunggal:**  
> - `2450081087_PanjiSetiadarma_SRS_LifeOS.pdf` (SRS IEEE 29148-2018)  
> - `2450081087_PanjiSetiadarma_SDD_LifeOS.pdf` (SDD Arsitektur, Basis Data, UML, & Desain Antarmuka)  
> **Pemilik Produk / Penyusun:** Panji Setiadarma (NIM 2450081087 — Teknik Informatika, UNJANI)  
> **Platform Target v1.0:** Android (API 26–34) berbasis Flutter (Offline-First, Single-User)  
> **Catatan Tema Visual:** Token tema warna, tipografi detail, dan aset gaya visual **ditunda** (belum dikunci pada PRD ini) dan akan ditambahkan kemudian oleh Pemilik Produk.

---

## 1. Ringkasan Eksekutif & Visi Produk

### 1.1 Latar Belakang Masalah
Mahasiswa dan pekerja muda saat ini mengelola keseharian mereka menggunakan 3–4 aplikasi terpisah yang tidak saling terhubung: aplikasi pencatat keuangan, kalender bawaan perangkat, spreadsheet untuk rekap, serta catatan/habit tracker terpisah. Pemisahan ini menimbulkan tiga masalah utama:
1. **Data Terfragmentasi:** Pengguna tidak memiliki gambaran utuh kondisi keuangan, jadwal waktu, target, dan kebiasaan dalam satu tampilan.
2. **Formulir Kaku:** Aplikasi pencatat konvensional memiliki skema kolom statis sehingga pengguna tidak bisa menyesuaikan atribut sesuai kebutuhan personal yang terus berkembang.
3. **Risiko Privasi Cloud:** Banyak aplikasi populer menyimpan data finansial dan jadwal pribadi ke peladen pihak ketiga.

### 1.2 Visi & Solusi LifeOS
**LifeOS** adalah aplikasi mobile **offline-first** dan **single-user** berbasis Flutter yang menyatukan pengelolaan keuangan, jadwal, target, pengingat, serta fitur unggulan **Custom Tracker** (tabel dinamis buatan pengguna) ke dalam satu basis data lokal terenkripsi (`SQLite + SQLCipher AES-256`).

Dua pendekatan inti LifeOS:
1. **Konsolidasi Terhubung:** Modul Keuangan (`FIN`), Anggaran (`BUD`), Jadwal (`SCH`), Target (`GOAL`), Custom Tracker (`TRACK`), dan Notifikasi (`NOTIF`) berada dalam satu aplikasi dan saling terhubung (misalnya transaksi keuangan otomatis memperbarui saldo dompet, realisasi anggaran, dan progres target tabungan).
2. **Custom Tracker Dinamis:** Pengguna dapat merancang tabel pencatatan sendiri lengkap dengan definisi kolom, tipe data, validasi, template siap pakai, filter, agregasi, dan grafik tanpa memerlukan migrasi skema kode/tabel.

### 1.3 Target Keberhasilan Produk (Product Goals)
- **Kecepatan Input (< 10 detik):** Aksi berulang (catat transaksi / isi catatan tracker) dapat diselesaikan maksimal **3 ketukan** dari Dashboard (`NFR` / SDD 5.1 & 7.3).
- **Kemudahan Adopsi:** Pengguna baru dapat mencatat transaksi pertama tanpa bantuan dalam waktu **< 3 menit**, memahami aplikasi dalam **< 10 menit**, dan mencapai skor **SUS >= 75**.
- **Kedaulatan & Keamanan Data:** 100% fungsi inti berjalan tanpa internet (mode pesawat) dengan seluruh data tersimpan terenkripsi lokal (`AES-256`), tidak mengirim data ke pihak ketiga pada v1.0.
- **Skalabilitas & Kinerja Lokal:** Mampu menangani hingga **10.000 record tracker** dengan query agregasi `< 500 ms` (anggaran `< 300 ms`), pagination `50 baris/muat`, scrolling `60 fps`, RAM `<= 200 MB`, dan ukuran APK `<= 40 MB`.

---

## 2. Target Pengguna & Persona

LifeOS bersifat **single-user** (satu instalasi melayani satu Pemilik Akun lokal). Untuk kebutuhan desain UX dan pengujian, persona pengguna dibagi sebagai berikut:

| Persona / Segmen | Karakteristik | Masalah Utama | Kebutuhan Prioritas |
| :--- | :--- | :--- | :--- |
| **Persona 1: Mahasiswa Aktif** | Mahasiswa (mis. semester 5), tinggal di kost, uang bulanan tetap dari orang tua, jadwal kuliah padat, mencatat sambil jalan (1 tangan), internet tidak selalu stabil. | Uang bulanan habis tanpa terlacak; jadwal kuliah & olahraga bentrok. | Pencatatan cepat (< 10 dtk), rekap anggaran bulanan, pengingat jadwal kuliah berulang, habit/custom tracker. |
| **Persona 2: Pekerja Muda** | Karyawan tahun pertama, penghasilan tetap, mencatat malam hari, peduli privasi data. | Pengeluaran kecil berulang luput dicatat; target tabungan tidak terpantau. | Kategori rinci & multi-dompet, laporan bulanan (PDF/CSV), target tabungan otomatis, penyimpanan lokal terenkripsi. |
| **Tingkat Pengguna Lanjut** | Terbiasa menyusun struktur data pribadi (spreadsheet-like). | Formulir aplikasi lain terlalu kaku. | Custom Tracker multi-tipe kolom, validasi, filter tersimpan, agregasi, grafik, ekspor data. |

---

## 3. Ruang Lingkup Produk (Scope)

### 3.1 Termasuk dalam Ruang Lingkup v1.0 (MVP / Fase 1)
Delapan area fungsional yang wajib hadir pada rilis v1.0:
1. **`AUTH` — Autentikasi & Keamanan Akses Lokal:** Onboarding, registrasi lokal, PIN 6 digit, autentikasi biometrik, auto-lock, pembukaan DB terenkripsi.
2. **`PROF` / `SETTINGS` — Profil, Preferensi, & Pengaturan:** Identitas pengguna, info akademik opsional, mata uang, format tanggal, awal minggu, ukuran teks, pengelolaan data/keamanan.
3. **`DASH` — Dashboard Ringkasan Harian:** Saldo gabungan, ringkasan pengeluaran & anggaran bulan berjalan, agenda hari ini & besok, hingga 3 target aktif, streak tracker, dan tombol aksi cepat.
4. **`FIN` & `BUD` — Manajemen Keuangan & Anggaran:** CRUD transaksi pemasukan/pengeluaran, lampiran foto struk terkompresi, multi-dompet + transfer antar dompet, kategori & subkategori 1 tingkat, plafon anggaran kategori + peringatan ambang 80% dan 100%, laporan & grafik analitik.
5. **`SCH` — Manajemen Jadwal & Kegiatan Berulang:** Agenda sekali jalan maupun berulang (harian, mingguan pilih hari, bulanan), tampilan harian, kisi waktu mingguan (timetable), kalender bulanan, status (`belum`, `selesai`, `terlewat`, `dibatalkan`), statistik durasi per kategori.
6. **`GOAL` — Manajemen Target & Milestone:** Target bertipe `numerik`, `milestone`, dan `kebiasaan` (streak + kalender konsistensi); progres manual atau otomatis dari modul transaksi/tracker; estimasi laju harian & perkiraan tanggal tercapai.
7. **`TRACK` — Custom Tracker (Fitur Unggulan):** Pembuatan skema tabel dinamis (metadata + pola EAV), template siap pakai, pengisian form dinamis (termasuk salin record terakhir & pengisian cepat), tampilan tabel/kartu/kalender/grafik, filter & pencarian, agregasi otomatis, masa pemulihan hapus 30 hari.
8. **`NOTIF` & `DATA` — Notifikasi Lokal & Portabilitas Data:** Pengingat jadwal/tracker/anggaran/target, ringkasan pagi & malam, mode Jangan Ganggu (DND), riwayat notifikasi, serta ekspor/impor (CSV, JSON, Excel, PDF) dan cadangan lokal otomatis mingguan + pemulihan aman.

### 3.2 Eksplisit di Luar Ruang Lingkup v1.0 (Out-of-Scope / Fase 2)
Fitur-fitur berikut **DILARANG** diimplementasikan pada v1.0 dan ditunda ke fase berikutnya:
- Sinkronisasi cloud & penggunaan multi-perangkat bersamaan (hanya siapkan kolom `UUID`, `created_at`, `updated_at`, `deleted_at` pada lapisan data).
- Kolaborasi, berbagi ruang data, atau multi-pengguna dalam satu ruang data.
- Asisten AI berbasis percakapan / Hermes Agent (`FR-AI-01`).
- Kolom Custom Tracker dengan rumus terhitung otomatis (formula fields).
- Katalog/berbagi skema tracker antar pengguna secara daring.
- Integrasi API bank, dompet digital, atau payment gateway secara langsung.
- Rilis resmi platform iOS dan Web (kode Domain & Data cukup dijaga portabel).
- Sinkronisasi dua arah dengan kalender sistem operasi.

---

## 4. Kebutuhan Fungsional & Alur Produk (v1.0)

### 4.1 `AUTH` & `PROF` — Autentikasi, Keamanan Lokal, & Profil
- **FR-AUTH-01 & FR-AUTH-02 (Onboarding, Kunci Lokal, & Pembukaan DB):**
  - Saat pertama kali dibuka (`/onboarding`), pengguna mengisi nama, mata uang utama (default `IDR`), preferensi awal, serta membuat mekanisme kunci lokal (lihat bagian **6. Rekonsiliasi SRS vs SDD** mengenai penyelarasan kata sandi + PIN 6 digit).
  - Pada pembukaan berikutnya (`/lock`), aplikasi memverifikasi kredensial (PIN 6 digit atau biometrik via `local_auth` / `BiometricPrompt`) sebelum mengambil kunci AES-256 (32 byte) dari Android Keystore (`flutter_secure_storage`) dan membuka `lifeos.db` (SQLCipher).
  - Kegagalan autentikasi berturut-turut sebanyak **5 kali** memicu penguncian sementara (30 detik per SRS / 60 detik per SDD — lihat rekonsiliasi) dan dicatat pada log aktivitas lokal. Biometrik gagal 3 kali langsung fallback ke PIN.
  - **Auto-lock:** Aplikasi mengunci otomatis saat kembali dari latar belakang melewati batas waktu tidak aktif (pilihan: 1, 5, atau 15 menit) dan melepas kunci DB dari memori.
- **FR-PROF-01 (Profil & Preferensi):**
  - Mengubah nama, surel, foto profil, serta atribut akademik opsional (`program_studi`, `semester` 1–14).
  - Mengatur mata uang utama (default `IDR`, tanpa konversi kurs otomatis), format tanggal (`dd/mm/yyyy`), awal minggu (`Senin`), tema (`Terang` / `Gelap` / `Sistem`), dan skala teks. Perubahan berlaku langsung tanpa restart.

### 4.2 `DASH` — Dashboard Ringkasan Harian (`/dashboard`)
- Menampilkan:
  1. **Kartu Saldo & Anggaran:** Total saldo gabungan seluruh dompet aktif, pemasukan & pengeluaran bulan berjalan, sisa anggaran, persentase pemakaian (cincin progres), serta grafik mini tren 7 hari.
  2. **Kartu Jadwal:** Agenda hari ini dan besok (hingga 2–3 agenda terdekat), diurutkan waktu mulai, dengan penanda agenda lewat.
  3. **Kartu Target Aktif:** Maksimal 3 target aktif beserta bilah progres, nilai tercapai, dan sisa hari menuju tenggat.
  4. **Kartu Streak Tracker:** Tracker paling sering digunakan beserta streak & status pengisian hari ini.
- Menyediakan **tombol aksi cepat (FAB)** untuk catat pengeluaran, tambah jadwal, atau isi tracker dalam `<= 3 ketukan`.
- Pengguna dapat menyusun urutan kartu atau menyembunyikan kartu yang tidak diperlukan. Menyediakan *empty state* + CTA untuk pengguna baru.

### 4.3 `FIN` & `BUD` — Keuangan, Multi-Dompet, Anggaran, & Analitik
- **FR-FIN-01 (Transaksi Pengeluaran & Pemasukan — `/finance`, `/finance/form`):**
  - Atribut: jenis (`pengeluaran`, `pemasukan`, `transfer_keluar`, `transfer_masuk`), nominal (`> 0`), kategori, dompet, tanggal (`<= hari ini + 1 hari` per SRS, tidak boleh tanggal masa depan berlebih), catatan opsional (maks 200/255 karakter), dan lampiran foto struk (kamera/galeri, dikompresi otomatis, disimpan di folder aplikasi dengan nama teracak).
  - Penyimpanan berjalan dalam **1 transaksi DB atomik**: simpan transaksi + perbarui saldo dompet + hitung ulang realisasi anggaran + perbarui progres target terkait.
  - Menampilkan konfirmasi singkat disertai **tombol Urungkan (Undo)** dan mendukung edit/hapus transaksi dengan penyesuaian ulang otomatis.
  - Daftar dikelompokkan per tanggal dengan filter rentang tanggal, dompet, dan pencarian catatan.
- **FR-FIN-02 (Kategori & Anggaran Bulanan — `/budget`):**
  - Kategori bawaan (Makanan, Transportasi, Pendidikan, Kesehatan, Hiburan, Tagihan, dll.) yang dapat ditambah dengan nama, ikon, warna, jenis, serta **subkategori 1 tingkat**. Kategori yang sudah memiliki transaksi tidak dapat dihapus keras (gunakan soft delete / arsip).
  - Penetapan plafon anggaran per kategori/periode (mendukung opsi berulang tiap bulan dan salin anggaran bulan sebelumnya).
  - **BudgetGuard:** Menghitung realisasi di sisi DB (`SUM(nominal)`), menentukan status aman (`< 80%`), mendekati batas (`>= 80%`), atau terlampaui (`>= 100%`), serta memicu notifikasi peringatan sekali per ambang (`status_peringatan` / `status_ambang`).
- **FR-FIN-03 (Multi-Dompet & Transfer Antar Dompet):**
  - Dompet bertipe `tunai`, `bank`, atau `e-wallet` (`dompet_digital`) dengan `saldo_awal`, penanda warna/ikon, dan flag `diarsipkan` (soft delete).
  - Saldo berjalan = `saldo_awal + pemasukan + transfer_masuk - pengeluaran - transfer_keluar`.
  - Transfer membuat 2 entri berpasangan (`transfer_keluar` & `transfer_masuk` dengan `id_pasangan`) dalam satu transaksi atomik sehingga total kekayaan tetap konsisten. Menolak transfer melebihi saldo asal kecuali opsi saldo minus diaktifkan secara sadar.
- **FR-FIN-04 (Laporan & Analitik Keuangan — `/report`):**
  - Filter periode: Minggu ini, Bulan ini, 3 Bulan terakhir, atau rentang khusus.
  - Menampilkan pemasukan, pengeluaran, selisih, rasio tabungan, proyeksi akhir bulan, grafik lingkaran komposisi kategori, grafik batang harian, grafik garis tren 6 bulan, 5 transaksi terbesar, dan tabel realisasi anggaran (tap kategori untuk drill-down transaksi).
  - Ekspor periode terpilih ke PDF atau CSV pada background isolate (`compute`).

### 4.4 `SCH` — Manajemen Jadwal & Kegiatan Berulang (`/schedule`)
- **FR-SCH-01:**
  - Atribut: judul, kategori (`kuliah`, `tugas`, `ujian`, `olahraga`, `kerja`, `pribadi`), tanggal & waktu mulai, durasi (`>= 1 menit`, validasi selesai > mulai), lokasi opsional, catatan, prioritas (`rendah`, `sedang`, `tinggi`), pengingat sebelum mulai (`15`, `30`, atau `60` menit).
  - Pola pengulangan: `sekali`/`tidak_berulang`, `harian`, `mingguan` (pilihan daftar hari, mis. Senin & Rabu), `bulanan`, dengan tanggal berakhir opsional dan pengelompokan `id_rangkaian`.
  - Mengubah/menghapus kemunculan berulang menanyakan pilihan: *hanya kejadian ini* atau *seluruh rangkaian*.
  - Tampilan: Mode **Harian**, **Kisi Waktu Mingguan (Timetable)** (geser horizontal pindah minggu, mendeteksi tumpang tindih), dan **Kalender Bulanan** (titik penanda agenda).
  - Status: `belum`/`aktif`, `selesai`, `terlewat`, `dibatalkan`, serta statistik rekap durasi kegiatan per kategori di akhir bulan.

### 4.5 `GOAL` — Manajemen Target & Milestone (`/goal`)
- **FR-GOAL-01:**
  - Kategori target: `keuangan`, `akademik`, `kesehatan`, `pribadi`.
  - Tiga tipe target:
    1. **Numerik:** nilai awal, nilai target, satuan (rupiah, buku, jam, kali/minggu, dll.).
    2. **Milestone:** daftar tahapan bercentang beserta nilai/status dan tanggal selesai.
    3. **Kebiasaan:** pencatatan streak harian & kalender konsistensi.
  - Sumber progres: **Manual** atau **Otomatis** (akumulasi transaksi kategori tertentu atau agregasi kolom numerik Custom Tracker).
  - Perhitungan otomatis: `% capaian`, `sisa nilai`, `laju harian dibutuhkan`, dan `perkiraan tanggal tercapai`.
  - Otomatis menandai `tercapai` (menampilkan selebrasi singkat) atau `terlewat` saat tenggat terlewati, serta memberi pengingat jika mendekati tenggat namun capaian `< 50%`.

### 4.6 `TRACK` — Custom Tracker (`/tracker`, `/tracker/builder`, `/tracker/:id`)
- **FR-TRK-01 (Builder Skema Kolom Dinamis):**
  - Identitas tracker: nama (maks 80), deskripsi, ikon, warna, satuan utama opsional, frekuensi (`harian` atau `bebas`), jenis tampilan bawaan (`tabel`/`daftar`, `kartu`, `kalender`, `grafik`), dan asal template (`dari_template`).
  - Penambahan kolom dinamis dengan validasi: minimal 1 kolom dan nama/label kolom unik dalam satu tracker.
  - Properti per kolom: tipe kolom (lihat bagian 6 untuk pemetaan 11 vs 14 tipe data), `wajib`/opsional, `nilai_default`, `opsi` (JSON untuk dropdown/multi-pilihan beserta warna penanda), `nilai_minimum`/`nilai_maksimum` (untuk numerik), `satuan`, `teks_bantuan`, `pesan_kesalahan`, dan `urutan` (reorder via drag-and-drop, duplikasi, atau hapus dengan konfirmasi jika sudah ada record).
  - Menyediakan **template siap pakai**: Olahraga Harian, Minum Air, Waktu Tidur, Bacaan, Belajar, Suasana Hati, dan Berat Badan.
- **FR-TRK-02 (Pengisian & Pengelolaan Record):**
  - Formulir dibangun dinamis dari metadata `tracker_fields` sesuai tipe & urutan.
  - Mendukung penandaan kolom wajib, validasi rentang/format sesuai tipe, penyegaran nilai bawaan, **tombol Salin Record Terakhir**, dan mode pengisian cepat harian.
  - Mendukung edit, hapus (dengan konfirmasi), serta multi-pilih (batch delete / batch export).
  - Penghapusan seluruh tracker yang masih memiliki record memerlukan **konfirmasi ganda** dan menyediakan **masa pemulihan 30 hari** (soft delete via `deleted_at`/`diarsipkan`) sebelum dihapus permanen (`NFR-SAFE-05`).
- **FR-TRK-03 (Tampilan, Filter, Agregasi, & Grafik):**
  - Mode tampilan: **Tabel** (dengan sembunyikan kolom sementara), **Kartu** (untuk banyak teks), **Kalender** (jika memiliki kolom tanggal), dan **Grafik** (tren numerik per hari/minggu/bulan & distribusi kolom pilihan).
  - Sortir multi-kolom, filter rentang tanggal / nilai kategori / rentang angka, pencarian teks lintas kolom, serta **Simpan Tampilan/Filter**.
  - Agregasi otomatis (dihitung via query SQLite pada `tracker_values`): `COUNT` (jumlah record), `SUM` (total), `AVG` (rata-rata), `MIN`, `MAX`, dan `% keterisian`.

### 4.7 `NOTIF` & `DATA` — Notifikasi Lokal & Ekspor/Impor/Backup
- **FR-NOTIF-01 (Notifikasi & Pengingat):**
  - Menggunakan `flutter_local_notifications` dengan `AlarmManager` mode `exact-allow-while-idle` (Android). ID notifikasi dikaitkan ke `referensi_id` agar tidak duplikat.
  - Jenis pengingat: Jadwal (15/30/60 menit sebelum mulai), Pengingat pengisian tracker per jam pilihan (plus pengingat kedua jika belum diisi), Ambang anggaran (80% & 100%), Tenggat target (< 50%), serta Ringkasan Pagi (agenda + sisa anggaran) dan Ringkasan Malam (capaian tracker + pengeluaran hari ini).
  - **Mode Jangan Ganggu (DND):** Menunda notifikasi non-kritis (anggaran/target) sampai rentang DND berakhir dan menggabungkannya sebagai ringkasan; pengingat jadwal kritis yang akan berlangsung tetap diterbitkan.
  - Riwayat notifikasi tersimpan di DB (`notifications`) dan mendukung toggle per modul. Jika izin `POST_NOTIFICATIONS` belum aktif, tampilkan penjelasan manfaat dan tautan ke pengaturan OS tanpa memaksa.
- **FR-DATA-01 (Ekspor, Impor, & Pencadangan):**
  - Cakupan ekspor: 1 tracker, 1 modul, atau seluruh data aplikasi.
  - Format ekspor: **CSV** (tabular), **JSON** (struktur lengkap termasuk skema tracker), **Excel** (SRS 1.3 & 5.2 Tracker), dan **PDF** (laporan siap cetak). Penamaan standar: `lifeos_<modul>_<tanggal>.<ekstensi>`. Disimpan via Storage Access Framework (`file_picker`) atau dibagikan via OS Share Sheet (`share_plus`).
  - Proses ekspor/render dijalankan pada **background isolate (`compute`)** agar UI tetap 60 fps (`NFR-PERF-07`, `NFR-PERF-08`).
  - **Impor:** CSV atau JSON dengan pemetaan kolom terpandu & pratinjau sebelum komit.
  - **Backup & Restore:** Cadangan terenkripsi otomatis mingguan (menyimpan 3 versi terakhir) + cadangan manual. Sebelum pemulihan berjalan, sistem **wajib membuat cadangan kondisi saat ini** terlebih dahulu (`NFR-SAFE-06`) dan memvalidasi versi skema (otomatis migrasi jika berkas berasal dari versi skema lebih lama).

---

## 5. Spesifikasi Arsitektur & Model Data Ringkas (dari SDD)

### 5.1 Arsitektur & Struktur Paket (`lib/`)
Clean Architecture berlapis dengan organisasi **feature-based** (`SDD 2.1`, `2.4`, `2.5`):
- **Aturan Ketergantungan Searah:** `Presentation` -> `Application` -> `Domain` <- `Data`.
  - **Domain Layer:** Dart murni. Memuat entitas imutable dan abstract repository contracts (`*Repository`, `EavRepository<T>`). **Dilarang** mengimpor `flutter`, `drift`, atau `flutter_secure_storage`.
  - **Application Layer:** Riverpod `AsyncNotifier` / controllers & services (`AuthController`, `TransactionController`, `BudgetGuard`, `ScheduleController`, `GoalController`, `TrackerController`, `ReportService`, `NotificationService`). Membungkus hasil dalam `AsyncValue` menggunakan `AsyncValue.guard`.
  - **Data Layer:** Implementasi repository, Drift DAOs & query builders, `EavMapper`, `MigrationStrategy`, `flutter_secure_storage`, `FileService`, `LocalNotifications`. Operasi lintas-tabel wajib dalam satu `transaction()` atomik.
  - **Presentation Layer:** Widget Material 3 dan screens. **Dilarang** menyimpan logika bisnis atau memanggil DB/DAO langsung.

### 5.2 Model Basis Data Hibrida (`lifeos.db` — Drift + SQLCipher AES-256)
- **Mode:** WAL (`PRAGMA journal_mode = WAL`), `PRAGMA foreign_keys = ON`.
- **Tabel Relasional Tetap (9 tabel):** `users`, `wallets`, `categories`, `transactions`, `budgets`, `schedules`, `goals`, `notifications`, `app_settings`.
- **Tabel Custom Tracker Pola EAV (4 tabel):** `trackers`, `tracker_fields`, `tracker_records`, `tracker_values` (dengan `ON DELETE CASCADE` untuk turunan tracker).
- **8 Indeks Kinerja (`SDD 3.5`):** `idx_trx_tanggal`, `idx_trx_kategori`, `idx_budget_periode`, `idx_sched_mulai`, `idx_rec_tracker`, `idx_val_pair`, `idx_val_field`, `idx_notif_jadwal`.
- **Kesiapan Sinkronisasi Fase 2 (`SDD 2.6`):** Setiap entitas inti memakai Primary Key `UUID v4` (`TEXT`) dan menyertakan kolom jejak `created_at`, `updated_at`, serta `deleted_at` (soft delete).

### 5.3 Peta Rute Navigasi (`go_router` — `SDD 5.10`)
13 rute utama:
- `/onboarding` | `/lock` | `/dashboard` (tab 1)
- `/finance` (tab 2) | `/finance/form` | `/budget` | `/report`
- `/schedule` (tab 3)
- `/tracker` (tab 4) | `/tracker/builder` | `/tracker/:id`
- `/goal` (tab 5)
- `/settings` (akses dari bilah atas)

---

## 6. Rekonsiliasi Perbedaan SRS vs SDD (Keputusan Teknis Awal)

Selama analisis lintas dokumen, ditemukan beberapa perbedaan detail antara **SRS** dan **SDD**. Tabel berikut mengunci aturan acuan untuk pengembangan agar agent tidak bingung atau berhalusinasi:

| Topik | Spesifikasi di SRS | Spesifikasi di SDD | Keputusan Baseline PRD v1.0 |
| :--- | :--- | :--- | :--- |
| **Kredensial & Kriptografi Auth** | Email + Kata sandi (Argon2id + salt) + pertanyaan pemulihan + opsional PIN 6 digit (`FR-AUTH-01`). | Onboarding Nama + PIN 6 digit (PBKDF2-SHA256, 100k iterasi + salt acak) + opsional email pemulihan & biometrik (`SDD 3.4.1`, `4.2`, `4.5`, `6.4`). | **Ikuti SDD untuk alur lock/DB key** (PIN 6 digit + PBKDF2-SHA256 100k iter untuk membuka DB via Android Keystore); email/pertanyaan pemulihan & reset lokal tetap disediakan pada modul `auth` sesuai SRS. |
| **Durasi Lockout & Default Auto-Lock** | Salah 5x -> tunda **30 detik**. Default auto-lock **1 menit** (`1/5/15` menit). | Salah 5x -> kunci sementara **60 detik** (`4.2`, `TC-02`). Default auto-lock **5 menit** (`3.4.13`). | Gunakan **60 detik** lockout (lebih aman, sesuai `TC-02`) dan opsi auto-lock **`1 / 5 / 15 menit`** (default 1 atau 5 menit — dikonfirmasi di `app_settings`). |
| **Tipe Kolom Custom Tracker** | **14 tipe:** `teks_pendek`, `teks_panjang`, `bilangan_bulat`, `desimal`, `mata_uang`, `tanggal`, `waktu`, `durasi`, `pilihan_tunggal`, `pilihan_ganda`, `kotak_centang`, `skala`, `persentase`, `foto`. | **11 tipe:** `teks`, `angka`, `mata uang`, `tanggal`, `dropdown`, `multi-pilihan`, `centang`, `rating`, `persentase`, `foto`, `tautan`. | **Dukung superset terpetakan** pada EAV mapper: minimal seluruh 14 tipe SRS + `tautan` (atau pemetaan sub-varian `teks`/`angka` pada layer UI), menggunakan 5 kolom penyimpanan fisik EAV (`nilai_teks`, `nilai_angka`, `nilai_tanggal`, `nilai_berkas`, `nilai_bool` + dukungan JSON array di `nilai_teks`/`nilai_json` untuk multi-pilihan). |
| **Penamaan Tabel & Kolom DB** | Bahasa Indonesia (`id_pengguna`, `dompet`, `saldo_awal`, tabel `Milestone` terpisah, `Log Aktivitas`). | Konvensi tabel `users`, `wallets`, `categories`, `transactions`, `budgets`, `schedules`, `goals`, `trackers`, `tracker_fields`, `tracker_records`, `tracker_values`, `notifications`, `app_settings` (`milestone` JSON di `goals`). | **Ikuti skema tabel SDD Bab 3.4** sebagai skema fisik Drift + tambahkan `deleted_at` (SDD 2.6), dukungan `transfer_keluar`/`transfer_masuk` + `id_pasangan` pada `transactions` (`FR-FIN-03`), serta tabel/log aktivitas non-sensitif (`NFR-SAFE-07`). |
| **Target Skala Uji & Cold Start** | Cold start `<= 2.5 dtk`, tracker `10.000` record `< 500 ms`, ekspor `5.000` CSV `< 5 dtk`. | Layar kunci `< 2 dtk`, lancar `1.000` record (dan ribuan baris), agregat `< 300 ms`. | Gunakan target **terketat** sebagai SLA kualitas: layar kunci `< 2.0 dtk`, cold start `<= 2.5 dtk`, agregat anggaran `< 300 ms`, tracker `10.000` record `< 500 ms`. |
| **Tema Warna & Gaya Visual** | Mode terang/gelap + gaya Modern & 8-bit Pixel (`SRS 6.1`). | Design system Material 3 + contoh token warna indigo `#4F46E5` (`SDD 5.1`). | **DITUNDA (Deferred).** Warna, tipografi spesifik, dan varian gaya visual menunggu input lanjutan dari user. Gunakan `core/theme/` abstrak dengan placeholder netral sementara. |

---

## 7. Kebutuhan Non-Fungsional & Kriteria Penerimaan Rilis

### 7.1 Target Kinerja (`NFR-PERF-01` – `08`)
- `NFR-PERF-01`: Respon UI lokal `<= 300 ms` (RAM 4 GB).
- `NFR-PERF-02`: Cold start hingga dashboard siap `<= 2.5 detik` (layar kunci `< 2 detik`).
- `NFR-PERF-03`: Agregasi tracker `10.000` record `< 500 ms`; pagination `50 baris/muat`.
- `NFR-PERF-04`: Scrolling `60 fps` pada perangkat kelas menengah.
- `NFR-PERF-05`: RAM `<= 200 MB` normal; konsumsi baterai `<= 3%/jam` aktif.
- `NFR-PERF-06`: APK `<= 40 MB`; waktu instalasi `<= 30 detik`.
- `NFR-PERF-07`: Ekspor `5.000` record CSV `< 5 detik` di luar UI thread.
- `NFR-PERF-08`: Render laporan PDF 10 halaman `< 8 detik` di background isolate.

### 7.2 Keamanan & Keselamatan Data (`NFR-SAFE-01` – `10`)
- Transaksi DB atomik + mode WAL (`NFR-SAFE-01`), validasi ganda di UI dan repository/DB (`NFR-SAFE-09`).
- Enkripsi full DB dengan SQLCipher AES-256; kunci hanya di `flutter_secure_storage` / Android Keystore (`NFR-SAFE-02`).
- PIN/password hanya disimpan sebagai hash salted; nilai data pribadi (nominal, catatan) **dilarang** masuk log error/aktivitas (`NFR-SAFE-03`, `NFR-SAFE-07`).
- Tidak mengirim data ke pihak ketiga pada v1.0 (`NFR-SAFE-08`).
- Konfirmasi ganda + masa pemulihan 30 hari saat hapus tracker berisi record (`NFR-SAFE-05`); backup otomatis sebelum restore & sebelum migrasi skema (`NFR-SAFE-06`, `NFR-SAFE-10`).

### 7.3 Skenario Uji Kritis Wajib Lulus (`TC-01` – `TC-12` — `SDD 7.2`)
1. `TC-01`: Pembuatan PIN pertama kali & pembentukan `lifeos.db` terenkripsi.
2. `TC-02`: Kegagalan autentikasi 5x berulang -> lockout sementara, data tetap terkunci.
3. `TC-03`: Pencatatan transaksi valid -> saldo & daftar diperbarui atomik.
4. `TC-04`: Validasi transaksi tidak valid (nominal 0 / tanpa kategori) -> ditolak & disorot.
5. `TC-05`: Ambang anggaran 80% -> status `hampir habis` + notifikasi terjadwal.
6. `TC-06`: Ambang anggaran 100% -> status `terlampaui` + peringatan layar anggaran.
7. `TC-07`: Agenda berulang mingguan + pengingat 15 menit.
8. `TC-08`: Pembuatan Custom Tracker dinamis (4 tipe kolom) + form ter-generate otomatis.
9. `TC-09`: Validasi kolom wajib pada form Custom Tracker.
10. `TC-10`: Perhitungan agregat tracker (`count`, `sum`, `avg`, `min`, `max`).
11. `TC-11`: Ekspor laporan bulanan keuangan ke PDF & CSV.
12. `TC-12`: Cadangan terenkripsi dan pemulihan data kembali utuh.

---

## 8. Roadmap Tahapan Rilis

| Fase | Lingkup Modul | Status |
| :--- | :--- | :--- |
| **Fase 0 — Setup & Foundation** | PRD, Agent Guardrails, Struktur Clean Architecture, Drift + SQLCipher Core, DI & Router skeleton, Placeholder Theme. | **Sedang Disiapkan** |
| **Fase 1 — MVP (v1.0)** | `auth`, `dashboard`, `finance`, `budget`, `schedule`, `goal`, `tracker`, `notification`, `report` (PDF/CSV/JSON/Excel), `settings` (Backup/Restore/Security), Unit/Widget/Integration Tests (`TC-01`..`TC-12`). | Rencana Implementasi Utama |
| **Fase 2 — Ekspansi (Di Luar v1.0)** | Hermes Agent AI Chat (`FR-AI-01`), Cloud Sync (Outbox pattern), Formula columns pada Tracker, Online Tracker Sharing, Integrasi Bank/Kalender OS, Rilis iOS/Web. | Ditunda (Out-of-Scope v1.0) |
