# WRP World Foundation — generator source

| Field | Isi |
|---|---|
| Dokumen | `prototype/world-foundation/README.md` |
| Versi | 0.2.0 |
| Status | PROPOSED |
| Tanggal | 2026-12-13 |
| Penanggung jawab | Claude Assistant Manager |
| Persetujuan | Belum ada |
| Terkait | [World Foundation Report](../../reports/prototype-build-0.1/world-foundation/WORLD_FOUNDATION_REPORT.md) (v0.1); [Environment Refinement Report](../../reports/prototype-build-0.1/world-foundation/refinement-v0.2/ENVIRONMENT_REFINEMENT_REPORT.md) (v0.2) |

Kode Luau di `src/` membangun seluruh dunia World Foundation di Roblox Studio: terrain, sungai, zona, jalur, spawn, vegetasi dunia, dan pencahayaan. Kode yang sama tersimpan sebagai ModuleScript di place, di `ServerStorage/WRP_WorldGen`. Isi kedua salinan sudah dicocokkan per byte pada 2026-12-13. Rojo tidak dipakai.

## Isi folder

| File | Fungsi |
|---|---|
| `src/WorldConfig.luau` | Semua angka: ukuran dunia, sungai, anak sungai, ford, spawn, plot, grove, jalur, medan kerapatan hutan, batas jumlah vegetasi, pencahayaan, dan warna material terrain. Semua nilai berstatus PROPOSED |
| `src/WorldGeometry.luau` | Geometri bersama: garis sungai, jarak ke bukit, jalur, anak sungai, dan plot; medan kerapatan hutan `forestDensity` (v0.2) |
| `src/TerrainGen.luau` | Menulis terrain 1024 × 1024 stud dengan `WriteVoxels`, dalam chunk 128 stud. v0.2: lantai hutan berserasah di luar plot |
| `src/LayoutGen.luau` | Part zona tak terlihat beratribut, spawn, dinding batas, batu pijakan ford, dan batu di titik pandang |
| `src/VegetationGen2.luau` | **v0.2.** Hutan hujan berlapis: emergent, kanopi, pohon tengah, hutan tepi sungai, palem bawah, tanaman lantai hutan, pandan tepi air |
| `src/ForestLibrary2.luau` | **v0.2.** Menyusun `ServerStorage/WRP_ForestLibrary2` dari aset forest set 02 yang di-insert: warna, material, collider batang, pivot |
| `src/LightingGen.luau` | **v0.2.** Pencahayaan pagi tropis lembap, atmosfer, awan, warna air sungai, dan warna material terrain |
| `src/VegetationGen.luau` | Vegetasi v0.1 (forest set 01). Disimpan untuk pembanding, tidak lagi dipakai `BuildVegetation` |
| `src/Main.luau` | Titik masuk |
| `blender/generate_wrp_forest_set_02.py` | Script Blender yang membuat 13 model forest set 02. Seed tetap per model |

## Membangun ulang di Studio

Jalankan di Command Bar dalam Edit mode, satu baris per eksekusi:

```lua
local M = require(game.ServerStorage.WRP_WorldGen.Main)
M.Clear()
M.BuildTerrain(1, 4)
M.BuildTerrain(5, 8)
M.BuildLayout()
M.BuildVegetation()
M.BuildLighting()
```

Catatan:
- Terrain selesai dalam sekitar 8 detik dan vegetasi v0.2 dalam sekitar 6 detik di PC uji.
- Seed tetap (`Config.Seed`), jadi hasilnya selalu sama.
- `require` di Studio di-cache per sesi. Setelah mengubah modul, jalankan `require` pada salinan folder, misalnya `require(game.ServerStorage.WRP_WorldGen:Clone().Main)`.
- `BuildVegetation` butuh dua library di `ServerStorage`:
  - `WRP_ForestLibrary2` (pohon, palem, aroid, rumpun palem) dari aset `103595827487062` (`WRP_ForestSet_02`);
  - `WRP_ForestLibrary` (pakis, semak, pandan) dari aset `82144826844177` (`WRP_ForestSet_01`).
  - Kedua aset ada di akun pribadi Project Owner dan **belum diterima** secara teknis.

## Membuat ulang forest set 02

1. Jalankan `blender/generate_wrp_forest_set_02.py` di Blender 5.3. Model diletakkan berjajar di sumbu X; 1 unit Blender = 1 stud.
2. Ekspor semua objek ke glTF 2.0 (`.glb`). GLB masuk ke Studio dengan skala 1:1.
3. Unggah sebagai satu aset Model, lalu insert ke `ServerStorage`. Mengunggah membuat aset permanen dan butuh izin Project Owner.
4. Jalankan `M.BuildLibrary2(<model hasil insert>)`. Fungsi ini mengisi ulang warna dari nilai sumber (importer membuang warna), memasang collider batang, dan menghapus model impor.

## Konsep dunia

- **World Environment** (disediakan game, tidak bisa dibangun): bukit yang mengelilingi lembah, sungai beserta tepian dan koridor riparian, anak sungai, ford, central grove, titik pandang, jalur dunia, area kedatangan, dan hutan.
- **Player-built Environment** (dibangun pemain): lima plot kosong. Hanya `Plot_Start` yang terbuka.
- Folder `Workspace/WRP_World/PlayerBuilt` sengaja kosong untuk konten Habitat Builder nanti.
- v0.2: hutan adalah tutupan bawaan dunia. Yang terbuka hanya plot, jalur, area kedatangan, titik pandang, dan sungai. Celah cahaya alami dibentuk oleh noise kerapatan.

Ukuran dunia, batas plot, dan aturan bangun di tepian sungai adalah **usulan**. Semuanya masih OPEN di Product Bible v1.2 §15.

## Changelog

| Tanggal | Versi | Bagian | Perubahan | Alasan |
|---|---|---|---|---|
| 2026-12-13 | 0.1.0 | Semua | Generator pertama | Instruksi PO: mulai membangun fondasi dunia |
| 2026-12-13 | 0.2.0 | Vegetasi, terrain, pencahayaan | Hutan hujan berlapis (forest set 02), medan kerapatan hutan, lantai hutan berserasah, pencahayaan baru, script Blender set 02 | Instruksi PO 2026-12-13 08:37: environment refinement hutan hujan dataran rendah Borneo |
