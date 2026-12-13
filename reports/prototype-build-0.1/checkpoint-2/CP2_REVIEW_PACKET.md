# Checkpoint 2 Review Packet — Prototype Build 0.1

| Field | Isi |
|---|---|
| Dokumen | `reports/prototype-build-0.1/checkpoint-2/CP2_REVIEW_PACKET.md` |
| Versi | 0.1.0 |
| Status | PROPOSED (paket review; Checkpoint 2 berstatus READY FOR REVIEW) |
| Tanggal | 2026-12-13 |
| Penanggung jawab | Claude Assistant Manager |
| Persetujuan | Belum ada. Menunggu review Product Director |
| Terkait | [CP2 Build Report](CP2_REPORT.md); Product Bible v1.2 (`docs/product/WILDLIFE_RESCUE_PARK_PRODUCT_BIBLE.md` di `main` `08eaa2f`); Development Directive PB v1.2 (2026-12-12); Build Day Handoff (2026-12-13) |

Paket ini memakai format laporan A–J dari Development Directive. Rincian teknis ada di [CP2_REPORT.md](CP2_REPORT.md); di sini hanya ringkasan, bukti, dan hasil uji baru.

## A. Task & Checkpoint

Prototype Build 0.1 — **Checkpoint 2: Blender Tree Asset Test**. Isinya satu pohon hutan hujan tropis dibuat lewat pipeline Blender → Roblox Studio, lalu diukur dan diuji.

Pembuatan pohon dan uji visualnya selesai pada 2026-12-10. Pada 2026-12-13 tidak ada pekerjaan yang diulang. Yang dikerjakan hanya:
- melengkapi pengukuran performa yang sebelumnya tidak sah;
- menyusun paket review ini di branch bersih yang hanya berisi pekerjaan CP1 dan CP2.

## B. Product Bible Reference

**Versi acuan:** Product Bible v1.2 (`main` `08eaa2f`).

| Bagian | Isi yang dipakai |
|---|---|
| §19.6 Phase 3, Checkpoint 2 | Satu pohon representatif; simpan file sumber dan script; ekspor dan impor ke Studio; ukur skala, siluet dekat/jauh, material, segitiga, collision, ukuran file, dan performa; catat keterbatasan pipeline |
| §19.5 Phase 2, aktivitas 3–4 | Validasi satu jalur ekspor Blender → Roblox; ukur anggaran aset |
| §13.1 Art direction (APPROVED FOR PROTOTYPE 0.1) | Stylized Natural Realism |
| §13.2 Technical guardrails | Performa mobile; simpan sumber dan dokumentasikan geometri, material, collision, ukuran file, hasil di Studio; Rojo tidak diaktifkan |
| §14 / §19.18 | Langkah berikutnya: selesaikan bukti CP2, lalu review PD. CP3 hanya setelah CP2 diterima |

- **Decision ID:** PD-001 sampai PD-008 tidak mengatur CP2 secara langsung. PD-009 (dokumentasi) berlaku untuk pencatatan.
- **Requirement ID:** belum ada ID `WRP-*` untuk pipeline aset atau anggaran performa. Saya tidak membuat ID sendiri (lihat bagian I).

## C. Implementation Summary

- **Pohon.** Satu pohon kanopi dataran rendah Borneo dibuat oleh script Python Blender dengan seed tetap 1210, jadi hasilnya bisa dibuat ulang persis.
  - Bentuk: batang condong dan meruncing, lima banir papan, percabangan simpodial (tiga dahan utama), dan tajuk asimetris dari gumpalan daun berlapis tiga warna.
  - Ukuran: tinggi 38,8 stud, 6.756 segitiga dalam 4 mesh (Wood, Leaves_Inner, Leaves_Mid, Leaves_Top).
  - Versi pertama saya tolak sendiri karena tajuknya terlalu low-poly.
