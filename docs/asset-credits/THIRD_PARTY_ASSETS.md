# Aset Pihak Ketiga dan Kredit

| Field | Isi |
|---|---|
| Dokumen | `docs/asset-credits/THIRD_PARTY_ASSETS.md` |
| Versi | 0.3.0 |
| Status | DRAFT (daftar kerja) |
| Tanggal | 2026-12-13 |
| Penanggung jawab | Claude Assistant Manager |
| Persetujuan | Belum ada. Aset dikumpulkan oleh Project Owner (2026-12-13); arahan PO: "dipakai semua dulu, lisensi nanti dicantumkan" |
| Terkait | `prototype/sanctuary-site/blender/wrp_import_pack_01.py`; [Laporan Paket Alam 01](../../reports/prototype-build-0.1/nature-pack-01/NATURE_PACK_01_REPORT.md); [Spesifikasi katalog](../product-decisions/CATALOG_SPEC.md) (PR #12) |

Daftar ini mencatat setiap model 3D dari pihak ketiga yang masuk ke proyek: asal, pembuat, lisensi, dan boleh tidaknya dirilis. Data judul, pembuat, sumber, dan lisensi dibaca dari metadata di dalam file GLB (Sketchfab menyimpannya di `asset.extras`).

## Aturan

- **CC-BY 4.0:** boleh dipakai, termasuk komersial. Nama pembuat, judul, link sumber, link lisensi, dan keterangan perubahan **wajib** dicantumkan di halaman kredit game sebelum rilis.
- **Sketchfab Standard:** boleh dipakai di proyek komersial; tidak boleh dijual atau dibagikan sebagai aset lepas.
- **CC-BY-NC 4.0** (NonCommercial): tidak boleh dipakai di game yang menghasilkan uang, walaupun kreditnya dicantumkan. Hanya boleh sebagai **placeholder** di prototipe pribadi dan **wajib diganti sebelum rilis**.
- **Lisensi tidak diketahui:** diperlakukan sama dengan NC sampai PO memberikan link halaman asal dan lisensinya.
- File model asli **tidak** diunggah ke repo (ukuran dan lisensi). Lokasinya di PC Project Owner: `Documents\WildlifeRescuePark\assets\sumber\3d assets\`.

## Perubahan yang dilakukan pada semua aset

- Skala disesuaikan ke ukuran asli (1 m = 2,85 stud, usulan) dan pivot dipindah ke dasar.
- Tekstur di atas 1024 px diperkecil ke 1024 px (batas Roblox).
- Jumlah segitiga diturunkan (decimate) sesuai anggaran katalog (S 800, M 2.500, L 6.000, XL 12.000); normal map asli tetap dipakai.
- Scan yang terpecah digabung; alas tanah bawaan scan dan bidang watermark dibuang.
- Warna di bawah piksel transparan tekstur daun diisi warna daun (mencegah tepi putih). Bentuk alpha tidak diubah.
- Rincian per aset ada di [Laporan Paket Alam 01](../../reports/prototype-build-0.1/nature-pack-01/NATURE_PACK_01_REPORT.md). Kalimat "Perubahan" untuk halaman kredit: *"diubah ukuran, jumlah poligon, dan teksturnya"*.

## Daftar aset

| Nama kerja | Jenis | Judul asli | Pembuat | Sumber | Lisensi | Status rilis |
|---|---|---|---|---|---|---|
| `Rock01` | Batu | Rock 01 | KeplarStudios | [link](https://sketchfab.com/3d-models/rock-01-98e0f01016954fd6aa602b5dbe06b149) | SKETCHFAB Standard | Boleh (lisensi Sketchfab Standard) |
| `RockFlat` | Batu | Flat Rock Agisoft Photoscan | Kless Gyzen | [link](https://sketchfab.com/3d-models/flat-rock-agisoft-photoscan-da7f40450dd94f0f8e429c3130fa81cd) | CC-BY-4.0 | Boleh, wajib kredit |
| `RockMossBoulder` | Batu | a moss-covered rock or mossy boulder 3d model | iGauravRajput | [link](https://sketchfab.com/3d-models/a-moss-covered-rock-or-mossy-boulder-3d-model-8f6f125fa9f646259cd621fdd92c69c8) | CC-BY-4.0 | Boleh, wajib kredit |
| `RockMossy` | Batu | Mossy Rock | PionX | [link](https://sketchfab.com/3d-models/mossy-rock-77d26a3423b84573a750f5f3a315e45d) | CC-BY-4.0 | Boleh, wajib kredit |
| `RockPack` | Batu | Free Rock Assets Pack | JonhGillessen | [link](https://sketchfab.com/3d-models/free-rock-assets-pack-227f976b7675401e978858ddcb7fc0b1) | CC-BY-4.0 | Boleh, wajib kredit |
| `LogFallen` | Kayu | Fallen Tree | SmallpolyArt | [link](https://sketchfab.com/3d-models/fallen-tree-975cf39d12074ee68cd337fa3a4d6818) | CC-BY-4.0 | Boleh, wajib kredit |
| `LogMossy` | Kayu | Mossy old tree log | Julian Malik | [link](https://sketchfab.com/3d-models/mossy-old-tree-log-c65a00ca4a174653beb4c59cb42b9143) | CC-BY-4.0 | Boleh, wajib kredit |
| `Roots` | Kayu | a tree roots | SibeYu | [link](https://sketchfab.com/3d-models/a-tree-roots-0eca771b870f460baaca8338b5b952fe) | CC-BY-4.0 | Boleh, wajib kredit |
| `Stump` | Kayu | Tree Stump | AspectStudios | [link](https://sketchfab.com/3d-models/tree-stump-ba7a0d04459e4c8b81c02df1ac186170) | CC-BY-4.0 | Boleh, wajib kredit |
| `StumpForest` | Kayu | Tree stump in a german forest | toxiccrack | [link](https://sketchfab.com/3d-models/tree-stump-in-a-german-forest-d3fdff34f8cb4152854d170532a33c64) | CC-BY-4.0 | Boleh, wajib kredit |
| `Alocasia` | Tanaman | Alocasia macrorrhizos | DJMiddi | [link](https://sketchfab.com/3d-models/alocasia-macrorrhizos-09127a0699ea4d1c9246227e19ab452b) | CC-BY-4.0 | Boleh, wajib kredit |
| `BushReal` | Tanaman | Real Bush | Salman Ramezani | [link](https://sketchfab.com/3d-models/real-bush-62618c3260b142cfb7ef499d75a8d21a) | CC-BY-4.0 | Boleh, wajib kredit |
| `Fern01` | Tanaman | 3D Fern - 01 | Grand Dog Studio | [link](https://sketchfab.com/3d-models/3d-fern-01-165f3870237f488885faf406d9deddc0) | CC-BY-4.0 | Boleh, wajib kredit |
| `FernBeech` | Tanaman | Realistic Beech Fern Plant | Games | Film | 3D Environment Artist Shop | [link](https://sketchfab.com/3d-models/realistic-beech-fern-plant-games-film-adf1e8832cf74a8a94c98792fa1d9088) | CC-BY-4.0 | Boleh, wajib kredit |
| `MonsteraBush` | Tanaman | Monstera plant stylized bush low poly game ready | Valykor | [link](https://sketchfab.com/3d-models/monstera-plant-stylized-bush-low-poly-game-ready-5ca0f61ec2a94ba8b9ecdb72e713bec6) | CC-BY-4.0 | Boleh, wajib kredit |
| `MonsteraTree` | Tanaman | Monstera Tree | sligocreatures | [link](https://sketchfab.com/3d-models/monstera-tree-6d219fec989947698609f1b6945e009c) | CC-BY-NC-4.0 | **PLACEHOLDER**: tidak boleh dirilis (NonCommercial) |
| `PlantLow` | Tanaman | Plant Lowpoly | Pixel_Monster | [link](https://sketchfab.com/3d-models/plant-lowpoly-5fcd6e904cb24e0d8035aa2e4e6a1725) | CC-BY-4.0 | Boleh, wajib kredit |
| `ShrubLow` | Tanaman | Low Poly Shrub | Chanti | [link](https://sketchfab.com/3d-models/low-poly-shrub-6df4edd22c9a4fb89b50e36c3257352c) | CC-BY-4.0 | Boleh, wajib kredit |
| `ShrubPack` | Tanaman | Shrub Pack | Chanti | [link](https://sketchfab.com/3d-models/shrub-pack-500b4e919f134717a2571a4342302e35) | CC-BY-NC-4.0 | **PLACEHOLDER**: tidak boleh dirilis (NonCommercial) |
| `Taro` | Tanaman | Taro | The_Structure_World | [link](https://sketchfab.com/3d-models/taro-3c9390ddb8c04387afa22241ada26a7b) | CC-BY-4.0 | Boleh, wajib kredit |
| `TaroSmall` | Tanaman | Taro Small | The_Structure_World | [link](https://sketchfab.com/3d-models/taro-small-1b78afcd09fc422280290a0ccff7cd01) | CC-BY-4.0 | Boleh, wajib kredit |
| `TropicalPlant2` | Tanaman | Tropical plant 2 | adam127 | [link](https://sketchfab.com/3d-models/tropical-plant-2-76be12660cfd4149b36597a4965df4f1) | CC-BY-4.0 | Boleh, wajib kredit |
| `BambooPack` | Pohon | Bamboo Asset Pack | InverseNormal | [link](https://sketchfab.com/3d-models/bamboo-asset-pack-fdaa56cdca54492495de029b89d83ff7) | CC-BY-4.0 | Boleh, wajib kredit |
| `BambooSet` | Pohon | Free Bamboo Set | JonhGillessen | [link](https://sketchfab.com/3d-models/free-bamboo-set-e9f9fa5397814f81bf85ad06acf5bf30) | CC-BY-4.0 | Boleh, wajib kredit |
| `BambooTree` | Pohon | bamboo tree | tojamerlin | [link](https://sketchfab.com/3d-models/bamboo-tree-d0161434cf6844a8bc6eaeb0c0692ed0) | CC-BY-4.0 | Boleh, wajib kredit |
| `BanyanBig` | Pohon | big-banyan-tree-3d-model-free\source\azx2.glb | - | - | tidak ada data | **PLACEHOLDER**: lisensi tidak diketahui. Belum diolah, menunggu link sumber dari PO |
| `PalmReal` | Pohon | Realistic Palm Tree Free | Next Spring | [link](https://sketchfab.com/3d-models/realistic-palm-tree-free-39052ea764c945858449e699318efa53) | CC-BY-4.0 | Boleh, wajib kredit |
| `PalmTropical` | Pohon | Tropical Palm Tree | assetfactory | [link](https://sketchfab.com/3d-models/tropical-palm-tree-e9555d51399a408abff3f373c00e17ea) | SKETCHFAB Standard | Boleh (lisensi Sketchfab Standard) |
| `Pohutukawa` | Pohon | Pohutukawa tree 4 | b_nealie | [link](https://sketchfab.com/3d-models/pohutukawa-tree-4-6c65432e92cc4230b8b07daad09a5d8e) | CC-BY-4.0 | Usul tidak dipakai (artefak langit di scan); tidak perlu kredit bila tidak dipakai |
| `TreeLow` | Pohon | Tree low poly lowpoly | 00amza | [link](https://sketchfab.com/3d-models/tree-low-poly-lowpoly-73201f05280d48dcb10ed4ca362d69f8) | CC-BY-4.0 | Boleh, wajib kredit |
| `OU_Adult_A` | Satwa | orangutan | boy the insane | [link](https://sketchfab.com/3d-models/orangutan-ccf3e4387c78417e88fa83f550ff7fe2) | CC-BY-4.0 | Boleh, wajib kredit. Dipakai sebagai orangutan dewasa |
| `OU_Baby_C` | Satwa | Orangutan | Betopratama | [link](https://sketchfab.com/3d-models/orangutan-86d6deb0a5d94137b34263932f7ed02f) | CC-BY-4.0 | Boleh, wajib kredit. Dipakai sebagai bayi (tekstur dilukis ulang, rig baru) |
| `OU_ScanB` | Satwa | Orangutan animal 3d model free | iRahulRajput | [link](https://sketchfab.com/3d-models/orangutan-animal-3d-model-free-62fa036a5fea447e9441332c1ac6228e) | CC-BY-4.0 | Tidak dipakai (1,97 juta segitiga, tanpa rig) |

Hitungan: 33 aset (30 alam + 3 orangutan, ditambahkan 2026-12-14). Status rilis: 25 CC-BY, 2 Sketchfab Standard, 3 PLACEHOLDER (2 NC, 1 lisensi tidak diketahui).

Status olah (2026-12-13): 28 aset sudah dioptimasi dan diekspor (belum diunggah ke Roblox); BanyanBig belum diolah; Pohutukawa diusulkan tidak dipakai.

## Changelog

| Tanggal | Versi | Bagian | Perubahan | Alasan |
|---|---|---|---|---|
| 2026-12-13 | 0.1.0 | Semua | Daftar pertama 30 aset dari PO | Aset pihak ketiga mulai dipakai di prototipe |
| 2026-12-13 | 0.2.0 | Perubahan, Daftar aset | Catat perubahan yang dilakukan saat optimasi; status BanyanBig dan Pohutukawa; tautan laporan | 28 aset selesai dioptimasi |
| 2026-12-14 | 0.3.0 | Daftar aset | Tambah 3 model orangutan dari PO | Tahap satwa (orangutan) dimulai |
