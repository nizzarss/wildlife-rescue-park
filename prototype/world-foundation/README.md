# WRP World Foundation — generator source

| Field | Isi |
|---|---|
| Dokumen | `prototype/world-foundation/README.md` |
| Versi | 0.1.0 |
| Status | PROPOSED |
| Tanggal | 2026-12-13 |
| Penanggung jawab | Claude Assistant Manager |
| Persetujuan | Belum ada |
| Terkait | [World Foundation Report](../../reports/prototype-build-0.1/world-foundation/WORLD_FOUNDATION_REPORT.md) |

Kode Luau di `src/` membangun seluruh dunia World Foundation di Roblox Studio: terrain, sungai, zona, jalur, spawn, dan vegetasi dunia. Kode yang sama tersimpan sebagai ModuleScript di place, di `ServerStorage/WRP_WorldGen`. Isi kedua salinan sudah dicocokkan per byte pada 2026-12-13. Rojo tidak dipakai.

## Isi `src/`

| File | Fungsi |
|---|---|
| `WorldConfig.luau` | Semua angka: ukuran dunia, sungai, anak sungai, ford, spawn, plot, grove, jalur, dan batas jumlah vegetasi. Semua nilai berstatus PROPOSED |
| `WorldGeometry.luau` | Geometri bersama: garis sungai, jarak ke bukit, jarak ke jalur dan anak sungai, pengecekan plot |
| `TerrainGen.luau` | Menulis terrain 1024 × 1024 stud dengan `WriteVoxels`, dalam chunk 128 stud |
| `LayoutGen.luau` | Part zona tak terlihat beratribut, spawn, dinding batas, batu pijakan ford, dan batu di titik pandang |
| `VegetationGen.luau` | Pohon dan tanaman, hanya di zona dunia. Memakai model dari `ServerStorage/WRP_ForestLibrary` |
| `Main.luau` | Titik masuk |

## Membangun ulang di Studio

Jalankan di Command Bar dalam Edit mode, satu baris per eksekusi:

```lua
local M = require(game.ServerStorage.WRP_WorldGen.Main)
M.Clear()
M.BuildTerrain(1, 4)
M.BuildTerrain(5, 8)
M.BuildLayout()
M.BuildVegetation()
```

Catatan:
- Terrain selesai dalam sekitar 7 detik di PC uji.
- Seed tetap (`Config.Seed`), jadi hasilnya selalu sama.
- `require` di Studio di-cache per sesi. Setelah mengubah modul, jalankan `require` pada salinan folder, misalnya `require(game.ServerStorage.WRP_WorldGen:Clone().Main)`.
- `BuildVegetation` butuh `WRP_ForestLibrary`, yang berasal dari aset forest set `82144826844177`. Aset itu **belum diterima**; model penggantinya bisa dipasang tanpa mengubah kode ini.

## Konsep dunia

- **World Environment** (disediakan game, tidak bisa dibangun): bukit yang mengelilingi lembah, sungai beserta tepian dan koridor riparian, anak sungai, ford, central grove, titik pandang, jalur dunia, dan area kedatangan.
- **Player-built Environment** (dibangun pemain): lima plot kosong. Hanya `Plot_Start` yang terbuka.
- Folder `Workspace/WRP_World/PlayerBuilt` sengaja kosong untuk konten Habitat Builder nanti.

Ukuran dunia, batas plot, dan aturan bangun di tepian sungai adalah **usulan**. Semuanya masih OPEN di Product Bible v1.2 §15.

## Changelog

| Tanggal | Versi | Bagian | Perubahan | Alasan |
|---|---|---|---|---|
| 2026-12-13 | 0.1.0 | Semua | Generator pertama | Instruksi PO: mulai membangun fondasi dunia |