- **Ekspor dan unggah.** Pohon diekspor ke FBX dan diunggah sekali lewat Open Cloud dengan persetujuan PO. Aset `111074232210205` lolos moderasi dan tercatat di akun pribadi PO.
- **Perbaikan setelah impor.** Skala (importer mengecilkan ×57,49), rotasi (−134,9°), dan warna (datang abu-abu) diperbaiki dan dicek terhadap sumber. Semua part di-anchor.
- **Penempatan.** Pohon dipasang di place prototipe lokal pada (−61,0; 8,3; 64,4) dengan collider silinder tak terlihat. Mesh-nya sendiri tidak bertabrakan.

## D. Changed Files

Branch ini dibuat dari `main` `08eaa2f`. Isinya commit CP1 dan CP2 yang di-cherry-pick dari `prototype/build-0.1-evidence`, ditambah commit paket ini. File yang ditambah (tidak ada file yang diubah atau dihapus di luar folder ini):

**Checkpoint 1**
- `reports/prototype-build-0.1/BUILD_REPORT.md`
- `reports/prototype-build-0.1/evidence/` (5 gambar):
  - `01-map-overview.jpg`
  - `02-forest-player-view.jpg`
  - `03-river-area.jpg`
  - `04-vegetation-detail.jpg`
  - `05-studio-explorer.jpg`

**Checkpoint 2**
- `reports/prototype-build-0.1/checkpoint-2/CP2_REPORT.md` (diperbarui ke 0.2.0 dengan hasil performa)
- `reports/prototype-build-0.1/checkpoint-2/CP2_REVIEW_PACKET.md` (baru, dokumen ini)
- `reports/prototype-build-0.1/checkpoint-2/asset/`:
  - `generate_wrp_tropical_tree_01.py`: script sumber
  - `WRP_TropicalTree_01.blend`: file sumber Blender, 292.317 B
  - `WRP_TropicalTree_01.fbx`: hasil ekspor yang dipakai di Studio, 268.236 B
- `reports/prototype-build-0.1/checkpoint-2/evidence/` (7 gambar):
  - `01-blender-tree-full.jpg`
  - `02-blender-buttress-closeup.jpg`
  - `03-blender-v1-rejected.jpg`
  - `04-studio-full-tree-30-studs.jpg`
  - `05-studio-near-player-view.jpg`
  - `06-studio-scale-reference-5-studs.jpg`
  - `07-studio-far-110-studs.jpg`

## E. Git Evidence

| Item | Nilai |
|---|---|
| Branch review | `prototype/build-0.1-cp2-review` (dari `main` `08eaa2f`) |
| Commit CP1 | `b3b4a4a`, `0d4fdd2` (salinan cherry-pick dari `0a34edf`, `2af43d0`) |
| Commit CP2 | `7f3717c` (salinan cherry-pick dari `a970d3d`) |
| Commit paket review | Dicatat di deskripsi PR dan laporan chat |
| PR | Draft PR ke `main`, hanya untuk review. Jangan di-merge sebelum PD menerima CP2 |
| Branch lama | `prototype/build-0.1-evidence` (`b529122`) tetap ada dan berisi pekerjaan di luar CP2 (lihat bagian H) |

## F. Testing Results

| Uji | Hasil | Status |
|---|---|---|
| Skala dan proporsi | Tinggi 38,8 stud (sama dengan Blender), batang ±3,5 stud dibanding balok avatar 5 stud. Mapping sumbu adalah rotasi murni, bukan cermin | Lulus |
| Siluet dekat dan jauh | Terbaca sebagai pohon bercabang asimetris pada jarak 30 dan 110 stud (gambar 04–07) | Menunggu penilaian PD |
| Material | Wood untuk kayu, LeafyGrass untuk daun; warna diisi dari nilai sumber yang dikonversi ke sRGB | Menunggu penilaian PD |
| Segitiga | 6.756 total; mesh terbesar 2.324 | Terukur |
| Collision | Raycast mengenai collider batang dan menembus tajuk; jalur melingkar 5,2 stud dari sumbu batang; agen bisa lewat di bawah tajuk. Banir bisa ditembus | Lulus, dengan catatan |
| Ukuran file | FBX 268 KB, .blend 292 KB, script 8,7 KB; place naik 6.090 B | Terukur |
| Performa (baru, 2026-12-13) | Lihat tabel di bawah | Terukur di PC saja |

