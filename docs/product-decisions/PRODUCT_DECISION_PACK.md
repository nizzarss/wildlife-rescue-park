# Product Decision Pack — Wildlife Rescue Park

| Field | Isi |
|---|---|
| Dokumen | `docs/product-decisions/PRODUCT_DECISION_PACK.md` |
| Versi | 0.3.2 |
| Status | UNDER_REVIEW selama PR #5 terbuka (DR-012); status isi tetap PROPOSED |
| Tanggal | 2026-12-10 |
| Penanggung jawab | Claude Idea Manager dan Claude Idea Analyst |
| Persetujuan | Belum ada. Direview ChatGPT sebagai Product Director (DR-011) di PR #5 |
| Terkait | OD-02, OD-05, OD-06, OD-09, OD-10 ([03 §12](../project-bible/03_INITIAL_PRODUCT_BASELINE.md)); [Stage A Feature Registry](STAGE_A_FEATURE_REGISTRY.md); [Technical Discovery Report](../../reports/discovery/TECHNICAL_DISCOVERY_REPORT.md); [Biological Research Report](../research/BIOLOGICAL_RESEARCH_REPORT.md) |

> **Catatan ekspor (0.3.1):** dokumen ini diekspor dari artifact Claude v0.3 (10 Des 2026) ke repo pada Fase 2. Isinya tidak diubah, kecuali: judul diseragamkan, tabel header dan baris changelog ditambahkan, byline artifact dihapus, rujukan path disesuaikan ke `docs/project-bible/`, dan catatan struktur repo di OD-09 diperbarui setelah Fase 1. Singkatan `00`–`05 §x` merujuk ke file Project Bible di [`docs/project-bible/`](../project-bible/README.md).

Belum ada keputusan yang diambil. Seluruh isi dokumen ini adalah **REKOMENDASI** tim agent Claude; kelima keputusan (OD-02, OD-05, OD-06, OD-09, OD-10) tetap berstatus terbuka (03 §12) sampai ChatGPT sebagai Product Director memutuskannya (DR-011) dan decision log diperbarui. Bagian yang menyangkut kepemilikan atau biaya, yaitu pemilik experience dan produsen aset di OD-10, tetap diputuskan Project Owner.

**Versi 0.3 (10 Des 2026):** direvisi setelah evaluasi Project Owner dan ChatGPT. Rekomendasi OD-02 dan OD-06 diperjelas, rekomendasi OD-09 dan OD-10 dipertahankan (OD-10 mendapat catatan wajib soal pemilik experience), dan OD-05 ditambahkan. Semua perubahan tercatat di bagian Changelog di akhir dokumen.

| Keputusan | Rekomendasi tim | Perlu diputuskan sebelum | Yang bisa mengubah rekomendasi |
| --- | --- | --- | --- |
| OD-02 Model dunia pemain | Opsi C: di Stage A satu pemilik suaka per server, persistensi per ownerId, tanpa kunjungan pemain; arah jangka panjang Hub + Private Sanctuary Instance | Spesifikasi TECH-002 dan BUILD-001 (Stage A); arsitektur hub sebelum spesifikasi Stage B | Hasil spike persistensi DISC-D6 dan spike teleport ke instance pribadi |
| OD-05 Cara mendapatkan satwa (Stage A) | Opsi D: Stage A memakai transfer dari pusat rehabilitasi; RESCUE-001 (satu misi penyelamatan bernaskah) hanya bila ChatGPT memasukkan penyelamatan ke Stage A | Spesifikasi alur awal Stage A dan keputusan RESCUE-001 | Playtest: apakah pemain memahami asal satwa tanpa misi; prioritas produk dari ChatGPT untuk identitas "rescue" |
| OD-09 Workflow teknis | Rojo *partially managed (dipertahankan)*: kode dan data di GitHub, terrain dan model di place | Coding Stage A dimulai | PO menilai Rojo terlalu berat; cadangannya Script Sync |
| OD-06 Model penempatan | Hybrid: socket untuk jalur, boardwalk, jembatan, dan dermaga; penempatan di permukaan alami untuk pohon, batu, dan vegetasi; soft-grid hanya untuk validasi internal | Spike DISC-D3 dan spesifikasi BUILD-001 | Hasil uji UX sentuh dan uji visual bahwa vegetasi tidak tampak berpola grid |
| OD-10 Pipeline rig dan animasi | Bertahap (dipertahankan): rig placeholder Motor6D untuk spike; standar final dipilih setelah uji Motor6D vs skinned mesh. Pemilik experience diputuskan sebelum produksi final animasi dan publikasi aset | Produksi final ANIM-001 dan ANIM-002 serta publikasi aset | Hasil MicroProfiler dan siapa yang memproduksi aset |

