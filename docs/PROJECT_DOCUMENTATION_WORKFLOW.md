# Project Documentation Workflow — Wildlife Rescue Park

| Field | Isi |
|---|---|
| Dokumen | `docs/PROJECT_DOCUMENTATION_WORKFLOW.md` |
| Versi | 1.0.0 |
| Status | APPROVED |
| Tanggal | 2026-12-10 |
| Penanggung jawab | Claude Assistant Manager |
| Persetujuan | ChatGPT sebagai Product Director (DR-011), dicatat sebagai [DR-015](project-bible/04_DECISION_LOG.md). Arahan untuk mengubah status menjadi APPROVED setelah penyesuaian final disampaikan dalam [komentar review PR #4](https://github.com/nizzarss/wildlife-rescue-park/pull/4#pullrequestreview-6274893518) (review bertipe komentar, bukan APPROVE). Persetujuan final tercatat saat ChatGPT menyetujui [PR #6](https://github.com/nizzarss/wildlife-rescue-park/pull/6) dan menjalankan merge |
| Terkait | [`AGENT_RESPONSIBILITY_MATRIX.md`](AGENT_RESPONSIBILITY_MATRIX.md), [`CHANGE_MANAGEMENT.md`](CHANGE_MANAGEMENT.md), [`../reports/PROJECT_STATUS.md`](../reports/PROJECT_STATUS.md) |

Dokumen ini menetapkan cara mendokumentasikan pekerjaan Wildlife Rescue Park di GitHub: struktur folder, aturan dokumen, alur branch dan pull request, serah terima ke ChatGPT, dan keamanan data. Sejak disetujui ChatGPT sebagai Product Director ([DR-015](project-bible/04_DECISION_LOG.md)), isinya menjadi aturan kerja resmi proyek yang melengkapi Project Bible. Bila keduanya bertentangan, entri decision log terbaru yang sudah disetujui yang berlaku ([Change Management](CHANGE_MANAGEMENT.md) bagian 4).

## 1. Prinsip

1. **Project Owner pemegang keputusan tertinggi.** Lewat [DR-011](project-bible/04_DECISION_LOG.md), ChatGPT memegang mandat Product Director untuk keputusan operasional, desain produk, dokumentasi, dan teknis. Visi utama, biaya, kepemilikan, dan tindakan besar yang tidak bisa dipulihkan tetap butuh persetujuan PO. Dokumen ini tidak memberi agen Claude hak memutuskan arah produk.
2. **Project Bible v1.0 tetap sumber kebenaran** sampai diganti lewat keputusan yang tercatat di decision log ([01 §1](project-bible/01_PROJECT_BIBLE_AND_RULES.md)). Percakapan, termasuk instruksi terbaru di chat, tidak otomatis menggantikan keputusan resmi.
3. **GitHub adalah tempat resmi semua dokumen proyek.** Hasil kerja yang hanya ada di chat atau di artifact pribadi belum dianggap terdokumentasi.
4. **Semua perubahan lewat branch dan pull request.** Tidak ada commit langsung ke `main`, tidak ada force push, dan tidak ada merge otomatis.
5. **Migrasi bertahap tanpa kehilangan jejak.** File lama tidak dihapus; pemindahan memakai `git mv` dan referensi path diperbaiki di pull request yang sama.

## 2. Kondisi repository sebelum migrasi

Diperiksa pada 2026-12-10 lewat GitHub API dan clone lokal, sebelum Fase 0. Sejak Fase 1, file Project Bible berada di `docs/project-bible/`; tautan di tabel kedua sudah diarahkan ke lokasi baru, dan kolom pertamanya menyebut lokasi awal.

| Hal | Kondisi |
|---|---|
| Repository | `nizzarss/wildlife-rescue-park` |
| Visibilitas | **Publik** (`visibility: public`) |
| Branch | Hanya `main`; tidak ada branch protection |
| Commit terakhir di `main` | `a40c0bbea6ccbc39a88b0a6f09a86cb168193212` ("Add files via upload", 2026-12-10 00:54 WIB) |
| Pull request | Belum ada sebelum PR workflow ini |
| Isi | Satu folder `Wildlife_Rescue_Park_Project_Bible_v1.0/` berisi `README.md` dan `docs/00`–`05` |

| File (lokasi awal) | Versi | Status tertulis di file |
|---|---|---|
| [`Wildlife_Rescue_Park_Project_Bible_v1.0/README.md`](project-bible/README.md) | 1.0.0 | Initial baseline |
| [`…/docs/00_MASTER_PROJECT_VISION.md`](project-bible/00_MASTER_PROJECT_VISION.md) | 1.0.0 | APPROVED BASELINE |
| [`…/docs/01_PROJECT_BIBLE_AND_RULES.md`](project-bible/01_PROJECT_BIBLE_AND_RULES.md) | 1.0.0 | APPROVED BASELINE |
| [`…/docs/02_AI_TEAM_COLLABORATION_PROTOCOL.md`](project-bible/02_AI_TEAM_COLLABORATION_PROTOCOL.md) | 1.0.0 | APPROVED WORKFLOW BASELINE |
| [`…/docs/03_INITIAL_PRODUCT_BASELINE.md`](project-bible/03_INITIAL_PRODUCT_BASELINE.md) | 1.0.0 | MIXED (arah APPROVED dan detail PROPOSED diberi label per baris) |
| [`…/docs/04_DECISION_LOG.md`](project-bible/04_DECISION_LOG.md) | 1.0.0 | Tidak tertulis (berisi DR-001 sampai DR-010) |
| [`…/docs/05_FIRST_HANDOFF_TO_CLAUDE.md`](project-bible/05_FIRST_HANDOFF_TO_CLAUDE.md) | Tidak tertulis | Tidak tertulis |

Label status di file lama itu belum memakai kosakata status pada bagian 6. Penyelarasannya sudah diterapkan lewat DR-013 di PR #4.

## 3. Struktur target

Struktur ini diminta Project Owner pada 2026-12-10 untuk dipakai bertahap. Struktur ini menjadi aturan resmi sejak dokumen ini disetujui ChatGPT sebagai Product Director ([DR-015](project-bible/04_DECISION_LOG.md)).

```text
wildlife-rescue-park/
├── README.md
├── docs/
│   ├── project-bible/
│   ├── research/
│   ├── product-decisions/
│   ├── animal-database/
│   └── technical-specifications/
├── reports/
│   ├── onboarding/
│   ├── discovery/
│   └── reviews/
├── data/
│   ├── species/
│   └── habitats/
└── src/
    ├── Server/
    ├── Client/
    └── Shared/
```

| Lokasi | Isi | Format | Penulis utama |
|---|---|---|---|
| `README.md` | Pintu masuk dan peta dokumen | Markdown | Claude Assistant Manager |
| `docs/` (akar) | Aturan kerja proyek: workflow, matriks tanggung jawab, manajemen perubahan | Markdown | Claude Assistant Manager |
| `docs/project-bible/` | Project Bible: visi, aturan, protokol, baseline, decision log | Markdown | ChatGPT dan Project Owner |
| `docs/research/` | Laporan riset bersumber (biologi, platform Roblox) | Markdown | Claude Idea Analyst |
| `docs/product-decisions/` | Product Decision Pack, feature registry, rekomendasi open decision | Markdown; registry XLSX + CSV | Claude Idea Manager dan Idea Analyst |
| `docs/animal-database/` | Profil spesies yang mudah dibaca manusia, dengan sumber per field | Markdown | ChatGPT dan Claude Idea Analyst |
| `docs/technical-specifications/` | Spesifikasi teknis fitur berstatus SPECIFIED | Markdown | ChatGPT, dibantu Claude |
| `reports/onboarding/` | Laporan onboarding agen | Markdown | Claude Assistant Manager |
| `reports/discovery/` | Laporan technical discovery dan hasil spike | Markdown | Claude Idea Analyst dan Builder |
| `reports/reviews/` | Catatan review ChatGPT dan Project Owner | Markdown | Pengirim review, disalin Assistant Manager |
| `reports/PROJECT_STATUS.md` | Status proyek terkini | Markdown | Claude Assistant Manager |
| `data/species/`, `data/habitats/` | Data terstruktur yang dibaca game | JSON | Claude Idea Manager, setelah skema disetujui |
| `src/Server`, `src/Client`, `src/Shared` | Kode game (Rojo) | Luau | Claude Builder Agents |

Folder kosong tidak dibuat lebih dulu. Folder baru muncul saat file pertamanya masuk lewat pull request.

## 4. Peta lokasi lama ke lokasi target

| Dokumen | Lokasi awal | Lokasi target | Fase |
|---|---|---|---|
| Project Bible README | `Wildlife_Rescue_Park_Project_Bible_v1.0/README.md` | `docs/project-bible/README.md` | 1 |
| Project Bible 00–05 | `Wildlife_Rescue_Park_Project_Bible_v1.0/docs/0x_….md` | `docs/project-bible/0x_….md` | 1 |
| Onboarding Report | Artifact Claude milik Project Owner (masuk lewat PR #5) | `reports/onboarding/` | 2 |
| Technical Discovery Report v0.3 | Artifact Claude (masuk lewat PR #5) | `reports/discovery/` | 2 |
| Product Decision Pack v0.3 | Artifact Claude (masuk lewat PR #5) | `docs/product-decisions/` | 2 |
| Stage A Feature Registry v0.3 | Sheet Claude (masuk lewat PR #5) | `docs/product-decisions/` sebagai XLSX + CSV | 2 |
| Biological Research Report v0.3 | Artifact Claude (masuk lewat PR #5) | `docs/research/` | 2 |
| Profil data spesies | Belum ada | `docs/animal-database/` dan `data/species/` | 3 |
| Kode game | Belum ada | `src/` | 4 |

## 5. Rencana migrasi bertahap

**Fase 0 — selesai lewat PR #1.** Menambah `README.md` di root sebagai peta, empat dokumen workflow, dan laporan status. Tidak ada file lama yang dipindah, diubah, atau dihapus.

**Fase 1 — memindahkan Project Bible (selesai lewat PR #2, disetujui PO sebelum DR-011).**

1. `git mv` folder lama ke `docs/project-bible/`, sehingga riwayat file tetap tersambung.
2. Memperbaiki referensi path di dalam Project Bible pada PR yang sama. Yang sudah ditemukan:
   - `README.md` baris 17–22 menulis `docs/00_…`; setelah file diratakan ke `docs/project-bible/`, path ini menjadi `00_…`.
   - `README.md` baris 39 menyarankan `/docs/project-bible/`; kalimat ini berubah dari saran menjadi keterangan lokasi.
   - `README.md` baris 15 dan `05_FIRST_HANDOFF_TO_CLAUDE.md` baris 3 menyebut "this folder"; perlu disesuaikan.
   - Nama file tanpa path di `01` baris 33, `04` baris 80, dan `05` baris 15–19 tetap benar karena semua file berada di folder yang sama.
3. Menyelaraskan header versi dan status file Bible dengan kosakata di bagian 6, misalnya `APPROVED BASELINE` menjadi `APPROVED`, dan menambah header di `04` dan `05`. Keputusan pemetaannya dicatat sebagai DR-013 dan diterapkan di PR #4.
4. Menaikkan versi Project Bible secara editorial (1.0.0 → 1.0.1, sudah dilakukan) dan mencatatnya di changelog.
5. Menambah file penunjuk di lokasi lama (`Wildlife_Rescue_Park_Project_Bible_v1.0/MOVED.md`) supaya tautan lama tetap mengarah ke lokasi baru.
6. Memperbarui peta di `README.md` root.

**Fase 2 — memasukkan laporan Claude ke repo (PR #5, butuh persetujuan ChatGPT sesuai DR-011).** Laporan yang sekarang tersimpan sebagai artifact Claude diekspor ke Markdown, registry ke XLSX + CSV, masing-masing dengan header versi dan status. Rujukan "singkatan 00–05 §x" di laporan disesuaikan dengan lokasi Fase 1.

**Fase 3 — data terstruktur.** `data/species/` dan `data/habitats/` diisi JSON setelah skema DISC-D2 dan profil SPEC-002/SPEC-003 disetujui.

**Fase 4 — kode.** `src/` baru dipakai setelah OD-09 (workflow teknis) diputuskan dan ada fitur berstatus SPECIFIED yang ditugaskan. Spike eksperimen tidak masuk `src/`.

## 6. Aturan dokumen

### Format

- Dokumen utama: Markdown (`.md`).
- Data terstruktur: JSON.
- Spreadsheet: XLSX, disertai CSV bila memungkinkan supaya isinya bisa dibaca di diff.
- Nama file: huruf, angka, `_`, `-`, dan `.`; tanpa spasi.

### Header wajib

Setiap dokumen baru dibuka dengan tabel ini:

```markdown
| Field | Isi |
|---|---|
| Dokumen | path/ke/file.md |
| Versi | 0.1.0 |
| Status | PROPOSED |
| Tanggal | YYYY-MM-DD |
| Penanggung jawab | Peran (bukan nama pribadi) |
| Persetujuan | Siapa dan kapan, atau "Belum ada" |
| Terkait | Feature ID, Decision ID, dokumen lain |
```

Setiap dokumen ditutup dengan bagian **Changelog** (format di [`CHANGE_MANAGEMENT.md`](CHANGE_MANAGEMENT.md)).

### Pengecualian: README navigasi

`README.md` yang hanya berfungsi sebagai peta dokumen **tidak wajib** memakai tabel header versi dan status, dan **tidak wajib** punya bagian Changelog. Saat ini yang termasuk README navigasi hanya `README.md` di root repo. Syaratnya:

1. Isinya hanya peta dokumen dan ringkasan aturan yang sudah tertulis di dokumen lain, masing-masing dengan tautan ke sumbernya.
2. README navigasi tidak boleh memuat aturan, keputusan, atau status baru. Bila suatu saat memuatnya, pengecualian ini gugur dan README itu wajib memakai header dan changelog.
3. Setiap perubahan README tetap lewat branch, commit, dan pull request seperti dokumen lain. Riwayat perubahannya tercatat di pesan commit dan deskripsi pull request, bukan di dalam file.

Pengecualian ini tidak berlaku untuk README Project Bible (`docs/project-bible/README.md`), karena file itu memuat versi, status, dan aturan status sendiri.

### Pengecualian: file penunjuk lokasi lama

File penunjuk (stub) di lokasi lama, yaitu `README.md` dan `docs/0x_….md` di dalam `Wildlife_Rescue_Park_Project_Bible_v1.0/`, juga tidak memakai header dan changelog. Isinya hanya tautan ke lokasi baru dan ke indeks `MOVED.md`, dan tidak boleh memuat aturan atau keputusan. `MOVED.md` sendiri tetap memakai header dan changelog karena berfungsi sebagai indeks utama.

### Versi

`MAJOR.MINOR.PATCH`, mengikuti Project Bible (1.0.0):

- **PATCH:** perbaikan editorial (salah ketik, path, format) tanpa mengubah makna.
- **MINOR:** isi bertambah atau berubah tanpa mengubah keputusan yang sudah APPROVED.
- **MAJOR:** perubahan arah atau aturan yang sudah APPROVED; wajib ada entri decision log.

Dokumen kerja yang belum disetujui memakai versi `0.x`.

### Status dokumen

| Status | Arti | Siapa yang memasang |
|---|---|---|
| PROPOSED | Usulan; belum direview | Penulis dokumen |
| UNDER_REVIEW | Sedang direview lewat pull request terbuka. Hanya untuk dokumen dan PR, tidak pernah untuk fitur (DR-012) | Claude Assistant Manager saat PR dibuka |
| APPROVED | Disetujui | ChatGPT (DR-011); PO untuk hal yang dikecualikan |
| SPECIFIED | Persyaratan dan acceptance criteria lengkap; boleh direncanakan untuk implementasi | ChatGPT |
| IMPLEMENTED | Sudah dibuat; belum dianggap diterima | Builder, setelah review Assistant Manager |
| VERIFIED | Diuji di Roblox Studio terhadap acceptance criteria dan diterima | ChatGPT, berdasarkan bukti uji |
| DEPRECATED | Diganti atau dihapus dari arah produk; catatannya tetap disimpan | ChatGPT; PO untuk hal yang dikecualikan |

Status APPROVED dan VERIFIED tidak boleh diubah tanpa persetujuan dan bukti yang sesuai. Siapa yang menyetujui diatur di [`AGENT_RESPONSIBILITY_MATRIX.md`](AGENT_RESPONSIBILITY_MATRIX.md) bagian 4.

`UNDER_REVIEW` ditetapkan lewat [DR-012](project-bible/04_DECISION_LOG.md) dan tercantum di [01 §2](project-bible/01_PROJECT_BIBLE_AND_RULES.md). Status ini hanya untuk dokumen dan pull request yang sedang direview; status fitur tetap mengikuti tabel 01 §2.

Saat review selesai, dokumen kembali ke status persetujuan isinya: PROPOSED, kecuali ChatGPT menyetujui isinya (APPROVED). Assistant Manager menuliskan status itu dalam commit terakhir sebelum merge, sehingga tidak ada dokumen di `main` yang berstatus `UNDER_REVIEW`. Masuk ke repo tidak sama dengan disetujui ([DR-015](project-bible/04_DECISION_LOG.md)).

### ID

| Jenis | Pola | Contoh | Sumber aturan |
|---|---|---|---|
| Feature ID | `PREFIX-NNN` dengan prefix 01 §2: CORE, WORLD, HAB, SPEC, AI, ANIM, LIFE, BREED, EXP, BUILD, ECON, MON, UI, TECH, LIVE | `HAB-003` | 01 §2 |
| Keputusan final | `DR-NNN` | `DR-010` | 04 |
| Keputusan terbuka | `OD-NN` (nomor urut di 03 §12) | `OD-05` | 03 §12 |
| Pertanyaan terbuka | `ONB-Qn` (onboarding), `REG-Qn` (registry) | `REG-Q8` | Registry v0.3 |
| Investigasi teknis | `DISC-Dn` | `DISC-D6` | Technical Discovery Report |

**Perlu keputusan ChatGPT (DR-011):** fitur draf `RESCUE-001` di Registry v0.3 memakai prefix `RESCUE`, yang tidak ada di daftar 01 §2. Pilihannya: menambah prefix itu lewat decision log, atau mengganti ID ke prefix yang ada.

### Riset

Setiap laporan riset mencantumkan untuk tiap klaim: sumber, tanggal akses, dan status validasi. Label status validasi mengikuti Biological Research Report: `FAKTA` (dengan tingkat keyakinan tinggi, sedang, atau rendah), `RESEARCH NEEDED`, dan `SIMPLIFIKASI`. Data dari satu populasi atau dari penangkaran ditulis bersama lokasinya dan tidak dijadikan aturan spesies.

## 7. Alur kerja GitHub

1. **Branch khusus.** Setiap pekerjaan dimulai dari branch baru dari `main`. Pola nama: `docs/…`, `research/…`, `spec/…`, `report/…`, `spike/…`, `feature/<FEATURE-ID>-…`.
2. **Kerjakan di branch.** Agen membuat atau memperbarui file hanya di branch tersebut.
3. **Commit yang menjelaskan pekerjaan.** Format: `<jenis>(<area>): <ringkasan>`, misalnya `docs(workflow): add change management rules`. Sebut Feature ID atau Decision ID bila ada.
4. **Pemeriksaan Assistant Manager.** Cek tautan, header, changelog, status, dan tidak adanya data rahasia.
5. **Pull request ke `main`.** Deskripsi PR memuat daftar di bagian 8.
6. **Evaluasi.** ChatGPT mengevaluasi perubahan produk, dokumentasi, dan teknis. PR yang menyentuh hal yang dikecualikan di matriks bagian 2 juga butuh persetujuan PO.
7. **Merge oleh ChatGPT** setelah PR lolos review dan persetujuannya tercatat di PR. ChatGPT menjalankan merge sendiri lewat tindakan GitHub-nya; PO tidak perlu menekan tombol merge untuk pekerjaan rutin ([DR-014](project-bible/04_DECISION_LOG.md)). Review yang meminta revisi berarti PR belum boleh di-merge.

Larangan: force push, menghapus atau mengganti nama `main`, merge otomatis, dan mengubah dokumen resmi tanpa pull request.

ChatGPT merekomendasikan branch protection pada `main` (wajib lewat PR, larang force push). Keputusan dan pengaturannya ada di tangan pemilik repo (PO), dan belum dilakukan.

## 8. Serah terima ke ChatGPT

ChatGPT dan Claude tidak berbagi memori ([02 §6](project-bible/02_AI_TEAM_COLLABORATION_PROTOCOL.md)). Assistant Manager melaporkan progres kepada ChatGPT lewat tautan PR atau isi file, yang saat ini diteruskan Project Owner. Setiap dokumen yang selesai disertai:

- Nama dan lokasi file.
- Versi.
- Ringkasan perubahan.
- Feature ID atau Decision ID terkait.
- Commit SHA atau tautan pull request.
- Bagian yang membutuhkan evaluasi ChatGPT.
- Pertanyaan yang membutuhkan keputusan ChatGPT, dengan tanda khusus untuk hal yang butuh Project Owner.

Revisi dari ChatGPT diproses sesuai [`CHANGE_MANAGEMENT.md`](CHANGE_MANAGEMENT.md) bagian 6.

## 9. Keamanan data

Repository ini **publik**: siapa pun bisa membaca seluruh isi dan riwayat commit-nya. Sesuatu yang sudah ter-commit tetap ada di riwayat walaupun filenya dihapus kemudian.

Dilarang di-commit:

- API key, access token, password, dan kredensial apa pun, termasuk Roblox Open Cloud API key dan cookie akun.
- Data pribadi: nama lengkap, email, nomor telepon, alamat, atau akun media sosial anggota tim. Dokumen menyebut peran, bukan identitas pribadi.
- File konfigurasi rahasia (`.env`, file kredensial).
- Tautan artifact pribadi atau dokumen yang hanya bisa dibuka pemiliknya.

Kebutuhan rahasia nanti disimpan di GitHub Actions secrets atau konfigurasi lokal yang tidak di-commit. Bila rahasia terlanjur ter-commit, anggap sudah bocor: cabut dan ganti kredensialnya terlebih dulu, lalu bersihkan riwayat.

## Changelog

| Tanggal | Versi | Bagian | Perubahan | Alasan |
|---|---|---|---|---|
| 2026-12-10 | 1.0.0 | Header, bagian 3, 5, 6, 7 | Status APPROVED (DR-015). Merge dijalankan ChatGPT sendiri (DR-014) dan kalimat yang bertentangan dihapus; aturan kembalinya dokumen dari UNDER_REVIEW sebelum merge; paragraf pembuka tidak lagi menyebut dokumen ini usulan; status Fase 0–2 dan penyelarasan label diperbarui; rekomendasi branch protection dari ChatGPT | Komentar review Product Director pada PR #4; persetujuan final lewat PR #6 |
| 2026-12-10 | 0.3.0 | Header, bagian 1, 5, 6, 7, 8 | UNDER_REVIEW ditetapkan (DR-012); pemetaan status Bible dicatat (DR-013); pengecualian header untuk file penunjuk lokasi lama. Mandat DR-011: persetujuan status dan merge oleh ChatGPT, kecuali hal yang dikecualikan; keputusan terbuka di dokumen ini dialihkan ke ChatGPT | DR-011 |
| 2026-12-10 | 0.2.1 | Header, bagian 2, 4, dan 6 | Editorial: tautan Project Bible diarahkan ke `docs/project-bible/`; bagian 2 diberi keterangan sebagai kondisi sebelum migrasi; kolom "Lokasi sekarang" di bagian 4 menjadi "Lokasi awal" | Migrasi Fase 1 |
| 2026-12-10 | 0.2.0 | Bagian 6, Header wajib | Pengecualian README navigasi dari kewajiban header versi/status dan changelog, dengan syarat dan pencatatan lewat commit dan pull request | Review ChatGPT atas PR #1 |
| 2026-12-10 | 0.1.0 | Seluruh dokumen | Dokumen dibuat | Instruksi Project Owner: GitHub sebagai pusat dokumentasi |
