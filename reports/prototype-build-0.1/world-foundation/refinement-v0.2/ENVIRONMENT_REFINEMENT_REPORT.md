# Environment Refinement Report v0.2 — Hutan Hujan Dataran Rendah Borneo

| Field | Isi |
|---|---|
| Dokumen | `reports/prototype-build-0.1/world-foundation/refinement-v0.2/ENVIRONMENT_REFINEMENT_REPORT.md` |
| Versi | 0.2.0 |
| Status | PROPOSED (READY FOR REVIEW) — **belum diterima secara teknis** |
| Tanggal | 2026-12-13 |
| Penanggung jawab | Claude Assistant Manager |
| Persetujuan | Belum ada. Dikerjakan atas instruksi Project Owner 2026-12-13 08:37 WIB; menunggu review Product Director |
| Terkait | [World Foundation Report v0.1](../WORLD_FOUNDATION_REPORT.md) (PR #10); [Generator source](../../../../prototype/world-foundation/README.md); [CP2 Review Packet](https://github.com/nizzarss/wildlife-rescue-park/pull/9) (PR #9); Product Bible v1.2 (`main` `08eaa2f`) |

## A. Task & Checkpoint

**Instruksi Project Owner (08:37):** ubah kesan sabana menjadi hutan hujan dataran rendah Borneo, berurutan:
1. komposisi pohon;
2. lapisan vegetasi;
3. vegetasi tepi sungai;
4. variasi kerapatan alami;
5. area terbuka untuk sanctuary pemain;
6. pencahayaan, atmosfer, dan kedalaman visual.

**Pemeriksaan CP2 sebelum mulai** (diminta PO):

| Item | Status |
|---|---|
| PR #9 (CP2) | Draft, 0 review, 0 komentar. CP2 **belum diterima** |
| Bukti CP2 yang bisa dilengkapi Claude | Lengkap: skala, dekat/jauh, material, collision, segitiga, ukuran file, FPS Play mode (CP2_REPORT 0.2.0) |
| Kekurangan CP2 | Uji Android dan MicroProfiler. Keduanya butuh perangkat atau UI milik PO |
| Penerimaan CP2 | Wewenang PD, bukan pekerjaan yang bisa diselesaikan Claude |

Karena kekurangan yang tersisa tidak bisa diselesaikan dari sisi Claude, refinement dilanjutkan atas instruksi PO dan **ditandai belum diterima secara teknis**.

**Catatan konflik untuk PD.** Arahan PD sebelumnya: jangan membuat varian pohon baru sebelum CP2 diterima. Refinement ini memakai set pohon baru (forest set 02, 13 model). Set ini dibuat karena PO meminta komposisi pohon diperbaiki, dan **unggahannya disetujui PO** ("Boleh, place sudah dibuka"). PD perlu tahu ini saat mereview.

## B. Product Bible Reference

| ID / bagian | Pemakaian |
|---|---|
| §3.4 | Konteks Borneo: hutan dataran rendah berlapis dan hutan tepi sungai |
| PD-005, §3.2–3.3 | Plot tetap kosong; tidak ada habitat atau fasilitas permanen |
| §3.2 World constraints | Hutan, sungai, dan bukit adalah World Environment; tidak memaksa susunan fasilitas |
| §13.1 | Stylized Natural Realism |
| §13.2 | Performa diukur; Rojo tidak diaktifkan; semua sumber di repo |
| §15 (OPEN) | **Tidak diputuskan.** Ukuran dunia, plot, dan aturan bangun tidak berubah |

## C. Implementation Summary

**Struktur map tidak diubah.** Tinggi terrain, sungai, anak sungai, ford, plot, jalur, zona, spawn, dan titik pandang sama persis dengan v0.1. Yang berubah hanya vegetasi, material permukaan terrain, dan pencahayaan.

### 1. Komposisi pohon: forest set 02

Satu script Blender ([`generate_wrp_forest_set_02.py`](../../../../prototype/world-foundation/blender/generate_wrp_forest_set_02.py)) membuat 13 model:
- tajuk membulat bergumpal (gaya kembang kol), menggantikan tajuk payung datar set 01;
- banir di pohon besar dan akar tunjang di pohon tepi sungai;
- 3 mesh per pohon (kayu, daun bawah, daun atas), sehingga bayangan bisa diatur per bagian.

| Model | Varian | Segitiga per model | Tinggi asli |
|---|---|---|---|
| Emergent | A, B | 2.420 / 2.260 | 60,3 / 57,1 stud |
| Kanopi | A, B, C | 2.008 / 2.088 / 1.928 | 34,4–39,5 stud |
| Pohon tengah | A, B | 1.144 / 1.224 | 17,0 / 17,9 stud |
| Tepi sungai | A, B | 1.872 / 1.952 | 21,0 / 22,0 stud |
| Palem bawah | A, B | 468 / 508 | 8,9 / 12,2 stud |
| Rumpun palem (mirip rotan) | A | 480 | 1,5 stud |
| Aroid | A | 224 | 1,9 stud |

Set 01 memakai 6–7 ribu segitiga per pohon, jadi pohon set 02 sekitar 3 kali lebih ringan.

- **Aset:** satu GLB, diunggah sebagai `103595827487062` (`WRP_ForestSet_02`) ke akun pribadi PO dengan izin PO. Moderasi `Approved`.
- **File lokal:** `Documents\WildlifeRescuePark\assets\tree_test_01\forest_set_02\`, berisi script (sama per byte dengan repo), `.glb` (812.940 B), dan `.blend` (488.251 B).
- **Tidak ada pohon yang identik.** Setiap instans punya rotasi acak, skala acak, dan variasi warna daun.
- **Skala mengikuti tempat.** Pohon kanopi dekat jalur dan plot berskala 1,1–1,4. Di hutan dalam dan bukit (60 stud atau lebih dari jalur dan plot) skalanya 1,45–1,85. Luas tajuk naik kuadratik terhadap skala, jadi kanopi lebih rapat tanpa menambah jumlah part.

### 2. Lapisan vegetasi

| Lapisan | Jumlah | Tinggi di dunia | Model |
|---|---|---|---|
| Emergent | 30 | 84,5–111,6 stud (rata-rata 97,1) | EmergentA 19, EmergentB 11 |
| Kanopi | 330 | 37,9–73,1 (56,0) | CanopyA 97, CanopyB 123, CanopyC 110 |
| Pohon tengah | 200 | 18,7–30,5 (24,6) | MidA 105, MidB 95 |
| Hutan tepi sungai | 60 | 18,1–25,9 (21,8) | RiverineA 31, RiverineB 29 |
| Palem bawah | 220 | 8,1–18,2 (12,1) | PalmA 141, PalmB 79 |
| Lantai hutan | 400 | 1,6–4,6 (2,9) | Aroid 100, rumpun palem 80, pakis 160, semak 60 |
| Pandan tepi air | 60 | 3,3–5,3 (4,3) | PandanA 60 |
| **Total** | **1.300** | | 18 model |

- Pakis, semak, dan pandan masih memakai set 01 (`82144826844177`), yang juga belum diterima.
- **Pembanding v0.1:** 334 instans dan 7 kelompok, tanpa lapisan kanopi, pohon tengah, maupun palem.
- **Dasar penempatan lapisan bawah.** Pohon tengah, palem, dan tanaman lantai hutan dipusatkan di pita pandang pemain:
  - dalam 40 stud dari jalur;
  - dalam 45 stud dari tepi plot.

  Hutan dalam lebih banyak diisi kanopi, karena bagian itu terlihat dari jalur, titik pandang, dan udara. Pembagian ini menjaga jumlah part tetap terkendali.

### 3. Tepi sungai

- 60 pohon tepi sungai di kedua tepian. Setiap pohon berakar tunjang dan condong ke arah air.
- 60 pandan tepat di garis air.
- Tanaman bawah mengikuti jalur tepi sungai.
- Jalur tepi sungai, ford, dan batu pijakan tetap bebas.

### 4. Variasi kerapatan alami

- **Medan kerapatan baru:** `WorldGeometry.forestDensity`.
  - Hutan adalah tutupan bawaan.
  - Nilainya 0 di plot (ditambah tepi 6 stud), jalur, area kedatangan, titik pandang, dan sungai.
  - Nilainya naik perlahan di tepi area-area itu.
  - Noise 80 stud dan 25 stud membentuk celah cahaya alami.
- **Pohon kanopi diurutkan menurut kerapatan.** Bagian terpadat menutup lebih dulu, bagian yang tipis tersisa sebagai celah.
- **Hasil pengukuran:**
  - lantai hutan mencakup 70% map;
  - tajuk pohon menutup **47,7%** area hutan dan 35,4% seluruh map;
  - dihitung dari jejak tajuk setiap pohon, sampel tiap 6 stud. Angka v0.1 tidak diukur.

### 5. Area terbuka untuk sanctuary

- Kelima plot tetap kosong: **0 tanaman** di dalamnya.
- Ukuran, kerataan, dan rentang tinggi plot sama dengan v0.1 (lihat F).
- Pohon besar wajib berjarak minimal 9 × skala dari plot (emergent 16 × skala). Akibatnya tajuk paling jauh menjorok **5,1 stud** ke dalam plot, hanya di tepinya.
- Jalur tetap bebas: 0 batang yang masuk ke badan jalur, 0 tanaman di atas jalur.

### 6. Lantai hutan, pencahayaan, dan atmosfer

**Terrain.**
- Lantai hutan, celah alami, dan sisi jalur memakai `LeafyGrass` + `Mud` (serasah).
- `Grass` hanya tersisa di plot dan area kedatangan. Akibatnya rumput dekorasi tidak lagi tumbuh di bawah hutan.
- Warna material sekarang diatur oleh kode:
  - LeafyGrass `60,74,38` (sebelumnya `74,98,52`);
  - Mud `74,60,44` (sebelumnya `84,66,50`);
  - Grass tetap `86,110,58`.

**Pencahayaan** (`LightingGen.luau`).
- v0.1 tidak mengatur pencahayaan lewat kode, sehingga nilai lamanya tidak tercatat.
- Nilai v0.2:

| Properti | Nilai |
|---|---|
| Waktu | 09.24 (`ClockTime 9.4`), lintang 1° |
| Brightness | 2,4 |
| Ambient / OutdoorAmbient | `64,70,62` / `112,122,110` |
| Atmosphere | Density 0,28, Offset 0,08, Haze 1,15, Glare 0,12, warna hijau keabu-abuan (kabut lembap) |
| ColorCorrection | Saturasi +0,08, kontras +0,07 |
| Bloom / SunRays | Lemah (0,2 / 0,06) |
| Awan | Cover 0,62 |
| Air sungai | Cokelat teh `70,74,48`, transparansi 0,3 |
| Depth of field / blur | **Mati** |

## D. Changed Files

Branch `prototype/build-0.1-world-refinement`, bercabang dari `prototype/build-0.1-world-foundation` (`bb67beb`).

| File | Status |
|---|---|
| `prototype/world-foundation/src/WorldConfig.luau` | Diubah: versi 0.2.0, `Forest`, `Veg2`, `Lighting` |
| `prototype/world-foundation/src/WorldGeometry.luau` | Diubah: `plotDist`, `forestDensity` |
| `prototype/world-foundation/src/TerrainGen.luau` | Diubah: aturan lantai hutan |
| `prototype/world-foundation/src/Main.luau` | Diubah: `BuildVegetation` → v0.2, `BuildVegetationV1`, `BuildLighting`, `BuildLibrary2` |
| `prototype/world-foundation/src/VegetationGen2.luau` | Baru |
| `prototype/world-foundation/src/ForestLibrary2.luau` | Baru |
| `prototype/world-foundation/src/LightingGen.luau` | Baru |
| `prototype/world-foundation/blender/generate_wrp_forest_set_02.py` | Baru |
| `prototype/world-foundation/README.md` | Diubah: versi 0.2.0 |
| `reports/prototype-build-0.1/world-foundation/refinement-v0.2/` | Baru: laporan ini dan 20 gambar |

- **Tidak diubah:** `LayoutGen.luau`, `VegetationGen.luau` (v0.1, disimpan untuk pembanding), dan laporan v0.1.
- **Sinkronisasi:** kesembilan modul di place (`ServerStorage/WRP_WorldGen`) sudah dicocokkan per byte dengan repo pada 2026-12-13.

**File lokal (tidak di repo):**

| File | Ukuran | SHA-256 |
|---|---|---|
| `WRP_World_Foundation_01.rbxl` (v0.2) | 465.310 B | `9548e27e…928898` |
| `backups/WRP_World_Foundation_01_v0.1.rbxl` | 301.896 B | `21d375ff…f294c` (tidak berubah) |

- Place lama `WRP_Prototype_Build01.rbxl` dan cadangan CP1/CP2 tidak disentuh.
- Place publik dipakai hanya untuk panggilan API unggah aset; tidak diubah.

## E. Git Evidence

| Item | Nilai |
|---|---|
| Branch | `prototype/build-0.1-world-refinement` |
| Commit | Dicatat di deskripsi PR |
| PR | Draft PR dengan base `prototype/build-0.1-world-foundation`, supaya diff hanya berisi refinement. Jangan di-merge sebelum diterima |

## F. Testing Results

**Plot** (sampel tiap 8 stud, raycast, Edit mode):

| Plot | Ukuran | Lereng < 15° | Rentang tinggi | Air / jalur / tanaman di dalam | Tajuk menjorok ke tepi |
|---|---|---|---|---|---|
| Plot_Start (terbuka) | 190 × 180 | 100% | 11,2–15,2 | 0 / 0 / 0 | 3 pohon, maks. 0,9 stud |
| Plot_West_North | 180 × 185 | 100% | 9,3–15,0 | 0 / 0 / 0 | 6 pohon, maks. 5,1 stud |
| Plot_East_South | 130 × 185 | 100% | 9,5–13,8 | 0 / 0 / 0 | 2 pohon, maks. 0,6 stud |
| Plot_East_Mid | 175 × 115 | 100% | 11,5–13,7 | 0 / 0 / 0 | 2 pohon, maks. 1,6 stud |
| Plot_East_North | 215 × 205 | 100% | 11,4–15,4 | 0 / 0 / 0 | 5 pohon, maks. 1,8 stud |

**Navigasi** (PathfindingService, agen radius 2, tinggi 5, Edit mode). Ada 620 collider batang di dunia:

| Rute | Hasil | Panjang (v0.1) | Lompatan |
|---|---|---|---|
| Spawn → Plot_Start | Success | 216 (224) | 0 |
| Spawn → Central grove | Success | 321 (285) | 0 |
| Spawn → Titik pandang | Success | 385 (387) | 0 |
| Spawn → Ford barat | Success | 447 (471) | 0 |
| Ford barat → Ford timur | Success | 69 (60) | 0 |
| Ford timur → Plot_East_Mid | Success | 142 (152) | 0 |
| Spawn → Plot_West_North | Success | 526 (557) | 0 (v0.1: 1) |
| Spawn → Plot_East_North | Success | 729 (744) | 0 |
| Spawn → Plot_East_South | Success | 536 (537) | 0 |

- Titik ujung rute ditulis ulang untuk uji ini, jadi panjangnya sedikit berbeda dari v0.1.
- Lompatan di rute ke Plot_West_North tidak muncul lagi. Penyebabnya belum dicek.
- Berjalan dengan avatar **belum diuji**.

**Performa PC.**
- Lingkungan uji: Studio Play solo, sisi Client, PC Project Owner, `StreamingEnabled` menyala.
- Cara ukur: kamera scriptable, 240 frame per pandangan, setelah frame stabil di bawah 30 ms.
- Satu putaran pengukuran dibuang karena jendela Studio tidak aktif. Studio lalu membatasi ke 15 FPS, terlihat dari angka 66,7 ms yang rata.

| Pandangan | v0.1 | v0.2 | Waktu frame v0.2 |
|---|---|---|---|
| Kedatangan (setinggi mata) | 37,3 | 36,4 / 33,5 (2 putaran) | 27,5 / 29,8 ms |
| Jalur grove | 37,3 | 38,4 / 38,8 | 26,1 / 25,8 ms |
| Tepi sungai utara | 44,7 | 49,6 | 20,2 ms |
| Titik pandang ke lembah | 29,8 | 43,8 | 22,8 ms |
| Udara, seluruh dunia | 33,3 | 55,1 | 18,1 ms |
| Jalur hutan setinggi mata (baru) | – | 34,1 | 29,3 ms |
| Hutan tepi sungai (baru) | – | 38,3 | 26,1 ms |
| Kedatangan **tanpa** vegetasi | 41,8 | 54,4 | 18,4 ms |
| Jalur grove **tanpa** vegetasi | – | 49,5 | 20,2 ms |

**Cara membaca angka ini.**
- Di PC ini angka berubah ±5 FPS antar-pengukuran.
- Pada pandangan setinggi mata, v0.2 setara v0.1 (33–39 FPS), padahal instansnya 3,9 kali lebih banyak.
- Pada pandangan jauh, v0.2 jauh lebih cepat (titik pandang +14 FPS, udara +22 FPS). Penyebabnya pohon yang lebih ringan dan 87% part memakai `RenderFidelity=Performance`.
- Vegetasi memakan sekitar 11–21 FPS (kedatangan 54 → 34–36; grove 50 → 39).
- Tanpa vegetasi, kedatangan naik dari 41,8 ke 54,4 FPS. Kemungkinan karena rumput dekorasi terrain tidak lagi ada di bawah hutan, tetapi ini **belum dibuktikan**.

**Beban vegetasi:**

| Ukuran | v0.1 | v0.2 |
|---|---|---|
| Instans | 334 | 1.300 |
| MeshPart | 908 | 2.820 (2.454 `Performance`, 1.660 memberi bayangan) |
| Segitiga sumber (sebelum LOD otomatis) | ±1,18 juta | ±1,36 juta |
| Collider batang | – | 620 |
| Script | 0 | 0 |

- **Waktu bangun:** terrain 7,7 detik, vegetasi 5,9–6,6 detik.
- **Mobile:** **belum diuji**. Tidak ada akses ke perangkat Android. MicroProfiler juga belum dijalankan.

## G. Visual Evidence

- Semua gambar adalah tangkapan aktual dari `WRP_World_Foundation_01.rbxl` di Studio pada 2026-12-13, bukan render terpisah.
- Gambar "sebelum" adalah bukti v0.1 di [`../evidence/`](../evidence/). Gambar "sesudah" memakai posisi kamera yang sama.

**Perbandingan sebelum | sesudah:**

| No | File | Pandangan |
|---|---|---|
| 1 | [`evidence/compare-01-terrain.jpg`](evidence/compare-01-terrain.jpg) | Udara, terrain saja. Lantai hutan sekarang serasah gelap; rumput terang tersisa di plot dan area kedatangan |
| 2 | [`evidence/compare-02-aerial.jpg`](evidence/compare-02-aerial.jpg) | Udara, seluruh dunia |
| 3 | [`evidence/compare-04-arrival.jpg`](evidence/compare-04-arrival.jpg) | Area kedatangan, setinggi mata |
| 4 | [`evidence/compare-05-grove-trail.jpg`](evidence/compare-05-grove-trail.jpg) | Jalur di central grove |
| 5 | [`evidence/compare-06-plot-start.jpg`](evidence/compare-06-plot-start.jpg) | Plot_Start: tetap lapang, dibingkai hutan |
| 6 | [`evidence/compare-07-riverside.jpg`](evidence/compare-07-riverside.jpg) | Tepi sungai utara. Kamera yang sama kini terhalang pohon tepi sungai; lihat juga gambar 11 |
| 7 | [`evidence/compare-08-ford.jpg`](evidence/compare-08-ford.jpg) | Ford |
| 8 | [`evidence/compare-09-viewpoint.jpg`](evidence/compare-09-viewpoint.jpg) | Dari atas titik pandang (kamera 38 stud di atas tanah) |

**Gambar sesudah saja:**

| No | File | Isi |
|---|---|---|
| 9 | [`evidence/after-03-top-down.jpg`](evidence/after-03-top-down.jpg) | Dari atas, tanpa overlay: hutan menutup semuanya kecuali plot, jalur, dan sungai |
| 10 | [`evidence/after-10-trail-eye-level.jpg`](evidence/after-10-trail-eye-level.jpg) | Di jalur hutan, setinggi mata |
| 11 | [`evidence/after-11-riverine-forest.jpg`](evidence/after-11-riverine-forest.jpg) | Hutan tepi sungai: akar tunjang, condong ke air, pandan |
| 12 | [`evidence/after-12-viewpoint-player-eye.jpg`](evidence/after-12-viewpoint-player-eye.jpg) | Titik pandang setinggi mata pemain: lembah tidak terlihat (lihat H.1) |

Semua 12 gambar `after-*` ada di [`evidence/`](evidence/).

## H. Known Limitations

1. **Titik pandang kehilangan pemandangannya.** Butuh keputusan desain.
   - Penyebab: tanah titik pandang hanya 27,8 stud, sedangkan pohon kanopi di lembah kini setinggi 56 stud (emergent 97).
   - Dari mata pemain, lembah tertutup hutan (gambar 12).
   - Opsi:
     - (a) pohon yang lebih rendah di arah pandang;
     - (b) menaikkan bukit titik pandang, yang berarti mengubah struktur map;
     - (c) menara atau platform pandang di kanopi, yang berarti fitur baru.
   - Belum ada yang dikerjakan karena ini keputusan PD.
2. **Interior hutan di luar pita pandang masih agak lapang di bawah tajuk.** Lapisan bawah sengaja dipusatkan dekat jalur dan plot demi jumlah part. Dari jalur, hutan sudah terbaca berlapis; di dalam hutan yang jauh dari jalur, jarak antarbatang masih terlihat.
3. **Siluet di punggung bukit** masih berupa batang tinggi bertajuk bulat, karena pohon di bukit berskala besar.
4. **Jalur kurang terbaca** di atas lantai hutan yang lebih gelap.
   - Lebar jalur 6 stud dengan voxel 4 stud, jadi tepinya kabur.
   - Ini sudah terjadi di v0.1. Lebar jalur tidak diubah karena termasuk struktur map.
5. **Part bertambah 3,1 kali** (908 → 2.820). FPS PC setara atau lebih baik, tetapi perangkat lemah belum diuji.
6. **Belum diuji:** Android, MicroProfiler, berjalan dengan avatar, dan pengaturan StreamingEnabled.
7. **Aset belum diterima:** forest set 02 (`103595827487062`) dan set 01 (`82144826844177`). Kepemilikan aset (REG-Q7) masih keputusan PO.

## I. Next Recommendation

1. **PD mereview:** CP2 (PR #9), World Foundation v0.1 (PR #10), dan refinement ini. Termasuk konflik varian pohon di bagian A.
2. **PD memutuskan** opsi titik pandang (H.1).
3. **Jika refinement diterima:**
   - uji di satu HP Android dan jalankan MicroProfiler (butuh PO);
   - uji berjalan dengan avatar di rute utama;
   - pertimbangkan lapisan bawah yang lebih murah untuk interior hutan, misalnya rumpun tanaman yang digabung dalam satu mesh.

## J. Checkpoint Status

- **Environment Refinement v0.2: READY FOR REVIEW, belum diterima secara teknis.**
- World Foundation v0.1 (PR #10): READY FOR REVIEW.
- CP2 (PR #9): READY FOR REVIEW, belum diterima.
- Forest pass: belum diterima.

## Changelog

| Tanggal | Versi | Bagian | Perubahan | Alasan |
|---|---|---|---|---|
| 2026-12-13 | 0.2.0 | Semua | Laporan pertama environment refinement | Instruksi PO 2026-12-13 08:37 |