**Cara membaca tabel perbandingan:** setiap keputusan dibandingkan pada tujuh kriteria yang sama, lalu ditutup dengan rekomendasi. "Biaya implementasi" adalah perkiraan relatif (rendah, sedang, tinggi) beserta pekerjaan yang menjadi penyebab biayanya, bukan estimasi jadwal. Kode OD-xx merujuk ke nomor open decision di [`docs/project-bible/03_INITIAL_PRODUCT_BASELINE.md`](../project-bible/03_INITIAL_PRODUCT_BASELINE.md) §12. Singkatan seperti 00 §5 atau 03 §10 merujuk ke file `docs/project-bible/00_…md` sampai `docs/project-bible/05_…md`.

## OD-02: Model dunia pemain

Pertanyaannya: apakah setiap suaka hidup di server bersama sebagai plot, atau di instance pribadi milik pemiliknya?

| Kriteria | A. Server bersama + plot per pemain | B. Instance pribadi + hub | C. Bertahap: satu pemilik per server di Stage A, lalu Hub + Private Sanctuary Instance |
| --- | --- | --- | --- |
| Cara kerja | Beberapa pemain berbagi satu server; tiap pemain mendapat plot (pola tycoon) | Tiap pemilik punya reserved server berbasis GUID; pemain bertemu di hub lalu teleport | Stage A: ukuran server 1 pemain, jadi satu server = satu pemilik suaka; data dimuat dari ownerId; tidak ada kunjungan. Jangka panjang: pemain bertemu di hub lalu teleport ke Private Sanctuary Instance milik pemilik |
| Kelebihan | Sosial langsung; teman bisa ikut masuk; server terasa ramai | Tiap suaka bisa berupa peta hutan-sungai penuh; hanya satu penulis data per suaka | Stage A paling sederhana dan ringan; format data dan ownerId dipakai ulang oleh instance pribadi, jadi kerja Stage A tidak dibuang |
| Kekurangan | Ukuran plot dibatasi peta; jumlah plot = slot server | Teleport dan server satu orang terasa sepi; tombol Join teman ke reserved server jatuh ke root place **\[balasan staf DevForum, bisa berubah\]** | Pillar F dan janji kunjungan (00 §2 no. 7) belum teruji di Stage A; teman yang mencoba Join ditolak karena server penuh |
| Risiko | Server berat di mobile karena banyak suaka dan satwa dimuat sekaligus; plot pemain lain bisa "bocor" ke rute pemain | Kunjungan saat pemilik offline butuh aturan baca-saja; direktori server aktif bisa tidak sinkron; Pillar F (sosial) terasa lemah bila hub sepi | Kode Stage A menganggap "pemain pertama = pemilik" di banyak tempat sehingga harus dibongkar saat hub masuk; dua perangkat dengan akun sama membuka dua server |
| Biaya implementasi | Sedang: sistem plot, alokasi slot, pembatas antarplot | Tinggi: teleport, direktori di MemoryStore, UI undangan, aturan kunjungan | Rendah untuk Stage A: pemuat suaka per ownerId dan session lock; sedang saat migrasi (teleport, direktori instance, aturan kunjungan) |
| Dampak mobile | Paling berat: memori menampung banyak suaka sekaligus | Paling ringan: hanya satu suaka dimuat | Sama dengan B: satu suaka dan satu pemain per server |
| Multiplayer dan persistensi | Pemilik dan pengunjung di server yang sama; tiap plot ditulis server itu | Server pemilik memegang data; pengunjung tidak menulis ke profil pemilik | Satu penulis data per suaka sejak Stage A; satu key per ownerId; posisi elemen relatif terhadap zona, sama untuk Stage A dan instance pribadi |

