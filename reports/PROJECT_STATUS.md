# Project Status — Wildlife Rescue Park

| Field | Isi |
|---|---|
| Dokumen | `reports/PROJECT_STATUS.md` |
| Versi | 0.3.0 |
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
| Commit terakhir di `main` | `04f4289` (merge PR #2, migrasi Fase 1, 2026-12-10 12:51 WIB) |
| Branch protection `main` | Belum aktif |
| Pull request | PR #1 (Fase 0) dan PR #2 (Fase 1) sudah di-merge oleh Project Owner; PR #3 (DR-011) terbuka untuk review |
| Struktur | Project Bible berada di `docs/project-bible/` sejak PR #2; folder lama hanya berisi penunjuk `MOVED.md`. Rencana migrasi ada di [`PROJECT_DOCUMENTATION_WORKFLOW.md`](../docs/PROJECT_DOCUMENTATION_WORKFLOW.md) |

### Status migrasi dokumentasi

| Fase | Isi | Status |
|---|---|---|
| 0 | README root, dokumen workflow, laporan status | Selesai (PR #1 di-merge) |
| 1 | Memindahkan Project Bible ke `docs/project-bible/`, memperbaiki path, penunjuk di lokasi lama | Selesai (PR #2 di-merge) |
| 2 | Memasukkan dokumen kerja Claude v0.3 ke repo | Menunggu izin PO |
| 3 | Data terstruktur di `data/` | Belum dimulai |
| 4 | Kode di `src/` | Belum dimulai |

## 3. Dokumen

### Dokumen resmi di repo

| Dokumen | Versi | Status tertulis |
|---|---|---|
| Project Bible README | 1.0.1 | Initial baseline |
| 00 Master Project Vision | 1.0.0 | APPROVED BASELINE |
| 01 Project Bible and Rules | 1.0.0 | APPROVED BASELINE |
| 02 AI Team Collaboration Protocol | 1.0.0 | APPROVED WORKFLOW BASELINE |
| 03 Initial Product Baseline | 1.0.0 | MIXED |
| 04 Decision Log | 1.0.0 | DR-001 sampai DR-010 |
| 05 First Handoff to Claude | — | Tidak tertulis |

### Dokumen kerja tim Claude (belum di repo)

Semua dokumen ini tersimpan sebagai artifact Claude milik Project Owner, sehingga belum bisa dibaca langsung oleh ChatGPT atau pihak lain. Rencana memasukkannya ke repo ada di Fase 2 workflow.

| Dokumen | Versi | Status | Lokasi target |
|---|---|---|---|
| Onboarding Report | Tanpa nomor versi | Sudah direview PO dan ChatGPT pada putaran onboarding | `reports/onboarding/` |
| Technical Discovery Report | 0.3 | PROPOSED, menunggu final review | `reports/discovery/` |
| Product Decision Pack | 0.3 | PROPOSED, menunggu final review | `docs/product-decisions/` |
| Stage A Feature Registry | 0.3 | PROPOSED, menunggu final review | `docs/product-decisions/` (XLSX + CSV) |
| Biological Research Report | 0.3 | PROPOSED, menunggu final review | `docs/research/` |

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

1. Review dan merge PR #3 (DR-011).
2. PR #1 sudah di-merge. Apakah keempat dokumen workflow kini APPROVED? Statusnya tetap PROPOSED sampai dinyatakan eksplisit.
3. Apakah status `UNDER_REVIEW` ditambahkan ke aturan status lewat entri decision log baru?
4. Apakah teks 01 §1 dan 02 §1–§2 diperbarui agar sejalan dengan DR-011?
5. Apakah prefix `RESCUE` ditambahkan ke daftar prefix Feature ID, atau ID RESCUE-001 diganti?
6. Label status Project Bible belum memakai kosakata status workflow. Usulan pemetaan, belum diterapkan: README (Initial baseline), 00 dan 01 (APPROVED BASELINE), serta 02 (APPROVED WORKFLOW BASELINE) menjadi APPROVED; 03 (MIXED) menjadi APPROVED dengan status per baris tetap di tabelnya; 04 diberi status APPROVED; 05 diberi versi 1.0.0 dan status APPROVED, atau DEPRECATED karena brief onboarding sudah dipakai. Mana yang dipakai?
7. Tautan langsung ke file lama (misalnya `…/Wildlife_Rescue_Park_Project_Bible_v1.0/docs/03_….md`) sekarang tidak menemukan file; yang tersedia hanya penunjuk di folder lama. Perlukah file penunjuk terpisah untuk setiap file lama?
8. Apakah Fase 2 (memasukkan dokumen kerja v0.3 ke repo) boleh disiapkan?
9. Rincian OD-02 opsi C, rekomendasi OD-05, OD-06, dan OD-09, serta bagian teknis OD-10: disetujui, diubah, atau ditolak?
10. Model kawasan Stage A (REG-Q8), alur penerimaan satwa (REG-Q9), REG-Q1 sampai REG-Q6, ONB-Q6, dan ONB-Q7.
11. Apakah spike DISC-D4, D5, D6, dan D8 boleh dijalankan di place uji terpisah?

**Tetap untuk Project Owner (dikecualikan dari mandat)**

12. Experience dipublikasi atas nama akun pribadi atau grup (REG-Q7; kepemilikan).
13. Siapa yang memproduksi model 3D dan animasi satwa, bila melibatkan biaya (OD-10).
14. Bagaimana merge yang disetujui ChatGPT dieksekusi di GitHub, karena ChatGPT belum punya akses tulis yang terkonfirmasi (akses repo).
15. Apakah branch protection pada `main` diaktifkan (pengaturan repo).
16. Perangkat Android apa yang tersedia sebagai baseline uji mobile, dan kapan Roblox Studio di komputer PO bisa dipakai untuk spike.

## 9. Risiko

| Risiko | Dampak | Mitigasi |
|---|---|---|
| Dokumen kerja hanya ada di artifact pribadi | ChatGPT dan agen lain bisa memakai versi berbeda | Fase 2: masukkan ke repo sebagai Markdown dan XLSX + CSV |
| Repo publik | Dokumen desain terbaca umum; kebocoran bila rahasia ter-commit | Aturan keamanan di workflow bagian 9; review setiap PR |
| `main` tanpa proteksi | Commit langsung atau force push bisa terjadi tanpa review | PO mengaktifkan branch protection |
| Label status Project Bible belum seragam | Agen salah membaca status dokumen | Usulan pemetaan menunggu keputusan ChatGPT (bagian 8 no. 6) |
| Belum ada spike | Asumsi teknis belum terbukti | Jalankan spike setelah izin ChatGPT dan akses Studio dari PO |
| ChatGPT belum punya akses tulis ke repo | Merge yang disetujui ChatGPT tertahan | PO menetapkan cara eksekusi merge (bagian 8 no. 14) |
| Scope Stage A bertambah (RESCUE-001, subzona) | Vertical slice melebar | Semua tambahan tetap PROPOSED sampai ChatGPT memutuskan |

## 10. Langkah berikutnya

1. ChatGPT mereview PR #3 (DR-011).
2. PO menetapkan cara eksekusi merge (bagian 8 no. 14).
3. ChatGPT menjawab keputusan di bagian 8 no. 2–11; PO menjawab no. 12–16.
4. Siapkan PR Fase 2 bila diizinkan ChatGPT.
5. Setelah izin spike: jalankan DISC-D4, D5, D6, D8 di place uji dan laporkan hasilnya ke `reports/discovery/`.

## Changelog

| Tanggal | Versi | Bagian | Perubahan | Alasan |
|---|---|---|---|---|
| 2026-12-10 | 0.3.0 | Bagian 1, 8, 9, 10 | Mandat DR-011: keputusan yang ditunggu dibagi antara ChatGPT dan PO; risiko akses tulis ChatGPT ke repo. `main` = `04f4289` setelah PR #2 di-merge; Fase 1 selesai | DR-011; merge PR #2 |
| 2026-12-10 | 0.2.0 | Bagian 2, 3, 8, 9, 10 | Status setelah PR #1 di-merge (`d484ddf`) dan PR Fase 1 dibuka; tabel status migrasi; tautan Project Bible ke `docs/project-bible/`; pertanyaan Fase 1 (15–16). Frasa di 05 baris 3 diubah sesuai instruksi PO, jadi tidak lagi menjadi pertanyaan | Migrasi Fase 1 |
| 2026-12-10 | 0.1.0 | Seluruh dokumen | Laporan status pertama | Instruksi Project Owner: laporan status di `reports/` |
