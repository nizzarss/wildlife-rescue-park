# Konsep Dunia — Lahan Alam Sanctuary

| Field | Isi |
|---|---|
| Dokumen | `docs/product-decisions/WORLD_CONCEPT_SANCTUARY_SITE.md` |
| Versi | 0.1.0 |
| Status | PROPOSED |
| Tanggal | 2026-12-13 |
| Penanggung jawab | Claude Assistant Manager |
| Persetujuan | Arah dasar dari keputusan PO 2026-12-13 ([PO_DIRECTION](PO_DIRECTION_2026-12-13.md)). Detail di dokumen ini usulan Claude; menunggu review Product Director |
| Terkait | [PO_DIRECTION_2026-12-13](PO_DIRECTION_2026-12-13.md); [Spesifikasi katalog](CATALOG_SPEC.md); Product Bible v1.2 §3, §4, §5, §8, §13, §15 |

![Peta konsep lahan alam](assets/sanctuary-site-concept.svg)

*Peta konsep, bukan tata letak final. Habitat tidak digambar karena letaknya ditentukan pemain (PD-005).*

## 1. Konsep inti

- **Satu lahan alam asli beriklim tropis** (PO-1213-01, PO-1213-03). Dunia menyediakan alamnya: bukit, sungai, air terjun, genangan, gundukan, dan hutan di sekelilingnya.
- **Pemain membangun habitat buatan** di atasnya untuk satwa dari seluruh dunia (PO-1213-02). Bioma adalah isi habitat, bukan wilayah tetap di peta.
- **Habitat yang bersebelahan terlihat menyambung, tetapi tetap terpisah.** Penghubungnya adalah zona peralihan (kuas peralihan bioma) serta pembatas yang menyatu dengan alam, seperti parit tersembunyi, dinding batu, dan pagar tanaman untuk pengunjung.
- **Lahan awal mentah dan alami** (PO-1213-04). Lahan langsung bisa dibangun. Pohon, semak, dan batu alami bisa dipindah atau ditebang.

## 2. Fitur lahan dan kegunaannya

Setiap fitur alam disiapkan agar cocok untuk satu jenis habitat. Pemain tetap bebas, tetapi membaca alam itu menguntungkan, misalnya biaya membangun lebih murah.

| Fitur | Letak (usulan) | Paling cocok untuk | Jangkar atau bisa diubah |
|---|---|---|---|
| Hutan pembingkai | Cincin di luar batas lahan | Latar dan rasa "di tengah alam" | Jangkar, di luar lahan pemain |
| Pegunungan dan tebing | Utara, di luar lahan | Sumber sungai, latar | Jangkar |
| Air terjun dan kolam di bawahnya | Tebing utara, masuk ke lahan | Landmark, atraksi pengunjung | Jangkar |
| Sungai utama berkelok | Dari air terjun ke selatan | Habitat hewan air, perahu, jembatan | Jangkar |
| Gosong pasir, pulau kecil, danau tapal kuda | Di kelokan sungai | Habitat tepi air, pemandangan | Jangkar |
| Anak sungai | Dari bukit timur ke sungai utama | Habitat tepi air | Jangkar |
| Dataran tinggi dan titik pandang | Barat laut | Habitat pegunungan, pemandangan seluruh taman | Bentuk besar jangkar; permukaan bisa dibentuk |
| Bukit berbatu | Timur | Habitat pegunungan dan batuan | Bentuk besar jangkar |
| Padang luas | Tengah | Habitat sabana | Bisa diubah |
| Cekungan basah | Tenggara, dekat sungai | Habitat lahan basah | Bisa diubah |
| Pasir alami | Tepi sungai barat daya | Habitat gurun yang lebih murah | Bisa diubah |
| Genangan, gundukan, bukit kecil | Tersebar | Variasi alami | Bisa diubah |
| Pohon, semak, dan batu alami di lahan | Tersebar jarang | Bisa dipakai di habitat atau dipindah | Bisa dipindah atau ditebang |
| Gerbang masuk dan jalan masuk | Barat daya | Kedatangan pemain dan pengunjung | Jangkar |

## 3. Zona lahan

