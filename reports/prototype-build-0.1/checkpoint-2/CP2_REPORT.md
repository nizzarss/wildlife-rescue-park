# Build Report — Prototype Build 0.1, Checkpoint 2 (Blender Asset Test)

| Field | Isi |
|---|---|
| Dokumen | `reports/prototype-build-0.1/checkpoint-2/CP2_REPORT.md` |
| Versi | 0.2.0 |
| Status | PROPOSED (laporan checkpoint, menunggu evaluasi Product Director) |
| Tanggal | 2026-12-10 |
| Penanggung jawab | Claude Assistant Manager |
| Persetujuan | Belum ada. Evaluasi Checkpoint 2 oleh ChatGPT sebagai Product Director (DR-011) |
| Terkait | [Build Report Checkpoint 1](../BUILD_REPORT.md); Build Directive Prototype Build 0.1 (Product Director, 2026-12-10); PD Review Checkpoint 1 (2026-12-10 17:36 WIB) |

## 1. Ringkasan

Satu pohon kanopi hutan dataran rendah Borneo sudah dibuat di Blender lewat script Python, diekspor ke FBX, diunggah sebagai aset uji, lalu ditempatkan dan diuji di place prototipe (file lokal, tidak di-publish). Pohon versi 2 punya batang yang condong dan meruncing, banir papan (plank buttress), percabangan yang membelah menjadi tiga dahan utama, serta tajuk asimetris dari gumpalan daun berlapis. Total 6.756 segitiga dalam empat mesh.

Tidak ada variasi pohon tambahan yang dibuat dan pekerjaan tidak lanjut ke Checkpoint 3. Pada 2026-12-13 performa diukur di Play mode dengan jendela Studio aktif (bagian 7 dan [CP2_REVIEW_PACKET](CP2_REVIEW_PACKET.md)). MicroProfiler dan perangkat Android masih belum terukur, jadi laporan ini tidak menyatakan target mobile terpenuhi.

## 2. Bukti visual

Gambar 01–03 adalah tangkapan jendela Blender 5.3 (1366 × 705 piksel). Gambar 04–07 diambil dengan alat tangkap viewport Roblox Studio langsung dari place prototipe (865 × 429 piksel). Semuanya hasil kerja aktual tanggal 2026-12-10, bukan gambar konsep atau render terpisah, dan tidak ada yang diedit.

| No | File | Isi |
|---|---|---|
| 1 | [`evidence/01-blender-tree-full.jpg`](evidence/01-blender-tree-full.jpg) | Pohon versi 2 utuh di Blender (tampilan Solid, warna material) |
| 2 | [`evidence/02-blender-buttress-closeup.jpg`](evidence/02-blender-buttress-closeup.jpg) | Dekat pangkal batang: lima banir papan |
| 3 | [`evidence/03-blender-v1-rejected.jpg`](evidence/03-blender-v1-rejected.jpg) | Versi 1 yang saya tolak sendiri (alasan di bagian 3.2) |
| 4 | [`evidence/04-studio-full-tree-30-studs.jpg`](evidence/04-studio-full-tree-30-studs.jpg) | Pohon di Studio dari jarak ±30 stud, di tengah, di antara pohon blockout |
| 5 | [`evidence/05-studio-near-player-view.jpg`](evidence/05-studio-near-player-view.jpg) | Sudut pandang dekat setinggi mata pemain, menghadap batang |
| 6 | [`evidence/06-studio-scale-reference-5-studs.jpg`](evidence/06-studio-scale-reference-5-studs.jpg) | Balok oranye 2 × 5 × 1 stud (setinggi avatar) di depan batang sebagai pembanding skala. Balok ini sementara dan sudah dihapus |
| 7 | [`evidence/07-studio-far-110-studs.jpg`](evidence/07-studio-far-110-studs.jpg) | Jarak ±110 stud dari ketinggian 45 stud; pohon uji tampak di tengah-kiri, hijau lebih terang |

Catatan gambar 04: ada garis putih vertikal tipis di batang. Saat gambar diambil tidak ada objek yang terpilih, dan collider batang transparan penuh. Penyebab garis itu belum saya pastikan; dugaan saya itu overlay Studio, bukan bagian dari model.

## 3. Model pohon

### 3.1 Rancangan

Acuannya pohon kanopi famili Dipterocarpaceae yang khas hutan dataran rendah Borneo. Ciri yang dipakai:

