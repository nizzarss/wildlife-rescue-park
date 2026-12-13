# World Foundation Report — Prototype Build 0.1

| Field | Isi |
|---|---|
| Dokumen | `reports/prototype-build-0.1/world-foundation/WORLD_FOUNDATION_REPORT.md` |
| Versi | 0.1.0 |
| Status | PROPOSED (READY FOR REVIEW) |
| Tanggal | 2026-12-13 |
| Penanggung jawab | Claude Assistant Manager |
| Persetujuan | Belum ada. Dikerjakan atas instruksi Project Owner 2026-12-13 08:08 WIB; menunggu review Product Director |
| Terkait | [Generator source](../../../prototype/world-foundation/README.md); [CP2 Review Packet](https://github.com/nizzarss/wildlife-rescue-park/pull/9) (PR #9); Product Bible v1.2 (`main` `08eaa2f`) |

## A. Task & Checkpoint

**Tugas pertama Project Owner:** membangun fondasi dunia game. Isinya terrain, kontur tanah, sungai, tepian, dan karakter alam hutan tropis, dengan pemisahan yang jelas antara World Environment dan Player-built Environment.

**Kewenangan.** Pekerjaan ini setara Checkpoint 3 (environment), yang menurut Product Bible §19.6 baru diizinkan setelah CP2 diterima. Project Owner, pemegang kewenangan tertinggi (Product Bible §0), secara eksplisit memerintahkan mulai sekarang. Status yang dijaga sesuai instruksi itu:
- CP2 tetap **belum diterima** (PR #9).
- Forest pass tetap **belum diterima** (`b529122`).

Keduanya tidak diubah oleh pekerjaan ini.

## B. Product Bible Reference

| ID / bagian | Pemakaian |
|---|---|
| PD-001 | Satu sanctuary: satu lembah, plot lain disiapkan untuk perluasan |
| PD-005, §3.2–3.3 | Pemain menata layout sendiri, jadi plot dibiarkan kosong tanpa fasilitas atau habitat permanen |
| §3.2 World constraints | Fitur alam tetap (sungai, bukit) boleh menjadi jangkar dunia selama tidak memaksa satu susunan fasilitas |
| §3.4 | Konteks Borneo: hutan dataran rendah dan hutan tepi sungai |
| §13.1 | Stylized Natural Realism |
| §13.2 | Performa mobile, Rojo tidak diaktifkan, sumber disimpan |
| §15 (OPEN) | Ukuran sanctuary, batas bangun, terrain tetap vs bisa dibentuk. **Tidak diputuskan:** semua angka di sini usulan yang bisa diubah dari satu file konfigurasi |

## C. Implementation Summary

Dibangun di file baru `Documents\WildlifeRescuePark\WRP_World_Foundation_01.rbxl`.
- Place lama `WRP_Prototype_Build01.rbxl`, yang berisi forest pass, tidak disentuh.
- File baru adalah salinannya; isi map lama di dalam salinan dihapus, kecuali `WRP_ForestLibrary`.
- **Tidak ada aset baru yang diunggah.**

**Dunia, 1024 × 1024 stud (usulan):**
- **Lembah dikelilingi bukit** setinggi hingga 89 stud (dasar lembah 9–15, dasar sungai terdalam −3,9). Bukit ini membingkai dunia dan menutupi tepi map yang sebelumnya terlihat.
- **Sungai berkelok** dari utara ke selatan, lebar 22–38 stud, dalam 9 stud. Tepiannya bervariasi (lumpur, pasir, batu), ada dataran banjir yang landai, dan di bukit sungainya membentuk ngarai.
- **Anak sungai** dari bukit timur laut.
- **Ford alami:** bagian dangkal dengan 11 batu pijakan, tanpa jembatan buatan. Jembatan adalah hak pemain sesuai §3.2.
- **Jalur dunia** (material Ground, lebar 6 stud): kedatangan → grove → tepi sungai; titik pandang di bukit barat; jalur tepi sungai di kedua sisi; penyeberangan ford.
- **Area kedatangan** yang diratakan, dengan spawn batu alami.
- **Central grove:** hutan alami di antara plot barat sebagai jangkar dunia.

**Pemisahan World Environment dan Player-built Environment** (`Workspace/WRP_World`):
- `WorldEnvironment`: spawn, batas dunia, dan vegetasi dunia.
- `Layout`: part zona tak terlihat. Setiap part punya atribut `ZoneKind`, `BuildRule`, dan `Status=PROPOSED`.
  - `SanctuaryPlots`: 5 plot `BuildablePlot`; hanya `Plot_Start` yang `Unlocked=true`.
  - `WorldZones`: kedatangan, grove, bukit, 32 segmen `RiparianCorridor` (`BuildRule=RiverbankRestricted`, aturannya masih OPEN), 96 segmen jalur, titik pandang, ford.
- `PlayerBuilt`: kosong, disiapkan untuk Habitat Builder.

Zona ini masih berupa **data**. Belum ada sistem yang menegakkan aturannya; itu tugas Fase 5.

**Vegetasi dunia: 334 instans, hanya di zona dunia.**

| Kelompok | Jumlah |
|---|---|
| Hutan di kaki bukit | 80 |
| Siluet di punggung bukit | 24 |
| Central grove | 40 |
| Pohon tepi sungai (condong ke air) | 34 |
| Bingkai kedatangan | 6 |
| Tanaman tepi sungai | 90 |
| Tanaman tepi jalur | 60 |

Plot tidak berisi tanaman sama sekali. Pohon bukit dan tanaman kecil memakai `RenderFidelity=Performance`.

**Bisa direproduksi.**
- Seluruh dunia dibuat oleh 6 modul Luau, tersimpan di repo (`prototype/world-foundation/src`) dan di place (`ServerStorage/WRP_WorldGen`). Isinya dicocokkan per byte.
- Seed tetap: `20261213`.
- Membangun ulang terrain makan sekitar 7 detik, vegetasi sekitar 1,3 detik.

## D. Changed Files

Branch `prototype/build-0.1-world-foundation` (dari `main` `08eaa2f`). Semua file baru:
- `prototype/world-foundation/README.md`: cara membangun ulang.
- `prototype/world-foundation/src/`: `WorldConfig.luau`, `WorldGeometry.luau`, `TerrainGen.luau`, `LayoutGen.luau`, `VegetationGen.luau`, `Main.luau`.
- `reports/prototype-build-0.1/world-foundation/WORLD_FOUNDATION_REPORT.md`: laporan ini.
- `reports/prototype-build-0.1/world-foundation/evidence/`: 9 screenshot (01–09).

**File lokal (tidak di repo):**
- `WRP_World_Foundation_01.rbxl`: 301.896 B, SHA-256 `21d375ff…f294c`.
- Place lama dan cadangan CP1/CP2 tidak berubah.

## E. Git Evidence

| Item | Nilai |
|---|---|
| Branch | `prototype/build-0.1-world-foundation` |
| Commit | Dicatat di deskripsi PR |
| PR | Draft PR ke `main`, hanya untuk review. Jangan di-merge sebelum diterima |

## F. Testing Results

**Plot bisa dibangun.** Sampel tiap 8 stud, lewat raycast di Edit mode:

| Plot | Ukuran | Lereng < 15° | Rentang tinggi | Air / jalur / vegetasi di dalam |
|---|---|---|---|---|
| Plot_Start (terbuka) | 190 × 180 | 100% | 11,2–15,2 | 0 / 0 / 0 |
| Plot_West_North | 180 × 185 | 100% | 9,3–15,0 | 0 / 0 / 0 |
| Plot_East_South | 130 × 185 | 100% | 9,5–13,8 | 0 / 0 / 0 |
| Plot_East_Mid | 175 × 115 | 100% | 11,5–13,7 | 0 / 0 / 0 |
| Plot_East_North | 215 × 205 | 100% | 11,4–15,4 | 0 / 0 / 0 |

**Navigasi** (PathfindingService, agen radius 2, tinggi 5, Edit mode):

| Rute | Hasil | Panjang | Lompatan |
|---|---|---|---|
| Spawn → Plot_Start | Success | 224 | 0 |
| Spawn → Central grove | Success | 285 | 0 |
| Spawn → Titik pandang | Success | 387 | 0 |
| Spawn → Ford barat | Success | 471 | 0 |
| Ford barat → Ford timur (menyeberang) | Success | 60 | 0 |
| Ford timur → Plot_East_Mid | Success | 152 | 0 |
| Spawn → Plot_West_North | Success | 557 | **1** (lokasi belum dicek) |
| Spawn → Plot_East_North | Success | 744 | 0 |
| Spawn → Plot_East_South | Success | 537 | 0 |

Berjalan dengan avatar di Play mode **belum diuji**.

**Performa.**
- Lingkungan uji: Studio Play solo, sisi Client, jendela aktif, PC Project Owner.
- Angka di PC ini berubah ±5 FPS antar-pengukuran.
- Pengukuran akhir dilakukan setelah LOD vegetasi diatur:

| Pandangan | FPS | Waktu frame |
|---|---|---|
| Kedatangan (setinggi mata) | 37,3 | 26,8 ms |
| Jalur grove | 37,3 | 26,8 ms |
| Tepi sungai utara | 44,7 | 22,4 ms |
| Titik pandang ke lembah | 29,8 | 33,6 ms |
| Udara, seluruh dunia | 33,3 | 30,0 ms |
| Kedatangan tanpa vegetasi | 41,8 | 23,9 ms |

**Pengukuran sebelum LOD diatur:**

| Kondisi | Hasil |
|---|---|
| Grove / titik pandang dengan vegetasi | 37,5 / 26,7 FPS |
| Grove / titik pandang tanpa vegetasi | 59,1 / 54,7 FPS |
| Bayangan vegetasi dimatikan | Tidak membantu; hasilnya tidak konsisten |
| `RenderFidelity=Performance` di semua vegetasi | Grove 43,0 FPS, titik pandang 38,1 FPS |

**Pembanding:** forest pass di place lama 22–34 FPS di hutan; map blockout CP1 53–56 FPS.

**Beban:** 908 MeshPart vegetasi (forest pass: 1.916), sekitar 1,18 juta segitiga vegetasi sebelum LOD otomatis, dan 0 script. MicroProfiler dan Android **belum diukur**.

## G. Visual Evidence

Semua gambar adalah tangkapan aktual dari place ini di Studio pada 2026-12-13. Hanya gambar 03 yang memuat overlay sementara.

| No | File | Isi |
|---|---|---|
| 1 | [`evidence/01-terrain-only-before-vegetation.jpg`](evidence/01-terrain-only-before-vegetation.jpg) | Terrain saja: lembah, bukit, sungai, ngarai |
| 2 | [`evidence/02-aerial-overview.jpg`](evidence/02-aerial-overview.jpg) | Udara, dengan vegetasi |
| 3 | [`evidence/03-zone-map-overlay.jpg`](evidence/03-zone-map-overlay.jpg) | Peta zona dari atas. Kuning: Plot_Start; oranye: plot terkunci; biru: koridor riparian; hijau: grove; putih: kedatangan; ungu: titik pandang. **Overlay berwarna dibuat sementara untuk gambar ini lalu dihapus**; bukan bagian dunia |
| 4 | [`evidence/04-arrival-clearing.jpg`](evidence/04-arrival-clearing.jpg) | Area kedatangan, spawn di tepi bawah |
| 5 | [`evidence/05-central-grove-trail.jpg`](evidence/05-central-grove-trail.jpg) | Jalur melewati central grove |
| 6 | [`evidence/06-plot-start-open-land.jpg`](evidence/06-plot-start-open-land.jpg) | Plot_Start: lahan kosong untuk pemain |
| 7 | [`evidence/07-riverside-north.jpg`](evidence/07-riverside-north.jpg) | Tepi sungai: pasir, akar tunjang, pandan |
| 8 | [`evidence/08-ford-crossing.jpg`](evidence/08-ford-crossing.jpg) | Ford dari tepi barat |
| 9 | [`evidence/09-viewpoint-over-valley.jpg`](evidence/09-viewpoint-over-valley.jpg) | Dari titik pandang. Diambil sebelum LOD pohon bukit diatur; bentuknya sama, detail jauh sedikit berbeda |

## H. Known Limitations

1. **Karakter hutan belum memenuhi visi.**
   - Model pohon dari forest set (bertajuk payung) masih terbaca seperti sabana, apalagi dengan jarak antarpohon yang lebar dan padang rumput terbuka.
   - Sesuai §3.2, plot sengaja dibiarkan terbuka untuk pemain, jadi bagian tengah lembah memang lapang.
   - Hutan rapat butuh pohon yang lebih ringan (lihat poin 2) dan model tajuk gaya Borneo. Itu menunggu review CP2, karena PD melarang varian pohon baru sebelum CP2 diterima.
2. **Belum benar-benar ringan.** 30–45 FPS di PC ini. Biaya terbesar ada pada mesh pohon (6–7 ribu segitiga per pohon). Rumput dekorasi terrain di plot juga kemungkinan berat: tanpa vegetasi, pandangan kedatangan hanya 41,8 FPS. Ini dugaan, belum diuji.
3. **Belum diuji:** perangkat Android, MicroProfiler, berjalan dengan avatar di semua rute, satu lompatan di rute ke Plot_West_North, dan efek StreamingEnabled (menyala, belum diatur).
4. **Belum ada tepi dunia sejati.** Dari puncak bukit, di luar dunia terlihat kosong; pemain ditahan dinding tak terlihat.
5. **Zona masih data.** Validasi dan aturan bangun belum ada (Fase 5).
6. **Semua angka bersifat usulan:** ukuran dunia, plot, dan aturan bangun di koridor riparian. Keputusan akhirnya OPEN di §15.

## I. Next Recommendation

1. **PD mereview:**
   - CP2 (PR #9);
   - forest pass;
   - fondasi dunia ini: terutama konsep zona, ukuran dunia, dan jumlah serta letak plot.
2. **Kalau fondasi dunia diterima:**
   - buat pohon berbiaya rendah, misalnya satu MeshPart per pohon, LOD sendiri, dan tajuk gaya Borneo. Ini butuh izin varian pohon dan keputusan kepemilikan aset (REG-Q7);
   - uji rumput dekorasi terrain;
   - uji di satu HP Android.
3. **Sesudahnya:** Fase 4 (gerak karakter dan kamera dua mode), memakai dunia ini sebagai tempat uji.

## J. Checkpoint Status

- **World Foundation: READY FOR REVIEW.**
- CP2: READY FOR REVIEW, belum diterima.
- Forest pass: belum diterima.

## Changelog

| Tanggal | Versi | Bagian | Perubahan | Alasan |
|---|---|---|---|---|
| 2026-12-13 | 0.1.0 | Semua | Laporan pertama World Foundation | Instruksi PO 2026-12-13: tugas pertama membangun fondasi dunia |
