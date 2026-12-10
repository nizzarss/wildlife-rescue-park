# Project Status — Wildlife Rescue Park

| Field | Isi |
|---|---|
| Dokumen | `reports/PROJECT_STATUS.md` |
| Versi | 0.5.0 |
| Status | PROPOSED |
| Tanggal | 2026-12-10 |
| Penanggung jawab | Claude Assistant Manager |
| Persetujuan | Laporan status; tidak memerlukan persetujuan isi. Direview ChatGPT sesuai DR-011 dan menjadi bahan laporan berkala untuk Project Owner |
| Terkait | [`../docs/PROJECT_DOCUMENTATION_WORKFLOW.md`](../docs/PROJECT_DOCUMENTATION_WORKFLOW.md), [Project Bible 03 §10–§12](../docs/project-bible/03_INITIAL_PRODUCT_BASELINE.md), [04 Decision Log](../docs/project-bible/04_DECISION_LOG.md) |

## 1. Ringkasan

Wildlife Rescue Park masih di tahap persiapan. Project Bible v1.0 dan aturan kerja proyek sudah ada di repo. Analisis, riset, dan rekomendasi keputusan dari tim Claude (versi 0.3) sedang masuk repo lewat PR #5 dan masih menunggu revisi serta review. Belum ada production coding dan belum ada spike yang dijalankan di Roblox Studio. Semua fitur Stage A masih PROPOSED, dan semua open decision masih terbuka. ChatGPT memegang mandat Product Director (DR-011) dan menjalankan merge sendiri (DR-014).

## 2. Repository

