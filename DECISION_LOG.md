# BENGKEL LIVE — DECISION LOG

Dokumen ini merupakan catatan resmi seluruh keputusan penting dalam pengembangan BENGKEL LIVE.

Dokumen ini menjadi salah satu sumber acuan utama bagi Project Owner, Project Lead, Lead Coding Agent, dan Technical Reviewer.

## 1. Status Keputusan

- APPROVED: Sudah disetujui Project Owner.
- PROPOSED: Masih berupa rekomendasi dan belum disetujui.
- PENDING: Menunggu keputusan, pemeriksaan, atau verifikasi.
- REJECTED: Tidak digunakan.
- SUPERSEDED: Telah digantikan atau diperjelas oleh keputusan yang lebih baru.

Tidak ada AI atau anggota tim yang boleh mengubah, membatalkan, atau menafsirkan ulang keputusan APPROVED tanpa persetujuan Project Owner.

Keputusan historis tetap dipertahankan sebagai catatan.

---

## 2. Identitas Proyek

### BL-001 — Nama Proyek
- Keputusan: Nama proyek adalah BENGKEL LIVE.
- Status: APPROVED

### BL-002 — Slogan
- Keputusan: MASUK RUSAK, KELUAR NGAKAK!
- Status: APPROVED

---

## 3. Konsep dan Visual

### BL-003 — Suasana Bengkel
- Keputusan: Bengkel memiliki suasana cerah, colorful, dan menyenangkan.
- Status: APPROVED

### BL-004 — Gaya Karakter
- Keputusan: Karakter menggunakan gaya semi-chibi 3D.
- Status: APPROVED

### BL-005 — Posisi RONNN
- Keputusan: RONNN berada di foreground kiri pada meja host.
- Status: APPROVED

### BL-006 — Posisi Kendaraan
- Keputusan: Mobil berada di tengah area servis dan terlihat jelas dari samping.
- Status: APPROVED

### BL-007 — Posisi Mekanik
- Keputusan: Tiga mekanik bekerja di sekitar mobil pada tiga posisi berbeda.
- Status: APPROVED

### BL-008 — Panel LIVE
- Keputusan: Panel menampilkan komentar, gift, supporter, dan event.
- Status: APPROVED

### BL-009 — Arah Kendaraan
- Keputusan: Kendaraan masuk dari sisi kanan layar.
- Status: APPROVED

---

## 4. Karakter

### BL-010 — RONNN
- Wearpack mekanik abu-abu.
- Rambut terlihat tanpa topi.
- Membawa kunci pas.
- Berperan sebagai host utama.
- Status: APPROVED

### BL-011 — Tiga Mekanik
- Menggunakan wearpack abu-abu.
- Menggunakan topi mekanik.
- Memiliki tiga posisi kerja berbeda.
- Status: APPROVED

---

## 5. Kendaraan dan Servis

### BL-012 — Variasi Kendaraan
- Sedan.
- SUV.
- Sport car.
- Pickup.
- Mobil tua.
- Mobil modifikasi.
- Mobil mewah.
- Mobil kecil absurd dan lucu.
- Status: APPROVED

### BL-013 — Batasan Kendaraan
- Tidak menggunakan monster truck.
- Tidak menggunakan roda berukuran ekstrem.
- Skala kendaraan harus konsisten.
- Siluet pengemudi tetap terlihat di kabin.
- Status: APPROVED

### BL-014 — Durasi Servis
- Durasi normal sekitar 3 detik.
- Durasi maksimal sekitar 6 detik.
- Status: APPROVED

### BL-015 — Animasi Servis
- Animasi harus cepat dan sederhana.
- Tidak menggunakan dongkrak hidrolik.
- Tidak menggunakan peralatan rumit.
- Status: APPROVED

---

## 6. Interaksi LIVE

### BL-016 — Kendaraan Penonton
- Penonton dapat memicu kendaraan virtual melalui interaksi LIVE.
- Status: APPROVED

### BL-017 — Gift Mekanik
- Gift tertentu dapat mengubah pengirim menjadi karakter mekanik.
- Nama karakter menggunakan username pengirim.
- Status: APPROVED

