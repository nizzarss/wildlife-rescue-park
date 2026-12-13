# Arahan Project Owner 2026-12-13 — Konsep Dunia, Bioma, Multiplayer, Rilis 1

| Field | Isi |
|---|---|
| Dokumen | `docs/product-decisions/PO_DIRECTION_2026-12-13.md` |
| Versi | 0.1.0 |
| Status | PROPOSED — isi keputusan sudah disetujui Project Owner; integrasi ke Product Bible dan decision log menunggu Product Director |
| Tanggal | 2026-12-13 |
| Penanggung jawab | Claude Assistant Manager |
| Persetujuan | Keputusan di bagian 2 diberikan Project Owner lewat chat pada 2026-12-13, 10:37–13:29 WIB. Belum ada entri DR; penulisan DR dan perubahan Product Bible adalah wewenang Product Director (DR-011) |
| Terkait | [Product Bible v1.2](../product/WILDLIFE_RESCUE_PARK_PRODUCT_BIBLE.md); [04 Decision Log](../project-bible/04_DECISION_LOG.md); [Konsep dunia](WORLD_CONCEPT_SANCTUARY_SITE.md); [Spesifikasi katalog](CATALOG_SPEC.md) |

Dokumen ini mencatat arahan Project Owner (PO) hari ini supaya tidak ada perubahan arah yang terjadi diam-diam. **Product Bible dan decision log tidak diubah oleh dokumen ini.** Bagian 3 berisi usulan perubahannya untuk diputuskan dan ditulis Product Director (PD).

## 1. Ringkasan

Gambaran PO: game ini seperti Planet Zoo, tetapi berbasis konservasi.
- Pemain menerima lahan alam asli yang masih mentah dan membangun **habitat buatan** di atasnya untuk satwa dari seluruh dunia.
- Bioma dan habitat harus sesuai aslinya; tidak boleh asal-asalan.
- Satwa didapat dari misi penyelamatan.
- Pemain juga bisa menjelajahi dunianya, misalnya naik perahu di sungai atau berjalan di jalur yang dibangunnya sendiri.

## 2. Keputusan PO

| ID sementara | Keputusan | Waktu (WIB) | Bagian Product Bible yang terdampak |
|---|---|---|---|
| PO-1213-01 | **Habitat buatan di atas lahan alam asli.** Bioma adalah habitat yang dibangun pemain, bukan wilayah tetap di peta. Habitat berbeda boleh bersebelahan dan terlihat menyambung, tetapi tetap terpisah ("menyambung tapi tidak satu") | 10:51, 13:01 | §3.1, §3.2 (selaras PD-001 dan PD-005) |
| PO-1213-02 | **Bioma dan satwa dari seluruh dunia**, tidak khusus Kalimantan | 12:57 | §3.4 (latar awal Borneo), §12.1 |
| PO-1213-03 | **Iklim lahan tropis.** Habitat untuk iklim lain dibangun dengan fasilitas buatan | 13:25 | §3.4 |
| PO-1213-04 | **Lahan awal mentah dan alami, bukan lahan rusak.** Pemain tidak perlu membersihkannya. Pohon, semak, dan batu alami di lahan pemain boleh dipindah atau ditebang | 13:25 | §3.2, §4.2 |
| PO-1213-05 | **Bentang alam beragam:** genangan, gundukan, dataran tinggi dan rendah, perbukitan, sungai yang alurnya tidak monoton, dan air terjun alami | 10:51 | §3.2 (world anchors) |
| PO-1213-06 | **Model multiplayer:** setiap pemain membangun di server sendiri dan bisa mengajak teman | 13:29 | §15 (OPEN: shared/privat) |
| PO-1213-07 | **Eksplorasi dan rekreasi inti.** Pemain menjelajah dunia dengan perahu kecil di sungai dan jalur buatan sendiri; fasilitasnya harus dibangun dulu | 13:09 | §8 (kano tercatat sebagai fitur nanti); selaras DR-006 |
| PO-1213-08 | **Isi Rilis 1:** habitat hutan hujan tropis dan sabana; enam satwa (orangutan, harimau Sumatra, kukang, singa, badak putih, cheetah); perahu | 13:25 | §12.1 |
| PO-1213-09 | **Standar visual:** tidak harus setara game PC berat, tetapi objek dibuat semaksimal mungkin di Blender, enak dipandang, dan tetap terasa alami | 10:51 | §13.1 |
| PO-1213-10 | **Katalog objek** disediakan untuk pemain: bangunan, kebutuhan penangkaran, fasilitas satwa, kebutuhan bioma, fasilitas eksplorasi dan rekreasi, serta hiasan | 13:13 | §4.3 |

