# Wildlife Rescue Park

Repository resmi dokumentasi dan pengembangan **Wildlife Rescue Park** (judul kerja), game simulasi suaka satwa di Roblox. Visi lengkapnya ada di [Project Bible 00](docs/project-bible/00_MASTER_PROJECT_VISION.md).

> **Status repo:** dokumentasi sedang dipindahkan secara bertahap ke struktur baru. Project Bible kini berada di `docs/project-bible/`; folder lama `Wildlife_Rescue_Park_Project_Bible_v1.0/` hanya berisi [indeks penunjuk](Wildlife_Rescue_Park_Project_Bible_v1.0/MOVED.md) dan file penunjuk per path lama. Tidak ada file yang dihapus. Rencananya ada di [`docs/PROJECT_DOCUMENTATION_WORKFLOW.md`](docs/PROJECT_DOCUMENTATION_WORKFLOW.md), dan status migrasinya ada di [`reports/PROJECT_STATUS.md`](reports/PROJECT_STATUS.md).

## Mulai dari sini

**Project Bible v1.0 — sumber kebenaran resmi, di `docs/project-bible/`**

| File | Isi |
|---|---|
| [README Project Bible](docs/project-bible/README.md) | Urutan baca dan aturan status |
| [00 Master Project Vision](docs/project-bible/00_MASTER_PROJECT_VISION.md) | Visi, pemain sasaran, pilar desain |
| [01 Project Bible and Rules](docs/project-bible/01_PROJECT_BIBLE_AND_RULES.md) | Aturan desain, istilah, definisi status |
| [02 AI Team Collaboration Protocol](docs/project-bible/02_AI_TEAM_COLLABORATION_PROTOCOL.md) | Peran dan alur kerja tim AI |
| [03 Initial Product Baseline](docs/project-bible/03_INITIAL_PRODUCT_BASELINE.md) | Arah yang disetujui, scope Stage A, open decision |
| [04 Decision Log](docs/project-bible/04_DECISION_LOG.md) | Keputusan DR-001 sampai DR-015 |
| [05 First Handoff to Claude](docs/project-bible/05_FIRST_HANDOFF_TO_CLAUDE.md) | Arsip brief onboarding tim Claude (DEPRECATED, tidak dipakai untuk pekerjaan baru) |

**Aturan kerja proyek — status APPROVED (DR-015)**

| File | Isi |
|---|---|
| [Project Documentation Workflow](docs/PROJECT_DOCUMENTATION_WORKFLOW.md) | Struktur folder, aturan dokumen, alur GitHub, keamanan data |
| [Agent Responsibility Matrix](docs/AGENT_RESPONSIBILITY_MATRIX.md) | Peran, RACI, dan hak mengubah status |
| [Change Management](docs/CHANGE_MANAGEMENT.md) | Jenis perubahan, changelog, decision log, revisi |

**Dokumen kerja tim Claude — status isi PROPOSED, semua fitur PROPOSED**

| File | Isi |
|---|---|
| [Onboarding Report](reports/onboarding/ONBOARDING_REPORT.md) | Hasil onboarding tim Claude terhadap Project Bible (potret repo commit `a40c0bb`) |
| [Technical Discovery Report](reports/discovery/TECHNICAL_DISCOVERY_REPORT.md) | Riset teknis D1–D8 dan protokol spike; belum ada spike yang dijalankan |
| [Product Decision Pack](docs/product-decisions/PRODUCT_DECISION_PACK.md) | Perbandingan opsi dan rekomendasi untuk OD-02, OD-05, OD-06, OD-09, OD-10 |
| [Stage A Feature Registry](docs/product-decisions/STAGE_A_FEATURE_REGISTRY.md) | 18 fitur Stage A dengan acceptance criteria; [XLSX](docs/product-decisions/STAGE_A_FEATURE_REGISTRY.xlsx) dan CSV per tab |
| [Biological Research Report](docs/research/BIOLOGICAL_RESEARCH_REPORT.md) | Riset bersumber orangutan Kalimantan dan bekantan |

**Laporan**

| File | Isi |
|---|---|
| [Project Status](reports/PROJECT_STATUS.md) | Status proyek, open decision, pertanyaan untuk ChatGPT dan Project Owner |

## Aturan singkat

Ringkasan ini tidak menambah aturan baru; sumber tiap aturan ada di tautannya.

- Project Owner memegang keputusan tertinggi. ChatGPT memegang mandat Product Director untuk keputusan operasional, desain produk, dokumentasi, dan teknis; visi utama, biaya, kepemilikan, dan tindakan besar yang tidak bisa dipulihkan tetap butuh persetujuan Project Owner ([DR-011](docs/project-bible/04_DECISION_LOG.md)).
- Project Bible v1.0 tetap berlaku sampai diganti lewat decision log ([01 §1](docs/project-bible/01_PROJECT_BIBLE_AND_RULES.md)).
- Semua perubahan lewat branch dan pull request ke `main`; merge setelah PR lolos review dan disetujui ChatGPT ([DR-011](docs/project-bible/04_DECISION_LOG.md), [workflow bagian 7](docs/PROJECT_DOCUMENTATION_WORKFLOW.md)).
- Setiap fitur punya Feature ID dan status. Fitur PROPOSED tidak dibangun ([01 §2](docs/project-bible/01_PROJECT_BIBLE_AND_RULES.md)).
- Repo ini **publik**. Jangan commit API key, token, password, kredensial, atau data pribadi ([workflow bagian 9](docs/PROJECT_DOCUMENTATION_WORKFLOW.md)).

## Tentang README ini

README ini adalah README navigasi: tanpa header versi dan tanpa changelog di dalam file. Riwayat perubahannya ada di commit dan pull request ([workflow bagian 6](docs/PROJECT_DOCUMENTATION_WORKFLOW.md)).
