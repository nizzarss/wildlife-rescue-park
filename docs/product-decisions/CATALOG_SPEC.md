# Spesifikasi Katalog Objek

| Field | Isi |
|---|---|
| Dokumen | `docs/product-decisions/CATALOG_SPEC.md` |
| Versi | 0.1.0 |
| Status | PROPOSED |
| Tanggal | 2026-12-13 |
| Penanggung jawab | Claude Assistant Manager |
| Persetujuan | Kategori katalog diminta PO 2026-12-13 (PO-1213-10). Isi, standar, dan tahapan di dokumen ini usulan Claude; menunggu review Product Director |
| Terkait | [Daftar katalog v0.1 (CSV)](catalog/WRP_CATALOG_v0.1.csv); [PO_DIRECTION_2026-12-13](PO_DIRECTION_2026-12-13.md); [Konsep dunia](WORLD_CONCEPT_SANCTUARY_SITE.md); Product Bible v1.2 §4.3, §4.4, §13 |

Katalog adalah daftar semua objek yang bisa ditaruh pemain. Objek yang sama juga dipakai untuk mengisi dunia, misalnya pohon alami di lahan pemain.

- **Daftar kerja:** spreadsheet milik PO, bisa disortir dan disaring.
- **Salinan di repo:** [`catalog/WRP_CATALOG_v0.1.csv`](catalog/WRP_CATALOG_v0.1.csv), versi 2026-12-13.

## 1. Isi katalog v0.1

235 objek dalam 11 kategori.

| Kategori | Objek | Rilis 1 | Rilis 2 | Nanti |
|---|---|---|---|---|
| Bangunan pengelolaan & riset | 14 | 6 | 6 | 2 |
| Penyelamatan, rehabilitasi & penangkaran | 16 | 9 | 5 | 2 |
| Fasilitas satwa | 35 | 25 | 7 | 3 |
| Pembatas & keamanan habitat | 13 | 10 | 3 | 0 |
| Kepentingan bioma | 73 | 31 | 25 | 17 |
| Air & lanskap | 8 | 4 | 4 | 0 |
| Alat bentuk lahan | 10 | 9 | 1 | 0 |
| Eksplorasi & rekreasi | 26 | 16 | 7 | 3 |
| Fasilitas pengunjung | 15 | 11 | 4 | 0 |
| Utilitas & infrastruktur | 10 | 4 | 6 | 0 |
| Hiasan & tema | 15 | 8 | 6 | 1 |
| **Total** | **235** | **133** | **74** | **28** |

- **Rilis 1:** habitat hutan hujan tropis dan sabana, enam satwa, eksplorasi dasar, dan perahu (PO-1213-08).
- **Rilis 2:** lahan basah, gurun, dan fasilitas lanjutan.
- **Nanti:** bioma beriklim sedang sampai tundra, serta fitur yang masih OPEN (staf, pelepasliaran, pembiakan).

## 2. Tahap bangun

Objek dibuat **sesuai kebutuhan tiap tahap**, tidak diproduksi massal di depan. Kalau standar aset berubah setelah diuji di builder, kita tidak perlu membuat ulang ratusan model.

| Tahap | Objek | Isi |
|---|---|---|
| 3 · Inti builder | 21 | 9 alat bentuk lahan (termasuk tebang pohon dan pindahkan objek alami), 4 cat tanah, jalan tanah, 2 pagar, batu, kayu tumbang, 3 tumbuhan |
| 4 · Orangutan | 16 | Platform sarang, menara panjat, tali, hammock, gundukan rayap buatan, pakan, minum, gerbang staf, parit, dinding batu, 6 tumbuhan hutan hujan |
| 5 · Penyelamatan | 8 | Pos misi, kendaraan, kandang angkut, pusat rehabilitasi, klinik, karantina, kandang pemulihan, sekolah hutan |
| 6 · Taman & perahu | 20 | Kantor, riset, pakan, layanan pengunjung, jalur, jembatan, dermaga, perahu, menara pandang, persembunyian foto, kaca pandang |
| 7 · Sabana | 19 | Fasilitas kucing besar, kukang, badak, cheetah; tumbuhan dan batu sabana; pompa dan filter air |
| Belum dijadwalkan | 49 | Sisa Rilis 1. Dipangkas atau dijadwalkan setelah tahap 7 |
| Sesudah Rilis 1 | 102 | Rilis 2 dan Nanti |

Siklus permainan pertama dengan satu satwa (tahap 3–6) membutuhkan **65 objek: 56 objek fisik dan 9 alat**.

## 3. Data setiap objek

**Sudah diisi di v0.1:**