### BL-018 — Durasi Mekanik Tambahan
- Aktif sekitar 3 menit.
- Maksimal 3 mekanik tambahan secara bersamaan.
- Status: APPROVED

Catatan:
Kebijakan ketika seluruh slot mekanik terisi dan aturan aktivasi berulang dari pengirim yang sama masih memerlukan keputusan terpisah sebelum implementasi penuh sistem gift.

---

## 7. Perilaku AI

### BL-019 — Bahasa
- Bahasa utama karakter adalah Bahasa Indonesia.
- Status: APPROVED

### BL-020 — Antrean Dialog
- Dialog menggunakan sistem antrean dan cooldown.
- Karakter tidak boleh berbicara bersamaan tanpa kendali.
- Status: APPROVED

### BL-021 — Roasting
- Roasting berfokus pada kondisi kendaraan.
- Tidak menghina penonton secara pribadi.
- Status: APPROVED

### BL-022 — Moderasi
- Username dan komentar harus melalui penyaringan konten.
- Status: APPROVED

---

## 8. Teknologi

### BL-023 — Workflow Android
- Keputusan historis: Target workflow pengembangan adalah Android-only.
- Status: APPROVED
- Klarifikasi resmi berdasarkan BL-033:

Android tetap menjadi perangkat dan workflow pengembangan utama.

External tools dan CI services boleh digunakan secara terbatas apabila diperlukan, khususnya untuk produksi aset dan validasi.

Pengecualian ini tidak mengubah prinsip Android-first.

BL-023 tetap menjadi bagian dari riwayat keputusan dan harus dibaca bersama BL-033.

### BL-024 — Godot 4 (historical proposal)
- Rekomendasi engine utama pada saat keputusan dibuat.
- Status: SUPERSEDED dalam ruang lingkup Core Prototype oleh BL-037.
- Catatan: BL-037 memberikan persetujuan terbatas untuk Core Prototype saja; status produksi/final tetap belum diputuskan.

### BL-025 — GDScript (historical proposal)
- Rekomendasi bahasa pemrograman pada saat keputusan dibuat.
- Status: SUPERSEDED dalam ruang lingkup Core Prototype oleh BL-038.
- Catatan: BL-038 memberikan persetujuan terbatas untuk Core Prototype saja; status produksi/final tetap belum diputuskan.

### BL-026 — Mobile Renderer
- Rekomendasi renderer historis.
- Status: SUPERSEDED
- Catatan:

Rekomendasi Mobile Renderer sebagai pilihan awal telah digantikan oleh arah pengujian BL-034.

Mobile Renderer tetap menjadi kandidat pembanding, bukan renderer final.

### BL-027 — Format GLB (historical proposal)
- Rekomendasi format aset 3D pada saat keputusan dibuat.
- Status: SUPERSEDED dalam ruang lingkup Core Prototype oleh BL-039.
- Catatan: GLB disetujui sebagai format pertukaran aset Core Prototype saja; pipeline produksi tetap PENDING.

---

## 9. Struktur Tim

### BL-028 — Project Owner
- Memegang keputusan akhir.
- Status: APPROVED

### BL-029 — ChatGPT (historical role)
- Peran sebelumnya: Chief Architect.
- Status: SUPERSEDED untuk tata kelola aktif oleh BL-041.

### BL-030 — Lead Developer assignment (historical role)
- Penugasan Lead Developer sebelumnya.
- Status: SUPERSEDED untuk tata kelola aktif oleh BL-041.

### BL-031 — Gemini
- Peran sebelumnya: Independent Technical Reviewer.
- Status: SUPERSEDED untuk tata kelola aktif oleh BL-041.

### BL-032 — Tata Kelola
- Semua perubahan penting harus terdokumentasi.
- Keputusan APPROVED tidak boleh diubah tanpa izin Project Owner.
- Status: APPROVED

---

## 10. Keputusan yang Masih Menunggu

Daftar ini hanya memuat hal yang benar-benar belum diputuskan atau masih membutuhkan verifikasi.

