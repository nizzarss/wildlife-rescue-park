# Agent Responsibility Matrix — Wildlife Rescue Park

| Field | Isi |
|---|---|
| Dokumen | `docs/AGENT_RESPONSIBILITY_MATRIX.md` |
| Versi | 1.0.0 |
| Status | APPROVED |
| Tanggal | 2026-12-10 |
| Penanggung jawab | Claude Assistant Manager |
| Persetujuan | ChatGPT sebagai Product Director (DR-011), dicatat sebagai [DR-015](project-bible/04_DECISION_LOG.md). Arahan untuk mengubah status menjadi APPROVED setelah penyesuaian final disampaikan dalam [komentar review PR #4](https://github.com/nizzarss/wildlife-rescue-park/pull/4#pullrequestreview-6274893518) (review bertipe komentar, bukan APPROVE). Persetujuan final tercatat saat ChatGPT menyetujui [PR #6](https://github.com/nizzarss/wildlife-rescue-park/pull/6) dan menjalankan merge |
| Terkait | [04 DR-011](project-bible/04_DECISION_LOG.md), [02 AI Team Collaboration Protocol](project-bible/02_AI_TEAM_COLLABORATION_PROTOCOL.md), [`PROJECT_DOCUMENTATION_WORKFLOW.md`](PROJECT_DOCUMENTATION_WORKFLOW.md), [`CHANGE_MANAGEMENT.md`](CHANGE_MANAGEMENT.md) |

Dokumen ini menjabarkan siapa mengerjakan apa, siapa yang memutuskan, dan siapa yang boleh mengubah status. Pembagian peran berasal dari instruksi Project Owner pada 2026-12-10. Sejak mandat Product Director ([DR-011](project-bible/04_DECISION_LOG.md)), sebagian besar persetujuan dipegang ChatGPT. Hal yang dikecualikan di bagian 2 tetap butuh persetujuan Project Owner.

## 1. Peran

| Peran | Tanggung jawab | Tidak boleh |
|---|---|---|
| **Project Owner (PO)** | Hak keputusan tertinggi. Memutuskan hal yang dikecualikan dari mandat (bagian 2). Bisa mengubah atau mencabut mandat DR-011 kapan saja. Menerima laporan berkala. Menguji di Roblox Studio. | — |
| **ChatGPT** — Product Director (mandat DR-011) | Memutuskan hal operasional, desain produk, dokumentasi, dan teknis tanpa menunggu PO untuk setiap keputusan. Mengevaluasi dan menyetujui hasil kerja serta PR berdasarkan Project Bible dan visi produk. Menyetujui dan merge PR yang lolos review. Menulis spesifikasi dan acceptance criteria. | Memutuskan hal yang dikecualikan di bagian 2. Mengklaim sudah memeriksa kode atau perilaku runtime tanpa file atau bukti uji (02 §1). |
| **Claude Assistant Manager** | Mengoordinasikan semua agen Claude dan alur kerja. Melaporkan progres kepada ChatGPT dan menyusun laporan berkala untuk PO. Menyusun brief tugas, memeriksa dependensi dan konflik, membuka PR. Menghentikan perubahan yang bertentangan dengan keputusan ChatGPT dan melaporkannya. | Mengubah keputusan ChatGPT atau PO. Merge tanpa persetujuan yang tercatat. |
| **Claude Idea Analyst** | Riset, analisis, dan evaluasi: kelayakan, risiko, dependensi, sumber. Menyusun rekomendasi dengan alternatif. | Mengubah ide atau rekomendasi menjadi keputusan resmi. Menulis rekomendasi tanpa label REKOMENDASI. |
| **Claude Idea Manager** | Mengelola ide, backlog, feature registry, dan decision log. Mencatat setiap keputusan penting beserta alasan, dampak, dan statusnya. Melacak status fitur. | Menulis entri decision log untuk keputusan yang belum diambil ChatGPT atau PO. Menaikkan status fitur tanpa persetujuan. |
| **Claude Builder Agents** | Implementasi teknis, scripting, dan pembangunan di Roblox Studio. Menjalankan spike eksperimen di place terpisah bila ditugaskan. Melaporkan hasil uji apa adanya. | Mengimplementasikan fitur yang belum SPECIFIED dan belum ditugaskan. Menandai VERIFIED. Memasukkan kode spike ke `src/`. |

## 2. Hal yang tetap butuh persetujuan Project Owner

Sesuai DR-011, tidak ada pihak yang boleh melakukan hal berikut tanpa persetujuan PO:

1. Mengubah visi utama game (00 Master Project Vision).
2. Mengeluarkan biaya, termasuk Robux, aset berbayar, jasa pihak ketiga, dan langganan layanan.
3. Mengubah kepemilikan: pemilik experience atau grup Roblox, pemilik aset, pemilik dan pengaturan repository.
4. Tindakan besar yang tidak bisa dipulihkan, misalnya menghapus data pemain, menghapus repository atau branch utama, atau menulis ulang riwayat Git.
5. Mengubah atau mencabut mandat DR-011.

Bila ragu apakah suatu keputusan masuk daftar ini, perlakukan sebagai butuh persetujuan PO.

## 3. Matriks RACI

R = mengerjakan · A = bertanggung jawab akhir (satu per baris) · C = dimintai masukan · I = diberi tahu

| Aktivitas | PO | ChatGPT | Asst. Manager | Idea Analyst | Idea Manager | Builder |
|---|---|---|---|---|---|---|
| Visi utama game | A | R | C | C | I | I |
| Arah produk dalam batas visi | I | A/R | C | C | I | I |
| Spesifikasi desain dan acceptance criteria | I | A/R | C | C | I | C |
| Riset untuk desain produk | I | A/R | I | C | I | — |
| Riset verifikasi bersumber (biologi, platform Roblox) | I | C | A | R | I | C |
| Rekomendasi untuk open decision (OD) | I | C | A | R | C | C |
| Keputusan produk dan teknis (OD menjadi DR), di luar bagian 2 | I | A/R | C | I | I | I |
| Keputusan yang dikecualikan di bagian 2 | A/R | C | C | I | I | I |
| Mencatat keputusan di decision log | I | C | A | I | R | I |
| Feature registry dan backlog | I | C | A | C | R | I |
| Rencana implementasi yang menyentuh hal di 02 Stage 4 | I | A | C | C | I | R |
| Rencana implementasi rutin dalam spesifikasi yang sudah disetujui | — | I | A | C | I | R |
| Spike eksperimen di place terpisah | C (akses Studio) | A | C | C | I | R |
| Production coding | I | A | C | I | I | R |
| Pembangunan di Roblox Studio | C (akses Studio) | A | C | I | I | R |
| Uji di Roblox Studio | R | A | C | I | I | R |
| Penetapan VERIFIED | I | A | C | I | I | R (bukti uji) |
| Membuat branch dan commit | I | — | A | R | R | R |
| Membuka pull request | I | I | A/R | — | — | — |
| Review pull request | I | A/R | R | C | C | C |
| Merge ke `main` | I | A/R | C | I | I | I |
| Changelog per dokumen | I | I | A | R | R | R |
| Laporan progres untuk ChatGPT | I | I | A/R | C | C | C |
| Laporan berkala untuk PO | I | C | A/R | C | C | C |
| Keamanan dan pengaturan repo (secrets, branch protection, akses) | A/R | C | C | — | — | C |

Catatan: "C (akses Studio)" berarti spike dan pembangunan butuh Roblox Studio yang terbuka di komputer PO; ChatGPT memutuskan isinya, PO menyediakan aksesnya. Persetujuan rencana di 02 Stage 4 kini dipegang ChatGPT, kecuali rencananya menyentuh bagian 2.

## 4. Hak mengubah status

| Dari → ke | Diusulkan oleh | Disetujui oleh | Bukti wajib |
|---|---|---|---|
| (baru) → PROPOSED | Siapa pun | Tidak perlu | Punya ID dan masuk registry atau dokumen |
| PROPOSED → UNDER_REVIEW (dokumen dan PR saja) | Claude Assistant Manager | Tidak perlu | Tautan PR yang terbuka |
| UNDER_REVIEW → APPROVED (dokumen) | Assistant Manager | **ChatGPT** (PO bila menyentuh bagian 2) | Persetujuan tercatat di PR; entri decision log bila keputusannya material |
| UNDER_REVIEW → PROPOSED (dokumen) | Assistant Manager | Tidak perlu | Review selesai tanpa persetujuan isi; ditulis di commit terakhir sebelum merge (DR-015) |
| PROPOSED → APPROVED (fitur) | Idea Manager atau ChatGPT | **ChatGPT** (PO bila menyentuh bagian 2) | Persetujuan tercatat di PR atau decision log |
| APPROVED → SPECIFIED | ChatGPT (menulis spesifikasi) | **ChatGPT** | Dokumen spesifikasi dengan acceptance criteria yang dapat diuji |
| SPECIFIED → IMPLEMENTED | Builder yang ditugaskan | Assistant Manager | Laporan implementasi format 02 §4 dan tautan PR |
| IMPLEMENTED → VERIFIED | Assistant Manager | **ChatGPT** | Hasil uji di Roblox Studio untuk setiap acceptance criteria |
| Status apa pun → DEPRECATED | Siapa pun | **ChatGPT** (PO bila menyentuh bagian 2) | Alasan dan entri decision log; catatan lama tetap disimpan |

Status APPROVED dan VERIFIED tidak boleh diubah tanpa persetujuan dan bukti yang sesuai. VERIFIED tetap mensyaratkan uji di Roblox Studio, bukan hanya review dokumen. Status `UNDER_REVIEW` hanya untuk dokumen dan PR, bukan untuk fitur ([DR-012](project-bible/04_DECISION_LOG.md)).

## 5. Aturan batas peran

1. Idea Analyst boleh menantang desain dengan bukti dan alternatif, tetapi rekomendasinya selalu diberi label REKOMENDASI dan tidak menjadi keputusan resmi.
2. Idea Manager mencatat setiap keputusan penting di [04](project-bible/04_DECISION_LOG.md) beserta alasan, dampak, dan statusnya, setelah keputusan itu diambil ChatGPT atau PO, memakai template di file tersebut.
3. Builder Agents hanya mengerjakan fitur berstatus SPECIFIED yang sudah ditugaskan. Spike eksperimen boleh dikerjakan sebelum itu bila ChatGPT mengizinkan, di place terpisah, dan hasilnya tidak pernah berstatus VERIFIED.
4. Bila agen menemukan pendekatan teknis yang mengubah perilaku pemain atau asumsi desain, agen berhenti dan mengikuti change control di 02 §5, dengan ChatGPT sebagai pengambil keputusan kecuali hal itu masuk bagian 2.
5. **Konflik:** bila instruksi agen bertentangan dengan keputusan ChatGPT, perubahan yang berkonflik dihentikan dan dilaporkan untuk diselesaikan. Tidak ada agen yang memilih sendiri.
6. Assistant Manager menggabungkan hasil semua agen ke satu laporan berisi: tujuan, hasil, dokumen atau kode yang berubah, sumber, risiko, status, dan langkah berikutnya.

## 6. Catatan pelaksanaan

- Peran agen Claude dijalankan di dalam sesi Claude. Satu sesi bisa memegang beberapa peran, dan subagen bisa dipakai untuk riset. Setiap laporan menyebut peran yang menghasilkan bagian tersebut. Pemisahan hak keputusan tetap berlaku walaupun perannya dijalankan sesi yang sama.
- ChatGPT dan Claude tidak berbagi memori atau percakapan. Repository, brief tugas, pull request, dan laporan adalah jembatannya (02 §6). Keputusan ChatGPT sampai ke tim Claude lewat PO atau lewat komentar dan review di GitHub.
- **Merge:** ChatGPT menjalankan merge sendiri lewat tindakan GitHub-nya setelah persetujuannya tercatat di PR; PO tidak perlu menekan tombol merge untuk pekerjaan rutin ([DR-014](project-bible/04_DECISION_LOG.md)).

## 7. Perbedaan dengan Project Bible

| Hal | Project Bible | Keadaan sekarang |
|---|---|---|
| Wewenang persetujuan | 01 §1 dan 02 §1–§2 versi 1.0.0: PO menyetujui | Diselaraskan di 01 dan 02 versi 2.0.0: ChatGPT menyetujui sesuai DR-011, kecuali bagian 2 |
| Peran ChatGPT | 02 §1: Product Design Partner | Product Director dengan mandat DR-011 |
| Riset | 02 §1: Idea Analyst mengevaluasi proposal | ChatGPT untuk riset desain, Idea Analyst untuk riset verifikasi bersumber |
| Status dokumen | 01 §2 versi 1.0.0 tanpa UNDER_REVIEW | 01 §2 versi 2.0.0 memuat UNDER_REVIEW khusus dokumen dan PR (DR-012) |

Teks 01 §1, 01 §2, dan 02 §1–§2 sudah diselaraskan di versi 2.0.0. Peran ChatGPT di 02 §1 kini Product Director (DR-011).

## Changelog

| Tanggal | Versi | Bagian | Perubahan | Alasan |
|---|---|---|---|---|
| 2026-12-10 | 1.0.0 | Header, bagian 4, 6 | Status APPROVED (DR-015). Baris UNDER_REVIEW → PROPOSED untuk dokumen; catatan merge diganti keputusan DR-014 | Komentar review Product Director pada PR #4; persetujuan final lewat PR #6 |
| 2026-12-10 | 0.2.0 | Bagian 1–7 | UNDER_REVIEW khusus dokumen dan PR (DR-012); tabel perbedaan dengan Project Bible diperbarui setelah 01 dan 02 versi 2.0.0. Mandat DR-011: persetujuan berpindah ke ChatGPT; bagian baru tentang hal yang tetap butuh PO; aturan konflik; laporan untuk ChatGPT dan PO | DR-011 |
| 2026-12-10 | 0.1.1 | Header, bagian 1, 4, dan 6 | Editorial: tautan Project Bible diarahkan ke `docs/project-bible/` | Migrasi Fase 1 |
| 2026-12-10 | 0.1.0 | Seluruh dokumen | Dokumen dibuat | Instruksi Project Owner: pembagian peran dan workflow GitHub |
