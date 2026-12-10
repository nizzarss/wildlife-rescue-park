# Biological Research Report — Wildlife Rescue Park

| Field | Isi |
|---|---|
| Dokumen | `docs/research/BIOLOGICAL_RESEARCH_REPORT.md` |
| Versi | 0.3.2 |
| Status | UNDER_REVIEW selama PR #5 terbuka (DR-012); status isi tetap PROPOSED |
| Tanggal | 2026-12-10 |
| Penanggung jawab | Claude Idea Analyst |
| Persetujuan | Belum ada. Direview ChatGPT sebagai Product Director (DR-011) di PR #5 |
| Terkait | SPEC-002, SPEC-003, AI-003, AI-004, LIFE-001, REG-Q1, REG-Q2; [Stage A Feature Registry](../product-decisions/STAGE_A_FEATURE_REGISTRY.md); [Product Decision Pack](../product-decisions/PRODUCT_DECISION_PACK.md) (OD-05) |

> **Catatan ekspor (0.3.1):** dokumen ini diekspor dari artifact Claude v0.3 (10 Des 2026) ke repo pada Fase 2. Isinya tidak diubah, kecuali: judul diseragamkan, tabel header dan baris changelog ditambahkan, byline artifact dihapus, dan satu butir daftar referensi (B27) diratakan ke level butir lain. Singkatan `00`–`05 §x` merujuk ke file Project Bible di [`docs/project-bible/`](../project-bible/README.md).

Kedua spesies prototipe endemik Borneo dan terancam punah: orangutan Kalimantan berstatus Critically Endangered, bekantan Endangered. Belum ada isi dokumen ini yang menjadi aturan gameplay.

Dokumen ini memisahkan tiga jenis pernyataan:

- **FAKTA:** didukung sumber yang benar-benar dibuka, diberi tingkat keyakinan tinggi, sedang, atau rendah.
- **RESEARCH NEEDED:** sumber bertentangan, hanya terbaca lewat kutipan, atau tidak ditemukan.
- **SIMPLIFIKASI:** usulan aturan game yang bukan fakta. Hanya muncul di bagian "Usulan simplifikasi gameplay".

**Catatan generalisasi (v0.3):** banyak angka perilaku di laporan ini berasal dari satu lokasi studi, satu kelompok, atau penangkaran. Angka seperti itu ditulis bersama nama lokasinya dan tidak boleh dijadikan perilaku universal seluruh spesies, baik di laporan ini maupun di profil spesies (SPEC-002, SPEC-003). Daftar dan aturan pemakaiannya ada di bagian Cakupan populasi dan batas generalisasi.

|   | Orangutan Kalimantan | Bekantan |
| --- | --- | --- |
| Nama ilmiah | *Pongo pygmaeus* (tiga subspesies) | *Nasalis larvatus* |
| Nama umum | Bornean orangutan; orangutan Kalimantan | Proboscis monkey; bekantan |
| Status endemik | Endemik Borneo \[O1\] | Endemik Borneo \[B1\]\[B2\] |
| Status IUCN | Critically Endangered \[O26\]\[O27\] | Endangered, juga CITES Appendix I \[B1\]\[B2\] |
| Ciri ekologi utama | Frugivor arboreal, semi-soliter, membangun sarang hampir setiap malam | Pemakan daun, berkelompok, bergantung pada sungai, tidur di pohon tepi sungai |

**Batasan riset:** halaman IUCN Red List tidak bisa dibuka saat riset, jadi status diambil dari sumber yang mengutip asesmen IUCN; tahun dan kriteria penilaian terbaru masih RESEARCH NEEDED. Beberapa angka berasal dari tesis atau abstrak konferensi dan ditandai di kolom keyakinan. Nomor rujukan \[O..\] dan \[B..\] ada di bagian Referensi ilmiah.

## Orangutan Kalimantan (*Pongo pygmaeus*)

FAKTA paling penting untuk desain: orangutan adalah frugivor arboreal yang semi-soliter, membangun sarang baru hampir setiap malam, dan anaknya bergantung pada induk selama bertahun-tahun (penyapihan sekitar 6–8 tahun).