## 3. Usulan perubahan Product Bible (untuk PD)

| Bagian | Isi sekarang | Usulan |
|---|---|---|
| §3.1 | Satu sanctuary dengan zona bioma yang dibuka bertahap | Tambahkan: zona yang dibuka adalah **lahan**; bioma dibangun pemain sebagai habitat buatan di lahan itu (PO-1213-01) |
| §3.2 World constraints | Jangkar alam seperti sungai, punggungan, atau air terjun boleh dipakai bila desain level membutuhkannya | Tetapkan jangkar: sungai utama, air terjun, perbukitan, dan hutan pembingkai. Pohon, semak, batu, genangan, dan gundukan di lahan pemain bisa diubah (PO-1213-04, PO-1213-05) |
| §3.4 | Latar awal terinspirasi Borneo; contoh spesies orangutan dan bekantan | Ganti dengan: lahan alam tropis; habitat hutan hujan tropis menjadi bioma pertama; cakupan satwa global (PO-1213-02, PO-1213-03) |
| §8 | Kano sebagai fitur nanti | Perahu menjadi fitur Rilis 1; dermaga wajib dibangun sebelum perahu bisa dipakai (PO-1213-07) |
| §12.1 | Satu spesies dulu; spesies kedua bila memungkinkan | Rilis 1 berisi dua habitat dan enam satwa. Tetap dibangun berurutan: satu satwa lengkap dulu (PO-1213-08) |
| §14 | Snapshot konteks prototipe 10 Desember | Perbarui setelah PD mereview PR #9, #10, dan #11 |
| §15 | Model multiplayer OPEN | Tutup: satu sanctuary per server, bisa mengajak teman (PO-1213-06). Sisa OPEN: izin teman, ukuran peta final, arsitektur simpanan |

Usulan entri decision log: DR-016 sampai DR-025, satu entri per keputusan di bagian 2. Format dan isinya ditulis PD sesuai template 04.

## 4. Yang masih usulan Claude, bukan keputusan PO

- Urutan pembangunan delapan tahap (keputusan → dunia alam → gerak dan kamera → inti builder → orangutan → penyelamatan → taman dan perahu → sabana).
- Tujuh bioma (hutan hujan tropis, sabana, lahan basah dan mangrove, gurun, hutan beriklim sedang, taiga dan pegunungan, tundra) dan daftar satwa di luar enam satwa Rilis 1.
- Aturan bioma: kecocokan bioma adalah aturan keras (merah), asal benua tanaman adalah aturan lunak (kuning atau bonus).
- Ukuran peta sekitar 2048 × 2048 stud, yang harus diuji di HP.
- Perahu yang mengikuti alur sungai (bukan fisika bebas), dan jalur modular lebih dulu sebelum jalur yang digambar bebas.
- Katalog 235 objek beserta tahap rilis dan tahap bangunnya ([spesifikasi katalog](CATALOG_SPEC.md)).

## 5. Konflik dan catatan untuk PD

1. **CP2 belum diterima** (PR #9: draft, belum ada review). Arahan PD sebelumnya: CP3 dan varian pohon baru tidak diizinkan sebelum CP2 diterima. PO, sebagai pemegang kewenangan tertinggi, memerintahkan pekerjaan lingkungan dan tahap berikutnya tetap berjalan. Semua hasil tetap berlabel **belum diterima secara teknis**.
2. **Lembah World Foundation (PR #10) dan refinement v0.2 (PR #11) akan digantikan** oleh peta lahan alam baru (tahap 1). Kodenya tetap disimpan. Aset pohon hutan hujan dipakai ulang.
3. **Latar Borneo di 03 dan §3.4 menjadi konteks bioma hutan hujan**, bukan konteks seluruh game. Contoh spesies Borneo di 03 tetap sah sebagai kandidat.
4. **DR-002** (target pemain global dan Indonesia) dan **DR-006** (eksplorasi, kano sebagai kandidat slice pertama) selaras dengan arahan ini.

## Changelog

| Tanggal | Versi | Bagian | Perubahan | Alasan |
|---|---|---|---|---|
| 2026-12-13 | 0.1.0 | Semua | Dokumen pertama | Mencatat arahan PO 2026-12-13 sebelum tahap 1 dimulai |