### Hasil performa

**Lingkungan uji:**
- Roblox Studio, Play solo, data diambil di sisi Client.
- PC Project Owner; spesifikasinya belum dicatat.
- Jendela Studio aktif. Sebelumnya Studio membatasi render ke 15 FPS saat jendelanya tidak aktif; itulah sebabnya angka di laporan CP2 versi 0.1.0 tidak sah.
- Quality level Automatic.
- Place: salinan uji `perf_test\WRP_CP2_PerfTest.rbxl`, isinya sama persis dengan kondisi CP2 (SHA-256 `35fea30e…`).
- Tiap kondisi diukur selama 239 frame dengan kamera Scriptable di posisi tetap.

| Kondisi | Waktu frame rata-rata | FPS | p95 | renderCPU |
|---|---|---|---|---|
| A. Dekat, pohon uji disembunyikan | 17,81 ms | 56,1 | 25,69 ms | 12,77 ms |
| B. Dekat, 1 pohon uji | 17,77 ms | 56,3 | 23,63 ms | 17,10 ms |
| C. Luas, 1 pohon uji + pohon blockout | 18,93 ms | 52,8 | 25,58 ms | 14,05 ms |
| D. Luas, 1 + 59 salinan (±405 ribu segitiga) | 28,80 ms | 34,7 | 31,67 ms | 27,72 ms |
| E. Dekat, 1 + 59 salinan | 33,40 ms | 29,9 | 36,28 ms | 31,48 ms |

**Kesimpulan:**
- Satu pohon tidak mengubah waktu frame secara terukur (A dibanding B).
- 60 pohon dengan mesh yang sama menaikkan waktu frame ±10–16 ms di PC ini. Biaya render per pohon cukup besar.
- Kalau model ini dipakai massal tanpa optimasi, target mobile hampir pasti tidak tercapai. Ini batasan penting sebelum CP3.
- Memori per kategori mesh tetap 4,84 MB di semua kondisi, karena mesh dipakai bersama. Memori total proses naik-turun oleh noise, jadi tidak bisa dipakai.
- **Belum diukur:** MicroProfiler (dump butuh UI Studio) dan perangkat Android.

## G. Visual Evidence