| Topik | Fakta ilmiah | Keyakinan |
| --- | --- | --- |
| Nama ilmiah dan taksonomi | *Pongo pygmaeus*, tiga subspesies: *P. p. pygmaeus*, *P. p. wurmbii*, *P. p. morio* \[O1\] | Tinggi |
| Persebaran | *P. p. pygmaeus*: Kalimantan Barat bagian utara dan Sarawak; *P. p. wurmbii*: Kalimantan Barat bagian selatan dan Kalimantan Tengah; *P. p. morio*: Kalimantan Utara, Kalimantan Timur, Sabah. Subspesies dipisahkan sungai dan pegunungan \[O1\]. Lebih dari 70% hidup di hutan multiguna atau yang dimodifikasi manusia \[O7\]. | Tinggi untuk sebaran. RESEARCH NEEDED: estimasi populasi *P. p. pygmaeus* berbeda jauh (sekitar 1.500 vs 3.000–4.500) \[O2\]\[O3\] |
| Status endemik | Endemik Borneo \[O1\] | Tinggi |
| Habitat | Hutan dipterokarpa dataran rendah, rawa gambut, hutan rawa, hutan karst, juga hutan terdegradasi \[O2\]\[O5\]. Umumnya di bawah 500 m dpl, tercatat hingga sekitar 1.500 m \[O4\]. | Tinggi untuk dataran rendah; sedang untuk batas ketinggian (sumber sekunder) |
| Makanan | Frugivor: buah 60,9% waktu makan di Danum \[O10\] dan 71,7% di Sabangau \[O11\]; kisaran antarlokasi 51,5–70,0% \[O11\]. Saat paceklik buah beralih ke daun dan kulit kayu dalam \[O6\]\[O12\]. Pakan hewani kecil porsinya: semut, rayap, larva \[O6\]. | Tinggi untuk frugivori; sedang untuk persentase (data Danum dari abstrak konferensi, Sabangau dari tesis) |
| Pola aktivitas | Diurnal, dengan periode aktif sekitar 11,3 jam (Sabangau, sekitar 05.20–16.35) \[O11\]. Activity budget Sabangau: makan 60,5%, istirahat 21,7%, berpindah 15,3% \[O11\]; Danum: makan 47,2%, istirahat 34,4%, berpindah 16,9% \[O10\]. Jarak jelajah harian betina di Tuanan rata-rata 777 m \[O16\]. | Sedang; angka sangat berbeda antarlokasi |
| Lokomosi | Mamalia arboreal terbesar di dunia \[O7\]. Di Sabangau, gerak berpindah terdiri atas memanjat-merayap 62–86%, mengayun pohon 8–28%, dan jalan quadrupedal di tanah 0–4% \[O11\]. Turun ke tanah tercatat di semua kelas hutan, lebih sering di celah kanopi lebih dari 5 m; jantan berpipi (flanged) lebih sering di tanah \[O7\]\[O14\]. Tidak bisa berenang \[O5\]. | Sedang. RESEARCH NEEDED: persentase waktu di tanah pada tingkat spesies |
| Perilaku sosial | Semi-soliter: 81,5% waktu sendirian di Sabangau \[O11\]. Betina menetap dengan wilayah jelajah tumpang tindih; jantan menyebar dan tidak teritorial \[O17\]. Jantan dewasa punya dua bentuk (flanged dan unflanged); long call hanya dilakukan jantan flanged dan terdengar sekitar 1 km \[O14\]\[O18\]. | Tinggi; sebagian besar data dari *P. p. wurmbii* di Tuanan |
| Istirahat dan bersarang | Individu yang sudah disapih membuat sarang hampir setiap hari untuk tidur malam, kadang juga untuk istirahat siang; laju 1,00 sarang per individu per hari di Kinabatangan \[O9\]. Di TN Kutai, mayoritas sarang di hutan alami berada pada ketinggian 15–25 m, dan sekitar 16% dipakai ulang \[O23\]. | Sedang. RESEARCH NEEDED: frekuensi sarang siang |

### Interaksi induk dan anak

| Aspek | Fakta ilmiah | Keyakinan |
| --- | --- | --- |
| Kebuntingan dan kelahiran | Kebuntingan 233–263 hari, rata-rata 245 hari \[O5\]. Biasanya satu anak; kembar pernah tercatat \[O5\]. | Sedang untuk lama kebuntingan; tinggi untuk satu anak |
| Digendong dan kontak | Bayi menempel dan dibawa ke mana pun selama sekitar 4 bulan pertama \[O5\]; kontak tubuh hampir terus-menerus sampai sekitar 2 tahun \[O30\]. Di Danum Valley, kontak saat bepergian hampir hilang setelah umur 4 tahun \[O31\]. | Sedang |
| Menyusu dan penyapihan | Hampir hanya ASI di tahun pertama; makanan padat menjadi bagian besar pada umur 12–18 bulan; frekuensi menyusu naik-turun bersiklus selama bertahun-tahun \[O20\]. Penyapihan diperkirakan 6–8 tahun \[O20\]; di Tuanan sekitar 6–7,5 tahun \[O28\]. | Sedang (sebagian dari kimia gigi dengan sampel kecil). Catatan: ADW menyebut rata-rata 42 bulan, bertentangan dengan studi lapangan dan dianggap usang |
| Sarang bersama | Anak tidur di sarang malam induk sampai disapih \[O19\]\[O30\]. Tahapan umur latihan membuat sarang hanya terdokumentasi pada orangutan Sumatera: sarang malam pertama sekitar 2,8 tahun, tidur semalam penuh di sarang sendiri sekitar 6,6 tahun \[O29\]. | Tinggi untuk tidur sesarang; RESEARCH NEEDED untuk tahapan umur *P. pygmaeus* |
| Belajar dari induk | Anak mengikuti pilihan makan induk dan mengamati induk dari dekat (*peering*) saat mengolah makanan sulit, lalu mencoba sendiri; induk tidak terlihat mengajar secara aktif \[O34\]. Saat disapih, ragam makanan anak sudah 80–99% ragam makanan induk \[O28\]. | Tinggi |
| Kemandirian dan interval kelahiran | Anak mulai menjelajah sendiri 1–2 tahun setelah disapih \[O28\]. Interval kelahiran rata-rata 7,6 ± 2 tahun; sekitar 91% bayi bertahan sampai disapih; betina Kalimantan pertama kali melahirkan sekitar umur 14,4 tahun \[O19\]. | Tinggi |
| Peran jantan | Jantan tidak ikut mengasuh \[O5\]. Induk dengan anak di bawah 6 tahun lebih jarang bertemu jantan, dan jarak induk-anak menyempit saat jantan ada \[O35\]. Pembunuhan bayi oleh jantan belum pernah teramati langsung \[O35\]\[O19\]. | Tinggi untuk tidak mengasuh; rendah untuk infantisida |
| Anak betina vs jantan | Anak betina menetap di wilayah yang tumpang tindih dengan wilayah induk; anak jantan pergi saat remaja \[O32\]. Saat disapih, anak betina menguasai sekitar 100% ragam makanan induk, anak jantan sekitar 80% \[O33\]. | Tinggi untuk pola menetap/pergi; sedang untuk selisih ragam makanan |

