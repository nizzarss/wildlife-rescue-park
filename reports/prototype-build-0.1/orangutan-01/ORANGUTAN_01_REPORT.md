# Laporan Orangutan 01: dewasa dan bayi

| Field | Isi |
|---|---|
| Dokumen | `reports/prototype-build-0.1/orangutan-01/ORANGUTAN_01_REPORT.md` |
| Versi | 0.1.0 |
| Status | PROPOSED (prototipe, belum direview, belum diunggah ke Roblox) |
| Tanggal | 2026-12-14 |
| Penanggung jawab | Claude Assistant Manager |
| Persetujuan | Belum ada. Arahan PO 2026-12-14: satwa bertumbuh (C = tahap bayi, A = dewasa) dan bisa berkembang biak; C dipakai sebagai bayi setelah teksturnya dilukis ulang; tidak ada pembelian aset |
| Terkait | `prototype/sanctuary-site/blender/wrp_orangutan_01.py`; `prototype/sanctuary-site/blender/orangutan_texture_tools.py`; [Kredit aset](../../../docs/asset-credits/THIRD_PARTY_ASSETS.md) |

## A. Ringkasan

- PO menyediakan tiga model orangutan, semuanya **CC-BY 4.0**.
- **Model A** (jantan dewasa berpipi lebar) sudah memiliki rig dengan 28 tulang. Rig ini sudah diuji dan bekerja. A dipakai sebagai orangutan dewasa.
- **Model C** (bayi bergaya kartun) dipakai sebagai tahap bayi. Teksturnya dilukis ulang ke arah realistis, lalu model ini diberi rig dengan **nama dan urutan tulang yang sama dengan A**.
- **Model B** (paling realistis, 1,97 juta segitiga, tanpa rig) tidak dipakai. Model ini terlalu berat untuk diubah ke ukuran game dan di-rig. Membukanya saja menurunkan sisa disk PC PO dari 9 GB ke 2,5 GB.
- **Membuat bayi dari model A gagal** (dua kali uji, foto 02). Pipi lebar A menyatu dengan bentuk kepala dan teksturnya, jadi butuh dipahat ulang secara manual.
- Hasil ekspor (belum diunggah ke Roblox): `assets\nature_pack_01\export\WRP_OU_Adult_A.glb` (3,0 MB) dan `WRP_OU_Baby_C.glb` (6,1 MB). Masing-masing berisi 1 mesh dan 28 tulang.

## B. Model

| | Model | Pembuat | Segitiga | Rig | Dipakai sebagai |
|---|---|---|---|---|---|
| A | orangutan | boy the insane | 13.714 | Ada (28 tulang) | Dewasa (jantan berpipi) |
| B | Orangutan animal 3d model free | iRahulRajput | 1.975.054 | Tidak ada | Tidak dipakai |
| C | Orangutan | Betopratama | 18.910 (9.457 titik setelah dilas) | Dibuat 2026-12-14 | Bayi |

## C. Yang dikerjakan

| Langkah | Hasil |
|---|---|
| Uji rig A | Rahang, kepala, lengan, dan kaki bisa digerakkan; kulit tidak sobek (foto 01) |
| Nama tulang A | Nama glTF (`Hips_25_8` dan sejenisnya) diganti menjadi nama bersih (`Hips`, `Spine`, `LeftArm` ...); grup bobot ikut berganti |
| Ukuran | A diskalakan ke ukuran asli: tinggi 3,1 stud (±1,1 m) dalam pose merangkak. C: tinggi 1,3 stud (±0,45 m) |
| Tekstur C | Kulit merah muda boneka menjadi abu-abu kecokelatan; putih mata menjadi cokelat gelap; mulut putih menjadi merah muda pucat; garis senyum dan kilau mata yang dilukis dihapus (foto 03) |
| Rig C | 28 tulang dengan nama dan urutan sama dengan A. Titik yang terpecah dilas (13.236 → 9.457 titik, satu permukaan utuh) supaya kulit tidak retak. Bobot dihitung otomatis. Root, RootOffset, dan Jaw tidak menggerakkan kulit karena mulut bayi tidak terpisah (foto 04) |
| Warna | Bulu A dibuat lebih gelap dan cokelat (jantan dewasa memang lebih gelap). Bulu C sedikit dicerahkan (foto 05 dan 06) |

## D. Batasan yang diketahui

- **Pose dasar berbeda:** C berpose T, A berpose merangkak. Animasi yang dibuat untuk A harus di-retarget dulu sebelum bisa dipakai C. Nama tulang yang sama membuat retarget ini lebih mudah.
- **Wajah C masih bergaya** (kepala bulat, perut besar). Dari kamera game, C terbaca sebagai bayi orangutan. Dari dekat, masih terlihat seperti boneka.
- **Tidak ada betina.** A jantan, dan dalam penyelamatan sungguhan bayi dibesarkan induk betina. Untuk perkembangbiakan dibutuhkan model betina gratis yang realistis, dan sampai sekarang belum ditemukan. Satu model betina bisa sekaligus dipakai sebagai betina dewasa, remaja, dan jantan tanpa pipi.
- Tekstur C berukuran 2048 px dan harus diperkecil ke 1024 px sebelum diunggah ke Roblox.

## E. Keputusan yang dibutuhkan

| No | Untuk | Pertanyaan | Usulan |
|---|---|---|---|
| 1 | PD | Siklus tumbuh dan berkembang biak (arahan PO) masuk ke Product Bible | Tahap bayi → anak/remaja → dewasa; ukuran membesar halus di dalam satu tahap, model diganti di batas tahap; kelahiran jarang (jarak lahir orangutan asli 7–8 tahun) |
| 2 | PD | Perkembangan pipi jantan | Pipi tumbuh hanya pada jantan dominan, sesuai perilaku asli |
| 3 | PO | Sumber model betina | Cari model gratis; kalau tidak ada, A dipakai sebagai placeholder untuk uji perkembangbiakan |

## F. Bukti

| Foto | Isi |
|---|---|
| `screenshots/01_three_models_and_rig_test.jpg` | Tiga model dan uji rig A |
| `screenshots/02_baby_from_A_failed.jpg` | Dua uji bayi dari A (gagal) |
| `screenshots/03_baby_C_repainted.jpg` | C sebelum dan sesudah tekstur dilukis ulang |
| `screenshots/04_baby_C_rig_test.jpg` | Uji rig C: lengan turun, kepala menoleh, kaki melangkah |
| `screenshots/05_adult_and_baby_close.jpg` | Dewasa dan bayi berdampingan |
| `screenshots/06_adult_and_baby_game_camera.jpg` | Dari kamera game, dengan avatar 5 stud |

Semua foto adalah render EEVEE dari Blender di PC PO.

## Changelog

| Tanggal | Versi | Bagian | Perubahan | Alasan |
|---|---|---|---|---|
| 2026-12-14 | 0.1.0 | Semua | Laporan pertama | Model orangutan dari PO dicek, bayi dan dewasa disiapkan |