Gambar CP2 ada di [`evidence/`](evidence/): 3 dari Blender dan 4 dari Studio, semuanya tangkapan aktual. Penjelasan per gambar ada di [CP2_REPORT §2](CP2_REPORT.md#2-bukti-visual). Uji performa tidak menghasilkan gambar baru.

## H. Known Limitations

### Keterbatasan pipeline

1. **FBX dari Blender terbaca dalam sentimeter** dan dikecilkan otomatis supaya muat dalam batas 2.048 stud. Dalam uji lain di luar CP2, GLB masuk dengan skala 1:1. Rekomendasi: GLB sebagai format ekspor standar.
2. **Warna material hilang saat impor** (jadi abu-abu bawaan) dan harus diisi ulang di Studio.
3. **Aset masuk sebagai package.** Perbaikan di place tidak ikut ke aset di Roblox; aset itu masih versi mentah.
4. **Setiap unggahan menjadi aset permanen** di akun pengunggah. Kepemilikan final (REG-Q7) belum diputuskan.
5. **Izin Open Cloud di Studio MCP berlaku per place.** File lokal tidak bisa diberi izin aset, jadi unggahan dijalankan lewat sambungan place "Taman Penyelamatan Kehidupan Liar" (hanya panggilan API; isi place itu tidak diubah).
6. **Performa harus diukur dengan jendela Studio aktif.** `video_capture` tidak didukung perangkat ini, dan MicroProfiler belum bisa diambil lewat tool.
7. **Mesh Roblox satu sisi.** Daun tipis harus dibuat dua sisi.
8. **Collider batang dibuat terpisah** dan tidak mengikuti banir maupun kemiringan batang.

### Konflik yang harus diketahui PD

Pada 2026-12-10 18:13 WIB, setelah CP2 dilaporkan, Project Owner meng-override instruksi PD dan meminta semua pohon diganti. Konflik ini sudah saya laporkan sesuai DR-011 sebelum PO memutuskan. Hasilnya, "forest pass" di commit `b529122` (branch `prototype/build-0.1-evidence`):
- 15 model vegetasi;
- semua 168 pohon blockout diganti;
- 818 tanaman bawah;
- variasi tepian sungai;
- ramp di ujung dek.

Pekerjaan ini setara Checkpoint 3 dan bertentangan dengan Product Bible v1.2 (§19.6: CP3 belum diizinkan; §14: jangan banyak varian sebelum pohon pertama lolos). Product Bible v1.2 juga belum mencatat override ini.

Yang saya lakukan:
- **Tidak membatalkan dan tidak melanjutkan** pekerjaan itu. Pembatalan tanpa keputusan baru akan menghapus hasil yang disetujui PO, sedangkan melanjutkannya melanggar arahan terbaru.
- Place utama `WRP_Prototype_Build01.rbxl` sekarang memuat forest pass. Kondisi CP2 murni tersimpan di `backups\WRP_Prototype_Build01_CP2_before_forest_pass.rbxl`.
- Saya mengukur performa forest pass dengan kamera yang sama, supaya PD punya data:

| Forest pass | Waktu frame rata-rata | FPS |
|---|---|---|
| Dekat (kamera A/B) | 29,51 ms | 33,9 |
| Luas (kamera C/D) | 45,23 ms | 22,1 |
| Sungai | 20,45 ms | 48,9 |
| Sungai, tanaman bawah disembunyikan | 18,41 ms | 54,3 |

  Dengan ±1,31 juta segitiga, forest pass **belum layak performa** dan butuh optimasi sebelum bisa dinilai.

## I. Next Recommendation

1. **PD mereview CP2** dari branch dan paket ini: terima, minta perbaikan, atau tolak.
2. **PD memutuskan nasib forest pass:**
   - pertahankan sebagai bahan CP3 yang belum diterima;
   - kembalikan place ke kondisi CP2; atau
   - jadikan dasar CP3 dengan syarat optimasi.

   Apa pun keputusannya, perlu pencatatan override PO di Product Bible (§14, §19.6, riwayat keputusan). Ini belum dilakukan, karena perubahan Product Bible adalah wewenang PD dan PO.
3. **Kalau CP2 diterima,** syarat masuk CP3 yang disarankan:
   - anggaran segitiga per jenis pohon, ditetapkan dari profiling;
   - LOD/impostor atau mesh daun yang lebih ringan;
   - StreamingEnabled;
   - uji di satu perangkat Android.
4. **Requirement ID yang diusulkan untuk dicatat PD:**
   - `WRP-TEC-001` — standar pipeline aset: GLB, sumber disimpan, seed tetap.
   - `WRP-TEC-002` — anggaran dan metode ukur performa.

## J. Checkpoint Status

- **Checkpoint 2: READY FOR REVIEW.**
- Checkpoint 3: NOT STARTED menurut otorisasi resmi. Forest pass yang dibuat atas override PO dikerjakan di luar otorisasi itu dan belum ditinjau.

## Changelog

| Tanggal | Versi | Bagian | Perubahan | Alasan |
|---|---|---|---|---|
| 2026-12-13 | 0.1.0 | Semua | Paket review CP2 pertama dalam format A–J, dengan hasil performa Play mode | Development Directive PB v1.2 dan Build Day Handoff |