## Bekantan (*Nasalis larvatus*)

FAKTA paling penting untuk desain: bekantan hidup berkelompok, sangat bergantung pada sungai, banyak beristirahat, dan tidur di pohon tepi sungai hampir setiap malam. Masa ketergantungan anaknya jauh lebih singkat daripada orangutan.

| Topik | Fakta ilmiah | Keyakinan |
| --- | --- | --- |
| Nama ilmiah dan taksonomi | *Nasalis larvatus*, primata colobine \[B9\] | Tinggi |
| Persebaran | Brunei, Kalimantan, Sabah, Sarawak, termasuk beberapa pulau satelit \[B1\]\[B2\]\[B3\]. Bisa menyusuri sungai besar jauh ke pedalaman \[B3\]. | Tinggi |
| Status endemik | Endemik Borneo \[B1\]\[B2\]\[B3\] | Tinggi |
| Habitat | Hutan riparian, mangrove, rawa gambut, dan hutan rawa air tawar di dataran rendah \[B6\]\[B7\]. Biasanya di bawah 350 m dpl \[B1\]\[B2\]. Jarak maksimal dari sungai berbeda antarsumber, antara 600 m dan sekitar 1 km \[B2\]\[B3\]\[B4\]\[B8\]. | Tinggi untuk tipe habitat; sedang untuk jarak dari sungai. RESEARCH NEEDED: angka 2 km (hanya terbaca lewat kutipan) dan batas elevasi 200 m vs 350 m |
| Makanan | Lintas studi: daun muda 38–66%, buah mentah dan biji 26–50%, bunga sekitar 3% \[B2\]. Di Menanggul: daun muda 65,9%, buah 25,9%, bunga 7,7% waktu makan, dengan 188 spesies pakan selama setahun \[B8\]. Lambung depan bersekat dengan fermentasi di lambung depan \[B9\]\[B11\]. Regurgitasi dan pengunyahan ulang tercatat tapi jarang, dan peneliti tidak menyebutnya ruminasi sejati \[B11\]. | Tinggi untuk komposisi diet dan lambung; sedang untuk pola musiman dan pengunyahan ulang |
| Pola aktivitas | Diurnal \[B2\]\[B4\]. Activity budget satu kelompok di Menanggul: istirahat 76,4%, makan 19,5%, bergerak 3,5% \[B8\]. Puncak makan pukul 15.00–17.00 \[B13\]. Jarak jelajah harian rata-rata 799 m \[B8\]. | Sedang: satu kelompok di satu lokasi. RESEARCH NEEDED: data dari mangrove, rawa gambut, dan Kalimantan |
| Lokomosi | Terutama arboreal: berjalan dengan empat kaki dan melompat \[B2\]\[B3\]. Perenang mahir dengan jari sebagian berselaput \[B3\]\[B5\]. Lebih suka menyeberang sungai dengan melompat di titik sempit; celah lebar diseberangi dengan berenang \[B2\]\[B14\]. Keberhasilan lompatan menyeberang: jantan 93%, juvenil 32% \[B8\]. | Tinggi untuk arboreal dan berenang; rendah untuk frekuensi gerak di tanah (studi saling bertentangan) |
| Perilaku sosial | Unit dasar: kelompok satu jantan banyak betina (OMU) dan kelompok semua jantan (AMG) \[B3\]\[B18\]\[B19\]. Beberapa kelompok berkumpul di lokasi tidur dan membentuk band, sebuah masyarakat bertingkat \[B18\]\[B19\]. Ukuran OMU sangat bervariasi, dari rata-rata 6,3 di barat laut Sabah sampai 18 di Menanggul \[B1\]\[B18\]. Tidak teritorial \[B2\]. | Tinggi untuk OMU, AMG, dan band; sedang untuk ukuran kelompok |
| Istirahat dan tempat tidur | 261 dari 270 lokasi tidur di Menanggul berada di tepi sungai \[B8\]; pohon tidur rata-rata 9,57 m dari tepi sungai di Kinabatangan dan lebih tinggi dari pohon sekitarnya \[B23\]\[B24\]. Alasan utama yang diajukan peneliti: menghindari predator darat \[B22\]\[B23\]. Tidak ada sumber yang menyebut bekantan membangun sarang. | Tinggi untuk tidur di tepi sungai; rendah untuk soal sarang (tidak ada pernyataan eksplisit) |

