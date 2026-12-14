# Laporan Builder 01 — prototipe mode bangun

| Field | Isi |
|---|---|
| Dokumen | `reports/prototype-build-0.1/builder-01/BUILDER_01_REPORT.md` |
| Versi | 0.2.0 |
| Status | PROPOSED |
| Tanggal | 2026-12-14 |
| Penanggung jawab | Claude Assistant Manager |
| Persetujuan | Belum ada. Menunggu review PO dan Product Director |
| Terkait | [README Builder](../../../prototype/builder/README.md); [Laporan Paket Alam 01](../nature-pack-01/NATURE_PACK_01_REPORT.md) (PR #14); [Laporan Sanctuary Site](../sanctuary-site/SANCTUARY_SITE_REPORT.md) (PR #13) |

## A. Ringkasan versi 0.2

PO mencoba versi 0.1 dan menilai UI serta kontrolnya masih sangat ribet. PO meminta kontrol yang lebih simpel dan efisien: benda bisa diputar bebas sebelum dipasang, pemasangan mudah dibatalkan, dan memilih benda tidak ribet.

Ada tiga penyebab di 0.1:

| Masalah di 0.1 | Penyebab | Perbaikan di 0.2 |
|---|---|---|
| Setiap tindakan butuh pindah mode | Empat mode alat (Taruh, Pindah, Hapus, Tebang) dengan tombol 1–4 | Mode dihapus. Pilih kartu lalu klik lahan untuk menaruh; klik benda untuk membuka menunya; seret benda untuk memindah |
| Memutar tidak bebas | Hanya R per 15°, dan "Putar acak" mengubah arah sendiri setelah tiap pemasangan | Tahan klik lalu geser untuk mengarahkan bebas (Shift untuk kelipatan 15°). R: ketuk 45°, tahan untuk berputar halus. Ada juga tombol putar. Arah tidak berubah sendiri |
| Membatalkan tidak jelas | Tidak ada tombol batal; hanya X yang tidak disebutkan | Klik kanan, X, tombol Batal, atau klik kartu yang sama |
| Katalog penuh dan membingungkan | 79 kartu; satu kartu per varian ("Bambu 1" sampai "Bambu 22"), sebagian serpihan daun 0,4 stud, nama terpotong | 33 kartu, satu per jenis, diurutkan dari kecil ke besar, nama dua baris. Bentuk dipilih acak dan bisa diganti dengan T. 28 serpihan dan BambooPack disembunyikan |

Perbaikan lain:
- Pohon bisa dipilih lewat tajuknya (temuan 2 di 0.1).
- Kamera mulai di dalam lahan dan menghadap ke tengahnya, bukan di area pintu masuk (temuan 3).
- Benda di bawah kursor diberi garis putih dan namanya muncul, misalnya "Batu sungai" atau "Pohon (alami)".

## B. Yang diuji di Play test 0.2 (2026-12-14)

| No | Uji | Hasil |
|---|---|---|
| 1 | Katalog dari server | Lulus: 47 varian dalam 33 jenis; 28 serpihan disembunyikan; BambooPack tidak tampil |
| 2 | Masuk mode bangun dengan B | Lulus: kamera mulai di dalam lahan; katalog Batu tampil tanpa mode |
| 3 | Pilih kartu "Batu sungai" | Lulus: pratinjau langsung mengikuti kursor; bilah "Menaruh: Batu sungai" dengan tombol putar, Bentuk lain, Batal |
| 4 | Tahan klik lalu geser | Lulus: batu tetap di titik awal dan berputar mengikuti kursor, label "Arah 166°"; dipasang saat tombol dilepas |
| 5 | Klik beberapa kali berturut-turut | Lulus: 3 batu terpasang, masing-masing bentuk acak, arah sama |
| 6 | T, lalu R ditahan dan diketuk | Lulus: bentuk berganti. R ditahan 0,75 detik memutar pratinjau 70,8° (0,25 detik jeda lalu 140°/detik); satu ketukan R menambah 45° searah jarum jam |
| 7 | Klik kanan, lalu X | Lulus: keduanya menghentikan penaruhan; pratinjau dan bilah menaruh hilang |
| 8 | Arahkan kursor ke batu | Lulus: garis putih dan label "Batu sungai" |
| 9 | Klik batu | Lulus: menu di atas batu: Pindah, putar kiri, putar kanan, Hapus, tutup |
| 10 | R saat batu terpilih | Lulus: batu berputar 45° lewat server |
| 11 | Seret batu ke tempat lain | Lulus: batu asli bergaris jingga, pratinjau hijau mengikuti kursor; setelah dilepas batu pindah dan tetap terpilih |
| 12 | Delete saat batu terpilih | Lulus: batu terhapus |
| 13 | Arahkan kursor ke tajuk pohon alami | Lulus setelah perbaikan: pohon tersorot lewat tajuknya, label "Pohon (alami)". Percobaan pertama gagal karena pencarian dibatasi 45 stud dari titik tanah; sekarang memakai jarak dari jalur sinar |
| 14 | Klik pohon, lalu Tebang | Lulus: menu menampilkan Tebang (bukan Hapus); pohon rebah, tunggul muncul |
| 15 | Kategori Pohon & bambu, pasang palem | Lulus: 8 kartu; pratinjau palem hijau; terpasang |
| 16 | Klik kartu yang sama lagi | Lulus: berhenti menaruh |
| 17 | Permintaan curang langsung ke server | Ditolak: varian tersembunyi dan BambooPack ("Permintaan tidak valid"), zona terkunci, hapus tumbuhan alami, angka NaN |
| 18 | FPS klien di Studio | 15,2, sama dengan 0.1 dan dengan jalan kaki. Angka ini batas Studio di PC ini, bukan angka perangkat pemain |
| 19 | Output | Tidak ada error dari skrip builder |

Yang belum diuji: kontrol layar sentuh (alur ketuk lalu ✓ Pasang). Uji perlu emulator perangkat Studio atau ponsel; koordinat `TouchTapInWorld` belum dipastikan.

## C. Tangkapan layar 0.2

Semua diambil dari Play test Studio di place WRP, bukan render terpisah. Tangkapan layar 0.1 dipindah ke `screenshots/v0.1/`.

| File | Isi |
|---|---|
| `screenshots/01_katalog_per_jenis.jpg` | Keadaan awal: petunjuk tombol, katalog Batu satu kartu per jenis, tanda "7 bentuk" |
| `screenshots/02_menaruh_bilah_putar.jpg` | Batu sungai mengikuti kursor; bilah menaruh dengan tombol putar, Bentuk lain, Batal |
| `screenshots/03_tahan_geser_atur_arah.jpg` | Tahan dan geser: label "Arah 166°" |
| `screenshots/04_taruh_beruntun_bentuk_acak.jpg` | Tiga batu terpasang dengan bentuk berbeda; batu berikutnya siap |
| `screenshots/05_klik_kanan_batal_sorot_nama.jpg` | Setelah klik kanan: kembali ke awal; batu disorot dengan namanya |
| `screenshots/06_menu_benda.jpg` | Menu batu: Pindah, putar, Hapus, tutup |
| `screenshots/07_seret_untuk_pindah.jpg` | Batu diseret: posisi lama jingga, pratinjau hijau di tempat baru |
| `screenshots/08_sorot_lewat_tajuk.jpg` | Pohon alami tersorot lewat tajuknya |
| `screenshots/09_menu_pohon_alami_tebang.jpg` | Menu pohon alami dengan tombol Tebang |
| `screenshots/10_katalog_pohon_pratinjau_palem.jpg` | Katalog Pohon & bambu, pratinjau palem besar |

## D. Kecocokan kode Studio dan repo (0.2)

Checksum: `acc = (acc * 31 + byte) % 1000000007` atas isi `Source`, dibandingkan dengan file di `prototype/builder/src/`.

| Instance di Studio | Byte | Checksum |
|---|---|---|
| `ReplicatedStorage.WRP_Build.BuildConfig` | 5.638 | 74451529 |
| `ReplicatedStorage.WRP_Build.BuildRules` | 2.351 | 807223932 (tidak berubah) |
| `ServerScriptService.WRP_BuildServer` | 14.425 | 90489930 |
| `StarterPlayerScripts.WRP_BuildClient` | 28.501 | 69783305 |
| `WRP_BuildClient.BuildCamera` | 6.524 | 760181911 |
| `WRP_BuildClient.BuildUI` | 19.362 | 518305858 |

Semua cocok. Perubahan dari 0.1 dipasang dengan tambalan teks yang dicek tidak ganda, lalu checksum dibandingkan. Place belum disimpan setelah perubahan ini; PO perlu menyimpannya (File → Save to Roblox).

## E. Temuan

1. **Font Roblox tidak punya simbol ↺ ↻ ✕ ✥.** Simbol itu tampil sebagai ikon kotak. Ikon putar sekarang digambar dari lingkaran bergaris yang diberi celah dan ujung panah; tanda silang memakai ×. Untuk ikon lain nanti, cek dulu di Studio atau pakai gambar.
2. **Peringatan TexturePack di awal Play** masih muncul (lihat Lampiran, temuan 1). Belum diperiksa di server yang dipublikasikan; itu perlu izin PO.
3. **Gambar kecil katalog** masih butuh 1–2 detik untuk pohon besar saat kategori pertama kali dibuka.
4. **Menu benda untuk pohon tinggi** muncul di tengah pohon, sehingga sedikit menutupi tajuk. Masih bisa dipakai.
5. **Pilih lewat kotak batas**: batu yang berada di bawah tajuk pohon tetap bisa dipilih karena sinar mengenai mesh batu lebih dulu. Tumbuhan alami kecil di bawah tajuk bisa kalah oleh pohonnya; geser kamera kalau perlu.

## F. Keputusan yang tetap OPEN

Tidak ada yang diputuskan di prototipe ini. Yang perlu diputuskan PO atau Product Director sebelum versi berikutnya:

- Siapa saja yang boleh membangun di server (pemilik saja, atau teman dengan izin).
- Apakah benda dan penebangan punya biaya, dan dari mana uangnya.
- Apakah pohon yang ditebang menghasilkan kayu atau bahan.
- Apakah tumbuhan alami boleh dipindah, atau hanya ditebang. Prototipe ini mengizinkan keduanya.
- Penyimpanan lahan pemain (DataStore) dan batas jumlah objek yang sebenarnya.
- Area pintu masuk: hanya gerbang, atau boleh dihias.
- Apakah bentuk acak dan ukuran acak ±6% dipertahankan sebagai perilaku bawaan.

## G. Langkah berikutnya yang diusulkan

1. PO mencoba versi 0.2 dan memberi masukan rasa kontrolnya.
2. Uji layar sentuh dengan emulator perangkat Studio.
3. Pagar habitat dan jalan setapak, setelah keputusan izin dan biaya.
4. Hewan dan perilaku orangutan (tahap 4).

---

## Lampiran — hasil versi 0.1 (2026-12-14)

Bagian ini menyimpan hasil 0.1 apa adanya sebagai riwayat.

### Uji 0.1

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
| 17 | FPS klien di Studio | 15,1 di mode bangun dan 15,2 saat jalan kaki |

Uji 11–16 dijalankan dengan memanggil `BuildRequest` langsung dari klien, seperti yang bisa dilakukan pemain curang.

### Tangkapan layar 0.1 (`screenshots/v0.1/`)

| File | Isi |
|---|---|
| `01_taruh_pratinjau.jpg` | Mode bangun, katalog Batu, pratinjau batu hijau di kursor |
| `02_batu_ditaruh_area_gerbang_ditolak.jpg` | Dua batu sudah ditaruh; di area pintu masuk pratinjau merah dengan alasan |
| `03_katalog_pohon_dekat_kolam_ditolak.jpg` | Katalog Pohon & bambu; beringin ditolak karena tepinya masuk kolam |
| `04_tebang_sorot.jpg` | Mode Tebang, pohon alami disorot merah |
| `05_tebang_pohon_rebah.jpg` | Pohon sedang rebah, pesan "Ditebang" |
| `06_pindah_tunggul.jpg` | Mode Pindah: tunggul asli bergaris kuning, pratinjau hijau di tempat baru |
| `07_tunggul_sudah_dipindah.jpg` | Tunggul sudah berpindah |

### Checksum 0.1

| Instance di Studio | Byte | Checksum |
|---|---|---|
| `BuildConfig` | 4.463 | 880516552 |
| `BuildRules` | 2.351 | 807223932 |
| `WRP_BuildServer` | 13.903 | 835710993 |
| `WRP_BuildClient` | 18.408 | 184370244 |
| `BuildCamera` | 6.130 | 536944745 |
| `BuildUI` | 14.404 | 284993787 |

### Temuan 0.1 dan statusnya

| No | Temuan | Status di 0.2 |
|---|---|---|
| 1 | Peringatan TexturePack di awal Play ("PBR textures may not be visible in game"), kemungkinan dari SurfaceAppearance daun yang dibuat skrip di PR #14 | Masih terbuka |
| 2 | Pohon besar hanya bisa dipilih lewat batang atau dekat pangkalnya | Selesai: dipilih lewat kotak batas, termasuk tajuk |
| 3 | Pemain muncul di area pintu masuk, kamera awal menghadap area merah | Selesai: kamera mulai di dalam lahan |
| 4 | Gambar kecil katalog kosong 1–2 detik pertama | Masih ada (temuan 3 di 0.2) |
| 5 | Pratinjau pohon besar menutupi pandangan | Berkurang: warna pratinjau dibuat lebih tipis |
| 6 | Katalog direplikasi penuh ke setiap klien | Berkurang: 79 menjadi 47 model |

## Riwayat perubahan

| Versi | Tanggal | Perubahan | Oleh |
|---|---|---|---|
| 0.2.0 | 2026-12-14 | Hasil versi 0.2 (kontrol tanpa mode), 10 tangkapan layar baru, checksum baru, temuan baru; hasil 0.1 dipindah ke lampiran | Claude Assistant Manager |
| 0.1.0 | 2026-12-14 | Laporan pertama: hasil uji, tangkapan layar, checksum, temuan | Claude Assistant Manager |
