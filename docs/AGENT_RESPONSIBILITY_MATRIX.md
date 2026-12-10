# Agent Responsibility Matrix — Wildlife Rescue Park

| Field | Isi |
|---|---|
| Dokumen | `docs/AGENT_RESPONSIBILITY_MATRIX.md` |
| Versi | 0.1.1 |
| Status | PROPOSED |
| Tanggal | 2026-12-10 |
| Penanggung jawab | Claude Assistant Manager |
| Persetujuan | Belum ada. Menunggu Project Owner, setelah evaluasi ChatGPT |
| Terkait | [02 AI Team Collaboration Protocol](project-bible/02_AI_TEAM_COLLABORATION_PROTOCOL.md), [`PROJECT_DOCUMENTATION_WORKFLOW.md`](PROJECT_DOCUMENTATION_WORKFLOW.md), [`CHANGE_MANAGEMENT.md`](CHANGE_MANAGEMENT.md) |

Dokumen ini menjabarkan siapa mengerjakan apa, siapa yang memutuskan, dan siapa yang boleh mengubah status. Pembagian peran berasal dari instruksi Project Owner pada 2026-12-10 dan dibaca bersama [02 §1](project-bible/02_AI_TEAM_COLLABORATION_PROTOCOL.md).

## 1. Peran

| Peran | Tanggung jawab | Tidak boleh |
|---|---|---|
| **Project Owner (PO)** | Keputusan akhir: arah produk, scope, prioritas, persetujuan status, merge ke `main`. Menguji di Roblox Studio. Menjembatani ChatGPT dan Claude. | — |
| **ChatGPT** — Product Director, Game Design Authority, Research & Specification | Menjaga arah produk dan kualitas desain. Menulis spesifikasi dan acceptance criteria. Meriset untuk kebutuhan desain. Mereview laporan dan PR dari tim Claude terhadap maksud produk. | Mengklaim sudah memeriksa kode atau perilaku runtime tanpa file atau bukti uji (02 §1). Menyetujui atas nama PO. |
| **Claude Assistant Manager** | Mengoordinasikan semua agen Claude dan alur kerja. Menyusun brief tugas, memeriksa dependensi dan konflik, menggabungkan laporan, membuka PR, memelihara laporan status. | Mengubah keputusan produk yang sudah APPROVED (02 §1). Merge ke `main`. |
| **Claude Idea Analyst** | Riset, analisis, dan evaluasi: kelayakan, risiko, dependensi, sumber. Menyusun rekomendasi dengan alternatif. | Mengubah ide atau rekomendasi menjadi keputusan resmi. Menulis rekomendasi tanpa label REKOMENDASI. |
| **Claude Idea Manager** | Mengelola ide, backlog, feature registry, dan decision log. Memastikan spesifikasi terbaru mudah ditemukan. Melacak status fitur. | Menulis entri decision log sebelum PO memutuskan. Menaikkan status fitur tanpa persetujuan. |
| **Claude Builder Agents** | Implementasi teknis, scripting, dan pembangunan di Roblox Studio. Menjalankan spike eksperimen di place terpisah bila ditugaskan. Melaporkan hasil uji apa adanya. | Mengimplementasikan fitur yang belum SPECIFIED dan belum ditugaskan. Menandai VERIFIED. Memasukkan kode spike ke `src/`. |

## 2. Matriks RACI

R = mengerjakan · A = bertanggung jawab akhir (satu per baris) · C = dimintai masukan · I = diberi tahu

| Aktivitas | PO | ChatGPT | Asst. Manager | Idea Analyst | Idea Manager | Builder |
|---|---|---|---|---|---|---|
| Visi dan arah produk | A | R | C | C | I | I |
| Spesifikasi desain dan acceptance criteria | A | R | C | C | I | C |
| Riset untuk desain produk | A | R | I | C | I | — |
| Riset verifikasi bersumber (biologi, platform Roblox) | I | C | A | R | I | C |
| Rekomendasi untuk open decision (OD) | I | C | A | R | C | C |
| Keputusan produk (OD menjadi DR) | A/R | C | C | I | I | I |
| Mencatat keputusan di decision log | C | I | A | I | R | I |
| Feature registry dan backlog | I | C | A | C | R | I |
| Rencana implementasi yang menyentuh hal di 02 Stage 4 | A | C | C | C | I | R |
| Rencana implementasi rutin dalam spesifikasi yang sudah disetujui | I | I | A | C | I | R |
| Spike eksperimen di place terpisah | A (izin mulai) | I | C | C | I | R |
| Production coding | A (persetujuan rencana) | C | C | I | I | R |
| Pembangunan di Roblox Studio | A | I | C | I | I | R |
| Uji di Roblox Studio dan penetapan VERIFIED | A/R | I | C | I | I | R (bukti uji) |
| Membuat branch dan commit | I | — | A | R | R | R |
| Membuka pull request | I | I | A/R | — | — | — |
| Review pull request | A | R | R | C | C | C |
| Merge ke `main` | A/R | I | I | I | I | I |
| Changelog per dokumen | I | I | A | R | R | R |
| Laporan status proyek | I | I | A/R | C | C | C |
| Keamanan repo (secrets, pengaturan, branch protection) | A/R | — | C | — | — | C |

