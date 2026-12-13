# Stage A Feature Registry — Wildlife Rescue Park

| Field | Isi |
|---|---|
| Dokumen | `docs/product-decisions/STAGE_A_FEATURE_REGISTRY.md` (pendamping `STAGE_A_FEATURE_REGISTRY.xlsx` dan CSV) |
| Versi | 0.3.2 |
| Status | UNDER_REVIEW selama PR #5 terbuka (DR-012); status isi tetap PROPOSED. Semua 18 fitur tetap PROPOSED |
| Tanggal | 2026-12-10 |
| Penanggung jawab | Claude Idea Manager dan Claude Idea Analyst |
| Persetujuan | Belum ada. Direview ChatGPT sebagai Product Director (DR-011) di PR #5 |
| Terkait | [Product Decision Pack](PRODUCT_DECISION_PACK.md); [Technical Discovery Report](../../reports/discovery/TECHNICAL_DISCOVERY_REPORT.md); [Biological Research Report](../research/BIOLOGICAL_RESEARCH_REPORT.md); [03 §10](../project-bible/03_INITIAL_PRODUCT_BASELINE.md) (scope Stage A) |

> **Catatan ekspor (0.3.1):** registry ini diekspor dari Claude Sheet "WRP Stage A Feature Registry v0.3" (revisi 8, 10 Des 2026) ke repo pada Fase 2. Sheet itu tidak punya ekspor langsung lewat API, jadi XLSX dan CSV dibuat ulang dari nilai sel yang dibaca lewat konektor Claude Docs. Nilai sel sama; tampilan (warna pilihan dropdown, lebar kolom, format teks tebal di dalam sel) tidak identik. Perubahan isi hanya editorial dan penyesuaian rujukan ke DR-011, tercatat di tab Changelog repo. Singkatan `00`–`05 §x` merujuk ke file Project Bible di [`docs/project-bible/`](../project-bible/README.md).

## Isi

Sumber utama adalah [`STAGE_A_FEATURE_REGISTRY.xlsx`](STAGE_A_FEATURE_REGISTRY.xlsx). Setiap tab juga disimpan sebagai CSV (UTF-8) supaya perubahannya terbaca di diff:

| Tab | CSV | Baris |
|---|---|---|
| Registry | [`stage-a-feature-registry/01_registry.csv`](stage-a-feature-registry/01_registry.csv) | 21 |
| Kawasan dan zona | [`stage-a-feature-registry/02_kawasan-dan-zona.csv`](stage-a-feature-registry/02_kawasan-dan-zona.csv) | 10 |
| Cek ambang | [`stage-a-feature-registry/03_cek-ambang.csv`](stage-a-feature-registry/03_cek-ambang.csv) | 19 |
| Referensi ID | [`stage-a-feature-registry/04_referensi-id.csv`](stage-a-feature-registry/04_referensi-id.csv) | 57 |
| Changelog v0.3 | [`stage-a-feature-registry/05_changelog-v03.csv`](stage-a-feature-registry/05_changelog-v03.csv) | 15 |
| Perubahan v0.2 | [`stage-a-feature-registry/06_perubahan-v02.csv`](stage-a-feature-registry/06_perubahan-v02.csv) | 9 |
| Changelog repo | [`stage-a-feature-registry/07_changelog-repo.csv`](stage-a-feature-registry/07_changelog-repo.csv) | 10 |

Baris 1 tab Registry, Kawasan dan zona, serta Cek ambang adalah catatan; header tabel ada di baris 3. Kolom Status di tab Registry memakai pilihan PROPOSED, APPROVED, SPECIFIED, IMPLEMENTED, VERIFIED, DEPRECATED. Angka bertanda [draf] adalah usulan ambang yang perlu disetujui.

## Ringkasan fitur

Ringkasan ini dibuat dari tab Registry dan tidak menambah isi baru. Acceptance criteria dan catatan risiko lengkap ada di XLSX dan CSV.

