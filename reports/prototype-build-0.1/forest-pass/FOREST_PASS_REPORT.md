# Forest Pass Report — Prototype Build 0.1 (Override Project Owner setelah Checkpoint 2)

| Field | Isi |
|---|---|
| Dokumen | `reports/prototype-build-0.1/forest-pass/FOREST_PASS_REPORT.md` |
| Versi | 0.1.0 |
| Status | PROPOSED (menunggu evaluasi Product Director) |
| Tanggal | 2026-12-10 |
| Penanggung jawab | Claude Assistant Manager |
| Persetujuan | Dikerjakan atas keputusan override Project Owner (2026-12-10 18:13 WIB). Belum dievaluasi Product Director |
| Terkait | [Build Report CP2](../checkpoint-2/CP2_REPORT.md); [Build Report CP1](../BUILD_REPORT.md); PD Review Checkpoint 1 (2026-12-10 17:36 WIB) |

## 1. Catatan keputusan (DR-011)

Setelah laporan Checkpoint 2 selesai, Project Owner meminta semua pohon diganti dengan model baru dan semua catatan revisi dikerjakan. Permintaan ini bertentangan dengan instruksi tertulis Product Director: "Jangan membuat variasi pohon tambahan dahulu. Jangan lanjut ke Checkpoint 3." Sesuai DR-011, saya berhenti dan melaporkan konflik ini. Project Owner lalu memilih **"Saya override, kerjakan penuh"**, setelah diberi tahu bahwa pekerjaan ini membutuhkan unggahan aset baru ke akun pribadinya.

Laporan ini mencatat hasil pekerjaan itu. Product Director tetap berhak menilai, meminta perubahan, atau membatalkannya: semua pohon blockout disimpan, dan cadangan place sebelum pekerjaan ini tersedia (bagian 6).

## 2. Ringkasan

| Catatan revisi PD (review CP1) | Yang dikerjakan |
|---|---|
| Kualitas pohon belum memenuhi Visual Direction | Semua 168 pohon blockout diganti dengan 10 model pohon dari 4 jenis. Setiap pohon diputar acak, ukurannya divariasikan, dan warnanya digeser sedikit |
| Belum ada understory | Ditambah 40 pohon understory kecil serta 818 tanaman bawah (pakis, semak, pandan) |
| Tepian sungai seragam | Material tepian divariasikan (lumpur, pasir, batu, rumput) dan ditambah 34 batu rendah di garis air. Di tepian juga ditanami pandan, pakis, dan semak |
| Tiga rute perlu lompatan kecil | Ramp dipasang di ujung barat boardwalk dan dermaga. Lima rute utama kini tanpa lompatan, termasuk saat lompat dimatikan |
| Lighting dan performa belum teruji | Lighting tidak diubah. Performa **belum terukur**, dan beban geometri naik besar (bagian 5) |

## 3. Bukti visual

Semua gambar diambil langsung dari place prototipe atau dari jendela Blender pada 2026-12-10, tanpa diedit. Tiga gambar diambil di tengah pekerjaan; tahapnya dicatat di kolom Isi.

| No | File | Isi |
|---|---|---|
| 1 | [`evidence/01-overview.jpg`](evidence/01-overview.jpg) | Tampak atas seluruh map setelah semua pohon diganti, sebelum tambahan understory tahap 2 |
| 2 | [`evidence/02-forest-trail-player-view.jpg`](evidence/02-forest-trail-player-view.jpg) | Jalur hutan dari ketinggian pandangan pemain, kondisi akhir |
| 3 | [`evidence/03-river-riparian.jpg`](evidence/03-river-riparian.jpg) | Sungai: pohon tepi sungai yang condong ke air dengan akar tunjang, pandan, pakis, dan variasi tepian. Diambil sebelum tambahan understory tahap 2 |
| 4 | [`evidence/04-understory-hillside.jpg`](evidence/04-understory-hillside.jpg) | Lereng hutan dengan pakis dan semak. Diambil sebelum tanaman tepi jalur ditambahkan |
| 5 | [`evidence/05-blender-forest-set-lineup.jpg`](evidence/05-blender-forest-set-lineup.jpg) | Jajaran set di Blender (tampak depan, ortografis). Emergent A di tepi kiri terpotong |

## 4. Set vegetasi

Semua model dibuat oleh satu script, [`generate_wrp_forest_set_01.py`](generate_wrp_forest_set_01.py), yang memperluas script pohon CP2 menjadi beberapa jenis. Seed setiap model tetap, jadi hasilnya bisa dibuat ulang persis sama.