### Interaksi induk dan anak

| Aspek | Fakta ilmiah | Keyakinan |
| --- | --- | --- |
| Kebuntingan dan kelahiran | Kebuntingan 166 hari \[B4\]\[B25\]; ada perkiraan lain sedikit di atas 200 hari \[B3\]. Satu anak per kelahiran \[B4\]. Induk melahirkan sambil duduk di dahan; dua kelahiran liar di Tanjung Puting berlangsung tanpa bantuan dan ditonton anggota kelompok \[B3\]\[B26\]. | Tinggi untuk 166 hari dan satu anak; sedang untuk perilaku saat melahirkan |
| Musim | Kawin tercatat Februari–November; di satu populasi Kalimantan bagian barat, kelahiran terbanyak pada Maret–Mei \[B3\]\[B4\]. | Rendah: hanya data lokal |
| Penampilan bayi | Wajah biru saat lahir, abu-abu sekitar 2,5 bulan, lalu krem seperti dewasa sekitar 8,5 bulan \[B4\], berdasarkan pengamatan penangkaran \[B3\]. | Sedang (data penangkaran) |
| Menyusu dan penyapihan | Bayi mulai makan makanan padat sekitar 6 minggu dan disapih sekitar 7 bulan di penangkaran \[B3\]\[B4\]. Di alam, anak tetap dekat induk lebih dari 1 tahun \[B3\]. | Sedang (sebagian data penangkaran) |
| Pengasuhan oleh betina lain | Betina lain, termasuk juvenil, menggendong bayi; induk membiarkan anggota kelompok memegang bayinya \[B3\]\[B18\]. Frekuensi dan batas umurnya tidak ditemukan. | Sedang (deskriptif) |
| Peran jantan | Jantan tidak mengasuh langsung; perlindungannya tidak langsung, dengan mengusir jantan pesaing \[B4\]. Infantisida setelah pergantian jantan pemimpin belum pernah teramati di populasi alami \[B3\]\[B18\]. | Sedang |
| Interval kelahiran dan kematangan | Betina disebut dapat melahirkan setiap tahun \[B4\]; interval terukur di alam tidak ditemukan. Kematangan seksual betina sekitar 4–5 tahun, jantan sekitar 7 tahun \[B3\]\[B4\]. | Rendah untuk interval; sedang untuk kematangan |
| Nasib anak | Anak jantan meninggalkan kelompok asal sebelum dewasa dan bergabung dengan kelompok jantan \[B3\]\[B18\]. Data genetik menunjukkan kedua jenis kelamin menyebar sebelum dewasa: betina bisa sampai jauh, jantan relatif dekat \[B18\]\[B27\]. | Sedang. RESEARCH NEEDED: umur pasti anak jantan pergi (18 bulan menurut ADW, sekitar 2 tahun menurut Handbook) |

## Cakupan populasi dan batas generalisasi

Data perilaku primata sangat bervariasi antarlokasi, antarkelompok, dan antara alam dan penangkaran. Contohnya, activity budget orangutan di Sabangau dan Danum berbeda lebih dari 10 poin persen untuk makan dan istirahat \[O10\]\[O11\]. Aturan pemakaian data di laporan ini dan di profil spesies:

- Angka dari satu lokasi atau satu kelompok selalu ditulis bersama nama lokasinya, misalnya "istirahat 76,4% (Menanggul, satu kelompok)".
- Bila lokasi berbeda memberi angka berbeda, profil memakai rentang antarlokasi, bukan satu angka.
- Data penangkaran tidak dipakai untuk perilaku di alam.
- Data spesies lain, misalnya orangutan Sumatera, tidak dipakai untuk *Pongo pygmaeus* tanpa label.
- Di profil spesies, field seperti ini diberi penanda POPULATION\_SPECIFIC (usulan) dan tidak menjadi aturan keras tanpa persetujuan ChatGPT sebagai Product Director (DR-011). Aturan ini juga tercatat di kriteria SPEC-002 dan SPEC-003 di registry v0.3.

