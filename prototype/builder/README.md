# WRP Builder — prototipe mode bangun (tahap 2 + 3)

| Field | Isi |
|---|---|
| Dokumen | `prototype/builder/README.md` |
| Versi | 0.2.0 |
| Status | PROPOSED |
| Tanggal | 2026-12-14 |
| Penanggung jawab | Claude Assistant Manager |
| Persetujuan | Belum ada. PO menyetujui mulai membuat prototipe ini pada 2026-12-14 ("iya"); versi 0.2 mengikuti masukan PO hari yang sama ("UI dan kontrol mode bangun masih sangat ribet"). Hasilnya belum disetujui |
| Terkait | [Laporan Builder 01](../../reports/prototype-build-0.1/builder-01/BUILDER_01_REPORT.md); [Sanctuary Site](../sanctuary-site/README.md) (PR #13); [Paket Alam 01](../../reports/prototype-build-0.1/nature-pack-01/NATURE_PACK_01_REPORT.md) (PR #14); [Konsep lahan](../../docs/product-decisions/WORLD_CONCEPT_SANCTUARY_SITE.md) (PR #12) |

Prototipe **mode bangun**: pemain berpindah dari jalan kaki ke kamera bebas di atas lahan, lalu menaruh benda alam dari katalog, memutar, memindah, dan menghapusnya, serta menebang tumbuhan alami. Ini menggabungkan tahap 2 (kamera dan gerak) dan tahap 3 (inti builder).

Versi 0.2 **tidak punya mode alat lagi**. Pemain memilih benda di katalog lalu mengklik lahan, atau mengklik benda yang sudah ada untuk mengubahnya. Pola ini dipakai di game taman seperti Planet Zoo: tindakan muncul dari apa yang diklik, bukan dari mode yang harus dipilih dulu.

Kode ini dipasang di place cloud **WRP** dan bergantung pada pustaka dari PR #13 dan #14 (`ServerStorage.WRP_SiteGen`, `WRP_NatureLibrary`, `WRP_ThirdPartyLibrary`). Isi salinan di Studio sudah dicocokkan per byte dengan file di `src/` (checksum di laporan, bagian D). Rojo tidak dipakai.

Belum ada: penyimpanan, uang dan biaya, izin teman, pagar dan jalan setapak, undo, kontrol gamepad untuk menaruh.

## Isi folder

| File | Tempat di Studio | Fungsi |
|---|---|---|
| `src/BuildConfig.luau` | `ReplicatedStorage.WRP_Build.BuildConfig` | Semua angka: grid 4 stud, zona, batas objek dan aksi, skala, putaran (45° per ketukan, 140°/detik saat ditahan), kamera, kategori, nama Indonesia tiap sumber aset dan tiap jenis tumbuhan alami, kurasi katalog, warna UI |
| `src/BuildRules.luau` | `ReplicatedStorage.WRP_Build.BuildRules` | Menjawab "boleh membangun di titik ini?" untuk server dan klien, dengan alasan dalam bahasa Indonesia |
| `src/BuildServer.server.luau` | `ServerScriptService.WRP_BuildServer` (Script) | Membuat katalog (satu kelompok per jenis benda, varian kecil disaring), menghitung grid lahan, memeriksa dan menjalankan aksi taruh, pindah, putar, hapus, tebang, mengatur streaming di sekitar kamera |
| `src/BuildClient.client.luau` | `StarterPlayer.StarterPlayerScripts.WRP_BuildClient` (LocalScript) | Alur tanpa mode: pratinjau, putar, batal, pilih, seret, menu benda. Tidak mengubah dunia sendiri; semua lewat server |
| `src/BuildCamera.luau` | anak `WRP_BuildClient` | Kamera bebas. Klik kanan singkat (tanpa seret) diteruskan ke klien sebagai "batal" |
| `src/BuildUI.luau` | anak `WRP_BuildClient` | Tombol Bangun, petunjuk tombol, bilah menaruh, katalog per jenis, menu kecil di atas benda, label di samping kursor, pesan singkat |

## Cara bermain

**Menaruh benda**

1. Pilih kartu di katalog. Bendanya langsung mengikuti kursor; hijau berarti boleh, merah berarti tidak, dan alasannya muncul di samping kursor.
2. Klik untuk memasang. Untuk mengatur arah dulu, **tahan klik lalu geser** ke arah yang diinginkan, lalu lepas. Tahan Shift sambil menggeser untuk kelipatan 15°.
3. Atau putar sebelum memasang: **R** (ketuk 45°, tahan untuk berputar halus), atau tombol putar di bilah bawah.
4. Setelah dipasang, benda berikutnya sudah siap dengan arah yang sama. Benda dari pack mendapat bentuk acak; **T** atau tombol **Bentuk lain** menggantinya sebelum dipasang.
5. **Batal**: klik kanan, X, tombol Batal, atau klik kartu yang sama sekali lagi.

**Mengubah benda yang sudah ada**

- Arahkan kursor ke benda: garis putih dan namanya muncul. Pohon bisa dipilih lewat tajuknya.
- **Klik** benda: menu kecil muncul di atasnya: **Pindah**, putar kiri, putar kanan, **Hapus** (benda buatan pemain) atau **Tebang** (tumbuhan alami), dan tutup.
- **Seret** benda untuk langsung memindahkannya; lepas di tempat baru.
- Saat benda terpilih: R memutar 45°, Delete menghapus benda buatan pemain. Tumbuhan alami hanya bisa ditebang lewat tombol Tebang, supaya tidak tertebang karena salah tekan.

**Kamera**: WASD atau panah untuk geser, Q/E untuk putar, roda mouse untuk zoom, seret klik kanan untuk putar dan miring, seret tombol tengah untuk geser.

**Layar sentuh**: ketuk kartu, ketuk lahan untuk memilih tempat, atur arah dengan tombol putar, lalu tekan **✓ Pasang**. Ketuk benda untuk membuka menunya. Dua jari untuk geser, putar, dan zoom kamera.

**Masuk dan keluar**: B, tombol **Bangun**, atau tombol **Selesai**. Gamepad: Y.

Keyboard dan gamepad memakai **Input Action System** (`InputContext`, `InputAction`, `InputBinding`). Klik, seret, roda mouse, dan gerakan dua jari dibaca dari `UserInputService`. Pengaturan ini mengikuti `get_best_practices` Roblox Studio MCP per 2026-12-14.

## Katalog

Satu kartu untuk satu jenis benda (33 kartu dalam 4 kategori, diurutkan dari kecil ke besar). Benda dari pack yang punya beberapa bentuk diberi tanda "N bentuk".

Pemecahan pack di PR #14 juga menghasilkan serpihan seperti daun lepas dan kerikil sebesar 0,4 stud. Server hanya menampilkan varian yang sisi terpanjangnya minimal 35% dari varian terbesar di pack-nya (`MinVariantShare`). Hasilnya 47 varian tampil dan 28 disembunyikan. `BambooPack` tidak ditampilkan dulu karena isinya potongan pagar dan satu adegan selebar 79 stud, yang lebih cocok untuk alat pagar dan jalan nanti.

## Aturan yang diperiksa server

Server tidak mempercayai klien. Setiap permintaan diperiksa ulang:

1. Aksi dan argumen harus valid (angka terbatas, id katalog ada dan tidak disembunyikan, target adalah objek pemain atau tumbuhan alami yang `Editable`).
2. Batas 8 aksi per detik per pemain dan 1500 objek per server.
3. Titik tengah dan empat titik di tepi objek (radius maksimal 8 stud) harus berada di sel **boleh bangun**.
4. Tinggi objek diambil dari titik tanah terendah di bawahnya. Batu dan kayu dibenamkan sedikit.
5. Pohon alami tidak bisa dihapus, hanya ditebang. Pohon yang ditebang rebah lalu hilang, dan untuk jenis pohon meninggalkan tunggul yang bisa dipindah atau dihapus.
6. Perubahan pada tumbuhan alami dicatat per `NaturalId` di `Workspace.WRP_World.PlayerBuilt.NaturalChanges`.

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
| 0.2.0 | 2026-12-14 | Kontrol dirombak atas masukan PO: tanpa mode alat; tahan dan geser untuk mengatur arah; R ketuk atau tahan; klik kanan, X, atau Batal untuk membatalkan; klik benda membuka menu kecil; seret untuk memindah; katalog satu kartu per jenis dengan bentuk acak dan tombol Bentuk lain; serpihan pack dan BambooPack disembunyikan; pohon bisa dipilih lewat tajuk; kamera mulai di dalam lahan; ikon putar digambar sendiri karena font Roblox tidak punya ↺ ↻ | Claude Assistant Manager |
| 0.1.0 | 2026-12-14 | Versi pertama: kamera bangun, katalog 79 varian dalam 4 kategori, mode Taruh/Pindah/Hapus/Tebang, grid aturan lahan, validasi server | Claude Assistant Manager |