| Jenis | Varian | Tinggi asli | Segitiga per model | Ciri |
|---|---|---|---|---|
| Emergent | A, B | 57,8 stud | 7.232 / 7.456 | Banir besar (6 sirip, tinggi 8–10 stud), batang pucat, tajuk lebar dan datar di atas kanopi |
| Kanopi | A, B, C | 38,8–40,7 stud | 6.388 / 6.956 / 6.828 | Penerus pohon CP2 dengan bentuk yang divariasikan |
| Understory | A, B, C | 12,9–13,7 stud | 2.832 / 2.548 / 2.912 | Batang ramping, tanpa banir, daun lebih gelap |
| Tepi sungai | A, B | 20,6–21,8 stud | 6.192 / 5.040 | Batang condong melengkung ke arah air, 5 akar tunjang, tajuk berat ke satu sisi |
| Pakis | A, B | 2,3 / 2,6 stud | 440 / 360 | Daun melengkung bertepi bergerigi, dibuat dua sisi |
| Pandan | A | 3,9 stud | 336 | Daun pita panjang, untuk tepi sungai |
| Semak | A, B | 2,9 / 2,3 stud | 400 / 480 | Gumpalan daun rendah |

- **Unggahan:** semua model dimasukkan ke **satu** file GLB, jadi hanya satu aset baru: `82144826844177` (`WRP_ForestSet_01`), moderasi `Approved`, di akun pribadi Project Owner. Format GLB masuk ke Studio dengan skala 1:1, jadi tidak ada masalah skala seperti FBX di CP2. Warna diisi ulang di Studio dari nilai sumber.
- **Library:** `ServerStorage/WRP_ForestLibrary` menyimpan 15 model induk dengan pivot di pangkal batang. Setiap pohon punya collider silinder tak terlihat di pangkal batang; mesh-nya sendiri tidak bertabrakan. Pohon tepi sungai sudah diorientasikan sehingga arah condongnya mengikuti sumbu +X lokal.
- **File lokal** di `Documents\WildlifeRescuePark\assets\tree_test_01\forest_set_01\`: script, `WRP_ForestSet_01.glb` (2.384.176 B), dan `WRP_ForestSet_01.blend` (1.491.763 B). Hanya script yang dimasukkan ke repo, karena GLB dan .blend bisa dibuat ulang dari script.
- **Warna kulit kayu** digelapkan setelah pemeriksaan visual pertama, karena batang terlihat terlalu pucat dan agak merah muda di bawah pencahayaan map.

## 5. Penempatan di place

| Isi | Jumlah | Cara |
|---|---|---|
| Pohon pengganti blockout | 168 (12 emergent, 70 kanopi, 60 understory, 26 tepi sungai) | Posisi sama dengan pohon blockout lama. Dua pohon digeser 3–6 stud karena terlalu dekat dengan jalur atau struktur. Ukuran: emergent ×0,9–1,1, kanopi ×0,85–1,1, understory ×0,8–1,2, tepi sungai ×0,85–1,15. Pohon tepi sungai menghadap ke sungai (±25°), yang lain diputar acak |
| Pohon understory tambahan | 40 | Di Zona A, minimal 5 stud dari jalur supaya pandangan jalur tetap terbuka |
| Tanaman lantai hutan | 502 | Berkelompok 3–7 tanaman, minimal 3,2 stud dari jalur |
| Tanaman tepi jalur | 109 | Tumbuh 3,2–8 stud dari jalur |
| Tanaman tepi sungai | 207 | Pandan dekat air, pakis lebih ke atas, semak paling atas |
| Pohon uji CP2 | 1 | Tetap di tempatnya (`Trees_AssetTest_CP2`) |
| **Total instans vegetasi** | **1.027** | Perkiraan **±1,31 juta segitiga** sebelum LOD otomatis Roblox |

Aturan penempatan yang dipakai:
- Tidak ada tanaman di material jalur, di air, dalam radius 12–14 stud dari spawn, atau bertumpuk dengan struktur.
- Pohon blockout lama dipindah ke `ServerStorage/_Replaced_Blockout_Trees`, tidak dihapus.

**Tepian sungai.** Voxel lumpur dalam jarak 11 stud dari garis air dicat ulang dengan pola noise:

| Material baru | Voxel |
|---|---|
| Pasir | 411 |
| Batu | 184 |
| LeafyGrass | 850 |
| Grass | 321 |

Material Ground sengaja tidak dipakai karena itu material jalur. Warna terrain untuk Sand dan Rock diubah ke nada alami: Sand 146, 132, 104 dan Rock 104, 100, 92. Kedua material itu sebelumnya tidak dipakai di map.

**Ramp**, memakai warna dan material dek:

| Ramp | Ukuran | Kemiringan |
|---|---|---|
| `Ramp_BoardwalkWest` | 4,4 × 1,48 × 6 stud | ±14° |
| `Ramp_DockWest` | 4,4 × 1,46 × 5 stud | ±16° |

**Hasil pathfinding** (Edit mode):

| Rute | Hasil | Lompatan | Panjang |
|---|---|---|---|
| Spawn → RiverBoardwalk | Success | 0 | 270 |
| Spawn → Dock | Success | 0 | 186 |
| ForestDeck → Dock | Success | 0 | 244 |
| Spawn → ForestDeck | Success | 0 | 255 |
| Spawn → EastViewpoint | Success | 0 | 271 |

Rute Spawn → RiverBoardwalk dan ForestDeck → Dock juga berhasil saat lompat dimatikan.

## 6. File dan cadangan

| File | Ukuran | SHA-256 |
|---|---|---|
| `Documents\WildlifeRescuePark\WRP_Prototype_Build01.rbxl` (sesudah pekerjaan ini) | 319.250 B | `8050823f…c46ae3` |
| `…\backups\WRP_Prototype_Build01_CP2_before_forest_pass.rbxl` (kondisi CP2) | 159.570 B | `35fea30e…a0a63` |
| `…\backups\WRP_Prototype_Build01_CP1_before_CP2.rbxl` (kondisi CP1) | 153.480 B | `e7aca21b…3dd4f` |
| `generate_wrp_forest_set_01.py` | 16.580 B | `06a9e3e4…59ac` |

Place tetap file lokal: tidak di-publish dan tidak di-save ke Roblox. Place "Taman Penyelamatan Kehidupan Liar" hanya dipakai untuk dua panggilan Open Cloud, yaitu mengunggah GLB dan membaca status unggahan. Isinya tidak diubah. Rojo tidak disentuh.

## 7. Batasan dan risiko

- **Performa belum terukur dan berisiko.** Beban vegetasi naik dari 168 pohon blockout (456 part sederhana) menjadi 1.027 instans mesh (±1,31 juta segitiga sebelum LOD). Untuk perangkat mobile, angka ini kemungkinan terlalu berat sebelum dioptimasi. Langkah yang disarankan:
  - Ukur FPS dan MicroProfiler di Play mode (jendela Studio aktif) dan di perangkat Android.
  - Kalau berat: kurangi segitiga daun (model sekarang memakai subdivisi 3), aktifkan StreamingEnabled, atur `RenderFidelity` untuk tanaman kecil, matikan bayangan pakis, atau kurangi jumlah tanaman bawah.
- **Hutan masih terasa terbuka.** Jarak antarpohon mengikuti tata letak CP1, sehingga belum terbentuk kanopi rapat khas hutan hujan, terutama di selatan dekat spawn. Untuk menambah kepadatan, tata letak perlu diubah, dan itu keputusan Product Director.
- **Gumpalan daun bergaya serupa** di semua pohon besar (bentuk awan berlapis). Tekstur daun kustom akan menambah realisme, tapi butuh unggahan gambar.
- Collider batang berbentuk silinder di titik pangkal. Pada batang yang condong bisa meleset hingga ±1 stud, dan banir tetap bisa ditembus.
- Aset `82144826844177` masuk sebagai package. Perubahan warna dan susunan library hanya ada di place ini.
- Uji collision pohon jenis baru belum diulang satu per satu; yang sudah diuji adalah pohon uji CP2. Collider-nya dibuat dengan cara yang sama.

## 8. Keputusan yang diminta dari Product Director

1. Menerima, merevisi, atau membatalkan forest pass ini (cadangan kondisi CP2 tersedia).
2. Target performa dan anggaran segitiga untuk map ini, sebelum optimasi dimulai.
3. Apakah kepadatan pohon dan tata letak boleh diubah supaya kanopi lebih rapat?
4. Apakah perlu tekstur daun kustom (butuh unggahan gambar ke akun)?
5. Arah lighting, yang memang belum disentuh.

## Changelog

| Tanggal | Versi | Bagian | Perubahan | Alasan |
|---|---|---|---|---|
| 2026-12-10 | 0.1.0 | Semua | Laporan pertama forest pass | Mencatat pekerjaan override Project Owner setelah Checkpoint 2 |
