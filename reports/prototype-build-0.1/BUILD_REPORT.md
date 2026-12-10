# Build Report — Prototype Build 0.1, Checkpoint 1

| Field | Isi |
|---|---|
| Dokumen | `reports/prototype-build-0.1/BUILD_REPORT.md` |
| Versi | 0.1.0 |
| Status | PROPOSED (laporan checkpoint, menunggu evaluasi Product Director) |
| Tanggal | 2026-12-10 |
| Penanggung jawab | Claude Assistant Manager |
| Persetujuan | Belum ada. Evaluasi Checkpoint 1 oleh ChatGPT sebagai Product Director (DR-011) |
| Terkait | Build Directive Prototype Build 0.1 (Product Director, 2026-12-10); [Project Status](../PROJECT_STATUS.md); Technical Discovery Report (masih di [PR #5](https://github.com/nizzarss/wildlife-rescue-park/pull/5)) |

## 1. Ringkasan

Checkpoint 1 (Environment Blockout) selesai di place prototipe terpisah yang disimpan sebagai file lokal di komputer Project Owner. Place itu tidak di-publish dan tidak menyentuh project produksi. Map sekitar 512 × 512 stud memuat hutan dataran rendah Borneo (Zona A) dan sungai air tawar dengan hutan tepi sungai (Zona B) yang tersambung lewat tepian landai, jalur pengunjung, struktur pengamatan, dan dua area perlindungan satwa yang terpisah dari jalur. Tata ruang dan navigasi sudah terbukti; kualitas visual hutan masih tahap blockout. Pekerjaan berhenti di Checkpoint 1 sampai Product Director mengevaluasi.

## 2. Bukti visual

Semua gambar diambil langsung dari place di Roblox Studio pada 2026-12-10, bukan gambar konsep atau render terpisah. Gambar 01–04 diambil dengan alat tangkap viewport Studio (867 × 429 piksel, ukuran viewport saat itu); gambar 05 adalah tangkapan jendela Studio (1300 × 697 piksel). Satu-satunya perubahan pada gambar: foto profil akun di pojok kanan atas gambar 05 ditutup.

| No | File | Isi |
|---|---|---|
| 1 | [`evidence/01-map-overview.jpg`](evidence/01-map-overview.jpg) | Tampak atas seluruh map. Sungai di kanan (timur), spawn di bawah (selatan) |
| 2 | [`evidence/02-forest-player-view.jpg`](evidence/02-forest-player-view.jpg) | Sudut pandang pemain (ketinggian mata) di jalur hutan |
| 3 | [`evidence/03-river-area.jpg`](evidence/03-river-area.jpg) | Tepian barat menurun ke sungai, dermaga, dan boardwalk di kejauhan |
| 4 | [`evidence/04-vegetation-detail.jpg`](evidence/04-vegetation-detail.jpg) | Detail jalur tanah, permukaan terrain, dan pohon placeholder |
| 5 | [`evidence/05-studio-explorer.jpg`](evidence/05-studio-explorer.jpg) | Jendela Roblox Studio dengan panel Explorer, viewport, dan panel Rojo |

File project (`.rbxl`, sekitar 150 KB) tidak dimasukkan ke repo karena tidak diperlukan untuk review awal. File itu tetap tersimpan di komputer Project Owner.

## 3. Fitur yang selesai

| Bagian | Hasil |
|---|---|
| Terrain | Sekitar 512 × 512 stud dengan kontur dan elevasi bervariasi, bukit berbatu di barat, tepi map menanjak sebagai batas alami, dan dinding tak terlihat di batas map |
| Zona A — hutan dataran rendah | Barat dan tengah map |
| Zona B — sungai dan hutan tepi sungai | Sungai berkelok di timur, lebar 30–50 stud, dasar lebih dalam di tengah; tepian berlumpur menurun bertahap dari lantai hutan ke air |
| Jalur pengunjung | Jalan tanah dari spawn ke dek pengamatan hutan, boardwalk tepi sungai, dermaga, dan jembatan ke titik pandang di tepi timur |
| Struktur | Dek pengamatan hutan dengan tangga; boardwalk tepi sungai dengan platform pengamatan dan pegangan; dermaga kecil; jembatan dengan pegangan dan ramp di kedua ujung |
| Area perlindungan satwa | Kanopi hutan di barat laut (calon habitat orangutan) dan tepi sungai timur bagian utara (calon habitat bekantan). Dibatasi pagar dan papan "Protected Wildlife Area / Area Perlindungan Satwa"; tidak ada jalur pengunjung di dalamnya; masing-masing punya lahan terbuka untuk habitat berikutnya |
| Spawn | `VisitorSpawn` di area pintu masuk selatan |
| Vegetasi blockout | 168 pohon placeholder dalam empat lapis: 12 pohon menjulang (56–74 stud), 70 kanopi (30–42 stud), 60 understory (10–17 stud), 26 pohon tepi sungai. Batang punya collision, tajuk tidak |
| Lighting | Siang alami, belum dikunci: ClockTime 10.25, GeographicLatitude 1, Brightness 2.2, Atmosphere Density 0.3 / Haze 1.1 / Glare 0.15, Bloom 0.25, SunRays 0.04, DepthOfField mati; air hijau kecokelatan dengan transparansi 0.35 |
| Penanda tahap berikutnya | Enam part zona tak terlihat dengan atribut `ZoneType` dan `Notes`, dan delapan titik rute pengunjung |

Struktur di Explorer:

```
Workspace/WRP_Prototype_Build01        (atribut Build = 0.1, Checkpoint = 1)
  Structures    Boardwalk_RiversideObservation, Dock_River, Bridge_River,
                ObservationDeck_Forest, Fences (3), Signs (2)
  Zones         ZoneA_LowlandRainforest, ZoneB_RiverineForest,
                Protected_CanopyArea, Protected_RiverbankArea,
                Clearing_FutureHabitat_Canopy, Clearing_FutureHabitat_Riverbank
  VisitorRoute  8 titik rute (Spawn sampai EastViewpoint)
  Spawn         VisitorSpawn
  Boundaries    4 dinding tak terlihat
  Vegetation/Trees_Blockout   Emergent (12), Canopy (70), Understory (60), Riverine (26)
ServerStorage/_Unused_DefaultTemplate   Baseplate dan SpawnLocation bawaan (dipindah, tidak dihapus)
```

## 4. Status performa dan navigasi

| Pemeriksaan | Hasil |
|---|---|
| Jumlah objek build | 653 part, 177 model (di luar terrain) |
| Terrain | Sekitar 16.400 kolom voxel 4 stud, dibuat dengan script ber-seed tetap sehingga bisa dibuat ulang persis |
| StreamingEnabled | Aktif (bawaan), belum disetel |
| Rute (PathfindingService, mode Edit) | 5 dari 5 berhasil: Spawn → dek hutan 254 stud; Spawn → boardwalk 269 stud; Spawn → dermaga 188 stud; Spawn → titik pandang timur lewat jembatan 268 stud; dek hutan → dermaga 246 stud. Tiga rute butuh satu lompatan kecil, kemungkinan saat naik ke lantai boardwalk atau dermaga |
| Walkthrough karakter (mode Play) | Berhasil: Spawn → simpang hutan → boardwalk → platform pengamatan → dermaga |
| FPS, MicroProfiler, memori | Belum diukur |
| Uji di perangkat mobile | Belum dilakukan; menunggu konfirmasi perangkat Android dari Project Owner |

## 5. Kendala

1. **Video walkthrough tidak tersedia.** Perekam video Studio menolak dengan pesan `NoDeviceSupport` di komputer Project Owner. Bila video dibutuhkan, Project Owner dapat merekam sendiri saat playtest dengan tombol Video Record di Studio atau Xbox Game Bar.
2. **Rojo.** Plugin Rojo 7.7.0 terpasang di Studio dengan status belum terhubung, dan CLI Rojo kemungkinan terpasang lewat Rokit. Sesuai Build Directive, Rojo tidak dikonfigurasi atau disinkronkan. Laporan awal Checkpoint 1 di chat sempat menyebut plugin tidak terlihat; itu keliru dan sudah dikoreksi.
3. **Tangkapan Lighting.** Alat tangkap Studio hanya merekam viewport, jadi nilai Lighting ditulis di bagian 3, bukan sebagai gambar panel Properties.
4. **Ukuran gambar.** Viewport Studio di komputer Project Owner sekitar 867 × 429 piksel karena panel Toolbox, Terrain Editor, dan Explorer terbuka. Panel Explorer juga sempit sehingga nama folder terpotong di gambar 05; struktur lengkap ditulis di bagian 3.

## 6. Pekerjaan yang belum selesai

Sengaja ditunda sampai Checkpoint 1 dievaluasi, sesuai Build Directive.

| Bagian | Kondisi sekarang | Rencana |
|---|---|---|
| Kualitas pohon | Placeholder bentuk "lolipop" dan jarang; kanopi belum menutup, jadi suasananya masih seperti taman, belum hutan tropis | Checkpoint 2: satu model pohon dari Blender. Checkpoint 3: variasi dan kepadatan |
| Lapisan bawah hutan | Belum ada pakis, semak rendah, akar, atau batu | Checkpoint 3 |
| Tepian sungai | Lebar sungai bervariasi, tetapi pita lumpur di tepian masih seragam sehingga terlihat seperti saluran | Checkpoint 3 |
| Keterbacaan jalur | Jalan tanah kurang kontras di beberapa bagian | Checkpoint 3 |
| Lighting | Nilai awal, belum dibandingkan di beberapa jam atau di perangkat mobile | Checkpoint 3 |
| Performa | Belum ada pengukuran FPS dan uji mobile | Setelah perangkat baseline dikonfirmasi |

## 7. Keputusan yang diminta dari Product Director

1. Apakah tata ruang Checkpoint 1 diterima, atau ada revisi tata ruang sebelum lanjut?
2. Bila diterima, apakah Checkpoint 2 (satu model pohon dari Blender) boleh dimulai?
3. Apakah video walkthrough tetap dibutuhkan?

## Changelog

| Tanggal | Versi | Bagian | Perubahan | Alasan |
|---|---|---|---|---|
| 2026-12-10 | 0.1.0 | Seluruh dokumen | Laporan Checkpoint 1 dan lima bukti visual dibuat | Permintaan Product Director: bukti evaluasi lewat GitHub karena batas unggah file |
