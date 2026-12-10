# Onboarding Report — Wildlife Rescue Park

| Field | Isi |
|---|---|
| Dokumen | `reports/onboarding/ONBOARDING_REPORT.md` |
| Versi | 0.1.1 |
| Status | UNDER_REVIEW selama PR #5 terbuka (DR-012); status isi tetap PROPOSED |
| Tanggal | 2026-12-10 |
| Penanggung jawab | Claude Assistant Manager |
| Persetujuan | Belum ada di repo. Isinya sudah direview Project Owner dan ChatGPT pada putaran onboarding (di luar repo); review repo oleh ChatGPT sesuai DR-011 di PR #5 |
| Terkait | [05 First Handoff to Claude](../../docs/project-bible/05_FIRST_HANDOFF_TO_CLAUDE.md) (struktur laporan); [Technical Discovery Report](../discovery/TECHNICAL_DISCOVERY_REPORT.md); [Project Status](../PROJECT_STATUS.md) |

> **Catatan ekspor (0.1.0):** laporan ini diekspor dari artifact Claude (10 Des 2026) ke repo pada Fase 2 dan menjadi potret repo pada commit `a40c0bb`. Isinya tidak diubah, kecuali: judul diseragamkan, tabel header dan changelog ditambahkan, byline artifact dihapus. Beberapa temuan sudah ditindaklanjuti setelah laporan ini ditulis: lokasi folder (temuan ambiguitas 9 dan pertanyaan 11) diselesaikan di Fase 1 (PR #2); hak tulis dokumen dan alur persetujuan (ambiguitas 7 dan pertanyaan 8) diatur di [`docs/PROJECT_DOCUMENTATION_WORKFLOW.md`](../../docs/PROJECT_DOCUMENTATION_WORKFLOW.md) dan DR-011; pertanyaan lain tetap terbuka dan dilacak di [Project Status](../PROJECT_STATUS.md) dan tab Referensi ID registry. Rujukan ke persetujuan Project Owner di laporan ini mencerminkan aturan saat laporan ditulis, sebelum DR-011; sejak DR-011, keputusan rutin diambil ChatGPT sebagai Product Director, dan Project Owner memutuskan visi utama, biaya, kepemilikan, serta tindakan besar yang tidak bisa dipulihkan.

Laporan ini adalah hasil onboarding tim agent Claude terhadap Project Bible v1.0 Wildlife Rescue Park, disusun dengan struktur wajib dari `05_FIRST_HANDOFF_TO_CLAUDE.md`. Sumber yang dibaca: README dan enam dokumen di folder docs pada repository [nizzarss/wildlife-rescue-park](https://github.com/nizzarss/wildlife-rescue-park) (commit `a40c0bb`).

Batasan: tidak ada kode, tidak ada perubahan dokumen, dan tidak ada keputusan desain baru. Semua saran diberi label **REKOMENDASI** dan tetap menunggu persetujuan Project Owner.

## 1. PROJECT UNDERSTANDING

Wildlife Rescue Park (judul kerja, DR-001) adalah game simulasi konservasi satwa di Roblox. Pemain berperan sebagai pembangun suaka sekaligus perawat satwa. Janji intinya: suaka yang terasa hidup, bukan koleksi kandang dekoratif.

| Aspek | Isi menurut dokumen | Status |
| --- | --- | --- |
| Genre | Simulasi, didukung habitat building/tycoon, koleksi, eksplorasi, dan sosial ringan | APPROVED (CORE-003, DR-003) |
| Audiens dan bahasa | Pemain Indonesia dan global; Inggris + Bahasa Indonesia | APPROVED (CORE-001, DR-002) |
| Platform | Mobile dan desktop sejak awal | APPROVED BASELINE (00 §3) |
| Region awal | Borneo: hutan hujan tropis + sungai dan lahan basah | APPROVED AS INITIAL DIRECTION (DR-009) |
| Model bisnis | Free-to-play, monetisasi Robux opsional dan adil | APPROVED DIRECTION (ECON-001, DR-010) |
| Pendekatan | Vertical slice kecil dulu, lalu diperluas berdasarkan uji | APPROVED (CORE-002) |

**Fantasi pemain.** Merancang habitat yang indah sekaligus layak secara ekologis, melihat satwa berperilaku sesuai spesiesnya sepanjang hari, lalu menjelajahi suaka buatan sendiri.

**Kesesuaian ekologis vs estetika.** Dokumen memisahkan dua hasil pembangunan (03 §7). Kesesuaian ekologis menentukan apakah satwa boleh ditempatkan dan dirawat; estetika menentukan seberapa menarik suaka. Objek dekoratif tidak otomatis memenuhi syarat ekologis, kecuali dikonfigurasi khusus.

**Hierarki dunia** (00 §6):

1. World / Continent
2. Region
3. Ecosystem class: terrestrial, aquatic, transitional/wetland
4. Habitat / Subhabitat
5. Player-built habitat zone
6. Species dan individual animals

Pengelompokan ekosistem bersifat organisatoris dan boleh tumpang tindih. Satu spesies bisa memakai beberapa habitat (DR-004).

**Kenapa status endemik dipisah dari tipe habitat.** Endemik adalah atribut sebaran geografis, sedangkan habitat adalah tipe lingkungan. Kalau keduanya dicampur di model data, spesies yang sekadar ditemukan di suatu region bisa keliru dianggap endemik, dan habitat bisa keliru dikunci per wilayah.

**Perilaku satwa.** Setiap satwa adalah individu dengan rutinitas, lokomosi, makan, istirahat, perilaku sosial, dan respons lingkungan sesuai spesies dan tahap hidup (AI-001, DR-008). Arsitektur teknis boleh dipakai bersama, tapi perilaku yang tidak akurat tidak boleh dipakai ulang. Kepribadian individu hanya menggeser kecenderungan, tidak boleh mengalahkan kebutuhan biologis.

**Eksplorasi.** Jalur dan transportasi menyesuaikan ekosistem: jalan setapak, boardwalk, menara pandang, dan kano (EXP-001, DR-006). Rute pemain tidak boleh menembus zona perlindungan satwa, dan satwa harus punya area untuk menyendiri.

**Prinsip monetisasi.** Yang diutamakan: kosmetik, personalisasi, kemudahan opsional, dan konten opsional. Yang dilarang dijual: satwa terancam punah, keturunan langka terjamin, hasil breeding, dan kompatibilitas habitat esensial. Mekanik acak berbayar dihindari di desain awal, dan semua pembelian divalidasi di server.

## 2. CORE GAMEPLAY LOOP

**Explore → Discover / Rescue → Care → Build habitat → Observe / Photograph → Earn progression rewards → Improve and expand → Explore again** (00 §5).

Loop ini harus memberi progres yang memuaskan dalam satu sesi pendek, dan tujuan yang lebih dalam lintas sesi. Dua langkahnya belum terdefinisi: cara satwa didapat ("Discover / Rescue", open decision #5) dan bentuk reward progresi (formula ekonomi belum disetujui).

## 3. NON-NEGOTIABLE DESIGN RULES

Aturan berikut sudah berstatus APPROVED dan tidak boleh diubah diam-diam oleh agent mana pun:

1. Project Owner memegang keputusan akhir. Repository adalah sumber kebenaran, bukan riwayat chat (01 §1).
2. Fitur hanya boleh diimplementasikan setelah berstatus SPECIFIED dan ditugaskan. Fitur PROPOSED hanya boleh dianalisis (01 §2).
3. Satwa tidak boleh ditempatkan di habitat yang tidak kompatibel, dan penempatan yang ditolak harus menjelaskan alasannya (HAB-001, DR-005).
4. Validator membedakan aturan kompatibilitas keras dan faktor kualitas habitat. Satu skor universal tidak cukup (01 §5).
5. Klaim biologis wajib bersumber andal sebelum jadi aturan gameplay. Yang belum pasti ditandai RESEARCH NEEDED, dan simplifikasi game diberi label (01 §4).
6. Tidak ada timer breeding universal atau aturan jantan/betina universal. Breeding kerabat dekat tidak boleh aktif secara default (01 §6, 03 §5).
7. Kompatibilitas habitat inti, kesejahteraan satwa, dan progres normal tidak boleh dikunci di balik Robux (DR-010).
8. Mata uang, inventori, penempatan, status satwa, dan pembelian divalidasi di server. Input klien dianggap tidak tepercaya (02 §7).
9. Fitur tidak boleh ditandai VERIFIED tanpa bukti uji di Roblox Studio (README, 02 §8).
10. Perubahan teknis yang mengubah perilaku pemain wajib berhenti dulu, menjelaskan opsi dan konsekuensinya, lalu menunggu persetujuan (02 §5).

## 4. FIRST PROTOTYPE SCOPE

Stage A (vertical slice) bertujuan membuktikan bahwa satu area hutan-dan-sungai yang ringkas itu menyenangkan (03 §10).

**Masuk Stage A menurut dokumen:**

- Satu potongan peta yang ringkas
- Satu zona habitat yang bisa dibangun
- Dua spesies: orangutan dan bekantan, menunggu riset dan spesifikasi final
- Cek kompatibilitas habitat dasar
- Beberapa state perilaku dan lokomosi yang berbeda
- Jalan kaki dan satu rute kano/perahu sederhana
- Interaksi observasi/penemuan dasar
- Bukti konsep save/load

**Tidak masuk Stage A:** satu region Borneo penuh, empat spesies MVP, building modular penuh, ekonomi dan progresi dasar, UI dua bahasa, uji multiplayer, dan monetisasi minimal masuk Stage B. Genetika penuh, trading satwa, breeding kompleks, ekonomi pengunjung, semua jenis transportasi, laut dalam, dan monetisasi musiman berada di luar prototipe (03 §10–11).

**Bagian yang berisiko terlalu besar untuk prototipe** (analisis, bukan keputusan):

- **Navigasi arboreal orangutan:** butuh sistem gerak di luar navigasi darat biasa.
- **Hubungan induk-anak orangutan:** disebut di catatan roster (03 §4), padahal detail sistem life stage ditunda (LIFE-001). Berisiko menarik sistem lifecycle masuk ke prototipe.
- **Kano:** fisika air dan kontrol mobile menambah satu sistem besar di luar inti habitat.
- **Animasi dua rig non-humanoid:** kemungkinan biaya konten terbesar, sementara pipeline-nya belum diputuskan (open decision #10).
- **Status Stage A sendiri:** item-itemnya belum punya feature ID dan status, jadi belum bisa dianggap scope yang SPECIFIED.

## 5. OPEN PRODUCT DECISIONS

Sepuluh keputusan terbuka di 03 §12 belum diputuskan dan tidak akan diasumsikan. Urutan di tabel ini adalah REKOMENDASI prioritas, berdasarkan seberapa besar keputusan itu menghambat discovery teknis.

| # | Keputusan terbuka | Yang terhambat | Perlu diputuskan |
| --- | --- | --- | --- |
| 2 | Model dunia pemain: instance pribadi, plot di dunia bersama, atau lainnya | Persistensi, kapasitas server, fitur kunjungan | Sebelum discovery |
| 9 | Alur kerja teknis: native Studio, Rojo + Git, atau hybrid | Struktur repo, review kode, cara kerja agent | Sebelum discovery |
| 6 | Model penempatan bangunan: grid, snap socket, bebas, atau hybrid | Validator penempatan, UI building | Sebelum discovery |
| 10 | Pipeline animasi dan standar rig | Prototipe navigasi dan perilaku | Sebelum discovery |
| 7 | Kapasitas server dan model persistensi | Desain data dan save/load | Bersama #2 |
| 5 | Cara satwa didapat: misi lapangan, transfer, penemuan, atau kombinasi | Langkah "Rescue" di core loop | Sebelum spesifikasi Stage A |
| 3 | Batas peta pertama dan subhabitat yang masuk | Level design Stage A | Sebelum spesifikasi Stage A |
| 4 | Empat spesies MVP | Scope Stage B | Setelah prototipe |
| 8 | Ekonomi, kurva progresi, katalog monetisasi | Scope Stage B | Setelah prototipe |
| 1 | Judul final dan identitas brand | Pemasaran | Paling akhir |

**Temuan ambiguitas tambahan dari pembacaan dokumen:**

1. **Status Stage A belum jelas.** Dokumen 03 berstatus MIXED dan daftar Stage A tidak punya feature ID, padahal 01 §2 mewajibkan ID dan status untuk setiap fitur penting.
2. **Belum ada fitur berstatus SPECIFIED.** Secara aturan, implementasi belum boleh dimulai sampai spesifikasi dan kriteria penerimaan ditulis dan disetujui.
3. **Multiplayer di prototipe.** Pillar F dan janji produk menyebut kunjungan antar-suaka, tapi Stage A tidak menyebutnya. Uji multiplayer baru muncul di Stage B.
4. **Lokalisasi di prototipe.** CORE-001 sudah APPROVED, tapi Stage A tidak menyebut UI dua bahasa. Perlu kepastian apakah teks prototipe sudah memakai kunci lokalisasi.
5. **Model waktu dalam game.** Visi menuntut perilaku satwa "sepanjang hari", tapi siklus siang-malam dan skala waktunya belum didefinisikan.
6. **Status ekonomi.** Coins dan Research Points disebut "current proposed baseline" (setara PROPOSED), sementara ECON-001 baru APPROVED DIRECTION. Stage A tidak menyebut mata uang sama sekali.
7. **Hak tulis dokumen.** ChatGPT memelihara spesifikasi dan Claude Idea Manager memelihara decision log, tapi belum jelas siapa yang meng-commit perubahan ke repo dan siapa yang menyetujuinya.
8. **Peran QA/Finishing tidak ada di protokol.** Verifikasi saat ini dilakukan Builder (Stage 6) dan Project Owner yang menguji di Studio.
9. **Lokasi folder.** README menyarankan `/docs/project-bible/`, sedangkan repo menaruh paketnya di root sebagai `Wildlife_Rescue_Park_Project_Bible_v1.0/`. Risikonya kecil, tapi rujukan path di brief dan dokumen harus konsisten.

## 6. BIOLOGICAL RESEARCH REQUIRED

Belum ada fakta biologis yang boleh dijadikan aturan gameplay. Untuk dua spesies prototipe, setiap topik di bawah harus diriset dan dicatat dengan sumber, tanggal akses, dan catatan tingkat keyakinan (01 §4):

- Nama ilmiah dan subspesies yang dipakai
- Sebaran asli dan status endemik, dicatat terpisah dari asosiasi habitat
- Asosiasi habitat dan syarat lingkungan, termasuk mana yang aturan keras dan mana yang faktor kualitas
- Pola makan, cara mencari makan, dan pola aktivitas harian
- Mode lokomosi dan kebutuhan ruang gerak
- Struktur sosial dan ukuran kelompok yang realistis untuk game
- Perilaku istirahat, sarang, atau tidur
- Tahap hidup dan hubungan induk-anak, sebagai referensi saja karena sistemnya ditunda
- Status konservasi dan catatan etis penggambaran

Fokus khusus dari catatan roster (03 §4): orangutan untuk memanjat, mencari makan, sarang/istirahat, dan induk-anak; bekantan untuk perilaku kelompok, gerak di dahan, makan, dan pengamatan di tepi sungai. REKOMENDASI: spesies ekspansi (beruang madu, rangkong badak, gajah, tapir) diriset setelah prototipe terbukti.

## 7. TECHNICAL RISKS

| Risiko | Kenapa berisiko | Dampak |
| --- | --- | --- |
| Navigasi arboreal | Perlu dibuktikan apakah pathfinding bawaan Roblox cukup untuk gerak di kanopi; kemungkinan butuh graf navigasi kustom | Tinggi: inti fantasi orangutan |
| Biaya server AI satwa | Logika per-frame untuk setiap satwa membebani server multiplayer | Tinggi: performa dan skala |
| Produksi animasi | Dua rig non-humanoid dengan banyak state, sementara pipeline belum diputuskan | Tinggi: kemungkinan biaya konten terbesar |
| Persistensi individu satwa | Catatan individu, relasi keluarga, dan layout suaka harus tahan retry, shutdown, dan kegagalan sebagian | Tinggi: data hilang merusak kepercayaan pemain |
| Performa mobile | Vegetasi hutan yang padat, air, dan banyak satwa membebani perangkat kelas bawah | Tinggi: mobile adalah platform prioritas |
| Replikasi gerak satwa | Gerak harus terlihat konsisten di semua klien tanpa membebani jaringan | Sedang |
| Validasi penempatan | Harus server-authoritative dan tahan exploit, tapi tetap cepat memberi alasan penolakan | Sedang |
| Fisika kano | Kontrol perahu di layar sentuh dan interaksinya dengan air | Sedang |
| Scope creep | Sistem lifecycle, breeding, dan ekonomi bisa tertarik ke prototipe lewat catatan roster | Sedang |

**Keputusan model data yang perlu diambil lebih awal:**

1. Skema profil spesies: atribut, aturan keras vs faktor kualitas, serta sumber dan tingkat keyakinan.
2. Skema individu satwa: field yang disimpan permanen vs state sementara. State animasi tidak boleh disimpan sebagai data permanen (03 §5).
3. Representasi zona habitat, dan cara objek ditandai sebagai elemen ekologis atau estetika.
4. Model dunia pemain dan kunci penyimpanannya, bergantung pada open decision #2.
5. Versi skema save dan strategi migrasi sejak data pertama.
6. Kode alasan penolakan penempatan yang bisa dilokalisasi ke dua bahasa.

## 8. RECOMMENDED TECHNICAL DISCOVERY PLAN

Semua item di bawah adalah REKOMENDASI investigasi, bukan implementasi. Setiap investigasi menghasilkan laporan temuan dan opsi, lalu keputusannya kembali ke Project Owner.

| # | Investigasi | Pertanyaan yang dijawab | Hasil | Bergantung pada |
| --- | --- | --- | --- | --- |
| D1 | Organisasi proyek | Native Studio, Rojo + Git, atau hybrid? | Perbandingan trade-off: diff dan review kode lewat Git vs aset dan terrain yang tetap tinggal di place file | Open decision #9 |
| D2 | Model konfigurasi spesies dan habitat | Bagaimana profil spesies dan habitat disimpan sebagai data, bukan logika yang ditulis ulang? | Draf skema untuk direview, bukan final | Riset §6; bisa jalan paralel dengan data contoh berlabel |
| D3 | Validator penempatan server-authoritative | Bisakah server memvalidasi zona terhadap aturan keras spesies dan mengembalikan alasan penolakan? | Spike kecil dan catatan exploit | D2, open decision #6 |
| D4 | Prototipe AI satwa | Berapa beban server untuk N satwa dengan 4–5 state dan detail simulasi berbasis jarak? | Angka beban server yang terukur | D2 |
| D5 | Kelayakan navigasi | Cukupkah pathfinding bawaan untuk satu spesies darat/arboreal dan satu spesies tepi sungai? | Demo gerak dan rekomendasi pendekatan | Open decision #10 |
| D6 | Persistensi | Bagaimana layout suaka dan catatan individu satwa disimpan dengan aman? | Rancangan alur simpan, retry, dan versi skema | Open decisions #2 dan #7 |
| D7 | Batas performa mobile | Berapa kepadatan vegetasi, satwa, dan air yang aman di perangkat target? | Anggaran performa awal | Daftar perangkat uji dari Project Owner |
| D8 | Kelayakan kano (tambahan, karena kano masuk Stage A) | Apakah kano sederhana layak di mobile dan desktop? | Spike kontrol dan fisika | Open decision #3 |

**Urutan yang disarankan:**

1. Project Owner memutuskan open decisions #2, #6, #9, dan #10.
2. D1 dan D2.
3. D3, D4, dan D5 secara paralel.
4. D6 dan D7.
5. D8.

Jadwal 11–12 minggu yang pernah dibahas tidak dianggap jaminan. Estimasi ulang dilakukan setelah discovery dan scope prototipe disepakati (05).

## 9. AGENT ASSIGNMENTS

Peran mengikuti protokol (02 §1). Tim Claude terdiri dari lima agent; pemetaan di bawah perlu dikonfirmasi Project Owner.

| Agent tim | Peran di protokol | Kontribusi di tahap onboarding dan discovery |
| --- | --- | --- |
| Manajer | Claude Assistant Manager | Menerima tugas (intake), menyusun brief dengan template 02 §3, memastikan agent membaca dokumen yang relevan, melacak status dan dependensi, lalu menggabungkan laporan. Tidak mengambil keputusan produk. |
| Analis | Claude Idea Analyst | Riset biologis bersumber (§6), analisis kelayakan dan risiko, serta perbandingan opsi untuk open decisions. Rekomendasi selalu diberi label terpisah dari keputusan. |
| Pengelola Ide | Claude Idea Manager | Memelihara backlog dan feature registry beserta ID dan statusnya, tautan dokumen, dan draf entri decision log untuk disetujui. Di proyek ini tidak merancang fitur; ide dari tim Claude masuk sebagai PROPOSED. |
| Pembangun | Claude Builder / Engineering Agents | Menjalankan spike D1–D8 setelah disetujui dan melapor dengan template 02 §4. Tidak menulis production code sebelum fitur berstatus SPECIFIED dan ditugaskan. |
| Finishing | Belum ada di protokol | Usulan: pemeriksa independen di Stage 6 yang memverifikasi tiap kriteria penerimaan dengan bukti uji Studio, terpisah dari agent yang membangun. Perlu persetujuan Project Owner sebelum dipakai. |

Di luar tim Claude: **Project Owner** memutuskan, menyetujui scope, menguji di Roblox Studio, dan menjembatani ChatGPT dengan tim Claude. **ChatGPT** mengembangkan arah produk, menulis spesifikasi dan kriteria penerimaan, serta mereview laporan tim Claude terhadap maksud produk.

## 10. QUESTIONS FOR THE PROJECT OWNER

1. Apakah daftar Stage A di 03 §10 sudah disetujui sebagai scope prototipe, dan kapan item-itemnya diberi feature ID dan status?
2. Model dunia pemain mana yang dipilih (open decision #2)?
3. Alur kerja teknis mana yang dipakai: native Studio, Rojo + Git, atau hybrid (#9)?
4. Kapan model penempatan bangunan (#6) dan pipeline animasi/standar rig (#10) diputuskan?
5. Apakah prototipe sudah perlu multiplayer, atau cukup satu pemain per server?
6. Apakah teks prototipe wajib dua bahasa, atau cukup disiapkan kunci lokalisasinya?
7. Bagaimana siklus siang-malam dan skala waktu dalam game akan ditentukan, dan oleh siapa?
8. Siapa yang meng-commit perubahan dokumen ke repo, dan bagaimana alur persetujuannya?
9. Apakah agent Finishing disetujui sebagai pemeriksa independen di Stage 6?
10. Perangkat apa yang dipakai sebagai target uji mobile?
11. Apakah repo ini nanti juga menampung kode game, dan apakah paket dokumen akan dipindah ke `/docs/project-bible/` sesuai README?

## CONFIRMATION

- I understand that approved product decisions may not be silently changed.
- I understand that unapproved ideas must not be implemented as final requirements.
- I understand that generated code is not complete until tested and verified.

## Changelog

| Tanggal | Versi | Bagian | Perubahan | Alasan |
|---|---|---|---|---|
| 2026-12-10 | 0.1.1 | Header, catatan ekspor | Status UNDER_REVIEW selama PR #5 terbuka (status isi tetap PROPOSED). Catatan ekspor menjelaskan bahwa rujukan persetujuan Project Owner di laporan ini bersifat historis (sebelum DR-011). Isi laporan tidak berubah | Review Product Director pada PR #5 |
| 2026-12-10 | 0.1.0 | Seluruh dokumen | Diekspor dari artifact Claude ke repo: tabel header, catatan ekspor, dan changelog ditambahkan; byline dihapus. Isi laporan tidak berubah | Fase 2, instruksi ChatGPT (DR-011) |