| Feature ID | Nama fitur | Status | Bergantung pada fitur | Keputusan / pertanyaan terbuka |
|---|---|---|---|---|
| TECH-001 | Struktur proyek dan workflow repo | PROPOSED | — | OD-09 |
| WORLD-002 | Peta slice hutan dan sungai | PROPOSED | TECH-001 | OD-03 |
| BUILD-001 | Zona habitat yang bisa dibangun | PROPOSED | TECH-001, WORLD-002 | OD-06, OD-02 |
| SPEC-002 | Profil data orangutan Kalimantan | PROPOSED | — | REG-Q1 |
| SPEC-003 | Profil data bekantan | PROPOSED | — | REG-Q2 |
| HAB-003 | Validator kompatibilitas habitat dasar | PROPOSED | SPEC-002, SPEC-003, BUILD-001 | — |
| AI-002 | Kerangka AI satwa dengan state terbatas | PROPOSED | TECH-001, SPEC-002, SPEC-003 | REG-Q3, ONB-Q7 |
| ANIM-001 | Rig dan set animasi orangutan | PROPOSED | TECH-001 | OD-10, REG-Q7 |
| ANIM-002 | Rig dan set animasi bekantan | PROPOSED | TECH-001 | OD-10, REG-Q7 |
| AI-003 | Perilaku dan lokomosi orangutan | PROPOSED | AI-002, ANIM-001, SPEC-002, WORLD-002 | REG-Q4 |
| AI-004 | Perilaku dan lokomosi bekantan | PROPOSED | AI-002, ANIM-002, SPEC-003, WORLD-002 | REG-Q2, REG-Q4 |
| EXP-002 | Jalur jalan kaki pemain | PROPOSED | WORLD-002 | — |
| EXP-003 | Rute kano sederhana dan dermaga | PROPOSED | WORLD-002 | ONB-Q5, OD-02 |
| EXP-004 | Observasi dan penemuan dasar | PROPOSED | WORLD-002, AI-003, AI-004, SPEC-002, SPEC-003 | REG-Q6 |
| RESCUE-001 | Misi penyelamatan sederhana (draf kondisional) | PROPOSED | WORLD-002, EXP-002 atau EXP-003, HAB-003, SPEC-002, SPEC-003, TECH-002 | OD-05, REG-Q9 |
| LIFE-002 | Identitas individu minimal | PROPOSED | SPEC-002, SPEC-003 | REG-Q5 |
| TECH-002 | Save/load proof of concept | PROPOSED | TECH-001, BUILD-001, LIFE-002 | OD-02, OD-07 |
| UI-001 | Teks UI dan alasan penolakan yang bisa dilokalisasi | PROPOSED | TECH-001, HAB-003 | ONB-Q6 |

## Changelog

| Tanggal | Versi | Bagian | Perubahan | Alasan |
|---|---|---|---|---|
| 2026-12-10 | 0.3.2 | Header, Registry, Kawasan dan zona, Cek ambang, Referensi ID | Status UNDER_REVIEW selama PR #5 terbuka (status isi tetap PROPOSED). Rujukan persetujuan rutin diarahkan ke ChatGPT sebagai Product Director (DR-011); REG-Q7 tetap di Project Owner; baris DR-011 ditambahkan di Referensi ID; tab Changelog 0.3.1 menjadi Changelog repo. Tidak ada fitur atau status fitur yang berubah | Review Product Director pada PR #5 |
| 2026-12-10 | 0.3.1 | Seluruh registry | Diekspor dari Claude Sheet v0.3 ke XLSX, CSV, dan dokumen pendamping ini. Path Project Bible disesuaikan ke `docs/project-bible/`; tautan artifact privat di tab Referensi ID diganti path repo; tab Changelog 0.3.1 ditambahkan. Tidak ada fitur, status, atau acceptance criteria yang berubah | Fase 2, instruksi ChatGPT (DR-011) |
| 2026-12-10 | 0.3 | Seluruh registry | Rincian perubahan v0.3 ada di tab Changelog v0.3 | Review PO dan ChatGPT |
| 2026-12-10 | 0.2 | Seluruh registry | Rincian perubahan v0.2 ada di tab Perubahan v0.2 | Review PO |
