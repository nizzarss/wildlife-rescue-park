# Laporan Builder 01 — prototipe mode bangun 0.1

| Field | Isi |
|---|---|
| Dokumen | `reports/prototype-build-0.1/builder-01/BUILDER_01_REPORT.md` |
| Versi | 0.1.0 |
| Status | PROPOSED |
| Tanggal | 2026-12-14 |
| Penanggung jawab | Claude Assistant Manager |
| Persetujuan | Belum ada. Menunggu review PO dan Product Director |
| Terkait | [README Builder](../../../prototype/builder/README.md); [Laporan Paket Alam 01](../nature-pack-01/NATURE_PACK_01_REPORT.md) (PR #14); [Laporan Sanctuary Site](../sanctuary-site/SANCTUARY_SITE_REPORT.md) (PR #13) |

## A. Ringkasan

Mode bangun pertama sudah berjalan di place cloud **WRP** dalam Play test Studio. Pemain menekan B (atau tombol Bangun), kamera naik ke atas lahan, dan pemain bisa:

- menaruh 79 varian objek alam dari katalog (Batu 21, Kayu & tunggul 7, Tanaman 17, Pohon & bambu 34);
- memindah objek buatannya dan tumbuhan alami;
- menghapus objek buatannya;
- menebang tumbuhan alami (pohon rebah, lalu tersisa tunggul).

Semua aksi diperiksa server. Pratinjau berwarna hijau atau merah, dan saat merah ada label alasan di samping kursor.

Yang belum ada: penyimpanan, biaya, izin teman, pagar, jalan setapak, undo, dan kontrol gamepad untuk menaruh.

## B. Yang diuji di Play test (2026-12-14)

| No | Uji | Hasil |
|---|---|---|
| 1 | Server membangun katalog dari pustaka | Lulus: 79 item, 4 kategori |
| 2 | Server menghitung grid zona awal (128 × 139 sel, 4 stud) | Lulus: 17.040 sel boleh bangun, 57 air, 288 koridor sungai, 22 jalan, 332 area pintu masuk, 53 di luar lahan |
| 3 | Masuk dan keluar mode bangun dengan B | Lulus: kamera Scriptable lalu kembali Custom; kontrol karakter dimatikan lalu dinyalakan lagi |
| 4 | Geser (W) dan putar (Q) kamera | Lulus |
| 5 | Pindah kategori, gambar kecil katalog | Lulus. Gambar kecil pohon butuh 1–2 detik sampai mesh termuat |
| 6 | Taruh batu di lahan bebas | Lulus: 2 batu, menapak tanah, skala acak 0,92 dan 0,99 |
| 7 | Taruh di area pintu masuk | Ditolak, label "Area pintu masuk, disisakan untuk gerbang" |
| 8 | Taruh beringin yang tepinya masuk kolam | Ditolak, label "Tidak bisa di atas air" |
| 9 | Tebang pohon alami | Lulus: pohon rebah, hilang, tunggul muncul, perubahan tercatat (`N0487 = felled`) |
| 10 | Pindah tunggul | Lulus |
| 11 | Hapus tumbuhan alami lewat permintaan langsung ke server | Ditolak dengan pesan yang benar |
| 12 | Hapus batu buatan pemain | Lulus |
| 13 | Taruh di zona terkunci | Ditolak, "Zona ini masih terkunci" |
| 14 | Id katalog palsu dan angka NaN | Ditolak, "Permintaan tidak valid" |
| 15 | Skala 5 dikirim klien | Dibatasi server menjadi 1,25 |
| 16 | 12 permintaan beruntun | 3 ditolak "Terlalu cepat" (batas 8 per detik) |
| 17 | FPS klien di Studio | 15,1 di mode bangun dan 15,2 saat jalan kaki: builder tidak menambah beban yang terukur. Angka 15 adalah batas Studio di PC ini (server dan klien satu proses), bukan angka perangkat pemain |

Uji 11–16 dijalankan dengan memanggil `BuildRequest` langsung dari klien, seperti yang bisa dilakukan pemain curang.

## C. Tangkapan layar

Semua diambil dari Play test Studio di place WRP, bukan render terpisah.

| File | Isi |
|---|---|
| `screenshots/01_taruh_pratinjau.jpg` | Mode bangun, katalog Batu, pratinjau batu hijau di kursor |
| `screenshots/02_batu_ditaruh_area_gerbang_ditolak.jpg` | Dua batu sudah ditaruh; di area pintu masuk pratinjau merah dengan alasan |
| `screenshots/03_katalog_pohon_dekat_kolam_ditolak.jpg` | Katalog Pohon & bambu; beringin ditolak karena tepinya masuk kolam |
| `screenshots/04_tebang_sorot.jpg` | Mode Tebang, pohon alami disorot merah |
| `screenshots/05_tebang_pohon_rebah.jpg` | Pohon sedang rebah, pesan "Ditebang" |
| `screenshots/06_pindah_tunggul.jpg` | Mode Pindah: tunggul asli bergaris kuning, pratinjau hijau di tempat baru |
| `screenshots/07_tunggul_sudah_dipindah.jpg` | Tunggul sudah berpindah |

## D. Kecocokan kode Studio dan repo

Checksum: `acc = (acc * 31 + byte) % 1000000007` atas isi `Source`, dibandingkan dengan file di `prototype/builder/src/`.

| Instance di Studio | Byte | Checksum |
|---|---|---|
| `ReplicatedStorage.WRP_Build.BuildConfig` | 4.463 | 880516552 |
| `ReplicatedStorage.WRP_Build.BuildRules` | 2.351 | 807223932 |
| `ServerScriptService.WRP_BuildServer` | 13.903 | 835710993 |
| `StarterPlayerScripts.WRP_BuildClient` | 18.408 | 184370244 |
| `WRP_BuildClient.BuildCamera` | 6.130 | 536944745 |
| `WRP_BuildClient.BuildUI` | 14.404 | 284993787 |

Semua cocok. Deret uji B dijalankan dengan `DEBUG = true` dan isi pratinjau lebih pekat. Setelah uji, dua hal itu diubah (`DEBUG = false`, transparansi pratinjau 0,85) dan checksum di atas adalah versi akhirnya.

Perubahan lain di place WRP pada sesi ini: baris tinjauan sementara `Workspace.WRP_AssetReview` (79 model) dihapus. Place belum disimpan; PO perlu menyimpannya (File → Save to Roblox) supaya semua ini tidak hilang.

## E. Temuan

1. **Peringatan TexturePack di awal Play.** Studio menulis tiga kali "Failed to upload TexturePack … Referenced Asset 4 is NOT found … PBR textures may not be visible in game". Ini muncul sebelum builder dipakai dan kemungkinan besar berasal dari SurfaceAppearance yang dibuat lewat skrip saat memperbaiki daun (PR #14). Di Studio daun tetap tampil. Belum diketahui apakah daun tampil di server yang dipublikasikan. Perlu diperiksa sebelum rilis; pemeriksaan butuh place uji yang dipublikasikan, dan itu perlu izin PO.
2. **Memilih pohon besar.** Daun tidak bisa diklik (CanQuery mati) supaya klik tembus ke tanah. Akibatnya pohon dipilih lewat batang atau dalam radius 5 stud dari pangkalnya. Klik pada tajuk yang jauh dari batang tidak mengenai pohon.
3. **Pemain muncul di area pintu masuk**, yang terlarang untuk objek alam. Ini sesuai data lahan, tetapi kamera bangun pertama kali menghadap area yang hampir semuanya merah. Bisa diperbaiki dengan memulai kamera sedikit ke dalam lahan.
4. **Gambar kecil katalog** muncul kosong 1–2 detik pertama untuk pohon besar karena mesh belum termuat.
5. **Pratinjau pohon besar menutupi pandangan.** Beringin selebar ±50 stud. Pemain bisa zoom keluar, tetapi kamera awal (70 stud) terasa dekat untuk pohon sebesar itu.
6. **Katalog direplikasi penuh ke setiap klien** (79 model di ReplicatedStorage). Cukup untuk prototipe. Untuk katalog besar nanti, template sebaiknya dikirim per kategori atau gambar kecil dibuat sebelumnya.

## F. Keputusan yang tetap OPEN

Tidak ada yang diputuskan di prototipe ini. Yang perlu diputuskan PO atau Product Director sebelum versi berikutnya:

- Siapa saja yang boleh membangun di server (pemilik saja, atau teman dengan izin).
- Apakah objek dan penebangan punya biaya, dan dari mana uangnya.
- Apakah pohon yang ditebang menghasilkan kayu atau bahan.
- Apakah tumbuhan alami boleh dipindah, atau hanya ditebang. Prototipe ini mengizinkan keduanya.
- Penyimpanan lahan pemain (DataStore) dan batas jumlah objek yang sebenarnya.
- Area pintu masuk: hanya gerbang, atau boleh dihias.

## G. Langkah berikutnya yang diusulkan

1. PO mencoba mode bangun di Studio dan memberi masukan rasa kamera dan kontrol.
2. Perbaikan kecil dari temuan 2–5.
3. Pagar habitat dan jalan setapak (inti berikutnya dari konsep lahan), setelah keputusan izin dan biaya.
4. Hewan dan perilaku orangutan (tahap 4).

## Riwayat perubahan

| Versi | Tanggal | Perubahan | Oleh |
|---|---|---|---|
| 0.1.0 | 2026-12-14 | Laporan pertama: hasil uji, tangkapan layar, checksum, temuan | Claude Assistant Manager |
