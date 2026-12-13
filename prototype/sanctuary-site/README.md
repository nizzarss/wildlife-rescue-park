# WRP Sanctuary Site — generator source (tahap 1)

| Field | Isi |
|---|---|
| Dokumen | `prototype/sanctuary-site/README.md` |
| Versi | 0.2.0 |
| Status | PROPOSED |
| Tanggal | 2026-12-13 |
| Penanggung jawab | Claude Assistant Manager |
| Persetujuan | Belum ada |
| Terkait | [Sanctuary Site Report](../../reports/prototype-build-0.1/sanctuary-site/SANCTUARY_SITE_REPORT.md); [Arahan PO 2026-12-13](../../docs/product-decisions/PO_DIRECTION_2026-12-13.md) (PR #12); [Konsep lahan](../../docs/product-decisions/WORLD_CONCEPT_SANCTUARY_SITE.md) (PR #12); [World Foundation generator](../world-foundation/README.md) (PR #10, #11) |

Kode Luau di `src/` membangun **satu lahan alam tropis** tempat pemain nanti membangun habitat sendiri (arahan PO 2026-12-13). Isinya: terrain 2048 × 2048 stud, sungai yang berkelok, air terjun, data zona, vegetasi alami, dan pencahayaan.

Kode yang sama tersimpan sebagai ModuleScript di place `WRP_Sanctuary_Site_01.rbxl`, di `ServerStorage/WRP_SiteGen`. Isi kedua salinan sudah dicocokkan per byte pada 2026-12-13 (checksum di laporan, bagian F). Rojo tidak dipakai.

Generator ini berdiri sendiri. Generator World Foundation (`prototype/world-foundation/`) dan place-nya tidak diubah.

## Isi folder

| File | Fungsi |
|---|---|
| `src/SiteConfig.luau` | Semua angka: ukuran peta, batas lahan pemain, tebing dan air terjun, sungai utama, danau tapal kuda, anak sungai, bentuk lahan (dataran tinggi, punggung bukit, bukit, gundukan, kolam, cekungan basah), jalan masuk, zona, batas jumlah vegetasi, pencahayaan. Semua nilai berstatus PROPOSED |
| `src/SiteGeometry.luau` | Geometri bersama: jalur sungai dan jalan (Bezier dan Catmull-Rom, dengan grid pencarian jarak), batas lahan, garis tebing tapal kuda, tinggi lahan, dan permukaan air setiap titik |
| `src/SiteTerrain.luau` | Menulis terrain dengan `WriteVoxels` dalam chunk 128 stud (16 × 16 chunk) dan memilih material permukaan |
| `src/SiteLayout.luau` | Part data tak terlihat beratribut: lahan pemain, zona awal dan zona perluasan, koridor sungai (rute perahu), air alami, tebing air terjun, titik pandang, area masuk, jalan. Juga spawn, dinding batas, dan singkapan batu |
| `src/SiteWater.luau` | Air terjun: tirai air dari part, aliran jatuh, kabut, dan cipratan dari ParticleEmitter dengan tekstur bawaan Roblox. Cipratan kecil di jeram anak sungai |
| `src/SiteVegetation.luau` | Hutan dunia di sekeliling lahan (tidak bisa diubah) dan tumbuhan alami di lahan pemain (bertanda `NaturalId`, `Editable`) |
| `src/SiteLighting.luau` | Pagi tropis lembap, atmosfer, awan, warna air, dan warna material terrain |
| `src/SiteMain.luau` | Titik masuk |
| `src/NatureLibrary.luau` | Paket Alam 01 prosedural (aset Roblox 84335552103210) menjadi `ServerStorage.WRP_NatureLibrary`: warna dan material per layer, collider, atribut katalog |
| `src/ThirdPartyLibrary.luau` | 26 aset pihak ketiga yang sudah diunggah menjadi `ServerStorage.WRP_ThirdPartyLibrary`: perbaikan transparansi daun, pack dipecah jadi varian, anchor, atribut kredit |

## Membangun ulang di Studio

Jalankan di Command Bar dalam Edit mode, satu baris per eksekusi:

```lua
local M = require(game.ServerStorage.WRP_SiteGen:Clone().SiteMain)
M.Clear()
M.BuildTerrain(1, 8)
M.BuildTerrain(9, 16)
M.BuildLayout()
M.BuildWater()
M.BuildVegetation()
M.BuildLighting()
```

Catatan:
- Di PC uji, terrain selesai dalam sekitar 20 detik dan vegetasi dalam sekitar 6 detik.
- Urutannya penting. `BuildLayout`, `BuildWater`, dan `BuildVegetation` membaca tinggi terrain dengan raycast, jadi terrain harus dibangun lebih dulu. Membangun ulang terrain menghapus singkapan batu, jadi jalankan `BuildLayout` lagi sesudahnya.
- Seed tetap (`Config.Seed`), jadi hasilnya selalu sama. Ini sudah diuji: dua kali membangun vegetasi menghasilkan 1.360 model dengan sidik posisi yang identik.
- `require` di Studio di-cache per sesi. Karena itu contoh di atas memanggil `require` pada salinan folder (`:Clone()`).
- `BuildVegetation` butuh dua library di `ServerStorage`. Keduanya sama dengan World Foundation v0.2:
  - `WRP_ForestLibrary2`: pohon, palem, aroid, rumpun palem;
  - `WRP_ForestLibrary`: pakis, semak, pandan.
  - Tidak ada aset baru yang diunggah untuk tahap 1.

## Konsep lahan

- **Lahan pemain** = `SiteGeometry.propDist(x, z) < 0`: persegi panjang membulat sekitar 1600 × 1440 stud dengan tepi tidak rata. Di dalamnya ada zona awal (`Zona_Awal`, terbuka) dan empat zona perluasan (`Locked`). Lahan ini mentah tetapi alami (PO-1213-04): rumput, petak serasah, gundukan, bukit, kolam, dan sungai sudah ada. Tidak perlu dibersihkan dulu.
- **Tumbuhan alami di lahan pemain** (`Vegetation/NaturalOnLand`) bertanda `NaturalId`, `NaturalKind`, dan `Editable = true`. Ini persiapan agar pemain nanti bisa memindahkan atau menebangnya. Aturan builder-nya masih OPEN.
- **Dunia di sekeliling lahan** (`Vegetation/WorldForest`, pegunungan, tebing air terjun) adalah bagian dunia dan tidak bisa diubah.
- **Koridor sungai** bertanda `BoatRoute = true` dan `BuildRule = BridgeDockOnly`. Usulannya: perahu mengikuti garis sungai, dan di sungai hanya boleh dibangun jembatan, dermaga, dan jalan papan.
- Folder `Workspace/WRP_World/PlayerBuilt` sengaja kosong untuk bangunan pemain.

Semua aturan di atas adalah **usulan** (PROPOSED). Keputusannya ada di Product Director dan Project Owner.

## Changelog

| Tanggal | Versi | Bagian | Perubahan | Alasan |
|---|---|---|---|---|
| 2026-12-13 | 0.1.0 | Semua | Generator pertama lahan alam (tahap 1) | Arahan PO 2026-12-13: game seperti Planet Zoo di lahan alam asli; PO-1213-01 sampai -05, -09 |
| 2026-12-13 | 0.2.0 | Modul | Tambah NatureLibrary dan ThirdPartyLibrary | Paket Alam 01 diunggah atas persetujuan PO (22:15) |