Fakta platform: reserved server kini dibuat dengan GUID lewat `TeleportOptions.ReservedServerId`, sedangkan `ReserveServerAsync` lama hanya dipertahankan untuk kompatibilitas ([Teleport to private servers](https://create.roblox.com/docs/projects/teleport-private-servers)). Batas 200 pemain per server berasal dari pengumuman 2023 **\[CEK\]** ([DevForum 2023](https://devforum.roblox.com/t/experience-join-improvements-server-size-join-queues-and-social-slots-reservations/2294621)).

**REKOMENDASI tim: opsi C untuk Stage A, dengan arah jangka panjang Hub + Private Sanctuary Instance.** Alasannya: Stage A tidak mensyaratkan multiplayer (03 §10), mobile adalah platform prioritas (00 §3), dan satu pemilik per server memberi satu penulis data per suaka sejak awal. Janji kunjungan (00 §2 no. 7) dan Pillar F dipegang lewat arah jangka panjang, bukan di Stage A. Rincian ini juga menyentuh OD-07 (kapasitas server dan model persistensi), yang tetap terbuka.

**Rincian opsi C untuk Stage A (usulan, menunggu keputusan ChatGPT sesuai DR-011):**

- **Satu pemilik suaka per server.** Ukuran server place Stage A diatur 1 pemain lewat pengaturan place di Creator Hub. Server tetap menjaga aturan ini di kode: pemain pertama menjadi pemilik, dan pemain lain yang masuk saat uji Studio multi-klien tidak mendapat hak menulis. Komunitas melaporkan ukuran server di bawah 11 kadang gagal disimpan dari Studio, sementara developer lain memakai ukuran 1 tanpa masalah **\[komunitas, CEK di spike\]** ([DevForum](https://devforum.roblox.com/t/cannot-set-max-player-count-to-1/2535023)).
- **Persistensi berdasarkan ownerId.** ownerId adalah `Player.UserId` pemilik, ditentukan server dan tidak pernah diterima dari klien. Satu key per pemilik memuat layout zona dan catatan satwa, dengan `schemaVersion`.
- **Session lock wajib.** Akun yang sama bisa membuka dua server dari dua perangkat, dan hanya satu yang boleh menulis (TECH-002 kriteria 3).
- **Tanpa kunjungan pemain.** Tidak ada undangan, mode baca-saja, atau teleport ke suaka orang lain di Stage A. Akibatnya, kriteria multiplayer kano (EXP-003 kriteria 4) dipindah ke catatan Stage B di registry v0.3.

**Arah jangka panjang: Hub + Private Sanctuary Instance (bukan untuk Stage A):**

- **Hub** adalah place sosial tempat pemain bertemu. **Private Sanctuary Instance** adalah reserved server per pemilik, dibuat dengan `TeleportOptions.ReservedServerId`.
- Pemetaan instance ke ownerId disimpan server di DataStore atau MemoryStore saat instance dibuat. TeleportData tidak dipakai untuk menentukan pemilik, karena dokumentasi Roblox menyebut data itu terlihat oleh klien dan tidak terenkripsi ([Teleport between places](https://create.roblox.com/docs/projects/teleport)).
- Pengunjung hanya membaca; profil pemilik hanya ditulis server instance pemilik. Aturan kunjungan saat pemilik offline diputuskan saat spesifikasi Stage B.
- Persiapan di Stage A agar migrasi murah: modul pemuat suaka menerima ownerId sebagai parameter, bukan mencari "pemain pertama" di banyak tempat, dan posisi elemen disimpan relatif terhadap zona.

## OD-09: Workflow teknis

Pertanyaannya: di mana kode tinggal, dan bagaimana kode dari tim agent masuk ke Studio dengan aman? Fakta yang tidak bergantung pilihan: terrain, part CSG, dan model kompleks selalu tinggal di place file ([Rojo: Sync Details](https://rojo.space/docs/v7/sync-details/)).

| Kriteria | A. Native Studio (Team Create, Script Sync opsional) | B. Rojo partially managed | C. Rojo fully managed |
| --- | --- | --- | --- |
| Cara kerja | Semua kerja di Studio; riwayat versi bawaan place | Kode dan data teks di GitHub; terrain, peta, dan model di place | Seluruh instance dikelola dari repo, tanpa Team Create |
| Kelebihan | Paling sederhana; tanpa alat tambahan | Kode dari agent bisa direview lewat diff dan pull request; Project Bible dan kode di satu repo; dianjurkan dokumentasi Roblox untuk tim yang memakai Git | Setiap perubahan, termasuk model, bisa direview |
| Kekurangan | Tidak ada review lewat Git; Script Sync tidak membawa atribut dan tag, dan Git bukan sumber kebenarannya | Script terkelola tidak boleh diedit di Studio karena tertimpa sinkronisasi berikutnya; konten Studio hanya punya riwayat versi place | Butuh alat merge, Git LFS, dan CI |
| Risiko | Kode agent masuk Studio tanpa jejak review; konflik edit saat kolaborasi | Agent atau PO mengedit script di Studio lalu hilang saat sinkronisasi; Rojo bukan produk resmi Roblox | Beban perawatan pipeline melebihi kapasitas tim kecil |
| Biaya implementasi | Rendah | Sedang: setup Rojo, aturan folder, prosedur sinkronisasi, satu kali latihan | Tinggi: tooling merge dan CI |
| Dampak mobile | Tidak langsung | Tidak langsung; data konfigurasi yang rapi memudahkan pengaturan kualitas per perangkat | Tidak langsung |
| Multiplayer dan persistensi | Tidak langsung; kode persistensi tidak melewati review | Kode persistensi dan validasi server direview sebelum masuk, mengurangi risiko bug kehilangan data | Sama dengan B |

Sumber: [Compare file-based workflows](https://create.roblox.com/docs/projects/file-based-workflows), [Partially managed](https://create.roblox.com/docs/projects/rojo/partially-managed), [Fully managed](https://create.roblox.com/docs/projects/rojo/fully-managed), [Script Sync](https://create.roblox.com/docs/scripting/sync).

**REKOMENDASI tim: opsi B, Rojo partially managed, dengan versi alat dikunci.** Alasannya: tim agent menulis kode di GitHub dan protokol mewajibkan perubahan yang bisa direview (02 §2 Stage 7); terrain dan model memang tidak bisa pindah ke repo apa pun pilihannya; dan Project Owner sudah pernah memakai Rojo bersama Roblox Studio di proyek Roblox lain. Aturan kerja yang diusulkan: agent hanya mengubah kode di repo, sedangkan akses agent ke Studio dipakai untuk inspeksi, playtest, dan konten non-script. Cadangan bila Rojo terasa terlalu berat: Script Sync, dengan risiko atribut dan tag yang tidak ikut tersinkron.

**Catatan v0.3 (diperbarui di 0.3.1):** rekomendasi OD-09 dipertahankan. Struktur repo sejak Fase 1 (PR #2): `README.md` navigasi di root, Project Bible di `docs/project-bible/`, dokumen kerja di `docs/` dan `reports/` sesuai [`docs/PROJECT_DOCUMENTATION_WORKFLOW.md`](../PROJECT_DOCUMENTATION_WORKFLOW.md). Usulan tim untuk kode, belum diputuskan: `default.project.json` di root dan kode di `src/Server`, `src/Client`, dan `src/Shared`, sehingga dokumen dan kode tinggal di satu repo. Temuan v0.3 bahwa repo pada commit `a40c0bb` masih menaruh Project Bible di `Wildlife_Rescue_Park_Project_Bible_v1.0/` sudah diselesaikan di Fase 1; rinciannya ada di [Technical Discovery Report](../../reports/discovery/TECHNICAL_DISCOVERY_REPORT.md) bagian D1.

## OD-06: Model penempatan bangunan

Pertanyaannya: bagaimana pemain meletakkan elemen habitat, dan bagaimana server memvalidasinya? Dokumentasi resmi Roblox tidak punya panduan khusus sistem penempatan, jadi pola di bawah berasal dari API dasar dan praktik komunitas.

| Kriteria | A. Grid lokal per zona | B. Snap socket | C. Penempatan bebas | D. Hybrid: socket + permukaan alami |
| --- | --- | --- | --- | --- |
| Cara kerja | Elemen menempati sel grid relatif terhadap zona, dengan rotasi bertahap | Elemen menempel ke titik sambung yang sudah ditentukan | Elemen diletakkan di titik mana pun hasil raycast ke permukaan | Socket untuk jalur, boardwalk, jembatan, dermaga; penempatan di permukaan alami (raycast ke terrain) untuk pohon, batu, vegetasi; soft-grid hanya dipakai server untuk validasi |
| Kelebihan | Validasi cukup dengan tabel okupansi sel; data ringkas; ramah layar sentuh | Struktur selalu tersambung rapi | Hasil paling alami | Struktur selalu tersambung rapi; vegetasi tampak alami tanpa pola kotak; validasi tetap murah lewat indeks spasial |
| Kekurangan | Hutan bisa terasa kaku dan berpola | Kaku untuk vegetasi; titik sambung harus didesain per aset | Presisi buruk di layar sentuh; validasi butuh query geometri | Dua jalur penempatan dan validasi harus dipelihara; penempatan alami butuh aturan lereng, air, dan jarak minimum |
| Risiko | Pemain menilai suaka terlihat "kotak-kotak", bertentangan dengan Pillar A | Katalog aset melambat karena tiap aset butuh socket | Exploit lewat posisi yang dimanipulasi; elemen tumpang tindih atau melayang | Pemain bingung kapan elemen menempel ke socket dan kapan bebas bila UI tidak jelas; vegetasi terlalu padat membebani mobile |
| Biaya implementasi | Rendah | Sedang: desain socket per aset | Tinggi: query geometri, penanganan lereng, UX sentuh khusus | Sedang |
| Dampak mobile | Baik: ketuk sel lalu konfirmasi | Baik | Paling sulit dipakai | Baik: ghost preview dan tombol konfirmasi; socket membantu presisi jari, vegetasi toleran terhadap ketukan yang kurang presisi |
| Multiplayer dan persistensi | Simpan ID elemen + sel + rotasi; murah divalidasi | Simpan ID elemen + ID socket | Simpan CFrame relatif zona; validasi lebih mahal | Simpan ID elemen + CFrame relatif zona (+ seed variasi untuk vegetasi); validasi diulang saat dimuat; tetap valid untuk pilihan OD-02 mana pun |

API yang relevan: raycast untuk menempel ke permukaan termasuk terrain ([Raycasting](https://create.roblox.com/docs/en-us/workspace/raycasting.md)); `GetPartBoundsInBox` untuk cek tabrakan cepat berbasis kotak dan `GetPartsInPart` untuk cek geometri penuh yang lebih mahal ([WorldRoot](https://create.roblox.com/docs/en-us/reference/engine/classes/WorldRoot.md)); `CFrame:ToObjectSpace` untuk posisi relatif zona ([CFrame](https://create.roblox.com/docs/en-us/reference/engine/datatypes/CFrame.md)); serta prinsip bahwa server memvalidasi setiap aksi dan membatasi frekuensi panggilan ([Security tactics](https://create.roblox.com/docs/en-us/scripting/security/security-tactics.md)).

**REKOMENDASI tim: opsi D, hybrid socket + permukaan alami.** Jenis elemen menentukan cara penempatannya (usulan field data `placementMode`: `socket` atau `surface`), dan UI memberi tanda berbeda untuk keduanya. Alasannya: jalur, boardwalk, jembatan, dan dermaga harus tersambung rapi, sedangkan hutan harus terlihat alami (Pillar A). Grid tidak lagi dipakai untuk vegetasi seperti di v0.2.

- **Socket placement (jalur, boardwalk, jembatan, dermaga).** Titik sambung berupa Attachment bernama di setiap aset struktur. Tipe socket menentukan pasangan yang sah, misalnya jalur ke jalur atau boardwalk ke dermaga. Server memeriksa bahwa socket ada, belum terpakai, dan tipenya cocok. Dermaga hanya bisa dipasang di socket tepi air yang disediakan zona.
- **Natural surface placement (pohon, batu, vegetasi).** Posisi diambil dari raycast ke terrain atau permukaan part; hasil raycast memberi normal dan material permukaan ([Raycasting](https://create.roblox.com/docs/en-us/workspace/raycasting.md)). Pohon dan semak tetap tegak, sedangkan batu boleh mengikuti kemiringan permukaan dalam batas tertentu. Server menolak penempatan di material air dan di lereng di atas batas \[draf\]. Setiap kelas elemen punya jarak minimum agar tidak tumpang tindih. Rotasi yaw dan sedikit variasi skala diberikan otomatis, dan seed-nya disimpan supaya hasil muat ulang identik.
- **Soft-grid atau validasi spasial internal.** Server membagi zona menjadi sel indeks spasial untuk mencari tetangga dan okupansi dengan cepat. Posisi elemen tidak dibulatkan ke pusat sel, dan sel tidak pernah ditampilkan untuk vegetasi. Query presisi (`GetPartBoundsInRadius` atau `GetPartBoundsInBox`) hanya dijalankan untuk kandidat di sel sekitarnya ([WorldRoot](https://create.roblox.com/docs/en-us/reference/engine/classes/WorldRoot.md)).
- **Menghindari kesan grid pada vegetasi.** Tidak ada overlay grid saat menanam vegetasi; yaw acak dan variasi skala selalu aktif; jarak minimum dipakai sebagai batas bawah, bukan jarak tetap. Kesan visual diuji di BUILD-001: tiga penguji menilai tangkapan layar zona penuh vegetasi \[draf\].
- **Validasi server untuk kedua mode.** Klien hanya mengirim niat; server memeriksa kepemilikan zona, batas zona, tabrakan, dan aturan mode, serta membatasi frekuensi permintaan ([Security tactics](https://create.roblox.com/docs/en-us/scripting/security/security-tactics.md)). Di mobile tetap memakai ghost preview dan tombol konfirmasi.

## OD-10: Pipeline rig dan animasi

Pertanyaannya: bagaimana model dan animasi orangutan dan bekantan diproduksi agar terlihat hidup tanpa membebani mobile?

| Kriteria | A. Rig Motor6D tersegmen + Animation Editor | B. Skinned mesh dari Blender | C. Bertahap: placeholder Motor6D sekarang, standar final setelah spike |
| --- | --- | --- | --- |
| Cara kerja | Model dipotong per bagian tubuh, disambung Motor6D, dianimasikan di Animation Editor Studio | Mesh berkulit dengan Bone dibuat dan dianimasikan di Blender, diimpor lewat Import 3D (Rig Type Custom) | Spike DISC-D4/D5 memakai rig Motor6D sederhana; rig final dipilih dari hasil uji A vs B |
| Kelebihan | Lebih murah diproduksi; dokumentasi IK lengkap | Tekuk tubuh organik, cocok untuk lengan panjang orangutan | Spike tidak tertahan keputusan rig; keputusan berbasis data |
| Kekurangan | Gerak bisa terlihat kaku seperti potongan | Butuh keahlian Blender; ada batas teknis impor | Ada pekerjaan placeholder yang dibuang |
| Risiko | Satwa terasa "robot", melemahkan Pillar B (perilaku hidup) | Mesh berkulit pada model tanpa Humanoid memicu cluster rebuild saat bergerak; laporan komunitas soal masalah rotasi rest-pose pada rig kustom saat impor | Keputusan final tertunda bila spike molor |
| Biaya implementasi | Sedang: modeling tersegmen + animasi di Studio | Tinggi: rigging, skinning, animasi di Blender, siklus impor | Rendah sekarang; biaya akhir mengikuti pilihan A atau B |
| Dampak mobile | Lebih ringan | Perlu diprofil; risiko biaya cluster rebuild | Diukur di spike |
| Multiplayer dan persistensi | State animasi tidak disimpan; replikasi mengikuti aturan Animator (DISC-D4) | Sama | Sama |

Batas teknis opsi B: maksimal 20.000 segitiga per mesh, maksimal 4 bone per vertex, satu track animasi per ekspor ([Modeling specifications](https://create.roblox.com/docs/art/modeling/specifications)). Importer animasi kini mendukung Rig Type Custom untuk karakter non-humanoid ([DevForum, Agustus 2026](https://devforum.roblox.com/t/animation-import-improvements/4775593)). Catatan performa skinned mesh ada di [Improve performance](https://create.roblox.com/docs/performance-optimization/improve).

**Fakta kepemilikan yang berlaku untuk semua opsi (dikoreksi di v0.3):** halaman resmi tentang transfer animasi masih menyebut animasi terkunci ke experience yang pemiliknya juga memiliki animasi itu, dan animasi harus dipublikasi ulang atas nama grup bila experience dipindah ke grup ([Transfer animations](https://create.roblox.com/docs/projects/transfer-animations)). Sejak 2025, animasi juga bisa dibagikan lewat sistem izin aset: pemilik memberi izin per animasi kepada experience lain lewat Creator Dashboard, asalkan experience itu bisa diedit oleh pemberi izin atau grupnya, dan izin yang sudah diberikan ke experience tidak bisa dicabut ([Asset privacy](https://create.roblox.com/docs/en-us/projects/assets/privacy); [DevForum: Sharing Animation Assets](https://devforum.roblox.com/t/sharing-animation-assets-with-connections-and-groups/3892540)). Ada laporan pengembang bahwa animasi dan audio milik grup tidak otomatis bisa dipakai di semua experience grup yang sama **\[komunitas\]** ([DevForum](https://devforum.roblox.com/t/group-animations-no-longer-automatically-accessible-across-group-experiences-causing-critical-production-failures/4079089)).

**Catatan wajib (v0.3): pemilik experience harus diputuskan sebelum produksi final animasi dan publikasi aset.** Alasannya:

1. Pemilik experience menentukan atas nama akun atau grup mana animasi, mesh, dan audio final diunggah.
2. Pemilik yang salah berarti mengunggah ulang semua aset atau memberi izin satu per satu, dan izin ke experience tidak bisa dicabut.
3. Spike boleh berjalan lebih dulu karena memakai rig placeholder dan place uji; yang tertahan hanya produksi final dan publikasi aset.

Keputusan ini tercatat di registry sebagai REG-Q7.

**REKOMENDASI tim: opsi C (dipertahankan).** Spike memakai rig Motor6D placeholder supaya DISC-D4 dan DISC-D5 bisa jalan sekarang, lalu satu spike khusus membandingkan Motor6D dan skinned mesh di MicroProfiler. IKControl (misalnya tangan menggenggam dahan) hanya dipakai untuk satwa dekat kamera, dan lokasi eksekusinya diputuskan setelah perilaku replikasinya terbukti. Faktor penentu yang belum diketahui: **siapa yang memproduksi model dan animasi**, karena kapasitas produksi bisa lebih menentukan daripada pilihan teknis.

## OD-05: Cara mendapatkan satwa untuk gameplay Stage A

Pertanyaannya: bagaimana orangutan dan bekantan masuk ke suaka pemain di Stage A? 03 §12 no. 5 menyebut empat kemungkinan: misi penyelamatan lapangan, transfer ke suaka, penemuan, atau kombinasi. Batas yang sudah disetujui: satwa langka dan hasil breeding tidak dijual untuk Robux, dan hadiah acak berbayar dihindari (00 §11, 01 §9, 03 §9); perdagangan satwa di luar lingkup prototipe (03 §11); game ini bukan game berburu atau simulator kedokteran hewan (00 §13). Daftar Stage A di 03 §10 tidak memuat sistem akuisisi satwa, jadi setiap opsi selain yang paling ringan menambah scope.

| Kriteria | A. Misi penyelamatan lapangan | B. Transfer dari pusat rehabilitasi | C. Penemuan di alam | D. Bertahap: B di Stage A, misi sebagai RESCUE-001 kondisional |
| --- | --- | --- | --- | --- |
| Cara kerja | Pemain menerima laporan satwa yang butuh pertolongan, pergi ke lokasi lewat jalan kaki atau kano, menjalankan interaksi penyelamatan, lalu satwa dibawa ke suaka | Satwa datang sebagai transfer dari pusat rehabilitasi fiktif dengan kartu cerita singkat (asal, kondisi, kebutuhan habitat); satwa diterima setelah habitat lolos cek kompatibilitas | Pemain mengamati satwa liar di peta; setelah tercatat di jurnal, satwa bergabung ke suaka | Transfer menjadi jalur utama Stage A. Satu misi bernaskah (RESCUE-001) ditambahkan hanya bila ChatGPT memasukkan penyelamatan ke Stage A |
| Kelebihan | Paling sesuai judul dan loop "Discover / Rescue" (00 §5); momen emosional kuat | Paling ringan; langsung menguji inti Stage A: habitat cocok, satwa ditempatkan, lalu diamati; pesan konservasinya jelas | Menyambung eksplorasi dengan jurnal observasi (EXP-004) | Stage A tetap kecil, tetapi identitas "rescue" bisa diuji tanpa sistem misi penuh |
| Kekurangan | Sistem baru: pemicu misi, lokasi, interaksi, dan pemindahan satwa | Fantasi penyelamatan belum teruji; bisa terasa seperti menerima paket | Satwa liar yang sehat masuk suaka bertentangan dengan pesan konservasi | Dua jalur akuisisi harus dirancang konsisten |
| Risiko | Tergelincir ke mekanik tangkap atau kejar yang bertentangan dengan 00 §13 | Pemain tidak memahami asal satwa sehingga loop terasa datar | Bertentangan dengan Pillar D; butuh AI satwa liar di luar zona | RESCUE-001 tumbuh menjadi sistem misi penuh (scope creep) |
| Biaya implementasi | Tinggi: alur misi, area, UI, simpanan status misi | Rendah: kartu transfer dan alur terima | Sedang sampai tinggi: AI di luar zona, aturan bergabung | Rendah untuk B; sedang bila RESCUE-001 diaktifkan |
| Dampak mobile | Sedang: area misi menambah peta yang di-stream dan UI interaksi | Paling ringan: hanya UI | Satwa tambahan di luar zona menambah beban AI dan animasi | Sama dengan B; RESCUE-001 memakai ulang rute jalan kaki atau kano yang sudah ada |
| Multiplayer dan persistensi | Status misi harus tersimpan bila misi terputus | Cukup penanda transfer sudah diterima dan animalId | Catatan penemuan dan status bergabung | Seperti B; RESCUE-001 cukup menyimpan status selesai atau belum per ownerId |

**REKOMENDASI tim: opsi D.** Stage A memakai transfer dari pusat rehabilitasi (B), karena daftar Stage A di 03 §10 tidak memuat sistem akuisisi dan B menguji inti slice dengan biaya terendah. RESCUE-001 disiapkan di registry sebagai draf kondisional: satu misi bernaskah yang memakai rute jalan kaki atau kano yang sudah ada, tanpa mekanik menangkap, mengejar, melukai, atau membeli satwa, dan satwa hanya bisa ditempatkan lewat validator kompatibilitas yang sama (HAB-003). Opsi C tidak direkomendasikan sebagai jalur akuisisi: penemuan tetap berguna untuk jurnal (EXP-004), tetapi satwa liar yang sehat tetap di alam. Membeli satwa dengan Robux tidak dijadikan opsi karena dilarang 01 §9 dan 03 §9.

Cerita transfer bisa memakai usulan SIMPLIFIKASI di Biological Research Report, misalnya orangutan muda yatim dari pusat rehabilitasi. Di Stage A ini hanya teks cerita, karena hubungan induk-anak dan latihan anak dikecualikan dari Stage A. Bila OD-05 memilih transfer, alur penerimaan satwa belum punya baris di registry; pertanyaannya dicatat sebagai REG-Q9.

## Pertanyaan untuk keputusan

Sesuai DR-011, ChatGPT sebagai Product Director memutuskan pertanyaan produk dan teknis; Project Owner memutuskan hal yang menyangkut kepemilikan, biaya, dan ketersediaan akses atau perangkat.

1. **Project Owner (kepemilikan):** Apakah experience WRP akan dipublikasi atas nama akun pribadi atau grup? Ini harus diputuskan sebelum produksi final animasi dan publikasi aset (OD-10, REG-Q7).
2. **Project Owner (biaya):** Siapa yang memproduksi model 3D dan animasi satwa (OD-10)? Tidak ada pengeluaran tanpa persetujuan Project Owner.
3. **ChatGPT:** Apakah rincian opsi C untuk Stage A disetujui: satu pemilik per server, persistensi per ownerId, tanpa kunjungan (OD-02)?
4. **ChatGPT:** Apakah Stage A memakai transfer sebagai cara mendapatkan satwa, dan apakah RESCUE-001 masuk Stage A (OD-05)?
5. **ChatGPT:** Apakah model hybrid socket + permukaan alami dipakai untuk spesifikasi BUILD-001 (OD-06)?
6. **Project Owner (ketersediaan perangkat):** Perangkat Android apa yang tersedia sebagai baseline uji mobile?

## Sumber

Semua sumber dirujuk langsung di setiap bagian dan diakses 10 Desember 2026. Sumber yang diberi label komunitas atau **\[CEK\]** perlu diverifikasi ulang sebelum dijadikan dasar spesifikasi.

## Changelog

| Tanggal | Versi | Bagian | Perubahan | Alasan |
| --- | --- | --- | --- | --- |
| 2026-12-10 | 0.3.2 | Header, pembuka, OD-02, OD-05, pertanyaan | Status UNDER_REVIEW selama PR #5 terbuka (status isi tetap PROPOSED). Rujukan keputusan rutin diarahkan ke ChatGPT sesuai DR-011; pertanyaan diberi label pengambil keputusan; kepemilikan, biaya, dan perangkat tetap di Project Owner. Tidak ada rekomendasi yang berubah | Review Product Director pada PR #5 |
| 2026-12-10 | 0.3.1 | Header, cara membaca, OD-09 | Diekspor dari artifact v0.3 ke repo: tabel header dan catatan ekspor ditambahkan; byline dihapus; rujukan `docs/0x_…md` menjadi `docs/project-bible/0x_…md`; catatan struktur repo di OD-09 diperbarui setelah Fase 1 dan memakai `src/Server`, `src/Client`, `src/Shared`. Tidak ada rekomendasi yang berubah | Fase 2, instruksi ChatGPT (DR-011) |
| 10 Des 2026 | v0.3 | OD-05 | Bagian baru: perbandingan empat opsi cara mendapatkan satwa dan rekomendasi opsi D | Permintaan review PO dan ChatGPT |
| 10 Des 2026 | v0.3 | OD-02 | Opsi C diperjelas: satu pemilik suaka per server, persistensi per ownerId, tanpa kunjungan, arah jangka panjang Hub + Private Sanctuary Instance; ditambah aturan ownerId dari server dan larangan memakai TeleportData untuk kepemilikan | Review PO dan ChatGPT |
| 10 Des 2026 | v0.3 | OD-06 | Opsi D diganti dari "grid + socket" menjadi "socket + permukaan alami"; grid tidak lagi dipakai untuk vegetasi, soft-grid hanya untuk validasi internal | Review: vegetasi tidak boleh tampak kaku seperti grid |
| 10 Des 2026 | v0.3 | OD-10 | Rekomendasi dipertahankan; catatan wajib pemilik experience ditambahkan; fakta kepemilikan animasi dikoreksi dengan sistem izin aset animasi sejak 2025 | Review PO dan verifikasi ulang dokumentasi Roblox |
| 10 Des 2026 | v0.3 | OD-09 | Rekomendasi dipertahankan; catatan struktur repo ditambahkan | Review: konsistensi referensi folder |
| 10 Des 2026 | v0.3 | Ringkasan dan cara membaca | Baris OD-05 ditambahkan; rujukan memakai `docs/` di root repo; jumlah kriteria dikoreksi dari delapan menjadi tujuh ditambah rekomendasi | Konsistensi |
| 10 Des 2026 | v0.3 | Pertanyaan untuk PO | Daftar diperbarui sesuai OD-02, OD-05, OD-06 | Mengikuti revisi |
| 10 Des 2026 | v0.2 | Seluruh dokumen | Dipisah dari tab B di Decision Pack v0.1 menjadi dokumen sendiri, dengan perbandingan lengkap per keputusan | Review putaran 2 |