1. Penetapan engine dan bahasa pemrograman untuk produksi di luar Core Prototype.
2. Penetapan pipeline produksi dan optimasi aset 3D.
3. Verifikasi metode, ketersediaan, kelayakan, dan risiko integrasi TikTok LIVE.
4. Pemilihan penyedia AI.
5. Pemilihan penyedia TTS Bahasa Indonesia.
6. Pemilihan backend hosting dan detail deployment.
7. Penetapan target FPS dan batas penggunaan memori berdasarkan pengujian perangkat nyata.
8. Penetapan anggaran latensi dan biaya AI/TTS.
9. Kebijakan final ketika tiga slot mekanik viewer sudah terisi.
10. Kebijakan kapasitas antrean, deduplikasi event, dan penanganan overflow.
11. Detail teknis implementasi dan pengujian produksi.

### Klarifikasi Status yang Sudah Diselesaikan

- Audit arah workflow Android-only: ARAH DISETUJUI berdasarkan BL-033.
- Arah pengujian renderer: DISETUJUI berdasarkan BL-034.
- Strategi local event simulation sebelum LIVE: DISETUJUI berdasarkan BL-035.
- Arah arsitektur backend AI/TTS: DISETUJUI berdasarkan BL-036.
- Godot 4, GDScript, dan GLB untuk Core Prototype: DISETUJUI secara terbatas berdasarkan BL-037 sampai BL-039.
- Batas scope Core Prototype dan gerbang Phase 1: DISETUJUI berdasarkan BL-040; implementasi tetap menunggu instruksi eksplisit terpisah.

Catatan:
Persetujuan arah arsitektur tidak berarti seluruh provider, parameter numerik, layanan eksternal, atau detail implementasi telah disetujui.

BL-041 sampai BL-045 dicatat sebagai keputusan APPROVED berdasarkan otorisasi Project Owner. Keputusan tersebut tidak mengubah BL-014: durasi servis normal tetap sekitar 3 detik dan maksimal sekitar 6 detik. Kebijakan produksi yang belum disetujui tetap PENDING.

---

## 11. Keputusan Tambahan yang Telah Disetujui

### BL-033 — Android-First Workflow with External Tooling Exception

- Status: APPROVED

Decision:

Android remains the primary development device and workflow.

External tools or CI services may be used when necessary, specifically for asset production and validation.

Scope:

This exception does not change the Android-first development requirement.

- Approved by: Project Owner
- Date: 2026-12-25

### BL-034 — Renderer Testing Baseline

- Status: APPROVED

Decision:

Godot Compatibility Renderer is the baseline for initial Android testing.

Godot Mobile Renderer remains a comparison candidate.

Scope:

This decision does not establish the final renderer.

Final selection requires real-device testing.

- Approved by: Project Owner
- Date: 2026-12-25

### BL-035 — LIVE Integration Development Strategy

- Status: APPROVED

Decision:

A local event simulation system must be implemented and tested before any TikTok LIVE connector integration.

A LIVE connector may only be integrated after its method, availability, feasibility, and operational risks have been verified.

Scope:

The simulation system must work independently of TikTok LIVE.

- Approved by: Project Owner
- Date: 2026-12-25

### BL-036 — AI and TTS Architecture

- Status: APPROVED

Decision:

AI and TTS processing must use a backend proxy.

The architecture must include:

- Dialogue queue.
- TTS audio cache.
- Fallback dialogue.
- Separation between game simulation and AI processing.

Security:

API credentials must not be embedded in the Android application or committed to the repository.

- Approved by: Project Owner
- Date: 2026-12-25

---


### BL-037 — Godot 4 untuk Core Prototype
- Status: APPROVED
- Keputusan: Godot 4 disetujui sebagai game engine khusus Core Prototype.
- Batasan: Persetujuan ini tidak menetapkan engine produksi/final dan tidak mengubah scope di luar Core Prototype.
- Menggantikan BL-024 hanya dalam ruang lingkup Core Prototype.
- Approved by: Project Owner
- Date: 2026-12-25

