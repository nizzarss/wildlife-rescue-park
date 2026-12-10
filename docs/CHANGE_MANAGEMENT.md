# Change Management — Wildlife Rescue Park

| Field | Isi |
|---|---|
| Dokumen | `docs/CHANGE_MANAGEMENT.md` |
| Versi | 1.0.0 |
| Status | APPROVED |
| Tanggal | 2026-12-10 |
| Penanggung jawab | Claude Assistant Manager |
| Persetujuan | ChatGPT sebagai Product Director (DR-011), dicatat sebagai [DR-015](project-bible/04_DECISION_LOG.md). Arahan untuk mengubah status menjadi APPROVED setelah penyesuaian final disampaikan dalam [komentar review PR #4](https://github.com/nizzarss/wildlife-rescue-park/pull/4#pullrequestreview-6274893518) (review bertipe komentar, bukan APPROVE). Persetujuan final tercatat saat ChatGPT menyetujui [PR #6](https://github.com/nizzarss/wildlife-rescue-park/pull/6) dan menjalankan merge |
| Terkait | [04 DR-011](project-bible/04_DECISION_LOG.md), [01 §3 dan §11](project-bible/01_PROJECT_BIBLE_AND_RULES.md), [02 §5](project-bible/02_AI_TEAM_COLLABORATION_PROTOCOL.md), [04 Decision Log](project-bible/04_DECISION_LOG.md), [`PROJECT_DOCUMENTATION_WORKFLOW.md`](PROJECT_DOCUMENTATION_WORKFLOW.md) |

Dokumen ini mengatur bagaimana perubahan pada dokumen, keputusan, dan status dicatat dan disetujui, supaya tidak ada perubahan arah yang terjadi diam-diam. Dokumen ini melengkapi aturan yang sudah ada di 01 §3, 01 §11, dan 02 §5, bukan menggantikannya.

## 1. Jenis perubahan

| Jenis | Contoh | Persetujuan | Versi | Entri decision log |
|---|---|---|---|---|
| Editorial | Salah ketik, path, format, tautan rusak | Review Assistant Manager; ChatGPT saat merge | PATCH | Tidak |
| Substantif | Menambah riset, memperjelas rekomendasi, menambah acceptance criteria pada fitur PROPOSED | Review dan merge oleh ChatGPT | MINOR | Tidak, kecuali mengubah keputusan |
| Keputusan | Menutup open decision, mengubah aturan atau fitur APPROVED, mengubah scope Stage A | **ChatGPT** secara eksplisit (DR-011); **Project Owner** untuk hal di [matriks bagian 2](AGENT_RESPONSIBILITY_MATRIX.md) | MAJOR untuk dokumen yang aturannya berubah | **Ya** |
| Status | Menaikkan atau menurunkan status fitur atau dokumen | Sesuai tabel di [`AGENT_RESPONSIBILITY_MATRIX.md`](AGENT_RESPONSIBILITY_MATRIX.md) bagian 4 | Mengikuti perubahan isinya | Ya, untuk APPROVED, VERIFIED, dan DEPRECATED yang material |

Bila ragu antara dua jenis, pakai jenis yang lebih ketat.

## 2. Alur perubahan

1. **Catat permintaan.** Sumber permintaan (PO, keputusan atau review ChatGPT, temuan agen) ditulis di deskripsi PR.
2. **Analisis dampak.** Assistant Manager mendaftar file, Feature ID, Decision ID, dan dependensi yang terdampak.
3. **Kerjakan di branch.** Satu PR untuk satu tujuan. Perubahan yang tidak berkaitan dipisah.
4. **Perbarui changelog** di setiap file yang berubah.
5. **Buka PR** dengan template di bagian 9.
6. **Review** oleh ChatGPT dan Assistant Manager sesuai jenis perubahan.
7. **Persetujuan dan merge.** ChatGPT menyetujui sesuai DR-011; hal yang dikecualikan di matriks bagian 2 juga butuh persetujuan PO. Persetujuan ditulis di PR sebelum merge, lalu ChatGPT menjalankan merge sendiri ([DR-014](project-bible/04_DECISION_LOG.md)).
8. **Catat keputusan** di decision log bila jenisnya Keputusan, lewat PR yang sama atau PR lanjutan yang dirujuk.

Bila agen menemukan pendekatan teknis yang mengubah perilaku pemain atau asumsi desain, agen berhenti dan mengikuti 02 §5: jelaskan konfliknya, beri alternatif, sebut biaya dan akibatnya, lalu tunggu keputusan ChatGPT, atau PO bila hal itu dikecualikan dari mandat DR-011.

## 3. Format changelog

Setiap dokumen ditutup dengan bagian **Changelog**, kecuali README navigasi ([`PROJECT_DOCUMENTATION_WORKFLOW.md`](PROJECT_DOCUMENTATION_WORKFLOW.md) bagian 6), yang riwayatnya tercatat di commit dan deskripsi pull request. Entri terbaru di atas.

```markdown
## Changelog

| Tanggal | Versi | Bagian | Perubahan | Alasan |
|---|---|---|---|---|
| 2026-12-10 | 1.0.0 | Header, bagian 2 | Status APPROVED (DR-015). Langkah 7: merge dijalankan ChatGPT setelah persetujuan tercatat (DR-014); PO hanya menyetujui hal yang dikecualikan | Komentar review Product Director pada PR #4; persetujuan final lewat PR #6 |
| YYYY-MM-DD | x.y.z | Bagian yang berubah | Apa yang berubah | Mengapa, dan rujukan PR, DR, atau review |
```

Deskripsi PR untuk perubahan material juga memuat semua isi wajib 01 §11: judul dan versi dokumen, status, ringkasan perubahan, alasan, dependensi dan sistem terdampak, serta ID entri decision log.

## 4. Decision log

- Decision log di [04](project-bible/04_DECISION_LOG.md) bersifat **tambah saja**. Entri lama tidak dihapus dan tidak ditulis ulang.
- Keputusan yang diganti tetap tercatat. Entri baru menyebut `Menggantikan: DR-xxx`, dan entri lama diberi catatan `Digantikan oleh: DR-yyy` tanpa mengubah isinya.
- Nomor DR berlanjut dari entri terakhir (saat ini DR-010).
- Open decision (OD-xx di 03 §12) menjadi DR hanya setelah ChatGPT memutuskannya sesuai DR-011, atau PO untuk hal yang dikecualikan. Setiap DR memuat alasan, dampak, dan status. Rekomendasi tim tidak pernah ditulis sebagai DR.
- Format entri memakai template yang sudah ada di 04:

```text
### DR-XXX — Short decision title
- Date:
- Request / context:
- Options considered:
- Decision:
- Rationale:
- Impacted documents / systems:
- Status:
- Approved by:
```

Bila dua dokumen bertentangan, entri decision log terbaru yang sudah disetujui yang berlaku. Bila tetap tidak jelas, tanyakan ke ChatGPT (atau PO untuk hal yang dikecualikan) dan jangan memilih sendiri (README Project Bible).

## 5. Perubahan status

- Setiap perubahan status mengikuti tabel hak di [`AGENT_RESPONSIBILITY_MATRIX.md`](AGENT_RESPONSIBILITY_MATRIX.md) bagian 4.
- APPROVED dan VERIFIED tidak boleh diturunkan, dinaikkan, atau diubah isinya tanpa persetujuan ChatGPT (atau PO untuk hal yang dikecualikan) dan bukti.
- VERIFIED hanya diberikan setelah uji di Roblox Studio terhadap setiap acceptance criteria. Kode yang sudah dibuat belum berarti selesai (02 §8).
- Hasil spike eksperimen selalu diberi label "EKSPERIMEN: bukan fitur, tidak VERIFIED".

## 6. Revisi dari ChatGPT

Setiap kali ChatGPT memberi revisi, Assistant Manager:

1. Mengevaluasi revisi itu terhadap Project Bible dan decision log yang berlaku.
2. Mendaftar file yang terdampak, beserta Feature ID dan Decision ID-nya.
3. Menandai bagian revisi yang mengubah keputusan APPROVED atau menyentuh hal yang dikecualikan di matriks bagian 2. Bagian yang menyentuh hal yang dikecualikan butuh persetujuan PO secara eksplisit.
4. Mengusulkan pembaruan di branch baru. Keputusan lama yang masih berlaku tidak dihapus; yang diganti ditandai sebagai digantikan.
5. Melaporkan kepada ChatGPT apa yang diterapkan, apa yang ditunda, dan apa yang perlu diputuskan, dan memasukkan ringkasannya ke laporan berkala untuk PO.

Revisi ChatGPT yang bertentangan dengan keputusan APPROVED tidak diterapkan diam-diam; perubahan itu dicatat sebagai DR baru. Bila instruksi agen bertentangan dengan keputusan ChatGPT, perubahan yang berkonflik dihentikan dan dilaporkan untuk diselesaikan (DR-011).

## 7. Memindahkan dan mengganti nama file

- Pakai `git mv` supaya riwayat file tetap tersambung.
- Perbaiki semua referensi path ke file itu di PR yang sama. Cek dengan pencarian teks di seluruh repo sebelum membuka PR.
- Tinggalkan file penunjuk di lokasi lama bila file itu pernah dirujuk dari luar repo.
- Jangan memindahkan banyak dokumen sekaligus sebelum referensi path di dalamnya diperiksa dan diperbaiki.

## 8. Membatalkan perubahan

- Perubahan yang sudah di-merge dibatalkan dengan `git revert` lewat PR baru, bukan dengan menulis ulang riwayat.
- Dilarang force push, menghapus `main`, atau menghapus branch orang lain.
- Data rahasia yang terlanjur ter-commit dianggap bocor: cabut dan ganti kredensialnya dulu, lalu bersihkan riwayat dengan persetujuan PO (menulis ulang riwayat adalah tindakan yang tidak bisa dipulihkan).

## 9. Template deskripsi pull request

```markdown
## Tujuan
<Apa yang ingin dicapai dan sumber permintaannya>

## Perubahan
| File | Versi | Status | Ringkasan |
|---|---|---|---|

## Jenis perubahan
Editorial / Substantif / Keputusan / Status

## ID terkait
Feature ID: ...  Decision ID: ...

## Dampak dan dependensi
<File, sistem, atau keputusan lain yang terdampak>

## Perlu evaluasi ChatGPT
<Bagian spesifik>

## Perlu keputusan
<Pertanyaan bernomor untuk ChatGPT; tandai yang butuh Project Owner sesuai matriks bagian 2>

## Pemeriksaan
- [ ] Tautan relatif sudah dicek
- [ ] Header versi dan status ada
- [ ] Changelog diperbarui
- [ ] Tidak ada data rahasia atau data pribadi
- [ ] Tidak ada file lama yang dihapus
```

## Changelog

| Tanggal | Versi | Bagian | Perubahan | Alasan |
|---|---|---|---|---|
| 2026-12-10 | 0.2.0 | Bagian 1, 2, 4, 5, 6, 8, 9 | Mandat DR-011: persetujuan dan merge oleh ChatGPT kecuali hal yang dikecualikan; aturan konflik; rujukan matriks bagian 4 | DR-011 |
| 2026-12-10 | 0.1.2 | Header dan bagian 4 | Editorial: tautan Project Bible diarahkan ke `docs/project-bible/` | Migrasi Fase 1 |
| 2026-12-10 | 0.1.1 | Bagian 3 | Rujukan ke pengecualian README navigasi | Konsistensi dengan PROJECT_DOCUMENTATION_WORKFLOW.md 0.2.0 (review ChatGPT atas PR #1) |
| 2026-12-10 | 0.1.0 | Seluruh dokumen | Dokumen dibuat | Instruksi Project Owner: changelog dan kontrol perubahan untuk semua dokumen |