| Data | Spesies | Cakupan sumber | Jenis data | Cara memakai |
| --- | --- | --- | --- | --- |
| Activity budget (makan, istirahat, berpindah) | Orangutan | Sabangau, *P. p. wurmbii* \[O11\], dan Danum, *P. p. morio* \[O10\] | Liar, 2 lokasi | Rentang antarlokasi: makan 47–61%, istirahat 22–34% |
| Proporsi buah dalam waktu makan | Orangutan | Danum 60,9% \[O10\], Sabangau 71,7% \[O11\], kisaran antarlokasi 51,5–70,0% \[O11\] | Liar, beberapa lokasi | Rentang |
| Gerak di tanah 0–4% dari gerak berpindah | Orangutan | Sabangau saja \[O11\] | Liar, 1 lokasi | Penanda populasi; angka tingkat spesies RESEARCH NEEDED |
| Waktu sendirian 81,5% | Orangutan | Sabangau \[O11\]; data sosial lain sebagian besar dari Tuanan | Liar, 1–2 lokasi | Penanda populasi; pola semi-soliter boleh dipakai umum |
| Jarak jelajah harian 777 m | Orangutan | Betina di Tuanan \[O16\] | Liar, 1 lokasi | Penanda populasi |
| Laju sarang 1,00 per individu per hari | Orangutan | Kinabatangan, dikutip di \[O9\] | Liar, 1 lokasi | Penanda populasi; pola "sarang hampir setiap malam" boleh dipakai umum |
| Tinggi sarang 15–25 m, sekitar 16% dipakai ulang | Orangutan | TN Kutai, dekat area tambang \[O23\] | Liar, 1 lokasi | Penanda populasi |
| Tahapan anak belajar membuat sarang | Orangutan | Orangutan Sumatera, *P. abelii* \[O29\] | Liar, spesies lain | Tidak dipakai untuk *P. pygmaeus* tanpa label; RESEARCH NEEDED |
| Penyapihan 6–7,5 tahun | Orangutan | Tuanan \[O28\]; perkiraan umum 6–8 tahun \[O20\] | Liar | Rentang 6–8 tahun |
| Istirahat 76,4%, puncak makan 15.00–17.00, jelajah harian 799 m | Bekantan | Satu kelompok di Menanggul \[B8\]\[B13\] | Liar, 1 kelompok | Penanda populasi; pola "lebih banyak istirahat" boleh dipakai umum |
| Komposisi makanan (daun muda 65,9%) | Bekantan | Menanggul \[B8\]; lintas studi daun muda 38–66% \[B2\] | Liar, beberapa lokasi | Rentang lintas studi |
| Ukuran kelompok satu jantan (OMU) | Bekantan | Rata-rata 6,3 di barat laut Sabah sampai 18 di Menanggul \[B1\]\[B18\] | Liar, beberapa lokasi | Rentang; ukuran kelompok game diputuskan di REG-Q2 |
| 261 dari 270 lokasi tidur di tepi sungai | Bekantan | Menanggul \[B8\]; pola serupa di Kinabatangan \[B23\] | Liar, 2 studi | Pola boleh dipakai umum; angka tetap ditulis dengan lokasinya |
| Keberhasilan lompatan menyeberang (jantan 93%, juvenil 32%) | Bekantan | Menanggul \[B8\] | Liar, 1 lokasi | Penanda populasi |
| Musim kelahiran Maret–Mei | Bekantan | Satu populasi Kalimantan bagian barat \[B3\]\[B4\] | Liar, 1 populasi | Tidak dijadikan aturan |
| Warna wajah bayi dan penyapihan sekitar 7 bulan | Bekantan | Penangkaran \[B3\]\[B4\] | Penangkaran | Tidak mewakili perilaku di alam |

## Usulan simplifikasi gameplay

Semua baris di bawah berlabel **SIMPLIFIKASI**: usulan untuk diputuskan ChatGPT sebagai Product Director (DR-011), bukan fakta dan bukan keputusan. Angka game (jarak dalam stud, durasi siklus, ukuran kelompok) sengaja belum ditetapkan.

**Untuk Stage A**

| Spesies | Usulan simplifikasi | Dasar fakta | Yang disederhanakan |
| --- | --- | --- | --- |
| Orangutan | Aturan keras: zona butuh kanopi yang tersambung dan pohon tinggi | Arboreal; turun ke tanah lebih sering di celah kanopi \[O7\]\[O11\] | Konektivitas kanopi diringkas jadi satu syarat |
| Orangutan | Siklus harian: aktif di siang hari, lalu membangun sarang malam baru di pohon tinggi setiap senja | Periode aktif sekitar 11 jam; sarang hampir setiap hari \[O9\]\[O11\] | Waktu dipadatkan; membangun sarang jadi satu state dan animasi |
| Orangutan | Pakan utama buah, pakan cadangan daun dan kulit kayu | Frugivor; beralih saat paceklik buah \[O10\]\[O11\]\[O12\] | Dua kategori pakan saja |
| Orangutan | Semi-soliter; satwa tidak membentuk kelompok | 81,5% waktu sendirian \[O11\] | Pertemuan antarindividu tidak dimodelkan |
| Orangutan | Turun ke tanah diizinkan tapi jarang | Jalan di tanah 0–4% gerak berpindah di Sabangau \[O11\] | Frekuensi tanpa angka tingkat spesies |
| Bekantan | Aturan keras: zona butuh sungai dan pohon tidur tinggi di dekat tepi sungai | 261 dari 270 lokasi tidur di tepi sungai \[B8\]\[B23\] | Koridor tepi sungai jadi zona dengan lebar tetap |
| Bekantan | Siklus harian didominasi istirahat, puncak makan sore, kembali ke tepi sungai menjelang senja | Istirahat 76,4%; puncak makan 15.00–17.00 \[B8\]\[B13\] | Pola satu kelompok dijadikan pola semua kelompok |
| Bekantan | Pakan utama daun muda, pakan sekunder buah mentah dan biji | Komposisi diet lintas studi \[B2\]\[B8\] | Variasi musiman diabaikan |
| Bekantan | Satu unit: satu jantan, beberapa betina, dan anak | OMU sebagai unit dasar \[B18\] | Ukuran kelompok diperkecil demi performa; band dan AMG ditunda |
| Bekantan | Tidak ada mekanik membangun sarang | Tidak ada sumber yang menyebut sarang \[B8\]\[B23\] | Berbasis ketiadaan bukti, bukan pernyataan eksplisit |

