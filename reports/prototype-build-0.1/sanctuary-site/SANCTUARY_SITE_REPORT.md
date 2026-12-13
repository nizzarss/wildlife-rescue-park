# Sanctuary Site Report — Tahap 1: Lahan Alam

| Field | Isi |
|---|---|
| Dokumen | `reports/prototype-build-0.1/sanctuary-site/SANCTUARY_SITE_REPORT.md` |
| Versi | 0.1.0 |
| Status | PROPOSED (READY FOR REVIEW) — **belum diterima secara teknis** |
| Tanggal | 2026-12-13 |
| Penanggung jawab | Claude Assistant Manager |
| Persetujuan | Belum ada. Dikerjakan atas arahan Project Owner 2026-12-13 (10:37–13:29 WIB); menunggu review Product Director |
| Terkait | [Generator source](../../../prototype/sanctuary-site/README.md); [Arahan PO 2026-12-13](../../../docs/product-decisions/PO_DIRECTION_2026-12-13.md), [Konsep lahan](../../../docs/product-decisions/WORLD_CONCEPT_SANCTUARY_SITE.md), [Spesifikasi katalog](../../../docs/product-decisions/CATALOG_SPEC.md) (semuanya di PR #12); [Environment Refinement v0.2](../world-foundation/refinement-v0.2/ENVIRONMENT_REFINEMENT_REPORT.md) (PR #11); [CP2 Review Packet](https://github.com/nizzarss/wildlife-rescue-park/pull/9) (PR #9); Product Bible v1.2 (`main` `08eaa2f`) |

## A. Task & Checkpoint

**Arahan Project Owner (2026-12-13):**
- **10:37.** Game ini seperti Planet Zoo. Pemain mendapat lahan luas yang masih mentah, lalu bebas membangun habitat yang tetap sesuai aslinya. Hewan didapat dari misi penyelamatan.
- **10:51.** Bioma harus menyambung tapi tidak menjadi satu. Lahan punya genangan air, gundukan tanah, dataran tinggi dan rendah, perbukitan, sungai yang alurnya tidak monoton, dan kalau bisa air terjun alami. Hasilnya tidak harus setara game PC berat, tetapi "jangan kecewakan".
- **12:57 dan 13:01.** Bioma dari seluruh dunia, bukan khusus Kalimantan. Habitatnya buatan, tetapi dibangun di lahan alam asli.
- **13:25.** Iklim tropis. Lahan mentah tetapi tidak rusak: pemain tidak perlu membersihkan, tetapi bisa memindahkan atau menebang pohon.
- **13:29.** Satu server untuk satu sanctuary; pemain bisa mengajak teman.

Semua arahan ini dicatat sebagai PO-1213-01 sampai PO-1213-10 di [`PO_DIRECTION_2026-12-13.md`](../../../docs/product-decisions/PO_DIRECTION_2026-12-13.md) (PR #12, draft).

**Lingkup laporan ini: Tahap 1 (dunia alam)** dari urutan delapan tahap yang diusulkan di dokumen tersebut. Yang dibangun hanya lahan dan dunia di sekelilingnya. Tidak ada builder, habitat, hewan, perahu, atau jalan buatan pemain.

**Pemeriksaan checkpoint:**

| Item | Status |
|---|---|
| CP2 (PR #9) | Draft, 0 review. **Belum diterima.** Uji Android dan MicroProfiler masih butuh PO |
| World Foundation v0.1 / v0.2 (PR #10, #11) | Draft, 0 review |
| Dokumen keputusan PO (PR #12, tahap 0) | Draft, 0 review. DR-016 sampai DR-025 baru **usulan**; hanya PD yang menulis decision log |
| Product Bible §15 (OPEN) | **Tidak diputuskan.** Ukuran peta, aturan bangun di sungai, dan aturan bioma di laporan ini adalah usulan |

**Catatan untuk PD.** Tahap 1 dikerjakan sebelum PD mereview arahan PO di PR #12, karena PO meminta pekerjaan dilanjutkan. Jika PD mengubah arahan itu, generator ini bisa disesuaikan karena semua angka ada di satu file (`SiteConfig.luau`).

## B. Product Bible & Keputusan PO

| Rujukan | Pemakaian di tahap 1 |
|---|---|
| Bible §3.2, PD-005 | Lahan pemain kosong dari bangunan. Folder `PlayerBuilt` kosong |
| Bible §13.1 | Stylized Natural Realism |
| Bible §13.2 | Performa diukur; Rojo tidak diaktifkan; semua sumber ada di repo |
| Bible §15 (OPEN) | Tidak diputuskan. Lihat catatan di bagian A |
| PO-1213-01 | Petak lahan yang berbeda karakter saling bersambung tanpa batas keras: padang rumput terbuka, dataran tinggi berbatu, punggung bukit timur, cekungan basah berlumpur, petak berpasir, tepian sungai. Pengecatan bioma oleh pemain belum dibuat |
| PO-1213-03 | Pencahayaan dan vegetasi tropis |
| PO-1213-04 | Lahan alami dan tidak rusak. 585 tumbuhan alami di lahan pemain bertanda `Editable` dan `NaturalId` |
| PO-1213-05 | Kolam, gundukan, dataran tinggi dan rendah, bukit, sungai berkelok, dan air terjun alami. Rincian di bagian C2 dan C3 |
| PO-1213-06 | Satu lahan 2048 × 2048 stud untuk satu server. Belum ada kode multipemain |
| PO-1213-07 | Koridor sungai ditandai sebagai rute perahu. Perahu dan jalan buatan pemain dikerjakan di tahap 6 |
| PO-1213-09 | **Belum.** Tahap 1 memakai pohon forest set 01 dan 02 yang sudah ada. Objek Blender baru menunggu katalog (tahap 3 dan seterusnya) |

## C. Implementation Summary

Tahap 1 dibuat di **place terpisah**: `WRP_Sanctuary_Site_01.rbxl`, salinan World Foundation v0.2 yang isinya dibangun ulang. Place World Foundation v0.2 tidak disentuh; SHA-256-nya masih `9548e27e…928898`. Tidak ada aset baru yang diunggah.

Generatornya baru: 8 modul, 1.743 baris (`prototype/sanctuary-site/src/`). Generator World Foundation dipakai sebagai acuan, tetapi tidak diubah.

### 1. Ukuran dan tata letak

| Bagian | Ukuran / posisi | Keterangan |
|---|---|---|
| Peta | 2048 × 2048 stud | Batas tak terlihat 4 stud dari tepi |
| Lahan pemain | Sekitar 1600 × 1440, sudut membulat, tepi tidak rata | Luas sekitar 2,24 juta stud²; 3,2% berupa air |
| Dunia di sekeliling | Bukit berhutan setinggi sekitar 55 stud; pegunungan di utara setinggi sekitar 110 stud | Tidak bisa dibangun |
| Jalan masuk | Dari tepi barat ke tepi lahan di barat daya, 338 stud | Lembah jalan menembus bukit |
| Spawn | Batu datar di area masuk (−700, 530) | Pemain melihat ke lahan terbuka |

**Zona** (semua PROPOSED; dipotong oleh batas lahan):

| Zona | Status | Luas di dalam lahan | Datar (< 15°) | Air | Tinggi |
|---|---|---|---|---|---|
| `Zona_Awal` | Terbuka | ~0,28 juta stud² | 97,4% | 1,3% | 8–23 |
| `Ekspansi_BaratLaut` | Terkunci, urutan 1 | ~0,44 juta | 88,9% | 0,9% | 9–51 |
| `Ekspansi_Utara` | Terkunci, urutan 2 | ~0,33 juta | 91,1% | 6,0% | 8–43 |
| `Ekspansi_Timur` | Terkunci, urutan 3 | ~0,35 juta | 76,5% | 1,0% | 8–51 |
| `Ekspansi_Selatan` | Terkunci, urutan 4 | ~0,64 juta | 95,3% | 5,4% | 8–29 |

Zona awal paling datar dan paling dekat ke pintu masuk. Zona timur paling berbukit. Biaya dan urutan membuka zona masih OPEN.

### 2. Bentuk lahan (PO-1213-05)

| Bentuk | Isi |
|---|---|
| Dataran tinggi | Dataran tinggi barat laut (+30 stud) dengan singkapan batu, dan titik pandang di ujung timurnya |
| Punggung bukit | Punggung bukit timur (+38 stud), berbatu dan bertanah |
| Bukit | 5 bukit landai (+6 sampai +14 stud) |
| Gundukan | 8 gundukan tanah (+4 sampai +5 stud) |
| Kolam | 5 kolam alami dengan permukaan air di 8 atau 12 stud |
| Cekungan basah | Padang basah berlumpur dengan 3 genangan dangkal (calon habitat lahan basah) |
| Petak berpasir | Satu petak pasir kering dekat sungai |
| Dataran rendah | Dataran banjir di kiri-kanan sungai (sekitar 3,5 stud di atas air) |

Tinggi lahan pemain berkisar 8–69 stud; 88,6% bagian keringnya datar (< 15°).

### 3. Air: sungai dan air terjun

| Badan air | Panjang | Keterangan |
|---|---|---|
| Sungai hulu | 417 stud | Mengalir di ngarai pegunungan, di atas tebing (permukaan air 56 stud) |
| Air terjun | Tinggi 49 stud, lebar 24 stud | Jatuh dari tebing ke kolam (permukaan air 8 stud) |
| Sungai utama | 1908 stud | Berkelok dari kolam air terjun ke tepi selatan. Lebar 28 sampai 44 stud, dengan 1 pulau dan 3 gosong pasir |
| Danau tapal kuda | 279 stud | Bekas kelokan sungai |
| Anak sungai | 497 stud | Dari mata air di timur, dengan jeram berbatu tempat permukaannya turun 4 stud |

**Tebing air terjun.** Bentuknya tapal kuda yang melingkari kolam. Di dekat air terjun tebingnya tegak. Makin ke samping, tebing berundak, lalu menjadi lereng curam yang bisa ditumbuhi hutan.

**Air terjun** dibuat tanpa aset unggahan:
- 9 lembar "tirai" semi-transparan yang mengikuti muka tebing (posisinya diukur dengan raycast);
- 1 lembar air yang melengkung di bibir tebing;
- 3 ParticleEmitter dengan tekstur bawaan Roblox: aliran jatuh (150/detik), kabut (18/detik), dan cipratan (36/detik);
- busa di permukaan kolam;
- satu emitter kecil di jeram anak sungai.

Versi pertama memakai material Glass dan terlihat seperti panel kaca (lihat `iterations/it01`). Material ForceField membuatnya hampir tak terlihat. Versi akhir memakai part SmoothPlastic yang lebih transparan dan aliran partikel yang lebih padat.

### 4. Vegetasi

Ada dua kelompok:

| Kelompok | Isi | Jumlah |
|---|---|---|
| `WorldForest` (dunia, tidak bisa diubah) | Kanopi 400, emergent 30, pohon tengah 180, palem 130, tepi sungai 10, pandan 11, tanaman tepi 14 | 775 |
| `NaturalOnLand` (lahan pemain, `Editable`) | 18 petak hutan kecil (195 pohon, palem, dan pohon tengah), 35 pohon tunggal, 80 pohon tepi sungai, 49 pandan, 226 tanaman | 585 |
| Total | | **1.360 model, 3.351 MeshPart** |

Aturan penempatan:
- Hutan dunia mengisi tepi lahan lebih dulu. Makin jauh dari lahan, pohonnya makin besar.
- Petak hutan dijauhkan dari pintu masuk (minimal 150 stud), agar pandangan pertama pemain terbuka ke lahan. Zona awal maksimal 4 petak, agar tetap lapang.
- Pohon tinggi tidak ditanam di depan titik pandang (kerucut 55°, jarak 420 stud) dan di depan air terjun.
- Pohon tunggal lebih banyak memakai bentuk tajuk lebar (model tepi sungai dan pohon tengah) dibanding pohon kanopi bertajuk tinggi.

Perbaikan setelah dilihat di Studio (`iterations/it02`):
- Hutan di tepi lahan tampak seperti "lolipop": batang putih panjang dan tajuk kecil di atas.
- Perbaikannya: pohon kanopi dibenamkan sebagian ke tanah agar tajuknya lebih rendah (25% tinggi untuk hutan dunia, 12–15% di lahan pemain); kulit batang digelapkan; pohon tengah dan palem di tepi hutan ditambah.

### 5. Material terrain dan perbaikan bercak abu-abu

Dilihat dari udara, lahan berumput penuh bercak abu-abu (`iterations/it03`). Uji warna rumput merah menunjukkan bercak itu bukan rumput.

Penyebabnya: dari kejauhan, terrain menggabungkan voxel (LOD). Lapisan permukaan hanya 6 stud di atas batuan, sehingga di petak datar yang digabung, batuan yang terlihat. Perbaikannya: material permukaan dibuat sedalam 20 stud. Bercaknya hilang (`iterations/it04` dan `01-top-down-map`).

Komposisi permukaan lahan pemain: rumput 82,2%, rumput berserasah 8,8%, air 3,3%, tanah 2,0%, batu 1,4%, lumpur 1,3%, pasir 1,0%.

### 6. Pencahayaan

Sama dengan World Foundation v0.2 (pagi tropis lembap, ClockTime 9,4, atmosfer 0,26), dengan tiga perubahan:
- air sungai lebih hijau jernih;
- warna batu dan slate lebih hangat;
- warna tanah dan pasir sedikit lebih gelap.

Tidak ada depth-of-field atau motion blur.

### 7. Data untuk builder nanti

Ada 79 part data tak terlihat di `WRP_World/Layout`. Semuanya bertanda `Status = PROPOSED`, dan belum ada kode yang menegakkan aturannya.

| Folder | Isi | `BuildRule` usulan |
|---|---|---|
| `PropertyBoundary` | Aturan batas lahan (`propDist < 0`) | – |
| `PlayerLand` | 5 zona | `Build` / `Locked` |
| `Water/RiverCorridor` | 39 segmen bertanda `BoatRoute`, `Index`, `HalfWidth` | `BridgeDockOnly` |
| `Water/Oxbow`, `Water/Tributary` | Segmen danau tapal kuda dan anak sungai | `BridgeDockOnly` |
| `Water/Pond_1..5`, `WetBasin` | Air alami di lahan | `BuildAround` |
| `WorldFeatures` | Tebing air terjun, titik pandang, area masuk, jalan | `NoBuild` / `ViewpointOnly` / `EntranceFacility` |

## D. Changed Files

Semua file baru. Tidak ada file lama yang diubah.

| File | Keterangan |
|---|---|
| `prototype/sanctuary-site/README.md` | Cara membangun ulang dan konsep lahan |
| `prototype/sanctuary-site/src/SiteConfig.luau` | Semua angka (PROPOSED) |
| `prototype/sanctuary-site/src/SiteGeometry.luau` | Geometri bersama |
| `prototype/sanctuary-site/src/SiteTerrain.luau` | Penulis terrain |
| `prototype/sanctuary-site/src/SiteLayout.luau` | Data zona, spawn, batas, singkapan batu |
| `prototype/sanctuary-site/src/SiteWater.luau` | Air terjun dan jeram |
| `prototype/sanctuary-site/src/SiteVegetation.luau` | Hutan dunia dan tumbuhan alami di lahan |
| `prototype/sanctuary-site/src/SiteLighting.luau` | Pencahayaan |
| `prototype/sanctuary-site/src/SiteMain.luau` | Titik masuk |
| `reports/prototype-build-0.1/sanctuary-site/SANCTUARY_SITE_REPORT.md` | Laporan ini |
| `reports/prototype-build-0.1/sanctuary-site/evidence/*.jpg` | 11 screenshot akhir dan 4 screenshot iterasi |

File place (`.rbxl`) **tidak** diunggah ke repo. Lokasinya di PC Project Owner: `Documents\WildlifeRescuePark\WRP_Sanctuary_Site_01.rbxl`.

## E. Git Evidence

| Item | Nilai |
|---|---|
| Branch | `prototype/sanctuary-site` |
| Dasar branch | `prototype/build-0.1-world-refinement` @ `752bd84` (PR #11) |
| Pull request | Draft, tidak di-merge. Nomor dan hash commit tercatat di PR |
| Force push | Tidak ada |
| Dokumen tahap 0 | Branch `docs/po-decisions-2026-12-13` (PR #12), terpisah dari branch ini |

## F. Testing Results

**Sumber kode repo = isi place.** Checksum (acc = (acc × 31 + byte) mod 1.000.000.007) dihitung di Python untuk repo dan di Luau untuk `ServerStorage/WRP_SiteGen`. Kedua hasil sama:

| Modul | Byte | Checksum |
|---|---|---|
| SiteConfig | 6.628 | 13219044 |
| SiteGeometry | 13.049 | 984355933 |
| SiteTerrain | 4.286 | 925799816 |
| SiteLayout | 9.036 | 844604117 |
| SiteWater | 7.393 | 604560474 |
| SiteVegetation | 18.124 | 39372912 |
| SiteLighting | 1.952 | 111599556 |
| SiteMain | 990 | 515439892 |

**Hasil selalu sama.** Vegetasi dibangun dua kali. Kedua hasil sama-sama 1.360 model, dengan sidik posisi yang identik (`116033487`).

**File place:**

| File | Ukuran | SHA-256 |
|---|---|---|
| `WRP_Sanctuary_Site_01.rbxl` (baru) | 849.269 byte | `b815636d08e2cae8c9b7e53804f016e0478f03266794d3cae9a9c995908508b4` |
| `WRP_World_Foundation_01.rbxl` (v0.2, tidak diubah) | 465.310 byte | `9548e27e3aba3b0acdb11341214bb3a08e34a49f2efc03ca40a93d4a87928898` |

**Spawn (Play mode).** Avatar muncul di (−704; 19,4; 526) di atas batu spawn (`FloorMaterial = Slate`), dalam keadaan `Running`.

**Navigasi** (PathfindingService, agen radius 2, tinggi 5, boleh melompat, Edit mode):

| Rute dari spawn | Hasil | Panjang |
|---|---|---|
| Tengah zona awal | Success | 259 stud |
| Tepi sungai barat | Success | 802 stud |
| Titik pandang | Success | 1.131 stud |
| Tepi kolam air terjun | Success (1 titik di air) | 1.433 stud |
| Cekungan basah | Success | 1.150 stud |
| Puncak punggung bukit timur | Success | 1.815 stud |
| Dataran tinggi | Success | 1.057 stud |

- Semua tempat penting bisa dicapai dengan berjalan kaki.
- Rute ke kolam air terjun melewati air. Jembatan sengaja belum ada, karena jembatan dibangun pemain (PO-1213-07).
- Berjalan dengan avatar di sepanjang rute **belum diuji**.

**Performa PC.**
- Lingkungan uji: Studio Play solo, sisi Client, PC Project Owner, `StreamingEnabled` menyala.
- Cara ukur: sama dengan v0.2. Kamera scriptable, 240 frame per pandangan setelah frame stabil di bawah 30 ms. PO mengaktifkan jendela Studio.

| Pandangan | Putaran 1 | Putaran 2 | Frame persentil 95 (putaran 1) |
|---|---|---|---|
| Pintu masuk (setinggi mata) | 36,1 FPS | 48,1 FPS | 48,4 ms |
| Lahan terbuka, zona awal | 41,9 | 43,0 | 31,4 ms |
| Titik pandang ke air terjun | 48,6 | 49,9 | 29,9 ms |
| Kolam air terjun | 53,0 | 49,1 | 22,4 ms |
| Sungai, setinggi perahu | 38,5 | 35,3 | 46,4 ms |
| Tepi hutan | 53,1 | 45,9 | 25,4 ms |
| Udara | 36,8 | dibuang | 32,0 ms |

- Hasil udara di putaran 2 dibuang. Angkanya 15,6 FPS (64 ms), yaitu batas Studio saat jendelanya tidak aktif.
- Hasil ini setara v0.2 (33–55 FPS di PC yang sama), padahal lahannya 4 kali lebih luas. Instansnya sedikit lebih banyak: 1.360 lawan 1.300, dan 3.351 lawan 2.820 MeshPart.
- Dari 3.351 MeshPart, 1.936 memakai `RenderFidelity = Performance` dan 2.406 memberi bayangan.
- Memori Client di Studio tercatat 2.357 MB. Angka ini mencakup editor Studio, jadi **tidak bisa dipakai** untuk menilai perangkat seluler.
- **Belum diuji di perangkat seluler.**

## G. Visual Evidence

Semua gambar diambil dari place hasil pembangunan aktual di Roblox Studio, setelah pembangunan terakhir (seed sama, sidik vegetasi `116033487`). Tidak ada gambar konsep atau render terpisah.

| File | Isi |
|---|---|
| `evidence/01-top-down-map.jpg` | Peta dari atas. **Atmosfer dan awan dimatikan sementara** khusus untuk gambar ini, lalu dikembalikan |
| `evidence/02-aerial-overview.jpg` | Pandangan udara dengan pencahayaan normal |
| `evidence/03-entrance-player-eye.jpg` | Pandangan pertama pemain dari spawn |
| `evidence/04-raw-land-oxbow.jpg` | Lahan terbuka dan danau tapal kuda dengan pohon tepi air |
| `evidence/05-lookout-to-waterfall.jpg` | Dari titik pandang ke air terjun dan sungai |
| `evidence/06-waterfall-plunge-pool.jpg` | Air terjun, tebing tapal kuda, dan kolamnya |
| `evidence/07-upper-river-gorge.jpg` | Sungai hulu di ngarai dan bibir air terjun |
| `evidence/08-river-boat-eye.jpg` | Sungai utama dari ketinggian perahu |
| `evidence/09-forest-edge.jpg` | Tepi hutan dunia setelah perbaikan |
| `evidence/10-highland.jpg` | Dataran tinggi barat laut |
| `evidence/11-wet-basin.jpg` | Cekungan basah berlumpur |
| `evidence/iterations/it01-waterfall-first-pass.jpg` | Air terjun versi pertama (panel kaca, tebing lurus) |
| `evidence/iterations/it02-forest-edge-before-fix.jpg` | Tepi hutan sebelum perbaikan ("lolipop") |
| `evidence/iterations/it03-grey-patch-test-grass-red.jpg` | Uji bercak abu-abu: rumput diwarnai merah sementara |
| `evidence/iterations/it04-top-down-after-lod-fix.jpg` | Peta dari atas setelah bercak diperbaiki, sebelum petak hutan dijauhkan dari pintu masuk |

## H. Known Limitations

1. **Model pohon.** Pohon forest set 01 dan 02 dirancang untuk hutan hujan rapat. Sebagai pohon tunggal di lahan terbuka bentuknya belum ideal, walaupun sudah dibantu dengan cara di C4. Objek Blender baru (PO-1213-09) menunggu katalog.
2. **Air terjun.** Dibuat dari part dan partikel:
   - dari atas, sisi atas tirai terlihat seperti kotak;
   - belum ada suara air;
   - di sisi kanan kolam ada cekungan gelap, karena galian kolam masuk sedikit ke bawah tebing.
3. **Batu terrain** terlihat bersegi, akibat voxel 4 stud.
4. **Belum ada builder.** Belum ada kode untuk:
   - membangun di lahan;
   - mengecat bioma;
   - mengubah terrain;
   - memindahkan atau menebang tumbuhan alami. Saat ini tumbuhan alami baru diberi tanda.
5. **Menyeberang sungai** harus berenang. Ini sengaja, karena jembatan dibangun pemain.
6. **Hutan dunia di sudut peta** lebih jarang. Bagian itu jauh dari lahan dan tertutup kabut atmosfer.
7. **Petak berpasir** masih tampak agak "tertempel" jika dilihat dari udara.
8. **Uji yang belum dilakukan:**
   - perangkat seluler;
   - Android dan MicroProfiler (CP2);
   - beberapa pemain di satu server;
   - berjalan dengan avatar di sepanjang rute.
9. **Ukuran peta 2048 stud** adalah usulan (Bible §15 OPEN). Dampaknya pada streaming saat ada beberapa pemain belum diketahui.

## I. Next Recommendation

1. **PD** mereview PR #12 (arahan PO dan usulan DR-016 sampai DR-025) dan PR ini. Keputusan yang paling berpengaruh ke tahap berikutnya:
   - ukuran peta;
   - aturan bangun di sungai;
   - aturan bioma (aturan keras untuk bioma, aturan lunak untuk benua).
2. **PO** mencoba lahan ini di Studio (Play, berjalan dari spawn) dan memberi pendapat soal tampilan, terutama air terjun, tepi hutan, dan lahan terbuka.
3. **Tahap 2 (gerak dan kamera)**, setelah arahan disetujui: kamera builder dari atas, gerak pemain, dan uji seluler pertama di peta ini.
4. **Objek Blender pertama yang diusulkan:**
   - batu alam yang bisa dipindah (BIO-065);
   - 2–3 pohon tropis bertajuk lebar untuk lahan terbuka;
   - tirai air terjun berbentuk mesh.
   - Mengunggah aset butuh izin PO.

## J. Checkpoint Status

| Checkpoint | Status |
|---|---|
| Tahap 1: lahan alam | **READY FOR REVIEW**. Belum diterima secara teknis |
| CP2 (PR #9) | Belum diterima (Android dan MicroProfiler belum) |
| Merge | Tidak dilakukan. Menunggu PD |

## Changelog

| Tanggal | Versi | Bagian | Perubahan | Alasan |
|---|---|---|---|---|
| 2026-12-13 | 0.1.0 | Semua | Laporan pertama tahap 1 | Arahan PO 2026-12-13 (10:37–13:29) |
