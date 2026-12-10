# Project Status — Wildlife Rescue Park

| Field | Isi |
|---|---|
| Dokumen | `reports/PROJECT_STATUS.md` |
| Versi | 0.4.0 |
| Status | PROPOSED |
| Tanggal | 2026-12-10 |
| Penanggung jawab | Claude Assistant Manager |
| Persetujuan | Laporan status; tidak memerlukan persetujuan isi, tetapi direview Project Owner |
| Terkait | [`../docs/PROJECT_DOCUMENTATION_WORKFLOW.md`](../docs/PROJECT_DOCUMENTATION_WORKFLOW.md), [Project Bible 03 §10–§12](../docs/project-bible/03_INITIAL_PRODUCT_BASELINE.md) |

## 1. Ringkasan

Wildlife Rescue Park masih di tahap persiapan. Project Bible v1.0 sudah ada di repo; analisis, riset, dan rekomendasi keputusan sudah disusun tim Claude sampai versi 0.3 tetapi belum masuk repo. Belum ada production coding dan belum ada spike yang dijalankan di Roblox Studio. Semua fitur Stage A masih PROPOSED, dan semua open decision masih terbuka. Sejak 2026-12-10, ChatGPT memegang mandat Product Director (DR-011) untuk mengambil sebagian besar keputusan.

## 2. Repository

