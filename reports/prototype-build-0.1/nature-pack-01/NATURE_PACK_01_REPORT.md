# Laporan Paket Alam 01 (Tahap 1b)

| Field | Isi |
|---|---|
| Dokumen | `reports/prototype-build-0.1/nature-pack-01/NATURE_PACK_01_REPORT.md` |
| Versi | 0.1.0 |
| Status | PROPOSED (belum direview, belum diunggah ke Roblox) |
| Tanggal | 2026-12-13 |
| Penanggung jawab | Claude Assistant Manager |
| Persetujuan | Belum ada. Tahap 1b disetujui untuk dikerjakan oleh PO ("oke lanjutkan", 2026-12-13 15:02); pemakaian aset pihak ketiga atas arahan PO 19:12 |
| Terkait | [Laporan lahan Tahap 1](../sanctuary-site/SANCTUARY_SITE_REPORT.md) (PR #13); [Kredit aset pihak ketiga](../../../docs/asset-credits/THIRD_PARTY_ASSETS.md); [Spesifikasi katalog](../../../docs/product-decisions/CATALOG_SPEC.md) (PR #12) |

## A. Ringkasan

- **Paket prosedural (dibuat sendiri di Blender):** beringin, ketapang, tualang, 3 batu, tunggul, batang tumbang, tirai air terjun. Skrip: `prototype/sanctuary-site/blender/wrp_nature_pack_01.py`.
- **Aset pihak ketiga (dikumpulkan PO dari Sketchfab):** 28 dari 30 sudah dioptimasi dan diekspor sebagai GLB siap Roblox (total 66,3 MB) di PC PO: `Documents\WildlifeRescuePark\assets\nature_pack_01\export\`. Skrip: `prototype/sanctuary-site/blender/wrp_import_pack_01.py`.
- **Belum ada yang diunggah ke Roblox.** Unggahan butuh persetujuan PO (lihat bagian G).
- File GLB **tidak** dimasukkan ke repo (ukuran dan lisensi); repo hanya menyimpan skrip, laporan, dan foto render.

## B. Aturan yang dipakai (usulan)

| Hal | Nilai | Status |
|---|---|---|
| Skala | 1 m = 2,85 stud (avatar 5 stud ≈ 1,75 m) | PROPOSED |
| Pivot | Titik tengah bawah objek, di permukaan tanah | PROPOSED |
| Tekstur | Maksimal 1024 px (batas SurfaceAppearance) | Batas Roblox |
| Anggaran segitiga | S 800, M 2.500, L 6.000, XL 12.000 per objek | Dari CATALOG_SPEC (PR #12) |
| Batas per mesh | 20.000 segitiga (di atas itu Studio menurunkan sendiri) | Batas Roblox |

## C. Hasil per aset

Kolom "segitiga" = sebelum → sesudah. Pack berisi beberapa objek; anggarannya berlaku per objek setelah pack dipecah di Roblox.

| Aset | Jenis | Segitiga | GLB | Catatan |
|---|---|---|---|---|
| RockMossy | Batu | 2.664 → 2.499 | 4,4 MB | |
| RockPack | Batu (pack) | 5.740 | 5,5 MB | Satu set batu, akan dipecah jadi varian |
| RockMossBoulder | Batu | 17.942 → 2.499 | 0,3 MB | |
| RockFlat | Batu | 97.649 → 2.500 | 2,8 MB | Diturunkan ke tanah setelah decimate |
| Rock01 | Batu | 694.000 → 1.773 | 0,4 MB | Scan 7 potongan digabung; alas tanah bawaan scan dibuang |
| LogFallen | Kayu | 19.999 → 6.000 | 0,4 MB | Alas tanah bawaan scan dibuang; sisa daun kecil masih ada |
| LogMossy | Kayu | 20.390 → 2.500 | 2,6 MB | |
| Stump | Kayu | 11.600 → 1.499 | 1,4 MB | |
| StumpForest | Kayu | 199.576 → 2.478 | 3,1 MB | Scan 3 potongan digabung |
| Roots | Kayu | 232.177 → 2.483 | 3,3 MB | Bidang watermark dibuang, diskalakan ke 10 stud |
| Alocasia | Tanaman | 1.707 | 2,2 MB | |
| Taro | Tanaman | 1.260 | 2,1 MB | |
| TaroSmall | Tanaman | 526 | 2,1 MB | |
| Fern01 | Tanaman | 51.348 → 5.999 | 2,5 MB | Warna tepi daun diperbaiki |
| FernBeech | Tanaman | 4.013 | 4,3 MB | Pucuk merah bawaan aset |
| MonsteraBush | Tanaman | 336 | 2,3 MB | Gaya stylized |
| MonsteraTree | Tanaman | 25.948 → 5.999 | 1,5 MB | **PLACEHOLDER (NC)** |
| PlantLow | Tanaman (pack) | 3.433 | 5,1 MB | 3 semak kembang sepatu |
| TropicalPlant2 | Tanaman | 144 | 0,4 MB | |
| BushReal | Tanaman (pack) | 472 | 1,8 MB | Warna tepi daun diperbaiki (sebelumnya tampak putih) |
| ShrubLow | Tanaman | 800 | 0,6 MB | |
| ShrubPack | Tanaman (pack) | 42.702 → 4.999 | 0,4 MB | **PLACEHOLDER (NC)** |
| PalmTropical | Pohon | 3.460 | 0,6 MB | Gaya stylized |
| PalmReal | Pohon | 27.152 → 8.223 | 4,1 MB | Dikecilkan 0,6× (batang terlalu tebal); tinggi sekarang ±10 m |
| TreeLow | Pohon (pack) | 1.629 | 0,2 MB | 2 pohon |
| BambooTree | Pohon | 178.253 → 12.000 | 2,1 MB | Rumput di kaki rumpun dibuang (tanah sudah berumput) |
| BambooSet | Pohon (pack) | 37.834 | 5,2 MB | 55 bagian: batang, tunas, potongan |
| BambooPack | Pohon (pack) | 122.422 → 30.460 | 4,7 MB | 17 bagian, termasuk pagar dan tombak bambu |

**Tidak diproses:**

- **BanyanBig:** lisensi tidak diketahui (file tanpa metadata), 262 ribu segitiga, 4.004 node. Mengolahnya butuh kerja berat untuk aset yang tetap tidak boleh dirilis. Beringin prosedural sudah ada sebagai pengganti. Menunggu link sumber dari PO.
- **Pohutukawa:** scan dengan artefak langit menempel di daun. Usul: tidak dipakai.

## D. Masalah yang ditemukan dan perbaikannya

| Masalah | Penyebab | Perbaikan |
|---|---|---|
| StumpForest, Rock01, Roots tampil sebagian | Sketchfab memecah scan besar jadi beberapa objek (batas 65.535 titik); semula saya kira itu LOD dan membuang sebagian | Objek digabung dan dilas (`join_chunks`), baru di-decimate |
| Alas tanah ikut di scan | Scan fotogrametri merekam tanah di sekitar objek | `remove_ground`: bidang terbawah dicari, muka datar di bidang itu dibuang |
| Objek melayang setelah decimate | Titik terbawah ikut berubah | `set_down` setelah setiap perubahan |
| Daun bertepi putih (BushReal, Fern01, bambu) | Piksel transparan di tekstur berwarna putih; filter tekstur menariknya ke tepi daun | `bleed_alpha`: warna daun diperluas ke area transparan. Sudah dicek di file hasil ekspor |
| Daun monstera sobek saat decimate keras | Daun tipis tidak tahan collapse sampai 10% | Target dinaikkan ke 6.000 (L) |
| Disk PC PO penuh saat 30 aset dibuka sekaligus | pagefile Windows membengkak | Aset diolah per kelompok kecil, autosave Blender dimatikan |

## E. Bukti

| File | Isi |
|---|---|
| `screenshots/01_procedural_beringin.jpg` | Beringin prosedural |
| `screenshots/02_procedural_trees.jpg` | Beringin, ketapang, tualang |
| `screenshots/03_procedural_ground_objects.jpg` | Batu, tunggul, batang tumbang (versi sebelum batu dibuat lebih bersudut dan gelap; versi baru belum dirender ulang) |
| `screenshots/04_procedural_waterfall_curtain.jpg` | Tirai air terjun |
| `screenshots/05_import_batch1_rocks_wood.jpg` | Batu dan kayu pihak ketiga setelah optimasi |
| `screenshots/06_import_batch2_3_plants_trees.jpg` | Tanaman dan pohon pihak ketiga setelah optimasi |

Semua foto adalah render EEVEE dari Blender di PC PO, bukan gambar konsep.

## F. Belum dikerjakan

1. Unggah ke Roblox (menunggu persetujuan PO).
2. Pustaka di Roblox: pack dipecah jadi varian, collider, atribut katalog (`NatureLibrary.luau` sudah ada untuk paket prosedural).
3. Uji di peta Tahap 1 dan ukur ulang FPS.
4. Render ulang batu prosedural versi terakhir.

## G. Keputusan yang dibutuhkan

| No | Untuk | Pertanyaan | Usulan |
|---|---|---|---|
| 1 | PO | Boleh unggah aset ke Roblox? Unggahan permanen di akun yang dipakai (REG-Q7 akun pribadi vs grup masih OPEN) | Unggah 26 aset yang boleh dirilis + paket prosedural. Jangan unggah 2 aset NC |
| 2 | PO | BanyanBig: ada link sumbernya? | Kalau tidak ada, tidak dipakai; pakai beringin prosedural |
| 3 | PD | Beringin prosedural 10.748 dan PalmReal 8.223 segitiga melewati L (6.000) | Masuk kelas XL (pohon besar, sedikit di peta) |
| 4 | PD | PalmTropical dan MonsteraBush bergaya stylized, lain dari scan realistis | Pakai sebagai pengisi jauh dari kamera, ganti saat ada aset realistis |

## Changelog

| Tanggal | Versi | Bagian | Perubahan | Alasan |
|---|---|---|---|---|
| 2026-12-13 | 0.1.0 | Semua | Laporan pertama Paket Alam 01 | Optimasi 28 aset pihak ketiga dan paket prosedural selesai |