### BL-038 — GDScript untuk Core Prototype
- Status: APPROVED
- Keputusan: GDScript disetujui sebagai bahasa pemrograman khusus Core Prototype.
- Batasan: Persetujuan ini tidak menetapkan bahasa produksi/final dan tidak mengubah scope di luar Core Prototype.
- Menggantikan BL-025 hanya dalam ruang lingkup Core Prototype.
- Approved by: Project Owner
- Date: 2026-12-25

### BL-039 — GLB untuk Core Prototype
- Status: APPROVED
- Keputusan: GLB disetujui sebagai format pertukaran aset 3D khusus Core Prototype.
- Batasan: Persetujuan ini tidak menetapkan pipeline produksi aset 3D.
- Menggantikan BL-027 hanya dalam ruang lingkup Core Prototype.
- Approved by: Project Owner
- Date: 2026-12-25

### BL-040 — Core Prototype Scope Authorization and Phase Gate
- Status: APPROVED
- Keputusan: Scope Core Prototype sebagaimana dirinci dalam AUTHORIZATION_CORE_PROTOTYPE.md disetujui.
- Batasan: Persetujuan scope bukan perintah untuk memulai implementasi. Phase 1 — Core Prototype implementation tetap HOLD sampai Project Owner memberikan instruksi eksplisit terpisah untuk memulai Phase 1.
- AI/TTS dan connector dalam prototype hanya boleh berupa local stub/simulation.
- Produksi TikTok LIVE, AI/TTS produksi, full gift processing/mechanic activation, deployment, dan paid API usage tidak termasuk scope.
- Approved by: Project Owner
- Date: 2026-12-25

### BL-041 — Struktur Tim Proyek
- Status: APPROVED
- Keputusan: ChatGPT bertindak sebagai Project Lead; Codex sebagai Lead Coding Agent; Gemini sebagai Technical Reviewer.
- Batasan: Project Owner tetap pemegang keputusan akhir. Penugasan ini tidak memberi otorisasi implementasi dan tidak mengubah gerbang Phase 1 pada BL-040.
- Supersedes: Peran aktif BL-029, BL-030, dan BL-031 sebelumnya.
- Approved by: Project Owner
- Date: 2026-12-25

### BL-042 — FIFO Deterministik dan Jalur Lifecycle Langsung
- Status: APPROVED
- Keputusan: Event normal Core Prototype diproses dengan antrean FIFO deterministik. Failure cleanup, session invalidation, dan pemrosesan kendaraan berikutnya tidak boleh tertahan oleh FIFO dan memiliki jalur lifecycle langsung.
- Batasan: Cleanup wajib idempotent; transisi state kendaraan harus konsisten. Tidak menetapkan mekanisme penjadwalan tambahan atau kebijakan antrean produksi.
- Approved by: Project Owner
- Date: 2026-12-25

### BL-043 — Kapasitas Antrean TEST-ONLY
- Status: APPROVED
- Keputusan: Nilai kapasitas antrean sementara hanya boleh digunakan pada fixture pengujian terkontrol dan harus ditandai TEST-ONLY.
- Batasan: Bukan kapasitas runtime, konfigurasi, batas operasional, atau kebijakan overflow produksi. Kapasitas dan overflow produksi tetap PENDING.
- Approved by: Project Owner
- Date: 2026-12-25

### BL-044 — Geometri Primitif Sementara
- Status: APPROVED
- Keputusan: Geometri 3D primitif sementara boleh digunakan untuk scene awal dan pengujian fungsi Core Prototype.
- Batasan: Tidak menggantikan GLB sebagai format pertukaran aset dan tidak menyetujui aset/art direction final.
- Approved by: Project Owner
- Date: 2026-12-25

### BL-045 — Perangkat Android Validasi Utama
- Status: APPROVED
- Keputusan: vivo Y19s ditetapkan sebagai perangkat Android utama untuk validasi fisik Core Prototype. RAM 8 GB dan storage 256 GB dicatat sebagai spesifikasi yang dilaporkan.
- Batasan: Chipset, GPU, versi Android, resolusi, dan kondisi uji aktual perlu diverifikasi. Tidak menetapkan target FPS, batas memori, atau ambang performa baru.
- Approved by: Project Owner
- Date: 2026-12-25



