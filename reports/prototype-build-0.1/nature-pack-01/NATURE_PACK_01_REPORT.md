# Laporan Paket Alam 01 (Tahap 1b)

| Field | Isi |
|---|---|
| Dokumen | `reports/prototype-build-0.1/nature-pack-01/NATURE_PACK_01_REPORT.md` |
| Versi | 0.2.0 |
| Status | PROPOSED (belum direview). Sudah diunggah ke Roblox atas persetujuan PO |
| Tanggal | 2026-12-13 |
| Penanggung jawab | Claude Assistant Manager |
| Persetujuan | Belum ada persetujuan hasil. Tahap 1b disetujui untuk dikerjakan oleh PO ("oke lanjutkan", 2026-12-13 15:02); pemakaian aset pihak ketiga atas arahan PO 19:12; unggah ke akun pribadi PO disetujui PO ("iya boleh", 22:15) |
| Terkait | [Laporan lahan Tahap 1](../sanctuary-site/SANCTUARY_SITE_REPORT.md) (PR #13); [Kredit aset pihak ketiga](../../../docs/asset-credits/THIRD_PARTY_ASSETS.md); [Spesifikasi katalog](../../../docs/product-decisions/CATALOG_SPEC.md) (PR #12) |

## A. Ringkasan

- **Paket prosedural (dibuat sendiri di Blender):** beringin, ketapang, tualang, 3 batu, tunggul, batang tumbang, tirai air terjun. Skrip: `prototype/sanctuary-site/blender/wrp_nature_pack_01.py`.
- **Aset pihak ketiga (dikumpulkan PO dari Sketchfab):** 28 dari 30 sudah dioptimasi dan diekspor sebagai GLB siap Roblox (total 66,3 MB) di PC PO: `Documents\WildlifeRescuePark\assets\nature_pack_01\export\`. Skrip: `prototype/sanctuary-site/blender/wrp_import_pack_01.py`.
- **27 aset sudah diunggah ke Roblox** (26 pihak ketiga + 1 paket prosedural), semuanya lolos moderasi. Dua aset NC tidak diunggah. Rincian di bagian H.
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

1. ~~Unggah ke Roblox~~ selesai (bagian H).
2. ~~Pustaka di Roblox~~ versi pertama selesai (bagian I); varian pack masih perlu diberi nama katalog.
3. Tempatkan aset di lahan Tahap 1 (bukan baris uji) dan ukur ulang FPS.
4. Render ulang batu prosedural versi terakhir (versi terakhir sudah dipakai di file unggahan).

## G. Keputusan yang dibutuhkan

| No | Untuk | Pertanyaan | Usulan |
|---|---|---|---|
| 1 | PO | Boleh unggah aset ke Roblox? | **Diputuskan PO 2026-12-13 22:15: boleh, ke akun pribadi.** REG-Q7 (akun pribadi vs grup untuk rilis) tetap OPEN |
| 2 | PO | BanyanBig: ada link sumbernya? | Kalau tidak ada, tidak dipakai; pakai beringin prosedural |
| 3 | PD | Beringin prosedural 10.748 dan PalmReal 8.223 segitiga melewati L (6.000) | Masuk kelas XL (pohon besar, sedikit di peta) |
| 4 | PD | PalmTropical dan MonsteraBush bergaya stylized, lain dari scan realistis | Pakai sebagai pengisi jauh dari kamera, ganti saat ada aset realistis |

## H. Unggahan ke Roblox (2026-12-13)

- **Persetujuan:** PO, 22:15 ("iya boleh"). Akun: akun pribadi PO (ID akun tidak dicatat di repo).
- **Jalur:** Open Cloud Assets API lewat Roblox Studio MCP, dari place pribadi **"WRP"** yang disimpan PO ke Roblox pada 23:06 (isi place itu adalah prototipe lahan Tahap 1). Izin MCP yang dinyalakan PO: `asset:read`, `asset:write`, dan folder unggahan `assets\nature_pack_01\export`. Game yang sudah terbit (Taman Penyelamatan Kehidupan Liar) tidak disentuh.
- **Hasil:** 27 unggahan, 27 lolos moderasi, tidak ada unggahan ganda (setiap operasi dicatat sebelum polling).
- **Tidak diunggah:** MonsteraTree dan ShrubPack (CC-BY-NC), BanyanBig (lisensi tidak diketahui), Pohutukawa (tidak dipakai).
- **Catatan:** deskripsi aset yang berisi link Sketchfab diganti `#####` oleh filter teks Roblox. Kredit tetap lengkap di `docs/asset-credits/THIRD_PARTY_ASSETS.md` dan di atribut `Credit`/`Licence` tiap model di pustaka.

| Nama aset Roblox | Asset ID | Moderasi |
|---|---|---|
| `WRP_NP01_Procedural` | 84335552103210 | Approved |
| `WRP_TP_RockMossy` | 90436661025712 | Approved |
| `WRP_TP_RockPack` | 83032458404085 | Approved |
| `WRP_TP_RockMossBoulder` | 135843433930066 | Approved |
| `WRP_TP_RockFlat` | 104197070468342 | Approved |
| `WRP_TP_Rock01` | 102680347374618 | Approved |
| `WRP_TP_LogFallen` | 137575570331862 | Approved |
| `WRP_TP_LogMossy` | 99395922032727 | Approved |
| `WRP_TP_Stump` | 109651414810274 | Approved |
| `WRP_TP_StumpForest` | 116153288881328 | Approved |
| `WRP_TP_Roots` | 107574272933523 | Approved |
| `WRP_TP_Alocasia` | 137052181274304 | Approved |
| `WRP_TP_Taro` | 98168957664655 | Approved |
| `WRP_TP_TaroSmall` | 126344575614658 | Approved |
| `WRP_TP_Fern01` | 100641420513900 | Approved |
| `WRP_TP_FernBeech` | 105673625704939 | Approved |
| `WRP_TP_MonsteraBush` | 85104027116573 | Approved |
| `WRP_TP_PlantLow` | 133782423490540 | Approved |
| `WRP_TP_TropicalPlant2` | 121420517863974 | Approved |
| `WRP_TP_BushReal` | 109528864569525 | Approved |
| `WRP_TP_ShrubLow` | 124416627012874 | Approved |
| `WRP_TP_PalmTropical` | 127526868701406 | Approved |
| `WRP_TP_PalmReal` | 123295937207473 | Approved |
| `WRP_TP_TreeLow` | 125365354299301 | Approved |
| `WRP_TP_BambooTree` | 104240679817031 | Approved |
| `WRP_TP_BambooSet` | 128509740865780 | Approved |
| `WRP_TP_BambooPack` | 120825643370452 | Approved |

## I. Pustaka di Roblox (place "WRP", belum disimpan)

| Folder | Isi | Pembuat |
|---|---|---|
| `ServerStorage.WRP_ImportedAssets` | 27 model hasil insert (package, apa adanya dari unggahan) | `insert_asset` |
| `ServerStorage.WRP_NatureLibrary` | 9 objek prosedural, warna dan material dari Blender, collider batang | `src/NatureLibrary.luau` (diperbaiki: nama layer dibaca dari nama objek Blender) |
| `ServerStorage.WRP_ThirdPartyLibrary` | 71 varian dari 26 aset pihak ketiga, salinan tanpa tautan package | `src/ThirdPartyLibrary.luau` (baru) |
| `Workspace.WRP_AssetReview` | Baris uji di padang rumput dekat spawn, **sementara** | skrip uji, bukan bagian lahan |

Pemeriksaan setelah insert:

| Cek | Hasil |
|---|---|
| Jumlah MeshPart | Sama dengan Blender untuk semua aset (contoh: BambooSet 55, BambooPack 17, RockPack 17) |
| Skala | Tinggi di Roblox sama dengan Blender (1 unit GLB = 1 stud), tidak perlu skala ulang |
| Orientasi | Semua tegak |
| Tekstur | Semua bagian bertekstur; tidak ada yang abu-abu polos. Warna paket prosedural (memang tanpa tekstur) diisi oleh NatureLibrary |
| Daun | **Masalah ditemukan dan diperbaiki:** 38 bagian daun tampil sebagai kotak buram atau putih (importer memberi `TextureID` tanpa transparansi, atau SurfaceAppearance mode Overlay). Perbaikan: SurfaceAppearance baru dengan `AlphaMode = Transparency` (lihat foto 12 dan 13) |
| Anchor dan tabrakan | Semua varian di pustaka di-anchor; daun tidak bertabrakan; batu dan kayu memakai collider Hull |
| Pack | Dipecah otomatis per jejak tanah: RockPack jadi 14 batu, BambooSet 22, BambooPack 4, BushReal 6, PlantLow 3, TreeLow 2 |

Temuan dari baris uji:

- Tanaman kecil (TaroSmall, FernBeech, ShrubLow, BushReal, tinggi di bawah 2 stud) hampir tertutup rumput dekorasi terrain. Saat ditempatkan, perlu tanah tanpa dekorasi rumput atau tanaman yang lebih besar.
- Pohon prosedural lama di lahan Tahap 1 lebih besar dan bergaya kartun; aset scan tampak lebih realistis. Perlu keputusan arah gaya sebelum lahan diisi.
- Paket prosedural dan aset pihak ketiga yang sudah diperbaiki hanya ada di place "WRP" dan **belum disimpan**. Unggahan aslinya (package) tidak diubah.

| Foto | Isi |
|---|---|
| `screenshots/07_roblox_review_overview.jpg` | Baris uji dari atas |
| `screenshots/08_roblox_rocks.jpg` | Batu dan kayu di Roblox |
| `screenshots/09_roblox_plants.jpg` | Tanaman setelah perbaikan daun |
| `screenshots/10_roblox_trees.jpg` | Bambu, TreeLow, palem |
| `screenshots/11_roblox_procedural_library.jpg` | Pustaka prosedural (ketapang, beringin, tualang, kayu, batu) |
| `screenshots/12_bug_white_foliage_before.jpg` / `13_..._after.jpg` | Daun putih sebelum dan sesudah perbaikan |

## Changelog

| Tanggal | Versi | Bagian | Perubahan | Alasan |
|---|---|---|---|---|
| 2026-12-13 | 0.1.0 | Semua | Laporan pertama Paket Alam 01 | Optimasi 28 aset pihak ketiga dan paket prosedural selesai |
| 2026-12-13 | 0.2.0 | A, F, G, H, I | Catat 27 unggahan (asset ID, moderasi), pustaka Roblox, pemeriksaan, perbaikan daun | Unggahan disetujui PO 22:15 |