**Untuk sistem lifecycle nanti (di luar Stage A, mengikuti LIFE-001)**

| Spesies | Usulan simplifikasi | Dasar fakta |
| --- | --- | --- |
| Orangutan | Tahap anak: digendong, latihan makan dan sarang di dekat induk, disapih dan tidur di sarang sendiri, lalu menjelajah sendiri; waktu dipadatkan | \[O5\]\[O20\]\[O28\]\[O30\]; tahapan sarang dari data orangutan Sumatera \[O29\] |
| Orangutan | Induk baru bisa punya bayi lagi setelah anak sebelumnya mandiri | Interval kelahiran sekitar 7,6 tahun \[O19\] |
| Orangutan | Jantan dewasa tidak berinteraksi dengan bayi; induk dan anak merapat saat jantan dekat | \[O5\]\[O35\] |
| Orangutan | Anak yatim di pusat rehabilitasi butuh latihan sarang dan pengenalan pakan | Keterampilan ini di alam dipelajari dari induk \[O28\]\[O34\] |
| Bekantan | Wajah bayi biru, lalu abu-abu, lalu krem sebagai penanda umur | \[B3\]\[B4\], data penangkaran |
| Bekantan | Betina lain sesekali menggendong bayi (animasi saja, tanpa angka) | \[B3\]\[B18\] |
| Bekantan | Jantan muda pindah ke kelompok jantan tanpa umur pasti; musim dan interval kelahiran tidak dijadikan aturan | \[B3\]\[B18\]; data musim dan interval lemah |

Pengecualian yang disengaja untuk Stage A: perilaku berenang dan menyeberang sungai bekantan, event paceklik atau musim buah, long call orangutan, dan seluruh hubungan induk-anak, karena masing-masing menambah sistem baru.

## Referensi ilmiah

Semua sumber dibuka langsung dan diakses 10 Desember 2026. Halaman IUCN Red List untuk kedua spesies gagal dibuka (galat situs dan HTTP 403).

**Orangutan Kalimantan**