- **Batang** lurus panjang yang sedikit condong dan meruncing (jari-jari 1,75 → 1,05 stud), dengan sepuluh sisi supaya tetap bulat dari dekat.
- **Banir papan:** lima sirip tipis dengan sisi luar cekung, tinggi 4,5–6,5 stud dan menjangkau 3,8–5 stud dari batang.
- **Percabangan simpodial:** pada ketinggian ±21 stud batang membelah menjadi tiga dahan utama (miring 40–58°), ditambah satu dahan tengah dan satu dahan samping yang lebih rendah. Hasilnya siluet asimetris, bukan bentuk payung atau lollipop.
- **Tajuk:** gumpalan daun ditempatkan di ujung setiap dahan dan ranting, dengan celah di antaranya. Bagian bawah gumpalan dipipihkan. Ada tiga lapisan warna:
  - `Leaves_Top`: 40% gumpalan tertinggi, hijau paling terang, kesan terkena matahari.
  - `Leaves_Mid`: badan tajuk.
  - `Leaves_Inner`: massa gelap di bagian dalam.

  Warnanya hijau hutan yang diredam, bukan hijau neon.
- **Seed tetap** (`SEED = 1210`), jadi script selalu menghasilkan pohon yang sama.

### 3.2 Iterasi

Versi 1 saya tolak sebelum masuk Studio (gambar 03), karena tiga hal:

- Gumpalan daunnya bersudut tajam dan terlihat low-poly. Penyebabnya: di `bmesh`, `subdivisions=1` menghasilkan ikosahedron 20 sisi, bukan 80 seperti yang saya kira.
- Tajuknya menyatu seperti topi jamur.
- Dahannya hampir tidak terlihat.

Versi 2 memperbaiki ketiganya: gumpalan dibuat lebih halus (subdivisi 3, lalu dikurangi 55%, shading halus), percabangan simpodial, dan banir dibuat sebagai sirip papan. File versi 1 tetap disimpan di komputer Project Owner (`assets/tree_test_01/_iterasi_v1/`) dan tidak dimasukkan ke repo.

## 4. File

| File | Lokasi di komputer Project Owner | Salinan di repo | Ukuran | SHA-256 |
|---|---|---|---|---|
| Script generator | `Documents\WildlifeRescuePark\assets\tree_test_01\generate_wrp_tropical_tree_01.py` | [`asset/generate_wrp_tropical_tree_01.py`](asset/generate_wrp_tropical_tree_01.py) | 8.754 B | `a70ca141…628e8` |
| Hasil ekspor | `…\tree_test_01\WRP_TropicalTree_01.fbx` | [`asset/WRP_TropicalTree_01.fbx`](asset/WRP_TropicalTree_01.fbx) | 268.236 B | `7be9bd71…c7223` |
| File Blender | `…\tree_test_01\WRP_TropicalTree_01.blend` | [`asset/WRP_TropicalTree_01.blend`](asset/WRP_TropicalTree_01.blend) | 292.317 B | `bd71e7c9…72c33` |
| Place prototipe (sesudah CP2) | `Documents\WildlifeRescuePark\WRP_Prototype_Build01.rbxl` | Tidak dimasukkan | 159.570 B | `35fea30e…a0a63` |
| Cadangan place sebelum CP2 | `Documents\WildlifeRescuePark\backups\WRP_Prototype_Build01_CP1_before_CP2.rbxl` | Tidak dimasukkan | 153.480 B | `e7aca21b…3dd4f` (sama dengan hasil CP1) |

Tiga file aset dimasukkan ke repo karena Product Director meminta file `.blend`, hasil ekspor, dan script disimpan, dan ukurannya kecil. Isinya pohon uji buatan sendiri, bukan aset produksi. Saat pekerjaan dimulai, file Blender yang terbuka masih kosong (tanpa objek), jadi tidak ada pekerjaan lain yang tertimpa.

## 5. Data teknis

| Mesh | Segitiga | Material sumber (linear) | Warna di Studio (sRGB) | Material Roblox |
|---|---|---|---|---|
| `Wood` (batang, banir, dahan) | 2.324 | 0,200 / 0,155 / 0,110 | 123, 109, 93 | Wood |
| `Leaves_Inner` | 1.120 | 0,035 / 0,095 / 0,030 | dikonversi dari nilai linear | LeafyGrass |
| `Leaves_Mid` | 1.872 | 0,070 / 0,170 / 0,045 | dikonversi dari nilai linear | LeafyGrass |
| `Leaves_Top` | 1.440 | 0,120 / 0,235 / 0,060 | dikonversi dari nilai linear | LeafyGrass |
| **Total** | **6.756** | | | |

- Ukuran di Studio: 24,5 × 38,8 × 28,9 stud (lebar × tinggi × panjang). Tingginya sama dengan di Blender (1 unit Blender = 1 stud).
- Mesh terbesar berisi 2.324 segitiga. Batas segitiga per mesh di dokumentasi Roblox saat ini tidak saya cek ulang; impor berhasil tanpa peringatan.
- Tidak ada tekstur gambar. Warna berasal dari properti `Color` dan pola dari material bawaan Roblox, jadi tidak ada unggahan gambar tambahan.

## 6. Impor ke Roblox Studio

