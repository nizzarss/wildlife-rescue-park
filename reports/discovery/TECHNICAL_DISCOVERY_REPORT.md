# Technical Discovery Report — Wildlife Rescue Park

| Field | Isi |
|---|---|
| Dokumen | `reports/discovery/TECHNICAL_DISCOVERY_REPORT.md` |
| Versi | 0.3.2 |
| Status | UNDER_REVIEW selama PR #5 terbuka (DR-012); status isi tetap PROPOSED |
| Tanggal | 2026-12-10 |
| Penanggung jawab | Claude Idea Analyst dan Claude Builder |
| Persetujuan | Belum ada. Direview ChatGPT sebagai Product Director (DR-011) di PR #5 |
| Terkait | DISC-D1 sampai DISC-D8; OD-02, OD-06, OD-09, OD-10; [Product Decision Pack](../../docs/product-decisions/PRODUCT_DECISION_PACK.md); [Stage A Feature Registry](../../docs/product-decisions/STAGE_A_FEATURE_REGISTRY.md); [Onboarding Report](../onboarding/ONBOARDING_REPORT.md) |

> **Catatan ekspor (0.3.1):** dokumen ini diekspor dari artifact Claude v0.3 (10 Des 2026) ke repo pada Fase 2. Isinya tidak diubah, kecuali: judul diseragamkan, tabel header dan baris changelog ditambahkan, byline artifact dihapus, tautan artifact privat di bagian D diganti path repo, dan tabel pemeriksaan folder di D1 diberi kolom status setelah Fase 1. Singkatan `00`–`05 §x` merujuk ke file Project Bible di [`docs/project-bible/`](../../docs/project-bible/README.md).

**Catatan versi v0.3 (10 Des 2026):** D1 ditambah hasil pemeriksaan referensi folder repo. D3, D4, D6, dan D7 diselaraskan dengan Product Decision Pack v0.3 (OD-02 opsi C, OD-06 hybrid socket + permukaan alami) dan Feature Registry v0.3 (kriteria replikasi ANIM-001/002 dan pemeriksaan ambang). Belum ada spike yang dijalankan, dan tidak ada temuan yang berstatus VERIFIED. Rinciannya di Changelog di akhir laporan.

Riset dokumentasi untuk D1–D8 sudah selesai, tapi **belum ada satu pun spike yang dijalankan di Roblox Studio**. Semua temuan berasal dari dokumentasi resmi Roblox, dokumentasi Rojo, dan sumber komunitas yang diberi label; tidak ada yang berstatus VERIFIED. Lima investigasi tidak bergantung pada open decision; spike-nya bisa dimulai setelah ChatGPT mengizinkan (DR-011) dan Project Owner menyediakan akses Roblox Studio.

| # | Investigasi | Status | Menunggu open decision untuk spike? | Langkah berikut |
| --- | --- | --- | --- | --- |
| D2 | Model konfigurasi data | Draf skema selesai | Tidak | Review skema oleh ChatGPT |
| D4 | AI satwa dan beban server | Riset selesai | Tidak | Spike arsitektur A vs B |
| D5 | Navigasi darat, arboreal, tepi sungai | Riset selesai | Tidak (pakai rig placeholder) | Spike navmesh dahan + graf kustom |
| D6 | Persistensi | Riset selesai | Tidak untuk serialisasi dan lock; #2 memengaruhi fitur kunjungan | Spike ukuran data dan session lock |
| D8 | Kano | Riset selesai | Tidak | Spike kano fisika vs kano berpemandu rute |
| D1 | Organisasi proyek | Riset selesai | Ya: #9 | Menunggu keputusan #9 |
| D3 | Validator penempatan | Alur dirancang | Ya: #6 | Menunggu keputusan #6 |
| D7 | Performa mobile | Riset selesai | Butuh daftar perangkat uji | Menunggu perangkat baseline dari PO |

Angka platform di laporan ini diperiksa per 10 Desember 2026. Angka yang sumbernya bertentangan atau mungkin usang diberi tanda **\[CEK\]**.

## D1. Organisasi proyek

**Temuan utama: terrain dan model kompleks selalu tinggal di place file, apa pun workflow yang dipilih.** Yang bisa dipindah ke repo hanya kode dan data berbasis teks.

