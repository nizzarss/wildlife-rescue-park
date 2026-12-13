# WRP Builder — prototipe mode bangun 0.1 (tahap 2 + 3)

| Field | Isi |
|---|---|
| Dokumen | `prototype/builder/README.md` |
| Versi | 0.1.0 |
| Status | PROPOSED |
| Tanggal | 2026-12-14 |
| Penanggung jawab | Claude Assistant Manager |
| Persetujuan | Belum ada. PO menyetujui mulai membuat prototipe ini pada 2026-12-14 ("iya"); hasilnya belum disetujui |
| Terkait | [Laporan Builder 01](../../reports/prototype-build-0.1/builder-01/BUILDER_01_REPORT.md); [Sanctuary Site](../sanctuary-site/README.md) (PR #13); [Paket Alam 01](../../reports/prototype-build-0.1/nature-pack-01/NATURE_PACK_01_REPORT.md) (PR #14); [Konsep lahan](../../docs/product-decisions/WORLD_CONCEPT_SANCTUARY_SITE.md) (PR #12) |

Prototipe pertama **mode bangun**: pemain berpindah dari jalan kaki ke kamera bebas di atas lahan, lalu menaruh, memindah, dan menghapus objek alam dari katalog, serta menebang pohon alami. Ini menggabungkan tahap 2 (kamera dan gerak) dan tahap 3 (inti builder) dari urutan pembangunan.

Kode ini dipasang di place cloud **WRP** (Studio, belum disimpan oleh PO) dan bergantung pada pustaka dari PR #13 dan #14 (`ServerStorage.WRP_SiteGen`, `WRP_NatureLibrary`, `WRP_ThirdPartyLibrary`). Isi salinan di Studio sudah dicocokkan per byte dengan file di `src/` (checksum di laporan, bagian D). Rojo tidak dipakai.

Belum ada di 0.1: penyimpanan, uang dan biaya, izin teman, pagar dan jalan setapak, undo. Semua angka di `BuildConfig` adalah nilai awal untuk diuji.

## Isi folder

| File | Tempat di Studio | Fungsi |
|---|---|---|
| `src/BuildConfig.luau` | `ReplicatedStorage.WRP_Build.BuildConfig` | Semua angka: grid 4 stud, zona awal dan zona terkunci, batas objek (1500), batas aksi (8 per detik), skala 0,8–1,25, kamera, kategori, nama Indonesia tiap sumber aset, warna UI |
| `src/BuildRules.luau` | `ReplicatedStorage.WRP_Build.BuildRules` | Menjawab "boleh membangun di titik ini?" untuk server dan klien dari grid yang diterbitkan server, beserta alasannya dalam bahasa Indonesia |
| `src/BuildServer.server.luau` | `ServerScriptService.WRP_BuildServer` (Script) | Membuat katalog dari pustaka, menghitung grid lahan, memeriksa dan menjalankan aksi taruh, pindah, hapus, tebang. Mengatur streaming di sekitar kamera saat mode bangun |
| `src/BuildClient.client.luau` | `StarterPlayer.StarterPlayerScripts.WRP_BuildClient` (LocalScript) | Input, pratinjau objek, sorotan objek, klik dan ketuk. Tidak mengubah dunia sendiri; semua lewat server |
| `src/BuildCamera.luau` | anak `WRP_BuildClient` | Kamera bebas: geser, putar, zoom, mengikuti tinggi tanah, tidak menembus bukit |
| `src/BuildUI.luau` | anak `WRP_BuildClient` | Tombol Bangun, bilah alat, katalog dengan gambar 3D kecil (ViewportFrame), label di samping kursor, pesan singkat |

## Kontrol

| Aksi | Keyboard dan mouse | Layar sentuh | Gamepad |
|---|---|---|---|
| Masuk atau keluar mode bangun | B, atau tombol **Bangun** / **Selesai** | Tombol **Bangun** / **Selesai** | Y |
| Geser kamera | WASD atau panah; seret tombol tengah | Seret dua jari | Stik kiri |
| Putar kamera | Q / E; seret klik kanan (juga mengatur kemiringan) | Putar dua jari | L1 / R1 |
| Zoom | Roda mouse | Cubit | Belum |
| Pilih mode | 1 Taruh, 2 Pindah, 3 Hapus, 4 Tebang | Tombol di bilah bawah | Belum |
| Taruh, pindah, hapus, tebang | Klik kiri | Ketuk | Belum |
| Putar objek 15° | R | Belum | Belum |
| Batal | X | Pilih mode lain | B |

Keyboard dan gamepad memakai **Input Action System** (`InputContext`, `InputAction`, `InputBinding`). Roda mouse, seret, dan gerakan dua jari dibaca dari `UserInputService` karena berupa gerakan kontinu kamera. Pengaturan ini mengikuti `get_best_practices` Roblox Studio MCP per 2026-12-14.

## Aturan yang diperiksa server

Server tidak mempercayai klien. Setiap permintaan diperiksa ulang:

1. Aksi dan argumen harus valid (angka terbatas, id katalog ada, target adalah objek pemain atau tumbuhan alami yang `Editable`).
2. Batas 8 aksi per detik per pemain dan 1500 objek per server.
3. Titik tengah dan empat titik di tepi objek (radius maksimal 8 stud) harus berada di sel **boleh bangun**.
4. Tinggi objek diambil dari titik tanah terendah di bawahnya, supaya tidak melayang di lereng. Batu dan kayu dibenamkan sedikit.
5. Pohon alami tidak bisa dihapus, hanya ditebang. Pohon yang ditebang rebah lalu hilang, dan untuk jenis pohon meninggalkan tunggul (`WRP_BIO_Tunggul_A`) yang bisa dipindah atau dihapus.
6. Perubahan pada tumbuhan alami (dipindah, ditebang) dicatat per `NaturalId` di `Workspace.WRP_World.PlayerBuilt.NaturalChanges`, supaya penyimpanan nanti hanya perlu menyimpan selisih dari alam asli.

Kode sel grid:

| Kode | Arti | Pesan ke pemain |
|---|---|---|
| 1 | Boleh bangun | — |
| 0 | Di luar lahan | Di luar lahan yang bisa dibangun |
| 2 | Jalan akses | Jalan akses harus tetap kosong |
| 3 | Air (kolam) | Tidak bisa di atas air |
| 4 | Area pintu masuk | Area pintu masuk, disisakan untuk gerbang |
| 5 | Koridor sungai | Tepi sungai: nanti hanya untuk jembatan dan dermaga |
| di luar grid | Zona perluasan | Zona ini masih terkunci |

## Memasang ulang di Studio

Place harus berisi pustaka dari PR #13 dan #14. Lalu buat instance berikut dan salin isi file ke properti `Source` masing-masing:

1. Folder `ReplicatedStorage.WRP_Build` berisi ModuleScript `BuildConfig` dan `BuildRules`.
2. Script `ServerScriptService.WRP_BuildServer`.
3. LocalScript `StarterPlayer.StarterPlayerScripts.WRP_BuildClient`, dengan anak ModuleScript `BuildCamera` dan `BuildUI`.

Server membuat `Catalog`, `BuildRequest`, `BuildFocus`, dan atribut grid saat permainan dimulai. Jangan menyimpannya dari mode Play.

Untuk melihat jejak kejadian saat menguji, ubah `DEBUG` di `BuildClient` menjadi `true`.

## Riwayat perubahan

| Versi | Tanggal | Perubahan | Oleh |
|---|---|---|---|
| 0.1.0 | 2026-12-14 | Versi pertama: kamera bangun, katalog 79 varian dalam 4 kategori, taruh, pindah, hapus, tebang, grid aturan lahan, validasi server | Claude Assistant Manager |