| Zona | Letak | Status awal |
|---|---|---|
| Zona awal | Barat daya, dekat gerbang. Memuat genangan, gundukan, bukit kecil, dan sebagian danau tapal kuda | Terbuka |
| Ekspansi barat laut | Dataran tinggi | Terkunci |
| Ekspansi utara | Kaki air terjun, kedua tepi sungai | Terkunci |
| Ekspansi timur | Seberang sungai, sampai bukit timur | Terkunci |
| Ekspansi selatan | Cekungan basah, hilir sungai | Terkunci |
| Dunia saja | Hutan pembingkai, pegunungan, badan sungai, tebing air terjun | Tidak bisa dibangun. Jembatan dan dermaga adalah pengecualian yang diatur katalog |

- Sungai menjadi pembatas alami antarzona.
- Dari perahu, pemain bisa melihat zona yang masih terkunci, sehingga muncul rasa penasaran.
- Zona disimpan sebagai part tak terlihat beratribut (`ZoneKind`, `BuildRule`, `Status`), sama seperti World Foundation.

## 4. Habitat di iklim tropis

- **Kecocokan bioma adalah aturan keras (merah).** Habitat harus sesuai bioma spesiesnya.
- **Asal benua tanaman dan dekorasi adalah aturan lunak (kuning atau bonus).** Contoh: orangutan paling nyaman di habitat bertema Asia.
- **Habitat untuk iklim yang bukan tropis membutuhkan fasilitas iklim**, misalnya sarang berpendingin, kolam air dingin, atau mesin salju. Akibatnya urutan membuka bioma terasa wajar: tropis paling mudah, kutub paling mahal.
- **Kit bioma** (cat tanah, tumbuhan, batu) ada di [spesifikasi katalog](CATALOG_SPEC.md). Material terrain Roblox berlaku global per material, jadi setiap bioma memakai kombinasi material yang berbeda.

## 5. Eksplorasi dan rekreasi

- Fasilitas jelajah harus dibangun dulu: tanpa dermaga tidak ada perahu, tanpa jembatan sungai tidak bisa diseberangi.
- **Perahu mengikuti alur sungai** dari dermaga, dengan kontrol laju, belok terbatas, dan berhenti. Pilihan ini lebih stabil daripada perahu dengan fisika bebas, terutama di HP dan saat banyak pemain.
- **Jalur** dimulai dari potongan modular yang bisa disambung dengan lentur. Jalur yang digambar bebas menyusul setelah builder stabil. Jalur disimpan sebagai garis.
- Kamera memakai Exploration Mode orang ketiga (PD-007). Di atas perahu, kamera berganti ke kamera kendaraan.

## 6. Multiplayer dan penyimpanan

- **Satu sanctuary per server** (PO-1213-06). Pemain dipindahkan ke reserved server miliknya, dan teman bisa menyusul.
- **Izin teman** (melihat atau ikut membangun) masih harus dirancang.
- **Simpanan berisi:**
  - objek buatan pemain;
  - bentuk terrain yang diubah;
  - **perubahan terhadap objek alami bawaan**, misalnya pohon dengan ID tertentu ditebang atau dipindah.

  Kondisi awal dunia tidak ikut disimpan, sehingga data tetap kecil.

## 7. Ukuran dan performa

- **Usulan awal: 2048 × 2048 stud,** lebih besar dari lembah World Foundation (1024 × 1024). Ukuran final ditentukan oleh uji di HP.
- **Detail dipusatkan di tempat yang dilihat pemain.** Pohon jauh memakai `RenderFidelity = Performance`, dan hutan pembingkai memakai pohon berskala besar agar kanopi rapat dengan jumlah part yang sedikit.
- **`StreamingEnabled` menyala** dan diatur setelah ada data ukur.
- **Air terjun dibuat tanpa aset unggahan:** tebing dari terrain, tirai air dari part semi-transparan, partikel air jatuh dan kabut memakai tekstur bawaan Roblox, dan kolam dari air terrain. Alasannya: air terrain Roblox tidak bisa mengalir ke bawah.

## 8. Masih OPEN

- Ukuran final peta, batas tinggi pembentukan terrain, dan biaya memindah atau menebang.
- Izin teman, arsitektur simpanan, dan anggaran data.
- Angka biologis per spesies, seperti tinggi pagar, lebar parit, dan kedalaman kolam.

## Changelog

| Tanggal | Versi | Bagian | Perubahan | Alasan |
|---|---|---|---|---|
| 2026-12-13 | 0.1.0 | Semua | Dokumen pertama | Arahan PO 2026-12-13; dasar tahap 1 |