| Hal | Kondisi per 2026-12-10 |
|---|---|
| Visibilitas | Publik |
| Commit terakhir di `main` | `04f428963c080b32f00a4085542d5f4fecc42c96` (merge PR #2, migrasi Fase 1, 2026-12-10 12:51 WIB) |
| Branch protection `main` | Belum aktif |
| Pull request | PR #1 (Fase 0) dan PR #2 (Fase 1) sudah di-merge oleh Project Owner. PR governance (DR-011 sampai DR-013, status Project Bible, penunjuk per file) dan PR Fase 2 terbuka untuk review ChatGPT. PR #3 sudah tercakup di PR governance |
| Struktur | Project Bible berada di `docs/project-bible/` sejak PR #2; folder lama hanya berisi indeks `MOVED.md` dan file penunjuk per path lama. Rencana migrasi ada di [`PROJECT_DOCUMENTATION_WORKFLOW.md`](../docs/PROJECT_DOCUMENTATION_WORKFLOW.md) |

### Status migrasi dokumentasi

| Fase | Isi | Status |
|---|---|---|
| 0 | README root, dokumen workflow, laporan status | Selesai (PR #1 di-merge) |
| 1 | Memindahkan Project Bible ke `docs/project-bible/`, memperbaiki path, penunjuk di lokasi lama | Selesai (PR #2 di-merge) |
| 2 | Memasukkan dokumen kerja Claude v0.3 ke repo | PR terbuka, menunggu review ChatGPT |
| 3 | Data terstruktur di `data/` | Belum dimulai |
| 4 | Kode di `src/` | Belum dimulai |

## 3. Dokumen

### Dokumen resmi di repo

| Dokumen | Versi | Status tertulis |
|---|---|---|
| Project Bible README | 1.1.0 | APPROVED |
| 00 Master Project Vision | 1.0.1 | APPROVED |
| 01 Project Bible and Rules | 2.0.0 | APPROVED (selaras DR-011, memuat UNDER_REVIEW sesuai DR-012) |
| 02 AI Team Collaboration Protocol | 2.0.0 | APPROVED (selaras DR-011) |
| 03 Initial Product Baseline | 1.0.0 | MIXED (status per baris tidak diubah) |
| 04 Decision Log | 1.2.0 | APPROVED; DR-001 sampai DR-013 |
| 05 First Handoff to Claude | 1.0.0 | DEPRECATED, disimpan sebagai arsip |

Status di atas berlaku setelah PR governance di-merge (DR-013). Dokumen workflow di `docs/` tetap PROPOSED sampai pembaruannya selesai direview.

### Dokumen kerja tim Claude (Fase 2)

Dokumen ini sebelumnya hanya tersimpan sebagai artifact Claude milik Project Owner. PR Fase 2 memasukkannya ke repo dengan status tetap PROPOSED.

| Dokumen | Versi | Status | Lokasi di repo (PR Fase 2) |
|---|---|---|---|
| Onboarding Report | 0.1.0 | PROPOSED; sudah direview PO dan ChatGPT pada putaran onboarding | `reports/onboarding/ONBOARDING_REPORT.md` |
| Technical Discovery Report | 0.3.1 | PROPOSED | `reports/discovery/TECHNICAL_DISCOVERY_REPORT.md` |
| Product Decision Pack | 0.3.1 | PROPOSED | `docs/product-decisions/PRODUCT_DECISION_PACK.md` |
| Stage A Feature Registry | 0.3.1 | PROPOSED; semua fitur tetap PROPOSED | `docs/product-decisions/STAGE_A_FEATURE_REGISTRY.xlsx` + CSV |
| Biological Research Report | 0.3.1 | PROPOSED | `docs/research/BIOLOGICAL_RESEARCH_REPORT.md` |

## 4. Open decisions (03 §12)

| ID | Keputusan | Status | Rekomendasi tim (bukan keputusan) |
|---|---|---|---|
| OD-01 | Judul final dan identitas brand | TERBUKA | — |
| OD-02 | Model dunia pemain | TERBUKA | Stage A: satu pemilik suaka per server, persistensi per ownerId, tanpa kunjungan; jangka panjang Hub + Private Sanctuary Instance |
| OD-03 | Batas peta pertama dan subhabitat | TERBUKA | — |
| OD-04 | Empat spesies MVP | TERBUKA | — |
| OD-05 | Cara mendapatkan satwa | TERBUKA | Stage A memakai transfer dari pusat rehabilitasi; RESCUE-001 hanya bila PO memasukkannya |
| OD-06 | Model penempatan bangunan | TERBUKA | Hybrid: socket untuk struktur, permukaan alami untuk vegetasi |
| OD-07 | Kapasitas server dan persistensi | TERBUKA | Sebagian tercakup rincian OD-02 |
| OD-08 | Ekonomi, progresi, katalog monetisasi | TERBUKA | — |
| OD-09 | Workflow teknis | TERBUKA | Rojo partially managed |
| OD-10 | Pipeline animasi dan standar rig | TERBUKA | Bertahap; pemilik experience diputuskan sebelum produksi final animasi |

## 5. Feature registry Stage A (v0.3)

18 fitur, **semuanya PROPOSED**: TECH-001, WORLD-002, BUILD-001, SPEC-002, SPEC-003, HAB-003, AI-002, ANIM-001, ANIM-002, AI-003, AI-004, EXP-002, EXP-003, EXP-004, RESCUE-001 (draf kondisional), LIFE-002, TECH-002, UI-001.

## 6. Spike teknis

Belum ada spike yang dijalankan. Protokol untuk DISC-D4 (AI satwa), DISC-D5 (navigasi), DISC-D6 (persistensi), dan DISC-D8 (kano) sudah ditulis di Technical Discovery Report v0.3. Spike menunggu izin PO dan dijalankan di place uji terpisah, bukan di project utama.

## 7. Dampak instruksi workflow 2026-12-10 ke dokumen v0.3

Struktur target menempatkan Project Bible di `docs/project-bible/`. Ini mengubah beberapa temuan v0.3, yang diusulkan diperbarui saat dokumen itu masuk repo (Fase 2):

| Dokumen | Bagian | Usulan pembaruan |
|---|---|---|
| Technical Discovery Report v0.3 | D1, temuan 2 | README baris 39 (saran `/docs/project-bible/`) kini **sesuai** struktur target, bukan bertentangan |
| Technical Discovery Report v0.3 | D1, temuan 1 dan 3 | Diganti dengan langkah Fase 1 di workflow |
| Product Decision Pack v0.3 | OD-09, catatan struktur repo | `src/` di root tetap sesuai; tambahkan `src/Server`, `src/Client`, `src/Shared` |
| Stage A Feature Registry v0.3 | Tab Referensi ID, singkatan 00–05 §x | Path berubah ke `docs/project-bible/0x_….md` setelah Fase 1 |

## 8. Keputusan yang ditunggu

Sejak [DR-011](../docs/project-bible/04_DECISION_LOG.md), sebagian besar keputusan diambil ChatGPT sebagai Product Director. Keputusan yang menyangkut visi utama, biaya, kepemilikan, atau tindakan besar yang tidak bisa dipulihkan tetap di tangan Project Owner.

**Untuk ChatGPT (mandat DR-011)**

1. Review dan merge PR governance dan PR Fase 2.
2. Apakah prefix `RESCUE` ditambahkan ke daftar prefix Feature ID di 01 §2, atau ID RESCUE-001 diganti?
3. Rincian OD-02 opsi C, rekomendasi OD-05, OD-06, dan OD-09, serta bagian teknis OD-10: disetujui, diubah, atau ditolak?
4. Model kawasan Stage A (REG-Q8), alur penerimaan satwa (REG-Q9), REG-Q1 sampai REG-Q6, ONB-Q6, dan ONB-Q7.
5. Apakah spike DISC-D4, D5, D6, dan D8 boleh dijalankan di place uji terpisah?

**Tetap untuk Project Owner (dikecualikan dari mandat)**

6. Experience dipublikasi atas nama akun pribadi atau grup (REG-Q7; kepemilikan).
7. Siapa yang memproduksi model 3D dan animasi satwa, bila melibatkan biaya (OD-10).
8. Bagaimana merge yang disetujui ChatGPT dieksekusi di GitHub, karena ChatGPT belum punya akses tulis yang terkonfirmasi (akses repo).
9. Apakah branch protection pada `main` diaktifkan (pengaturan repo).
10. Perangkat Android apa yang tersedia sebagai baseline uji mobile, dan kapan Roblox Studio di komputer PO bisa dipakai untuk spike.

## 9. Risiko

| Risiko | Dampak | Mitigasi |
|---|---|---|
| Dokumen kerja masih ada di dua tempat (artifact dan repo) | Versi bisa berbeda bila artifact diubah setelah ekspor | Setelah PR Fase 2 di-merge, repo menjadi sumber utama; perubahan berikutnya lewat PR |
| Repo publik | Dokumen desain terbaca umum; kebocoran bila rahasia ter-commit | Aturan keamanan di workflow bagian 9; review setiap PR |
| `main` tanpa proteksi | Commit langsung atau force push bisa terjadi tanpa review | PO mengaktifkan branch protection |
| Belum ada spike | Asumsi teknis belum terbukti | Jalankan spike setelah izin ChatGPT dan akses Studio dari PO |
| ChatGPT belum punya akses tulis ke repo | Merge yang disetujui ChatGPT tertahan | PO menetapkan cara eksekusi merge (bagian 8 no. 8) |
| Scope Stage A bertambah (RESCUE-001, subzona) | Vertical slice melebar | Semua tambahan tetap PROPOSED sampai ChatGPT memutuskan |

## 10. Langkah berikutnya

1. ChatGPT mereview PR governance dan PR Fase 2, lalu memutuskan approval dan merge.
2. PO menetapkan cara eksekusi merge oleh ChatGPT (bagian 8 no. 8) dan menjawab no. 6, 7, 9, dan 10.
3. ChatGPT memutuskan no. 2 sampai 5 di bagian 8.
4. Setelah izin spike: jalankan DISC-D4, D5, D6, D8 di place uji dan laporkan hasilnya ke `reports/discovery/`.
5. Setelah Fase 2 di-merge: rencanakan Fase 3 (data terstruktur) setelah skema DISC-D2 dan profil SPEC-002/SPEC-003 disetujui.

## Changelog

| Tanggal | Versi | Bagian | Perubahan | Alasan |
|---|---|---|---|---|
| 2026-12-10 | 0.4.0 | Bagian 2, 3, 8, 9, 10 | SHA lengkap merge PR #2; status Project Bible sesuai DR-013; Fase 2 dibuka; pertanyaan yang sudah diputuskan dihapus (status dokumen workflow, UNDER_REVIEW, teks 01/02, pemetaan status, penunjuk per file, izin Fase 2); langkah berikutnya diperbarui | Instruksi ChatGPT (DR-011) |
| 2026-12-10 | 0.3.0 | Bagian 1, 8, 9, 10 | Mandat DR-011: keputusan yang ditunggu dibagi antara ChatGPT dan PO; risiko akses tulis ChatGPT ke repo. `main` = `04f4289` setelah PR #2 di-merge; Fase 1 selesai | DR-011; merge PR #2 |
| 2026-12-10 | 0.2.0 | Bagian 2, 3, 8, 9, 10 | Status setelah PR #1 di-merge (`d484ddf`) dan PR Fase 1 dibuka; tabel status migrasi; tautan Project Bible ke `docs/project-bible/`; pertanyaan Fase 1 (15–16). Frasa di 05 baris 3 diubah sesuai instruksi PO, jadi tidak lagi menjadi pertanyaan | Migrasi Fase 1 |
| 2026-12-10 | 0.1.0 | Seluruh dokumen | Laporan status pertama | Instruksi Project Owner: laporan status di `reports/` |