Catatan: 02 Stage 4 mewajibkan persetujuan PO bila rencana implementasi mengubah pengalaman inti, model data, ekonomi, aturan ekologis, persistensi, keamanan, atau arsitektur. Detail rutin di dalam spesifikasi yang sudah disetujui cukup diperiksa Assistant Manager.

## 3. Hak mengubah status

| Dari → ke | Diusulkan oleh | Disetujui oleh | Bukti wajib |
|---|---|---|---|
| (baru) → PROPOSED | Siapa pun | Tidak perlu | Punya ID dan masuk registry atau dokumen |
| PROPOSED → UNDER_REVIEW | Claude Assistant Manager | Tidak perlu | Tautan PR yang terbuka |
| UNDER_REVIEW → APPROVED | ChatGPT atau Assistant Manager | **Project Owner** | Persetujuan PO tercatat di PR; entri decision log bila keputusannya material |
| APPROVED → SPECIFIED | ChatGPT (menulis spesifikasi) | **Project Owner** | Dokumen spesifikasi dengan acceptance criteria yang dapat diuji |
| SPECIFIED → IMPLEMENTED | Builder yang ditugaskan | Assistant Manager | Laporan implementasi format 02 §4 dan tautan PR |
| IMPLEMENTED → VERIFIED | Assistant Manager | **Project Owner** | Hasil uji di Roblox Studio untuk setiap acceptance criteria |
| Status apa pun → DEPRECATED | Siapa pun | **Project Owner** | Alasan dan entri decision log; catatan lama tetap disimpan |

Status APPROVED dan VERIFIED tidak boleh diubah tanpa persetujuan PO dan bukti yang sesuai. Status `UNDER_REVIEW` masih usulan; lihat [`PROJECT_DOCUMENTATION_WORKFLOW.md`](PROJECT_DOCUMENTATION_WORKFLOW.md) bagian 6.

## 4. Aturan batas peran

1. Idea Analyst boleh menantang desain dengan bukti dan alternatif, tetapi rekomendasinya selalu diberi label REKOMENDASI dan tidak menjadi keputusan resmi.
2. Idea Manager menjaga backlog dan decision log. Entri decision log baru ditulis setelah PO memutuskan, memakai template di [04](project-bible/04_DECISION_LOG.md).
3. Builder Agents hanya mengerjakan fitur berstatus SPECIFIED yang sudah ditugaskan. Spike eksperimen boleh dikerjakan sebelum itu bila PO mengizinkan, di place terpisah, dan hasilnya tidak pernah berstatus VERIFIED.
4. Bila agen menemukan pendekatan teknis yang mengubah perilaku pemain atau asumsi desain, agen berhenti dan mengikuti change control di 02 §5.
5. Assistant Manager menggabungkan hasil semua agen ke satu laporan berisi: tujuan, hasil, dokumen atau kode yang berubah, sumber, risiko, status, dan langkah berikutnya.

## 5. Catatan pelaksanaan

- Peran agen Claude dijalankan di dalam sesi Claude. Satu sesi bisa memegang beberapa peran, dan subagen bisa dipakai untuk riset. Setiap laporan menyebut peran yang menghasilkan bagian tersebut. Pemisahan hak keputusan tetap berlaku walaupun perannya dijalankan sesi yang sama.
- ChatGPT dan Claude tidak berbagi memori atau percakapan. Repository, brief tugas, pull request, dan laporan adalah jembatannya (02 §6).

## 6. Perbedaan dengan Project Bible yang perlu diputuskan PO

| Hal | 02 §1 (APPROVED WORKFLOW BASELINE) | Instruksi PO 2026-12-10 | Usulan |
|---|---|---|---|
| Peran ChatGPT | Product Design Partner | Product Director, Game Design Authority, Research & Specification | Perbarui 02 §1 lewat entri decision log baru |
| Riset | Idea Analyst mengevaluasi proposal | ChatGPT juga memegang Research | Pembagian di matriks ini: ChatGPT untuk riset desain, Idea Analyst untuk riset verifikasi bersumber |
| Peran Idea Manager | Backlog, registry, tautan dokumen, decision log | Pengelolaan ide, feature registry, dan decision log | Sejalan; tidak perlu perubahan |
| Status dokumen | 01 §2 tanpa UNDER_REVIEW | Menambah UNDER_REVIEW | Lihat `PROJECT_DOCUMENTATION_WORKFLOW.md` bagian 6 |

Matriks ini tidak mengubah 02. Sampai PO memutuskan, 02 §1 tetap berlaku bila ada konflik.

## Changelog

| Tanggal | Versi | Bagian | Perubahan | Alasan |
|---|---|---|---|---|
| 2026-12-10 | 0.1.1 | Header, bagian 1, 4, dan 6 | Editorial: tautan Project Bible diarahkan ke `docs/project-bible/` | Migrasi Fase 1 |
| 2026-12-10 | 0.1.0 | Seluruh dokumen | Dokumen dibuat | Instruksi Project Owner: pembagian peran dan workflow GitHub |