- \[O1\] Banes, Galdikas & Vigilant (2016). [Reintroduction of confiscated and displaced mammals risks outbreeding and introgression](https://pmc.ncbi.nlm.nih.gov/articles/PMC4766574/). *Scientific Reports* 6:22026.
- \[O2\] Wich dkk. (2008). [Distribution and conservation status of the orang-utan on Borneo and Sumatra](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/B42B98D9C564B54EF7EDC2D140818BA4/S003060530800197Xa.pdf/distribution-and-conservation-status-of-the-orang-utan-pongo-spp-on-borneo-and-sumatra-how-many-remain.pdf). *Oryx* 42(3).
- \[O3\] WWF-US. [Bornean Orangutan](https://www.worldwildlife.org/species/bornean-orangutan).
- \[O4\] Species on the Brink. [Bornean Orangutan](https://speciesonthebrink.org/species/bornean-orangutan/) (ringkasan sekunder).
- \[O5\] Strobel (2013). *[Pongo pygmaeus](https://animaldiversity.org/accounts/Pongo_pygmaeus/)*. Animal Diversity Web.
- \[O6\] Russon dkk. (2009). [Geographic variation in orangutan diets](https://www.yorku.ca/arusson/Papers/09-Wich-Russon-diet.pdf). Oxford University Press.
- \[O7\] Ancrenaz dkk. (2014). [Coming down from the trees](https://pmc.ncbi.nlm.nih.gov/articles/PMC3923384/). *Scientific Reports* 4:4024.
- \[O9\] Pandong dkk. (2018). [Population estimates of Bornean orang-utans in Batang Ai–Lanjak-Entimau](https://pmc.ncbi.nlm.nih.gov/articles/PMC6199283). *Scientific Reports* 8:15672.
- \[O10\] Kanamori dkk. (2010). [Feeding ecology of Bornean orangutan in Danum Valley](https://www.jstage.jst.go.jp/article/primate/26/0/26_0_793/_article). Abstrak konferensi.
- \[O11\] Morrogh-Bernard (2009). [Orang-utan behavioural ecology in the Sabangau peat-swamp forest](https://www.borneonaturefoundation.org/wp-content/uploads/2016/02/Helen-C.-Morrogh-Bernard-2009-Orang-utan-Behavioural-Ecology-in-the-Sabangau-Peat-Swamp-Forest-Borneo-PhD.pdf). Tesis PhD, Cambridge.
- \[O12\] Vogel dkk. (2012). [Bornean orangutans on the brink of protein bankruptcy](https://pmc.ncbi.nlm.nih.gov/articles/PMC3367743). *Biology Letters* 8(3).
- \[O14\] Dunkel dkk. (2013). [Variation in developmental arrest among male orangutans](https://pmc.ncbi.nlm.nih.gov/articles/PMC3607856). *Frontiers in Zoology* 10:12.
- \[O16\] Wartmann, Purves & van Schaik (2010). [Modelling ranging behaviour of female orang-utans in Tuanan](https://doc.rero.ch/record/320948/files/10329_2009_Article_186.pdf). *Primates* 51.
- \[O17\] van Noordwijk dkk. (2023). [Reproductive success of Bornean orangutan males](https://link.springer.com/article/10.1007/s00265-023-03407-6). *Behav Ecol Sociobiol* 77:134.
- \[O18\] Spillmann dkk. (2010). [Acoustic properties of long calls given by flanged male orang-utans](https://research-portal.st-andrews.ac.uk/en/publications/acoustic-properties-of-long-calls-given-by-flanged-male-orang-uta/). *Ethology* 116(5) (abstrak).
- \[O19\] van Noordwijk dkk. (2018). [The slow ape](https://par.nsf.gov/servlets/purl/10110379). *Journal of Human Evolution* 125.
- \[O20\] Smith dkk. (2017). [Cyclical nursing patterns in wild orangutans](https://pmc.ncbi.nlm.nih.gov/articles/PMC5435413). *Science Advances* 3(5).
- \[O23\] Niningsih dkk. (2021). [Nesting behavioral adaptations of orangutan in coal mining area in East Kalimantan](https://core.ac.uk/download/479013486.pdf). *Jurnal Belantara* 4(2).
- \[O26\] WWF-UK. [Orangutans](https://www.wwf.org.uk/learn/wildlife/orangutans) (mengutip IUCN Red List 2024).
- \[O27\] San Diego Zoo Wildlife Alliance Library. [Orangutans Fact Sheet: Population & Conservation Status](https://ielc.libguides.com/sdzg/factsheets/orangutans/population).
- \[O28\] Schuppli dkk. (2016). [Development of foraging skills in two orangutan populations](https://pmc.ncbi.nlm.nih.gov/articles/PMC5041519). *Frontiers in Zoology*.
- \[O29\] Permana dkk. (2024). [The ontogeny of nest-building behaviour in Sumatran orang-utans](https://researchonline.ljmu.ac.uk/22927/1/1-s2.0-S0003347224000708-main.pdf). *Animal Behaviour* 211 (data orangutan Sumatera).
- \[O30\] Preuschoft dkk. (2021). [Learning to Be an Orangutan: Implications of Life History for Orangutan Rehabilitation](https://pmc.ncbi.nlm.nih.gov/articles/PMC8001071). *Animals* 11:767.
- \[O31\] Mendonça dkk. (2017). [Development and behavior of wild infant-juvenile East Bornean orangutans in Danum Valley](https://core.ac.uk/download/154907844.pdf). *Primates* (abstrak).
- \[O32\] van Noordwijk dkk. (2012). [Female philopatry and its social benefits among Bornean orangutans](https://doc.rero.ch/record/309671/files/265_2012_Article_1330.pdf). *Behav Ecol Sociobiol* 66.
- \[O33\] Schuppli dkk. (2021). [The development and maintenance of sex differences in dietary breadth and complexity in Bornean orangutans](https://link.springer.com/article/10.1007/s00265-021-03014-3). *Behav Ecol Sociobiol* 75:81.
- \[O34\] Jaeggi dkk. (2010). [Social learning of diet and foraging skills by wild immature Bornean orangutans](https://www.ncbi.nlm.nih.gov/pubmed/19790189). *Am J Primatol* (abstrak).
- \[O35\] Scott, Knott & Susanto (2019). [Are male orangutans a threat to infants?](https://open.bu.edu/bitstreams/e0cd81e5-875d-4a74-b174-4091d6f79fd8/download). *Int J Primatol* 40.

**Bekantan**

- \[B1\] Bernard dkk. (2025). [Population and habitat of proboscis monkeys in northwest Sabah](https://link.springer.com/article/10.1007/s10764-025-00511-4). *Int J Primatol*.
- \[B2\] Mittermeier, Rylands & Wilson (eds.) (2013). *[Handbook of the Mammals of the World](https://zenodo.org/records/6863434)* [Vol. 3: Proboscis Monkey](https://zenodo.org/records/6863434).
- \[B3\] Gron (2009). [Primate Factsheet: Proboscis monkey](https://primate.wisc.edu/primate-info-net/pin-factsheets/pin-factsheet-proboscis-monkey/). Primate Info Net, UW–Madison.
- \[B4\] Woltanski (2004). *[Nasalis larvatus](https://animaldiversity.org/accounts/Nasalis_larvatus/)*. Animal Diversity Web.
- \[B5\] Lussier (2023). [Proboscis Monkey](https://neprimateconservancy.org/proboscis-monkey/). New England Primate Conservancy.
- \[B6\] Bennett (1988). [Proboscis monkeys and their swamp forests in Sarawak](https://cambridge.org/core/services/aop-cambridge-core/content/view/ABF37134567524C951D32CEEB20885D4/S0030605300027526a.pdf/proboscis-monkeys-and-their-swamp-forests-in-sarawak.pdf). *Oryx* 22(2).
- \[B7\] ESABII. [Threatened Mammal Database:](https://www.esabii.biodic.go.jp/database/mammal/primates/nasalis_larvatus.html) *[Nasalis larvatus](https://www.esabii.biodic.go.jp/database/mammal/primates/nasalis_larvatus.html)*.
- \[B8\] Matsuda (2008). [Feeding and Ranging Behaviors of Proboscis Monkey in Sabah](https://eprints.lib.hokudai.ac.jp/dspace/handle/2115/34633). Disertasi, Hokkaido University.
- \[B9\] Matsuda dkk. (2013). [Leaf selection by two Bornean colobine monkeys](https://pmc.ncbi.nlm.nih.gov/articles/PMC3660720/). *Scientific Reports* 3:1873.
- \[B11\] Matsuda dkk. (2011). [Regurgitation and remastication in the foregut-fermenting proboscis monkey](https://repository.kulib.kyoto-u.ac.jp/server/api/core/bitstreams/841db67d-37bf-4fcb-b2d7-0a53b6028f20/content). *Biology Letters* 7(5).
- \[B13\] Matsuda dkk. (2014). [Daily feeding rhythm in proboscis monkeys](https://eprints.ums.edu.my/id/eprint/9378/1/Daily_feeding_rhythm_in_proboscis_monkeys.pdf). *Primates*.
- \[B14\] Matsuda dkk. (2008). [Selection of river crossing location and sleeping site by proboscis monkeys](https://bvbvf1.bib-bvb.de/vufind/PrimoRecord/cdi_proquest_miscellaneous_69621587). *Am J Primatol* 70(11).
- \[B18\] Matsuda dkk. (2024). [The multilevel society of proboscis monkeys](https://orca.cardiff.ac.uk/164880/8/s00265-023-03419-2.pdf). *Behav Ecol Sociobiol* 78:5.
- \[B19\] Yeager (1995). [Intraspecific variation in social systems of the proboscis monkey](https://link.springer.com/article/10.1007/BF02382878). *Primates* 36(4).
- \[B22\] Matsuda, Tuuga & Bernard (2010). [Riverine refuging by proboscis monkeys](https://eprints.ums.edu.my/id/eprint/1281/1/Riverine_refuging_by_proboscis_monkeys.pdf). *Mammalian Biology*.
- \[B23\] Thiry dkk. (2016). [Use and selection of sleeping sites by proboscis monkeys along the Kinabatangan](https://orca.cardiff.ac.uk/95775/1/Thiry_etal_FoliaPrimatol_2016%20%281%29.pdf). *Folia Primatol* 87(3).
- \[B24\] Bernard dkk. (2011). [Characteristics of night sleeping trees of proboscis monkeys](https://eprints.ums.edu.my/id/eprint/1447/1/Characteristics_of_night_sleeping_trees_of_Proboscis_monkeys.pdf). *Int J Primatol* 32(1).
- \[B25\] Benirschke (©2002). [Comparative Placentation: Proboscis monkey](https://placentation.ucsd.edu/prob.htm). UCSD.
- \[B26\] Gorzitze (1996). [Birth-related behaviors in wild proboscis monkeys](https://link.springer.com/article/10.1007/BF02382922). *Primates* 37 (abstrak).
- \[B27\] Murai dkk. (2007). [Female transfer between one-male groups of proboscis monkey](https://eprints.ums.edu.my/1190/1/Female_transfer_between_one-male_groups_of_proboscis_monkey_%28Nasalis_larvatus%29.pdf). *Primates* 48 (abstrak)

## Changelog

| Tanggal | Versi | Bagian | Perubahan | Alasan |
| --- | --- | --- | --- | --- |
| 2026-12-10 | 0.3.2 | Header, cakupan populasi, usulan simplifikasi | Status UNDER_REVIEW selama PR #5 terbuka (status isi tetap PROPOSED). Persetujuan aturan POPULATION_SPECIFIC dan keputusan simplifikasi diarahkan ke ChatGPT sesuai DR-011. Tidak ada fakta, label, atau usulan yang berubah | Review Product Director pada PR #5 |
| 2026-12-10 | 0.3.1 | Header | Diekspor dari artifact v0.3 ke repo: tabel header dan catatan ekspor ditambahkan; byline dihapus; butir referensi B27 yang terindentasi diratakan. Tidak ada fakta, label, atau usulan yang berubah | Fase 2, instruksi ChatGPT (DR-011) |
| 10 Des 2026 | v0.3 | Pembuka | Catatan generalisasi ditambahkan di bawah daftar label | Review PO dan ChatGPT |
| 10 Des 2026 | v0.3 | Cakupan populasi dan batas generalisasi | Bagian baru: aturan pemakaian data satu populasi dan daftar 16 data yang cakupannya terbatas | Review PO dan ChatGPT |
| 10 Des 2026 | v0.3 | Seluruh dokumen | Pemisahan FAKTA, RESEARCH NEEDED, dan SIMPLIFIKASI dipertahankan; tidak ada fakta yang diubah | Permintaan review |
| 10 Des 2026 | v0.2 | Seluruh dokumen | Dipisah dari tab C di Decision Pack v0.1 menjadi dokumen sendiri, dengan profil lengkap dan interaksi induk dan anak | Review putaran 2 |