- Rojo menyinkronkan folder, script, modul, file `.json`/`.toml` (menjadi modul berisi tabel), `.csv` (menjadi LocalizationTable), dan model `.rbxm`. Terrain, part CSG, dan `MeshId` tidak bisa disinkronkan secara langsung ([Rojo: Sync Details](https://rojo.space/docs/v7/sync-details/)).
- Dokumentasi resmi Roblox kini memuat panduan Rojo, sambil menyatakan Rojo tidak dikelola Roblox. Pola *partially managed* (kode di Git, model dan terrain di place) disebut cocok untuk sebagian besar tim yang memakai Git ([Roblox Docs: Rojo](https://create.roblox.com/docs/projects/rojo), [Compare file-based workflows](https://create.roblox.com/docs/projects/file-based-workflows)).
- `rojo syncback` (Rojo 7.7) adalah impor satu kali, bukan sinkronisasi dua arah berkelanjutan, dan tidak membawa Terrain ([Roblox Docs: Rojo Syncback](https://create.roblox.com/docs/projects/rojo/syncback)).
- Roblox punya **Script Sync** bawaan yang menyinkronkan script ke file `.luau` dua arah, tapi atribut dan tag tidak ikut, dan Git bukan sumber kebenarannya ([Roblox Docs: Script Sync](https://create.roblox.com/docs/scripting/sync)). Status beta-nya saat ini **\[CEK\]**.
- Integrasi Git bawaan di Studio tidak ditemukan. Fitur Branch and Merge untuk place diumumkan untuk awal 2027 ([DevForum: RDC26](https://devforum.roblox.com/t/rdc26-what-we-announced/4865880/1)).
- Roblox juga punya Studio MCP server bawaan yang memungkinkan agent AI membaca dan mengubah sesi Studio yang terbuka ([Roblox Docs: Studio MCP](https://create.roblox.com/docs/studio/mcp)). Di setup Rojo, edit script lewat jalur ini akan tertimpa sinkronisasi berikutnya, jadi perlu aturan kerja yang tegas.

**Implikasi untuk tim agent:** agent yang menulis kode di GitHub butuh jembatan yang deterministik dari repo ke Studio. Perbandingan opsi dan rekomendasi ada di Decision Pack, keputusan #9.

**Spike Studio (setelah #9 diputuskan):** pastikan terrain dan folder konten Studio tidak terhapus saat sinkronisasi; uji alur `git pull` → sinkronisasi → playtest.

**Pemeriksaan referensi folder (v0.3).** Struktur yang dipakai PO: `README.md` dan folder `docs/` di root repo. Hasil pemeriksaan repo `nizzarss/wildlife-rescue-park` pada commit `a40c0bb`, commit terbaru per 10 Des 2026. Kolom terakhir (ditambahkan di 0.3.1) mencatat statusnya setelah Fase 1 (PR #2, merge `04f4289`), yang memindahkan Project Bible ke `docs/project-bible/` dan menambah `README.md` navigasi di root:

| No | Lokasi | Temuan | Tindakan yang diusulkan | Status setelah Fase 1 (0.3.1) |
| --- | --- | --- | --- | --- |
| 1 | Struktur repo | `README.md` dan `docs/` masih berada di dalam folder `Wildlife_Rescue_Park_Project_Bible_v1.0/`, belum di root | Pindahkan isi folder itu ke root dalam satu commit `git mv`; tim bisa menyiapkan pull request-nya bila PO mengizinkan | Selesai di Fase 1: Project Bible dipindah ke `docs/project-bible/` dengan `git mv`; folder lama hanya berisi penunjuk |
| 2 | `README.md` baris 39 | Menyarankan paket ditaruh di `/docs/project-bible/`, tidak sesuai dengan `docs/` di root | Perbarui kalimat itu; ini perubahan Project Bible dan butuh persetujuan PO | Bukan lagi temuan: struktur target memakai `docs/project-bible/`, dan baris itu kini menyebut lokasi tersebut |
| 3 | `README.md` baris 35 | Menulis `04_DECISION_LOG.md` tanpa `docs/`, padahal baris 17–22 memakai `docs/` | Ganti menjadi `docs/04_DECISION_LOG.md`; butuh persetujuan PO | Tidak perlu diubah: README Project Bible kini di `docs/project-bible/`, jadi rujukan relatif `04_DECISION_LOG.md` benar |
| 4 | `README.md` baris 15; `docs/05_FIRST_HANDOFF_TO_CLAUDE.md` baris 3 | Menyebut "this folder" dan "this Project Bible folder", yang mengandaikan paket folder terpisah | Opsional: sesuaikan setelah pemindahan | Selesai di Fase 1: 05 baris 3 menyebut "this Project Bible directory"; "this folder" di README Project Bible kini sesuai |
| 5 | `docs/01` baris 33; `docs/04` baris 80; `docs/05` baris 15–19 | Nama file ditulis tanpa `docs/`; tetap benar karena relatif terhadap folder `docs/` | Tidak perlu diubah | Tidak berubah |
| 6 | Dokumen tim: Decision Pack, Registry, Bio Report, laporan ini | Sebagian rujukan v0.2 menulis nama file tanpa `docs/` | Sudah diseragamkan di v0.3: path `docs/…md` atau singkatan 00–05 §x yang dijelaskan di Registry, tab Referensi ID | Disesuaikan lagi di 0.3.1: Decision Pack, Registry (tab Referensi ID), dan laporan ini memakai `docs/project-bible/` |
| 7 | Onboarding Report (10 Des) | Mencatat lokasi folder sesuai isi repo saat itu dan sudah menandai perbedaannya dengan README | Dibiarkan sebagai catatan historis | Tetap catatan historis |

Saat pemeriksaan v0.3, tim tidak mengubah file apa pun di repo; perubahan struktur dilakukan kemudian lewat PR #1 (Fase 0) dan PR #2 (Fase 1). Usulan lokasi kode Rojo (`default.project.json` di root dan kode di `src/`) ada di [Product Decision Pack](../../docs/product-decisions/PRODUCT_DECISION_PACK.md) bagian OD-09 dan belum diputuskan.

## D2. Model konfigurasi spesies dan habitat

**Status: draf desain, tidak menunggu open decision untuk mulai.** Inti usulannya: semua aturan spesies dan habitat disimpan sebagai data, dan logika game hanya membaca data itu. Spesies baru cukup menambah data, tanpa menulis ulang logika.

| Entitas | Field utama (draf) | Disimpan di |
| --- | --- | --- |
| SpeciesProfile | speciesId, nama umum (EN/ID), nama ilmiah, nativeRegions, endemicStatus, habitatAssociations, hardRequirements, qualityFactors, diet, activityPattern, locomotionModes, socialStructure, behaviorProfileId, animationSetId, references | Konfigurasi game (read-only) |
| HabitatDefinition | habitatId, ecosystemClass (terrestrial/aquatic/transitional), parentHabitatId, regionIds, faktor lingkungan yang disediakan | Konfigurasi game |
| HabitatElement | elementId, kategori, ecologicalTags (mis. canopy, waterAccess, restingTree), aestheticOnly, footprint, aturan penempatan | Konfigurasi game |
| HabitatZone | zoneId, ownerId, habitatId, daftar elemen + posisi relatif terhadap zona | Data pemain (persisten) |
| AnimalRecord | animalId, speciesId, sex, lifeStage, zoneId, schemaVersion | Data pemain (persisten) |

Tiga aturan desain dari Project Bible dipetakan langsung ke skema:

- **endemicStatus terpisah dari habitatAssociations.** Endemik adalah atribut geografis, bukan tipe habitat (DR-004).
- **hardRequirements terpisah dari qualityFactors.** Aturan keras menentukan boleh atau tidaknya penempatan; faktor kualitas hanya memengaruhi kesejahteraan (01 §5).
- **Setiap field biologis membawa label sumber.** Label yang diusulkan: `SOURCED` (ada rujukan, tanggal akses, tingkat keyakinan), `RESEARCH_NEEDED`, atau `GAMEPLAY_SIMPLIFICATION`.

Elemen dekoratif memakai `aestheticOnly = true` dan tidak membawa ecologicalTags, sehingga tidak bisa memenuhi syarat ekologis tanpa konfigurasi eksplisit (03 §7). State animasi dan posisi sesaat satwa tidak masuk AnimalRecord (03 §5).

**Yang masih terbuka:** format file sumber data (mis. JSON di repo yang dikonversi ke modul Luau, atau modul Luau langsung) bergantung pada keputusan #9.

## D3. Validator penempatan server-authoritative

**Status: alur dirancang; spike Studio menunggu keputusan #6 (model penempatan).** Alur yang diusulkan:

1. Klien hanya mengirim niat: elemen apa, zona mana, posisi dan rotasi yang diinginkan. Preview di klien hanya untuk kenyamanan, bukan keputusan.
2. Server memeriksa: pemain memang pemilik zona, elemen tersedia untuk pemain, posisi berada di dalam batas zona, tidak bertabrakan dengan objek lain, dan sesuai mode penempatan elemen: socket atau permukaan alami (rekomendasi OD-06 v0.3).
3. Untuk penempatan satwa, server menghitung faktor lingkungan zona dari ecologicalTags elemen yang terpasang, lalu mencocokkannya dengan hardRequirements spesies.
4. Hasilnya lulus, atau gagal dengan daftar kode alasan (mis. `MISSING_WATER_ACCESS`). Kode alasan diterjemahkan di klien lewat kunci lokalisasi.
5. Server menerapkan perubahan dan mereplikasikannya ke semua klien.

**Catatan keamanan:** posisi dari klien tidak pernah dipercaya mentah-mentah; setiap permintaan dibatasi frekuensinya; permintaan membawa ID unik supaya pengiriman ulang tidak menggandakan objek; dan faktor lingkungan selalu dihitung ulang di server, tidak pernah dikirim klien.

**Yang harus dibuktikan di Studio:** biaya query tabrakan saat zona berisi banyak elemen, dan apakah jeda bolak-balik klien-server masih terasa nyaman di mobile.

## D4. AI satwa dan beban server

**Temuan utama: dokumentasi resmi menyarankan NPC bergerak memakai controller kustom + AnimationController, bukan Humanoid, dan menyarankan animasi NPC dibuat di klien untuk game dengan banyak NPC** ([Improve performance](https://create.roblox.com/docs/performance-optimization/improve)).

- Satwa tanpa Humanoid butuh AnimationController dengan Animator sebagai anaknya ([Use animations](https://create.roblox.com/docs/animation/using)).
- Ada aturan replikasi yang penting: animasi pada Animator yang bukan milik karakter pemain hanya tereplikasi bila dimuat dan diputar di server ([Animator](https://create.roblox.com/docs/en-us/reference/engine/classes/Animator.md)). Jadi "animasi di klien" berarti klien sendiri yang memutar animasi berdasarkan state dari server.
- Part yang tidak di-anchor dan dekat pemain otomatis diserahkan kepemilikan fisikanya ke klien pemain itu, dan exploiter bisa memanfaatkan hal ini. Part yang di-anchor selalu milik server ([Network ownership](https://create.roblox.com/docs/physics/network-ownership)).
- Parallel Luau tersedia lewat Actor; `Raycast` dan `GetPartBoundsInBox` boleh dipanggil di fase paralel ([Parallel Luau](https://create.roblox.com/docs/scripting/multithreading)).

**Dua arsitektur yang perlu dibandingkan di spike:**

| Arsitektur | Cara kerja | Kelebihan | Kekurangan |
| --- | --- | --- | --- |
| A. Server menggerakkan model | Server menggerakkan model satwa yang di-anchor lewat CFrame dan memutar animasi | Paling sederhana; replikasi otomatis | Beban server dan jaringan naik seiring jumlah satwa |
| B. Server menyimpan state, klien merender | Server hanya menyimpan posisi, tujuan, state, dan waktu; klien menginterpolasi gerak dan memutar animasi sendiri | Sejalan dengan saran resmi untuk banyak NPC; animasi satwa jauh bisa dilewati | Butuh desain data state sejak awal; logika sinkronisasi lebih rumit |

**Spike Studio (bisa langsung):** bandingkan A dan B pada 10, 30, dan 60 satwa; ukur heartbeat server, data jaringan yang diterima klien, dan FPS klien mobile.

**Kaitan dengan registry v0.3:** kriteria ANIM-001 dan ANIM-002 menurunkan aturan replikasi ini menjadi uji. Di arsitektur A, Animator harus dibuat di server, dan track dimuat serta dimulai di server; Animator yang dibuat lokal tidak mereplikasi track ([Animator](https://create.roblox.com/docs/en-us/reference/engine/classes/Animator.md)). Di arsitektur B, server tidak memuat track sama sekali; klien memutar animasi dari state, sehingga fase animasi antarklien boleh berbeda. Kedua arsitektur juga diuji untuk satwa yang ter-stream masuk dan pemain yang baru masuk.

## D5. Navigasi darat, arboreal, dan tepi sungai

**Temuan utama: PathfindingService cocok untuk gerak di permukaan, tapi satu-satunya bidang panjat yang didukung resmi adalah TrussPart.** Dahan, batang mesh, dan permukaan miring tidak didukung sebagai bidang panjat ([Character pathfinding](https://create.roblox.com/docs/characters/pathfinding)).

- Parameter agen yang bisa diatur: AgentRadius, AgentHeight, AgentCanJump, AgentCanClimb, WaypointSpacing, dan Costs per material atau label ([PathfindingService](https://create.roblox.com/docs/en-us/reference/engine/classes/PathfindingService.md)).
- PathfindingLink bisa menyambungkan dua titik dengan label kustom. Contoh resmi memakainya untuk perahu: skrip menjalankan logika sendiri saat agen mencapai link berlabel ([PathfindingLink](https://create.roblox.com/docs/en-us/reference/engine/classes/PathfindingLink.md)).
- Batas komputasi: jarak garis lurus maksimal 3.000 stud. Angka biaya waktu per komputasi tidak ditemukan di dokumentasi.
- Pathfinding di klien bisa gagal menuju objek yang belum di-stream; dokumentasi menyarankan menangani event `Blocked` lalu menghitung ulang.

**Pendekatan yang diusulkan (REKOMENDASI):** navigasi hybrid. PathfindingService untuk tanah dan tepi sungai; graf waypoint kustom (node di dahan dan pohon, dicari dengan A\*) untuk kanopi; keduanya disambung di pangkal pohon lewat PathfindingLink berlabel. Graf satu zona habitat diperkirakan berisi puluhan sampai ratusan node, jadi pencariannya murah **\[perkiraan, perlu diukur\]**.

**Spike Studio (bisa langsung, dengan rig placeholder):** apakah navmesh terbentuk di atas part dahan selebar 1–3 stud; berapa ms waktu komputasi jalur untuk 10 dan 30 agen; apakah link berlabel bisa menjadi pintu antara navmesh dan graf kustom; bagaimana biaya material Water berlaku di air terrain.

## D6. Persistensi

**Temuan utama: satu key DataStore per pemain bisa menampung hingga 4.194.304 karakter JSON, jadi layout zona dan catatan satwa prototipe kemungkinan muat di satu key.** Ukuran sebenarnya harus diukur, bukan diasumsikan ([Data stores: error codes and limits](https://create.roblox.com/docs/cloud-services/data-stores/error-codes-and-limits)).

| Batas | Nilai | Sumber |
| --- | --- | --- |
| Ukuran nilai per key | 4.194.304 karakter (JSON terserialisasi) | [Limits](https://create.roblox.com/docs/cloud-services/data-stores/error-codes-and-limits) |
| Panjang nama DataStore, key, scope | 50 karakter | [Limits](https://create.roblox.com/docs/cloud-services/data-stores/error-codes-and-limits) |
| Throughput tulis per key | 4 MB per menit, semua server | [Limits](https://create.roblox.com/docs/cloud-services/data-stores/error-codes-and-limits) |
| Budget tulis per server | 60 + jumlah pemain × 40 per menit | [Limits](https://create.roblox.com/docs/cloud-services/data-stores/error-codes-and-limits) |
| Budget dan storage per experience | Angka di halaman limits dan halaman Extended Services berbeda **\[CEK\]** | [Extended Services](https://create.roblox.com/docs/cloud-services/extended-services) |
| Riwayat versi bawaan | Backup per jam UTC; versi lama kedaluwarsa 30 hari setelah tertimpa | [Manage data stores](https://create.roblox.com/docs/cloud-services/data-stores/manage-data-stores) |
| Waktu `BindToClose` saat server mati | 30 detik | [Player data and purchasing](https://create.roblox.com/docs/cloud-services/data-stores/player-data-purchasing) |

- `UpdateAsync` membaca dan menulis secara atomik, jadi dianjurkan bila beberapa server bisa menulis ke key yang sama. `SetAsync` bisa menimpa data yang lebih baru ([Data stores](https://create.roblox.com/docs/cloud-services/data-stores)).
- Sampel resmi session locking menulis lock ke metadata di dalam `UpdateAsync` yang sama, autosave sekitar 180 detik dengan offset acak, dan menyimpan secara paralel saat server mati ([Player data and purchasing](https://create.roblox.com/docs/cloud-services/data-stores/player-data-purchasing)).
- ProfileStore adalah library komunitas populer dengan session lock bawaan, tapi tidak disebut di dokumentasi resmi **\[komunitas\]** ([ProfileStore](https://madstudioroblox.github.io/ProfileStore/)).
- MemoryStore dan MessagingService cocok untuk data sementara lintas server, misalnya direktori "suaka X sedang aktif di server mana". Keduanya bukan penyimpanan permanen ([Memory stores](https://create.roblox.com/docs/cloud-services/memory-stores)).

**Implikasi untuk data model:** layout zona dan populasi satwa sebaiknya disimpan di key yang sama supaya selalu konsisten; ID satwa dibuat sebagai GUID di server agar tidak butuh counter global; setiap save membawa `schemaVersion`; data uji Studio dipisahkan dari data produksi.

**Spike Studio (bisa langsung):** serialisasi layout + 10, 100, dan 500 satwa lalu ukur panjang JSON; uji dua server berebut profil yang sama untuk membuktikan lock; uji apakah semua save selesai dalam 30 detik saat server dimatikan.

**Kaitan dengan OD-02 v0.3:** rincian opsi C memakai satu key per ownerId dan satu pemilik per server di Stage A. ownerId selalu ditentukan server dari pemain yang masuk, tidak pernah dari data kiriman klien. Session lock tetap wajib karena akun yang sama bisa membuka dua server dari dua perangkat. Untuk arah jangka panjang, pemetaan Private Sanctuary Instance ke ownerId disimpan server; TeleportData tidak dipakai untuk kepemilikan karena terlihat oleh klien dan tidak terenkripsi ([Teleport between places](https://create.roblox.com/docs/projects/teleport)).

## D7. Performa mobile

**Temuan utama: Roblox tidak menerbitkan anggaran resmi untuk jumlah part atau memori mobile.** Dokumentasi menyarankan profiling langsung di klien mobile, karena game yang lancar di tablet Android kelas menengah hampir pasti lancar di desktop ([MicroProfiler](https://create.roblox.com/docs/performance-optimization/microprofiler), [Identify performance issues](https://create.roblox.com/docs/performance-optimization/identify)).

- Target 60 FPS berarti 16,67 ms per frame ([MicroProfiler](https://create.roblox.com/docs/performance-optimization/microprofiler)).
- Memori tekstur naik empat kali lipat dari 512² ke 1024²; sebagian besar gambar cukup 512² ([Improve performance](https://create.roblox.com/docs/performance-optimization/improve)).
- RenderFidelity Automatic menurunkan detail mesh pada jarak 250 dan 500 stud ([RenderFidelity](https://create.roblox.com/docs/en-us/reference/engine/enums/RenderFidelity.md)).
- Mesh identik dengan SurfaceAppearance yang sama digabung menjadi satu draw call. Bayangan objek kecil sebaiknya dimatikan, dan objek transparan yang bertumpuk menambah overdraw ([Improve performance](https://create.roblox.com/docs/performance-optimization/improve)).
- StreamingEnabled aktif bawaan untuk place baru. Setelan yang dianjurkan: StreamOutBehavior Opportunistic dan ModelStreamingBehavior Improved ([Streaming techniques](https://create.roblox.com/docs/workspace/streaming/techniques)).
- Halaman desain mencontohkan perangkat baseline di bawah 1.000 draw call dan 1.000.000 segitiga, tapi itu ilustrasi, bukan anggaran resmi ([Design for performance](https://create.roblox.com/docs/en-us/performance-optimization/design.md)).

**Implikasi:** hutan hujan yang padat berisiko tinggi pada draw call dan overdraw dari daun transparan. Strategi yang diusulkan: sedikit mesh pohon unik yang dipakai berulang, tekstur dipakai bersama, dan RenderFidelity Automatic.

**Spike Studio (butuh perangkat baseline dari PO):** scene uji kepadatan hutan di perangkat Android kelas menengah; ukur FPS, draw call, dan memori tekstur dengan dekorasi rumput menyala dan mati.

**Ambang di registry v0.3 (draf):** FPS rata-rata minimal 30 dan frame di atas 50 ms paling banyak 5% selama 5 menit di perangkat baseline. Rata-rata saja bisa menyembunyikan patah-patah, jadi spike D7 mencatat log delta frame selain angka MicroProfiler.

## D8. Kano

**Temuan utama: ada dua jalur yang realistis, kano fisika penuh atau kano yang dipandu rute.**

- Part dengan densitas di bawah 1 mengapung di air terrain **\[komunitas\]**; densitas bawaan Wood 0,35 ([Materials](https://create.roblox.com/docs/en-us/parts/materials.md)).
- VehicleSeat meneruskan input throttle dan steer ([VehicleSeat](https://create.roblox.com/docs/en-us/reference/engine/classes/VehicleSeat.md)); mover constraint modern (LinearVelocity, AlignOrientation, VectorForce) menggantikan BodyMover yang sudah deprecated ([Mover constraints](https://create.roblox.com/docs/en-us/physics/mover-constraints.md)).
- Kendaraan fisika terasa responsif bila pengemudi memegang kepemilikan fisikanya, tapi fisika milik klien tidak bisa diverifikasi server ([Network ownership](https://create.roblox.com/docs/physics/network-ownership)).
- Input Action System bisa mengikat kontrol per platform, termasuk tombol sentuh dan thumbstick ([Input Action System](https://create.roblox.com/docs/en-us/input/input-action-system.md)).

| Opsi | Kelebihan | Kekurangan |
| --- | --- | --- |
| Kano fisika penuh | Terasa bebas dan responsif | Rawan terbalik, tersangkut di tepi sungai, dan dieksploitasi; kontrol sulit di layar sentuh |
| Kano dipandu rute | Stabil di mobile; cocok untuk fokus observasi; mudah divalidasi server | Kebebasan gerak terbatas pada jalur sungai |

**Spike Studio (bisa langsung):** bangun kedua varian dalam batas waktu satu hari; uji di ponsel dengan thumbstick dan tombol; simulasikan latensi 200 ms; uji tabrakan dengan tepi sungai.

## Rencana spike di Roblox Studio

**Usulan: semua spike dijalankan di place uji terpisah (misalnya "WRP-Spikes"), tidak di place utama, dan kodenya dianggap sekali pakai.** Setiap spike diberi batas waktu satu hari (REKOMENDASI) dan dilaporkan dengan template 02 §4. Hasil spike bukan fitur dan tidak berstatus VERIFIED.

1. **Tidak menunggu open decision:** D4 (arsitektur A vs B), D5 (navmesh dahan dan graf kustom, rig placeholder), D6 (ukuran data dan session lock), D8 (dua varian kano), plus spike rig Motor6D vs skinned mesh sebagai bahan keputusan #10.
2. **Setelah keputusan #9:** D1 (alur repo ke Studio).
3. **Setelah keputusan #6:** D3 (validator penempatan).
4. **Setelah PO menetapkan perangkat uji baseline:** D7 (kepadatan hutan di mobile).

Setiap spike butuh izin ChatGPT sebagai Product Director untuk memulai (DR-011) dan Roblox Studio yang terbuka di komputer Project Owner. Sumber dirujuk langsung di setiap bagian; semuanya diakses 10 Desember 2026.

## Protokol spike D4, D5, D6, D8

Keempat spike adalah **pekerjaan eksperimen terpisah**: dijalankan di place uji tersendiri, tidak menyentuh project utama, dan hasilnya tidak pernah berstatus VERIFIED. Protokol ini adalah draf dan menunggu izin ChatGPT sebagai Product Director (DR-011) sebelum dijalankan.

**Setup bersama:** place uji privat bernama "WRP-Spikes"; kode sekali pakai; versi Studio, spesifikasi PC, dan perangkat uji dicatat di setiap laporan.

| Spike | Pertanyaan yang dijawab | Setup dan langkah | Hasil pengukuran yang wajib dilaporkan | Keterbatasan yang wajib dicatat |
| --- | --- | --- | --- | --- |
| D4 AI satwa | Berapa beban server dan jaringan untuk arsitektur A (server menggerakkan model) vs B (server menyimpan state, klien merender)? | Rig placeholder Motor6D di zona datar dengan beberapa pohon; satwa berganti 4 state berbobot acak. Jalankan A dan B dengan 10, 30, dan 60 satwa, masing-masing 5 menit. | Waktu skrip server per frame (MicroProfiler), heartbeat server, data jaringan yang diterima klien (KB/s), FPS klien di emulator mobile: tabel 6 konfigurasi × 4 metrik | Studio bukan server live; rig placeholder tidak mewakili biaya animasi final; hasil bergantung spesifikasi PC |
| D5 Navigasi | Apakah navmesh terbentuk di dahan; berapa biaya komputasi jalur; bisakah link menyambung navmesh ke graf kustom; bagaimana biaya Water berlaku | Batang dengan dahan selebar 1, 2, dan 3 stud; graf waypoint manual 30–50 node; ruas sungai terrain. Uji navmesh untuk AgentRadius 1 dan 2, ukur komputasi 10 dan 30 agen bersamaan, uji transisi lewat link berlabel, bandingkan biaya Water tinggi dan rendah. | Navmesh terbentuk ya/tidak per lebar dahan; ms per komputasi jalur (rata-rata dan maksimum); ms per pencarian A\*; transisi link berhasil dari 10 percobaan | Geometri uji tidak sama dengan pohon final; jumlah agen uji lebih kecil dari skenario terburuk |
| D6 Persistensi | Berapa ukuran data per pemain; apakah lock mencegah dua server menulis; apakah save selesai saat server dimatikan | DataStore dengan nama khusus spike, terpisah dari data produksi; data sintetis berisi layout + 10, 100, dan 500 satwa. Uji dua sesi memuat key yang sama dan uji shutdown, masing-masing 5 kali. | Panjang JSON dan persentasenya terhadap batas 4.194.304 karakter; waktu save; jumlah kegagalan lock dan save | Batas request DataStore di Studio berbeda dari server live; akses DataStore dari Studio butuh place yang dipublikasi dan akses API Studio aktif **\[perlu dicek\]** |
| D8 Kano | Mana yang lebih stabil dan nyaman di mobile: kano fisika atau kano berpemandu rute? | Ruas sungai terrain sekitar 200 stud dengan satu tikungan dan satu dermaga. Bangun kedua varian dalam batas waktu satu hari; 3 putaran per varian di emulator mobile (thumbstick dan tombol) dan desktop; latensi simulasi 200 ms; tabrak tepi sungai 5 kali. | Jumlah terbalik dan tersangkut per putaran; waktu per putaran; nilai kontrol dari PO pada skala 1–5 (subjektif, diberi label) | Emulator bukan perangkat nyata; ruas sungai uji lebih sederhana dari peta final |

**Format laporan setiap spike:** ID spike, tanggal, penguji, versi Studio dan perangkat, pertanyaan, setup, langkah, tabel hasil pengukuran, temuan, keterbatasan, rekomendasi, dan label status "EKSPERIMEN: bukan fitur, tidak VERIFIED". Format ini mengikuti template laporan implementasi di 02 §4, dengan kolom acceptance criteria diganti hasil pengukuran.

**Tambahan pengukuran v0.3:** spike D4 juga mencatat jeda dari perubahan state di server sampai track berjalan di klien, dan apakah satwa yang ter-stream masuk langsung memutar animasi state-nya (ANIM-001/002 kriteria 3 dan 4). Spike D5 mencatat kejadian tersangkut dengan definisi baru: berpindah kurang dari 1 stud selama 8 detik saat state bergerak, sejalan dengan batas waktu `Humanoid:MoveTo` ([Humanoid](https://create.roblox.com/docs/en-us/reference/engine/classes/Humanoid.md)). Spike D6 menguji lock memakai akun yang sama di dua server.

## D. Stage A Feature Registry

Registry berisi 18 fitur Stage A: 17 fitur dari v0.2 ditambah RESCUE-001 sebagai draf kondisional. Semuanya berstatus PROPOSED. Versi v0.3 menambah tab Kawasan dan zona, Cek ambang, dan Changelog v0.3. Di repo, registry tersimpan sebagai [`STAGE_A_FEATURE_REGISTRY.xlsx`](../../docs/product-decisions/STAGE_A_FEATURE_REGISTRY.xlsx), CSV per tab di [`stage-a-feature-registry/`](../../docs/product-decisions/stage-a-feature-registry/), dan ringkasan di [`STAGE_A_FEATURE_REGISTRY.md`](../../docs/product-decisions/STAGE_A_FEATURE_REGISTRY.md). Isi v0.2 dan draf v0.1 hanya ada di riwayat Sheet asal (artifact Claude milik Project Owner) dan tidak dimasukkan ke repo.

## Changelog

| Tanggal | Versi | Bagian | Perubahan | Alasan |
| --- | --- | --- | --- | --- |
| 2026-12-10 | 0.3.2 | Header, ringkasan, D2, rencana dan protokol spike | Status UNDER_REVIEW selama PR #5 terbuka (status isi tetap PROPOSED). Izin spike diarahkan ke ChatGPT sesuai DR-011; Project Owner tetap menyediakan akses Studio dan perangkat. Kolom "Butuh keputusan PO" menjadi "Menunggu open decision". Tabel D1 tetap catatan historis sebelum DR-011. Tidak ada temuan teknis yang berubah | Review Product Director pada PR #5 |
| 2026-12-10 | 0.3.1 | Header, D1, bagian D | Diekspor dari artifact v0.3 ke repo: tabel header dan catatan ekspor ditambahkan; byline dihapus; tabel pemeriksaan folder di D1 diberi kolom status setelah Fase 1; tautan artifact privat ke registry diganti path repo. Tidak ada temuan teknis yang berubah | Fase 2, instruksi ChatGPT (DR-011) |
| 10 Des 2026 | v0.3 | D1 | Hasil pemeriksaan referensi folder repo ditambahkan (7 temuan) | Review: struktur repo dengan README.md dan docs/ di root |
| 10 Des 2026 | v0.3 | D3 | Aturan validasi memakai mode socket atau permukaan alami | Decision Pack v0.3, OD-06 |
| 10 Des 2026 | v0.3 | D4 | Kaitan aturan replikasi dengan kriteria ANIM-001/002 | Registry v0.3 |
| 10 Des 2026 | v0.3 | D6 | Kaitan dengan OD-02 opsi C: key per ownerId, ownerId dari server, TeleportData tidak dipakai untuk kepemilikan | Decision Pack v0.3, OD-02 |
| 10 Des 2026 | v0.3 | D7 | Ambang performa registry v0.3 dicatat | Cek ambang registry |
| 10 Des 2026 | v0.3 | Protokol spike | Tambahan pengukuran untuk D4, D5, dan D6 | Registry v0.3 |
| 10 Des 2026 | v0.3 | Bagian D | Registry kini v0.3 dengan 18 fitur | Revisi registry |
| 10 Des 2026 | v0.2 | Seluruh laporan | Decision Pack dan Bio Report dipisah menjadi dokumen sendiri; protokol spike D4, D5, D6, D8 ditambahkan | Review putaran 2 |