| Item | Hasil |
|---|---|
| Persetujuan | Project Owner memilih mengunggah ke akun pribadinya (2026-12-10). Ini aset uji; keputusan kepemilikan aset final (REG-Q7) tetap terbuka |
| Cara | Open Cloud Assets API lewat Studio MCP, satu kali unggah, tanpa biaya |
| ID aset | `111074232210205` (`WRP_TropicalTree_01_Test`, tipe Model) |
| Moderasi | `Approved` |
| Status menurut API | `state: Active`, `isPublished: true`. Saya tidak mengubah pengaturan distribusi aset ini dan tidak memasangnya di Creator Store |
| Lokasi di place | `Workspace/WRP_Prototype_Build01/Vegetation/Trees_AssetTest_CP2/WRP_TropicalTree_01`, pangkal batang di (−61,0; 8,3; 64,4), ±18 stud dari WP_Junction_Forest dan tidak di atas jalur |

Hasil impor diperiksa satu per satu terhadap sumbernya. Ini yang ditemukan dan diperbaiki:

1. **Skala.** FBX dibaca dalam sentimeter, lalu importer mengecilkan seluruh model secara seragam (×57,49) supaya muat dalam batas ukuran part 2.048 stud. Proporsinya tetap utuh, dan setelah `ScaleTo` ukuran setiap mesh cocok dengan Blender sampai dua desimal.
2. **Rotasi.** Model datang terputar −134,9° pada sumbu vertikal; rotasi itu sudah dinolkan. Pemetaan sumbu (Blender x, y, z → Roblox −x, z, y) adalah rotasi murni, bukan pencerminan. Hal ini terbukti dari posisi relatif mesh daun terhadap batang.
3. **Warna.** Keempat mesh datang abu-abu bawaan. Warnanya diisi dari nilai material sumber yang dikonversi dari linear ke sRGB.
4. **Anchoring.** Semua part di-anchor.
5. **Package.** Aset masuk sebagai package (`isPackage: true`). Perbaikan nomor 1–4 hanya ada di salinan dalam place ini; aset yang tersimpan di Roblox masih versi mentah (skala dan warna salah). Saya tidak menerbitkan ulang aset dan tidak memutus tautan package tanpa persetujuan.

Catatan proses: izin MCP Studio ternyata berlaku per place. Project Owner menyalakan izin aset di place "Taman Penyelamatan Kehidupan Liar" (place ID 126511126947990). Lewat sambungan place itu saya hanya menjalankan dua panggilan Open Cloud: mengunggah file dan membaca status unggahan. Isi place itu tidak saya ubah sama sekali. Penempatan dan semua uji dilakukan di file prototipe. Prototipe tidak di-save ke Roblox karena itu akan membuat experience baru di akun Project Owner.

## 7. Hasil uji