### BL-046 — Phase 1 Core Prototype Implementation Start
- Status: APPROVED
- Keputusan: Project Owner secara eksplisit mengangkat HOLD dan mengizinkan dimulainya implementasi Phase 1 — Core Prototype secara bertahap.
- Target awal: trial fungsional secepatnya, dengan karakter dan aset visual boleh menggunakan placeholder.
- Prioritas implementasi: fondasi project Godot 4/GDScript, scene bengkel 3D sederhana, local event simulator, vehicle lifecycle/state machine, cleanup, dan validasi Android.
- Batasan: tetap berada dalam scope AUTHORIZATION_CORE_PROTOTYPE.md dan BL-037 sampai BL-045. Tidak mengizinkan integrasi TikTok LIVE produksi, AI/TTS produksi, paid API, deployment, full gift processing, atau kebijakan runtime/produksi yang masih PENDING.
- Renderer Compatibility tetap baseline awal; Mobile Renderer tetap pembanding. Tidak ada keputusan renderer final.
- Target trial hari ini adalah sasaran kerja, bukan jaminan build berhasil pada hari yang sama.
- Approved by: Project Owner
- Date: 2026-12-26

## 12. Riwayat Perubahan

| Tanggal | Perubahan |
|---|---|
| 2026-12-25 | Pembuatan awal DECISION_LOG.md |
| 2026-12-25 | BL-033: Android-first workflow dengan pengecualian external tooling |
| 2026-12-25 | BL-034: Compatibility Renderer sebagai baseline pengujian |
| 2026-12-25 | BL-035: Local event simulation sebelum integrasi LIVE |
| 2026-12-25 | BL-036: Arah arsitektur backend AI/TTS |
| 2026-12-25 | Rekonsiliasi status keputusan dan klarifikasi BL-023 serta BL-026 |
| 2026-12-25 | BL-037 sampai BL-040: persetujuan teknologi terbatas Core Prototype dan gerbang otorisasi implementasi |
| 2026-12-25 | BL-041 sampai BL-045: struktur tim, FIFO/lifecycle, fixture TEST-ONLY, geometri sementara, perangkat validasi |
| 2026-12-26 | BL-046: Project Owner mengangkat HOLD dan mengizinkan implementasi Phase 1 bertahap |

---

## 13. Aturan Pencatatan

1. Setiap keputusan baru harus memiliki ID unik.
2. Setiap keputusan harus memiliki status.
3. Perubahan keputusan harus mencatat tanggal dan alasan.
4. Keputusan yang memengaruhi desain utama memerlukan persetujuan Project Owner.
5. AI tidak boleh mengubah keputusan secara sepihak.
6. Keputusan historis harus tetap dapat ditelusuri.
7. Keputusan SUPERSEDED tidak boleh dianggap sebagai keputusan aktif apabila telah digantikan oleh keputusan yang lebih baru.
8. Rekomendasi AI atau reviewer tidak otomatis menjadi keputusan APPROVED.

### Catatan Pencatatan GitHub

GitHub telah tercantum sebagai APPROVED dalam tabel teknologi pada TECHNICAL_DESIGN.md. Catatan ini bukan keputusan baru dan tidak mengubah status tersebut.

---

## 14. Aturan Kewenangan

1. Project Owner memegang keputusan akhir proyek.
2. Chief Architect bertanggung jawab atas rancangan arsitektur, spesifikasi, dan pemeriksaan konsistensi.
3. Lead Developer mengimplementasikan pekerjaan berdasarkan spesifikasi yang telah disetujui.
4. Independent Reviewer melakukan audit dan memberikan rekomendasi tanpa mengubah dokumen kanonis secara sepihak.
5. Tidak ada perubahan keputusan APPROVED tanpa persetujuan Project Owner.
6. Status PROPOSED dan PENDING tidak boleh diperlakukan sebagai izin implementasi final.

---

**END OF DECISION LOG**