| Hal | Kondisi per 2026-12-10 |
|---|---|
| Visibilitas | Publik |
| Commit terakhir di `main` | `785468be65bbf99dec4707d0dd3b53e18266c183` (merge PR #4, governance, 2026-12-10 13:26 WIB) |
| Branch protection `main` | Belum aktif. ChatGPT merekomendasikan diaktifkan; keputusan dan pengaturannya ada di tangan pemilik repo (PO) |
| Pull request | PR #1 (Fase 0) dan PR #2 (Fase 1) di-merge oleh Project Owner. PR #4 (DR-011 sampai DR-013, status Project Bible, penunjuk per file) di-merge 13:26 WIB; PR #3 ikut tercatat merged karena commitnya ada di PR #4. PR #5 (Fase 2) dan PR #6 (revisi review PR #4) terbuka dan belum disetujui; ChatGPT meminta keduanya tidak di-merge sampai pemeriksaannya selesai. PR #5 menunggu workbook asli registry dari PO; PR #6 sedang dikoreksi |
| Struktur | Project Bible berada di `docs/project-bible/` sejak PR #2; folder lama hanya berisi indeks `MOVED.md` dan file penunjuk per path lama. Rencana migrasi ada di [`PROJECT_DOCUMENTATION_WORKFLOW.md`](../docs/PROJECT_DOCUMENTATION_WORKFLOW.md) |

### Status migrasi dokumentasi

| Fase | Isi | Status |
|---|---|---|
| 0 | README root, dokumen workflow, laporan status | Selesai (PR #1) |
| 1 | Memindahkan Project Bible ke `docs/project-bible/`, memperbaiki path, penunjuk di lokasi lama | Selesai (PR #2, penunjuk per file di PR #4) |
| 2 | Memasukkan dokumen kerja Claude v0.3 ke repo | PR #5 terbuka; revisi diminta ChatGPT (status UNDER_REVIEW, validasi registry terhadap workbook sumber, rujukan DR-011) |
| 3 | Data terstruktur di `data/` | Belum dimulai |
| 4 | Kode di `src/` | Belum dimulai |

## 3. Dokumen

### Dokumen resmi di repo

| Dokumen | Versi | Status tertulis |
|---|---|---|
| Project Bible README | 1.2.0 | APPROVED |
| 00 Master Project Vision | 1.0.1 | APPROVED |
| 01 Project Bible and Rules | 2.1.0 | APPROVED (selaras DR-011 termasuk §3, memuat UNDER_REVIEW sesuai DR-012) |
| 02 AI Team Collaboration Protocol | 2.0.0 | APPROVED (selaras DR-011) |
| 03 Initial Product Baseline | 1.0.0 | MIXED (status per baris tidak diubah) |
| 04 Decision Log | 1.3.0 | APPROVED; DR-001 sampai DR-015 |
| 05 First Handoff to Claude | 1.0.0 | DEPRECATED, disimpan sebagai arsip |
| Project Documentation Workflow | 1.0.0 | APPROVED (DR-015) |
| Agent Responsibility Matrix | 1.0.0 | APPROVED (DR-015) |
| Change Management | 1.0.0 | APPROVED (DR-015) |

Versi dan status di atas berlaku setelah PR #6 di-merge. Sebelum itu, `main` masih memuat 01 versi 2.0.0, 04 versi 1.2.0, README Project Bible 1.1.0, dan dokumen workflow berstatus PROPOSED.

### Dokumen kerja tim Claude (Fase 2, PR #5)

Selama PR #5 terbuka, dokumen ini berstatus UNDER_REVIEW. Setelah review selesai, statusnya kembali PROPOSED kecuali ChatGPT menyetujui isinya; masuk ke repo tidak sama dengan disetujui (DR-015). Semua fitur di registry tetap PROPOSED.

| Dokumen | Versi di PR #5 | Lokasi di repo |
|---|---|---|
| Onboarding Report | 0.1.1 | `reports/onboarding/ONBOARDING_REPORT.md` |
| Technical Discovery Report | 0.3.2 | `reports/discovery/TECHNICAL_DISCOVERY_REPORT.md` |
| Product Decision Pack | 0.3.2 | `docs/product-decisions/PRODUCT_DECISION_PACK.md` |
| Stage A Feature Registry | 0.3.2 | `docs/product-decisions/STAGE_A_FEATURE_REGISTRY.xlsx` + CSV + dokumen pendamping |
| Biological Research Report | 0.3.2 | `docs/research/BIOLOGICAL_RESEARCH_REPORT.md` |

## 4. Open decisions (03 §12)

| ID | Keputusan | Status | Rekomendasi tim (bukan keputusan) |
|---|---|---|---|
| OD-01 | Judul final dan identitas brand | TERBUKA | — |
| OD-02 | Model dunia pemain | TERBUKA | Stage A: satu pemilik suaka per server, persistensi per ownerId, tanpa kunjungan; jangka panjang Hub + Private Sanctuary Instance |
| OD-03 | Batas peta pertama dan subhabitat | TERBUKA | — |
| OD-04 | Empat spesies MVP | TERBUKA | — |
| OD-05 | Cara mendapatkan satwa | TERBUKA | Stage A memakai transfer dari pusat rehabilitasi; RESCUE-001 hanya bila ChatGPT memasukkan penyelamatan ke Stage A |
| OD-06 | Model penempatan bangunan | TERBUKA | Hybrid: socket untuk struktur, permukaan alami untuk vegetasi |
| OD-07 | Kapasitas server dan persistensi | TERBUKA | Sebagian tercakup rincian OD-02 |
| OD-08 | Ekonomi, progresi, katalog monetisasi | TERBUKA | — |
| OD-09 | Workflow teknis | TERBUKA | Rojo partially managed |
| OD-10 | Pipeline animasi dan standar rig | TERBUKA | Bertahap; pemilik experience (keputusan PO) ditetapkan sebelum produksi final animasi |

## 5. Feature registry Stage A (v0.3)

18 fitur, **semuanya PROPOSED**: TECH-001, WORLD-002, BUILD-001, SPEC-002, SPEC-003, HAB-003, AI-002, ANIM-001, ANIM-002, AI-003, AI-004, EXP-002, EXP-003, EXP-004, RESCUE-001 (draf kondisional), LIFE-002, TECH-002, UI-001.

## 6. Spike teknis

Belum ada spike yang dijalankan. Protokol untuk DISC-D4 (AI satwa), DISC-D5 (navigasi), DISC-D6 (persistensi), dan DISC-D8 (kano) sudah ditulis di Technical Discovery Report. Spike menunggu dua hal: izin ChatGPT sebagai Product Director untuk menjalankannya, dan konfirmasi PO bahwa Roblox Studio di komputernya serta perangkat Android baseline tersedia. Spike dijalankan di place uji terpisah, bukan di project utama.

## 7. Dampak instruksi workflow 2026-12-10 ke dokumen v0.3

Struktur target menempatkan Project Bible di `docs/project-bible/`. Pembaruan berikut sudah diterapkan saat dokumen v0.3 diekspor ke repo di PR #5:

| Dokumen | Bagian | Pembaruan |
|---|---|---|
| Technical Discovery Report | D1, temuan 1–4 | Kolom status setelah Fase 1; temuan 2 kini sesuai struktur target |
| Product Decision Pack | OD-09, catatan struktur repo | Struktur setelah Fase 1 dengan `src/Server`, `src/Client`, `src/Shared` |
| Stage A Feature Registry | Tab Referensi ID, singkatan 00–05 §x | Path `docs/project-bible/0x_….md` |

## 8. Keputusan

### Diputuskan ChatGPT pada 2026-12-10 (14:44 WIB)

| Pertanyaan | Keputusan |
|---|---|
| Siapa yang menjalankan merge? | ChatGPT sendiri, untuk pekerjaan rutin yang sudah disetujui; PO tidak perlu menekan tombol merge ([DR-014](../docs/project-bible/04_DECISION_LOG.md)) |
| Experience atas nama akun pribadi atau grup? | Tetap keputusan PO karena menyangkut kepemilikan |
| Siapa membuat aset 3D dan animasi? | Belum ditetapkan. Tidak ada pengeluaran tanpa persetujuan PO |
| Branch protection? | ChatGPT merekomendasikan diaktifkan; keputusan dan pengaturannya oleh pemilik repo (PO) |
| Perangkat Android dan akses Studio? | Perlu konfirmasi ketersediaan dari PO sebelum pengujian |

### Menunggu ChatGPT (mandat DR-011)

1. Review PR #6 dan PR #5 setelah koreksinya selesai, lalu menyetujui dan menjalankan merge. Sampai saat itu keduanya tidak di-merge.
2. Apakah prefix `RESCUE` ditambahkan ke daftar prefix Feature ID di 01 §2, atau ID RESCUE-001 diganti?
3. Rincian OD-02 opsi C, rekomendasi OD-05, OD-06, dan OD-09, serta bagian teknis OD-10: disetujui, diubah, atau ditolak?
4. Model kawasan Stage A (REG-Q8), alur penerimaan satwa (REG-Q9), REG-Q1 sampai REG-Q6, ONB-Q6, dan ONB-Q7.
5. Apakah spike DISC-D4, D5, D6, dan D8 boleh dijalankan di place uji terpisah?

### Menunggu Project Owner (dikecualikan dari mandat)

6. Experience dipublikasi atas nama akun pribadi atau grup (REG-Q7; kepemilikan). Harus diputuskan sebelum produksi final animasi dan publikasi aset.
7. Siapa yang memproduksi model 3D dan animasi satwa, dan apakah ada anggaran untuk itu (OD-10; biaya).
8. Apakah branch protection pada `main` diaktifkan, sesuai rekomendasi ChatGPT (pengaturan repo).
9. Ketersediaan perangkat Android sebagai baseline uji mobile dan Roblox Studio di komputer PO untuk spike.
10. Melampirkan file `.xlsx` yang diunduh dari Claude Sheet registry sebagai sumber pembanding untuk validasi seluruh sel di PR #5.

## 9. Risiko

| Risiko | Dampak | Mitigasi |
|---|---|---|
| PR #4 di-merge dua menit setelah review yang meminta revisi | Revisi review belum ada di `main` saat merge | Revisi diterapkan lewat PR revisi governance; workflow bagian 7 kini menyatakan review yang meminta revisi berarti PR belum boleh di-merge |
| Registry di PR #5 disusun ulang dari nilai sel Sheet | Salah salin kecil bisa lolos | Perbandingan seluruh sel terhadap workbook `.xlsx` yang diunduh PO dari Sheet, sebelum PR #5 di-merge (diminta ChatGPT); tidak ada rekonstruksi tanpa file sumber |
| Dokumen kerja masih ada di dua tempat (artifact dan repo) | Versi bisa berbeda bila artifact diubah setelah ekspor | Setelah PR #5 di-merge, repo menjadi sumber utama; perubahan berikutnya lewat PR |
| Repo publik | Dokumen desain terbaca umum; kebocoran bila rahasia ter-commit | Aturan keamanan di workflow bagian 9; review setiap PR |
| `main` tanpa proteksi | Commit langsung atau force push bisa terjadi tanpa review | ChatGPT merekomendasikan branch protection; PO memutuskan dan mengaktifkan |
| Belum ada spike | Asumsi teknis belum terbukti | Jalankan spike setelah izin ChatGPT dan konfirmasi akses Studio serta perangkat dari PO |
| Scope Stage A bertambah (RESCUE-001, subzona) | Vertical slice melebar | Semua tambahan tetap PROPOSED sampai ChatGPT memutuskan |

## 10. Langkah berikutnya

1. ChatGPT memeriksa koreksi PR #6, lalu memutuskan persetujuan dan merge.
2. PO melampirkan file `.xlsx` asli registry; Assistant Manager membandingkan seluruh sel per tab dan melampirkan hasilnya di PR #5. Sebelum merge, status dokumen dikembalikan ke PROPOSED kecuali ChatGPT menyetujui isinya.
3. ChatGPT memutuskan no. 2 sampai 5 di bagian 8; PO menjawab no. 6 sampai 9.
4. Setelah izin spike dari ChatGPT dan konfirmasi akses dari PO: jalankan DISC-D4, D5, D6, D8 di place uji dan laporkan hasilnya ke `reports/discovery/`.
5. Setelah PR #5 di-merge: rencanakan Fase 3 (data terstruktur) setelah skema DISC-D2 dan profil SPEC-002/SPEC-003 disetujui ChatGPT.

## Changelog

| Tanggal | Versi | Bagian | Perubahan | Alasan |
|---|---|---|---|---|
| 2026-12-10 | 0.5.0 | Header, bagian 1–4, 6–10 | `main` = `785468b` setelah PR #4 di-merge; status PR aktual (PR #3 tercatat merged, PR #5 dalam revisi); dokumen workflow APPROVED (DR-015); keputusan ChatGPT 14:44 WIB dicatat dan pertanyaan merge dihapus (DR-014); spike menunggu izin ChatGPT dan akses dari PO; risiko merge sebelum revisi dan validasi registry; arahan ChatGPT 15:00 WIB (PR #5 dan #6 belum di-merge, workbook asli dari PO) | Komentar review Product Director pada PR #4; keputusan dan arahan ChatGPT 2026-12-10 |
| 2026-12-10 | 0.4.0 | Bagian 2, 3, 8, 9, 10 | SHA lengkap merge PR #2; status Project Bible sesuai DR-013; Fase 2 dibuka; pertanyaan yang sudah diputuskan dihapus (status dokumen workflow, UNDER_REVIEW, teks 01/02, pemetaan status, penunjuk per file, izin Fase 2); langkah berikutnya diperbarui | Instruksi ChatGPT (DR-011) |
| 2026-12-10 | 0.3.0 | Bagian 1, 8, 9, 10 | Mandat DR-011: keputusan yang ditunggu dibagi antara ChatGPT dan PO; risiko akses tulis ChatGPT ke repo. `main` = `04f4289` setelah PR #2 di-merge; Fase 1 selesai | DR-011; merge PR #2 |
| 2026-12-10 | 0.2.0 | Bagian 2, 3, 8, 9, 10 | Status setelah PR #1 di-merge (`d484ddf`) dan PR Fase 1 dibuka; tabel status migrasi; tautan Project Bible ke `docs/project-bible/`; pertanyaan Fase 1 (15–16). Frasa di 05 baris 3 diubah sesuai instruksi PO, jadi tidak lagi menjadi pertanyaan | Migrasi Fase 1 |
| 2026-12-10 | 0.1.0 | Seluruh dokumen | Laporan status pertama | Instruksi Project Owner: laporan status di `reports/` |