| Uji | Cara | Hasil |
|---|---|---|
| Skala dan proporsi | Ukuran mesh dibandingkan dengan Blender; balok 5 stud di gambar 06 | Tinggi 38,8 stud, diameter batang ±3,5 stud. Proporsi batang, tajuk, dan banir sesuai rancangan. **Ada selisih dengan blockout**, lihat bagian 8 |
| Tampilan dekat | Gambar 05 dan 06 | Batang, banir, dan sudut dahan terbaca jelas. Material Wood memberi serat kayu halus. Dari bawah, tajuk terlihat berlapis dan tidak menutup rata |
| Tampilan jauh | Gambar 07 | Siluet tetap terbaca sebagai pohon bercabang, berbeda jelas dari pohon blockout. Warnanya lebih terang daripada blockout di sekitarnya |
| Material dan daun | Gambar 04–05 | LeafyGrass memberi pola daun kecil pada gumpalan, sehingga tidak terlihat seperti plastik polos atau kapas. Belum dibandingkan dengan Plastic atau tekstur daun kustom |
| Collision | Raycast dan PathfindingService di Edit mode | Mesh tidak bertabrakan (`CanCollide` dan `CanQuery` false). Batang memakai collider silinder tak terlihat (tinggi 16, diameter 3,6 stud). Raycast horizontal mengenai collider; raycast dari atas menembus tajuk sampai terrain. Jalur melintasi pohon melingkar 5,2 stud dari sumbu batang, dan agen bisa berjalan di bawah tajuk. **Banir belum punya collision**, jadi avatar bisa menembus sirip |
| Jumlah segitiga | Hitungan Blender setelah modifier | 6.756 total (bagian 5) |
| Ukuran file | Ukuran di disk | FBX 268 KB, .blend 292 KB, script 8,7 KB; place naik dari 153.480 menjadi 159.570 B |
| Performa setelah ditempatkan | Pengukuran pertama (2026-12-10) di Edit mode tidak sah: Studio membatasi render ke ±15 FPS saat jendelanya tidak aktif. Diukur ulang 2026-12-13 di Play mode, sisi Client, jendela aktif, PC Project Owner, salinan place kondisi CP2 | Tanpa pohon 56,1 FPS; 1 pohon 56,3 FPS (tidak berbeda terukur); tampak luas dengan 1 pohon 52,8 FPS; **dengan 60 pohon 34,7 FPS (luas) dan 29,9 FPS (dekat)**. Biaya render per pohon cukup besar untuk penggunaan massal. Rincian di [CP2_REVIEW_PACKET §F](CP2_REVIEW_PACKET.md#f-testing-results) |

Yang masih perlu diukur: MicroProfiler, memori per kategori (tag mesh tetap 4,84 MB; memori total proses terlalu noisy), dan uji di perangkat Android.

## 8. Temuan tambahan

**Verifikasi tiga rute dengan lompatan kecil (catatan PD nomor 3).** Ketiga lompatan terjadi di ujung barat dek, tempat dek lebih tinggi daripada terrain di depannya:

| Rute | Lokasi | Tanah → dek | Selisih |
|---|---|---|---|
| Spawn → RiverBoardwalk | Ujung barat boardwalk (±53–57, −18,5) | 11,23 → 12,48 | ±1,25 stud |
| Spawn → Dock | Ujung barat dermaga (±87–91, 101,5) | 5,04 → 6,42 | ±1,4 stud |
| ForestDeck → Dock | Ujung barat dermaga (±87–91, 99,5) | 4,94 → 6,42 | ±1,5 stud |

Di Play mode pada CP1, `character_navigation` tetap berhasil melewati titik-titik ini. Usulan perbaikan: pasang ramp wedge pendek (sekitar 1,5 × 6 × 4 stud) di kedua ujung dek, atau tinggikan terrain di depan ujung dek sampai rata. Belum saya kerjakan karena di luar lingkup CP2.

**Skala pohon terhadap blockout.** Pohon blockout CP1 hanya setinggi 11–20 stud (kanopi) dan 12–23 stud (emergent), padahal avatar setinggi ±5 stud. Pohon uji setinggi 38,8 stud, kira-kira 7–8 kali tinggi avatar. Saya merekomendasikan menaikkan target tinggi pohon pada tahap berikutnya (misalnya kanopi 30–40 stud dan emergent 50–65 stud), bukan mengecilkan pohon uji. Alasannya, pohon kanopi Borneo jauh lebih tinggi daripada manusia, dan pohon setinggi 2–4 kali avatar akan terasa seperti taman, bukan hutan hujan. Keputusan skala ada di Product Director.

## 9. Batasan dan pekerjaan yang belum selesai

- Performa belum terukur secara sah (bagian 7).
- Banir tidak punya collision.
- Warna pohon uji belum diselaraskan dengan blockout, karena blockout memang akan diganti.
- Belum ada variasi pohon, LOD buatan sendiri, maupun understory, sesuai arahan untuk berhenti di satu pohon. Untuk LOD, `RenderFidelity` dibiarkan Automatic.
- Aset di Roblox masih versi mentah (bagian 6, nomor 5).
- Kalau nanti pohon ini diunggah ulang dengan skala yang benar dari awal (ekspor FBX dengan faktor 0,01, atau format glTF), Roblox akan membuat aset permanen baru. Aset Model tidak bisa dihapus lewat Open Cloud, hanya di-archive lewat Creator Dashboard.

## 10. Keputusan yang diminta dari Product Director

1. Apakah kualitas visual pohon versi 2 memenuhi Stylized Natural Realism sebagai dasar Checkpoint 3?
2. Target tinggi pohon per lapisan (bagian 8).
3. Apakah ramp di ujung dek boleh dipasang?
4. Pendekatan collision: collider silinder sederhana (seperti sekarang, ringan), atau collision mesh presisi untuk batang dan banir (lebih akurat, lebih berat).
5. Material daun: tetap LeafyGrass, atau diuji dengan tekstur daun kustom. Tekstur kustom butuh unggahan gambar ke akun, jadi butuh keputusan kepemilikan lagi.
6. Penanganan package: dibiarkan sebagai salinan lokal yang dimodifikasi, atau diunggah ulang dengan perbaikan. Unggah ulang membuat aset baru.

## Changelog

| Tanggal | Versi | Bagian | Perubahan | Alasan |
|---|---|---|---|---|
| 2026-12-13 | 0.2.0 | Header, 1, 7 | Hasil performa Play mode menggantikan pengukuran Edit mode yang tidak sah | Development Directive PB v1.2: lengkapi bukti CP2 tanpa mengulang pekerjaan |
| 2026-12-10 | 0.1.0 | Semua | Laporan pertama Checkpoint 2 | Hasil satu pohon Blender siap dievaluasi Product Director |