| Field | Isi |
|---|---|
| ID | Kode kategori dan nomor, misalnya `BIO-012`. Tidak berubah walaupun nama berganti |
| Kategori, Subkategori | Mengikuti §4.3 Product Bible, ditambah kategori dari PO |
| Objek, Fungsi | Nama dan kegunaan dalam bahasa Indonesia |
| Bioma / tema | Bioma yang cocok, dengan asal benua bila relevan |
| Rilis, Tahap bangun | Lihat bagian 1 dan 2 |
| Aturan & catatan | Jenis aturan validasi. Angkanya masih OPEN |

**Diisi saat produksi:**

| Field | Isi |
|---|---|
| Nama EN | Untuk lokalisasi (DR-002) |
| Tapak dan tinggi | Ukuran dalam stud |
| Kelas ukuran | S, M, L, atau XL (bagian 4) |
| Collision | Bentuk collider sederhana |
| Penempatan | Kemiringan maksimum, boleh di air atau tidak, boleh di dalam habitat atau tidak |
| Validasi | Aturan merah dan kuning, beserta angka yang sudah diverifikasi |
| Ekonomi | Harga dan syarat membuka |
| Aset | Asset ID, status aset (`DRAFT`, `UPLOADED`, `ACCEPTED`), dan sumber Blender |

## 4. Standar Blender dan Roblox (usulan)

Standar ini berangkat dari yang sudah terbukti di CP2 dan forest set 01/02.

**Skala, pivot, dan file:**
- 1 unit Blender = 1 stud.
- Pivot di tengah alas objek, karena objek ditaruh di permukaan tanah.
- Ekspor glTF 2.0 (`.glb`). File GLB masuk ke Studio dengan skala 1:1.

**Batas segitiga per kelas** (batas Roblox: 20.000 segitiga per mesh):

| Kelas | Contoh | Batas |
|---|---|---|
| S | Batu kecil, papan nama | 800 |
| M | Semak, bangku, tempat pakan | 2.500 |
| L | Pohon, menara panjat | 6.000 |
| XL | Bangunan besar | 12.000, dipecah menjadi beberapa mesh |

**Tekstur:**
- Lompatan kualitas terbesar berasal dari tekstur, bukan polygon. Gunakan `SurfaceAppearance` (warna, normal, roughness) dengan resolusi maksimal 1024 piksel.
- Daun memakai tekstur tembus (kartu daun), **setelah uji performa di HP**.
- Gunakan satu atlas tekstur bersama per kit bioma agar jumlah unggahan sedikit.

**Warna:** importer membuang warna material. Selama objek belum memakai tekstur, warna diisi ulang oleh kode dari tabel sumber (konversi linear ke sRGB), seperti di `ForestLibrary2`.

**Struktur part:**
- Mesh visual tidak punya collision.
- Collision memakai collider sederhana yang tak terlihat. Untuk pohon, collider batang.
- Pohon dipecah menjadi kayu, daun bawah, dan daun atas, agar bayangan dan detail bisa diatur per bagian.

**Detail jauh:** `RenderFidelity = Performance` untuk objek yang jauh dari jalur pandang.

**Bisa dipilih di builder:** setiap objek punya satu part pemilih yang bisa di-query (`CanQuery = true`), supaya pemain bisa memilih, memindah, dan menebangnya. Mesh daun sendiri tetap tidak di-query.

**Atribut objek di dunia:**
- `CatalogId`
- `Editable`
- `NaturalId`, hanya untuk objek alami bawaan dunia. Dipakai untuk menyimpan perubahan: ditebang atau dipindah.

**Penamaan aset:** `WRP_<Kode>_<NamaSingkat>_<Varian>`, misalnya `WRP_BIO_AkasiaPayung_A`.

**Proses aset:**
- Setiap unggahan membuat aset permanen di akun PO dan **butuh izin PO**.
- Kepemilikan aset (akun pribadi atau Group, REG-Q7) masih menunggu keputusan PO.

## 5. Aturan isi katalog

- **Hanya objek yang sesuai aslinya.** Tumbuhan diberi tanda bioma dan benua asalnya.
- **Tidak ada objek yang meniru tempat atau bangunan sakral budaya tertentu.** Set tema dirancang dengan hormat.
- **Tidak ada objek yang menyakiti satwa** dan tidak ada pertunjukan satwa. Edukasi dilakukan oleh perawat, bukan atraksi.
- **Angka teknis tidak boleh ditebak.** Contohnya tinggi pagar kucing besar, lebar parit, dan kedalaman kolam. Semua angka diisi dari data biologis yang diverifikasi saat data spesies dibuat.

## Changelog

| Tanggal | Versi | Bagian | Perubahan | Alasan |
|---|---|---|---|---|
| 2026-12-13 | 0.1.0 | Semua | Dokumen pertama, katalog 235 objek | Permintaan PO 2026-12-13 (PO-1213-10) |
