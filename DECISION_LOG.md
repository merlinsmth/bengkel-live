# BENGKEL LIVE — DECISION LOG

Dokumen ini merupakan catatan resmi seluruh keputusan penting dalam pengembangan BENGKEL LIVE.

Dokumen ini menjadi salah satu sumber acuan utama bagi Project Owner, Chief Architect, Lead Developer, dan Independent Reviewer.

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

### BL-024 — Godot 4
- Rekomendasi engine utama.
- Status: PROPOSED
- Catatan: Belum mendapat persetujuan final Project Owner.

### BL-025 — GDScript
- Rekomendasi bahasa pemrograman.
- Status: PROPOSED
- Catatan: Belum mendapat persetujuan final Project Owner.

### BL-026 — Mobile Renderer
- Rekomendasi renderer historis.
- Status: SUPERSEDED
- Catatan:

Rekomendasi Mobile Renderer sebagai pilihan awal telah digantikan oleh arah pengujian BL-034.

Mobile Renderer tetap menjadi kandidat pembanding, bukan renderer final.

### BL-027 — Format GLB
- Rekomendasi format aset 3D.
- Status: PROPOSED
- Catatan: Menunggu penetapan pipeline aset.

---

## 9. Struktur Tim

### BL-028 — Project Owner
- Memegang keputusan akhir.
- Status: APPROVED

### BL-029 — ChatGPT
- Peran: Chief Architect.
- Status: APPROVED

### BL-030 — Claude
- Peran: Lead Developer.
- Status: APPROVED

### BL-031 — Gemini
- Peran: Independent Technical Reviewer.
- Status: APPROVED

### BL-032 — Tata Kelola
- Semua perubahan penting harus terdokumentasi.
- Keputusan APPROVED tidak boleh diubah tanpa izin Project Owner.
- Status: APPROVED

---

## 10. Keputusan yang Masih Menunggu

Daftar ini hanya memuat hal yang benar-benar belum diputuskan atau masih membutuhkan verifikasi.

1. Persetujuan final Godot 4 sebagai game engine.
2. Persetujuan final GDScript sebagai bahasa pemrograman.
3. Penetapan pipeline produksi dan optimasi aset 3D.
4. Verifikasi metode, ketersediaan, kelayakan, dan risiko integrasi TikTok LIVE.
5. Pemilihan penyedia AI.
6. Pemilihan penyedia TTS Bahasa Indonesia.
7. Pemilihan backend hosting dan detail deployment.
8. Penetapan target FPS dan batas penggunaan memori berdasarkan pengujian perangkat nyata.
9. Penetapan anggaran latensi dan biaya AI/TTS.
10. Kebijakan final ketika tiga slot mekanik viewer sudah terisi.
11. Kebijakan kapasitas antrean, deduplikasi event, dan penanganan overflow.
12. Detail teknis implementasi dan pengujian produksi.

### Klarifikasi Status yang Sudah Diselesaikan

- Audit arah workflow Android-only: ARAH DISETUJUI berdasarkan BL-033.
- Arah pengujian renderer: DISETUJUI berdasarkan BL-034.
- Strategi local event simulation sebelum LIVE: DISETUJUI berdasarkan BL-035.
- Arah arsitektur backend AI/TTS: DISETUJUI berdasarkan BL-036.

Catatan:
Persetujuan arah arsitektur tidak berarti seluruh provider, parameter numerik, layanan eksternal, atau detail implementasi telah disetujui.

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

## 12. Riwayat Perubahan

| Tanggal | Perubahan |
|---|---|
| 2026-12-25 | Pembuatan awal DECISION_LOG.md |
| 2026-12-25 | BL-033: Android-first workflow dengan pengecualian external tooling |
| 2026-12-25 | BL-034: Compatibility Renderer sebagai baseline pengujian |
| 2026-12-25 | BL-035: Local event simulation sebelum integrasi LIVE |
| 2026-12-25 | BL-036: Arah arsitektur backend AI/TTS |
| 2026-12-25 | Rekonsiliasi status keputusan dan klarifikasi BL-023 serta BL-026 |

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

GitHub telah tercantum sebagai APPROVED dalam tabel teknologi pada TECHNICAL_DESIGN.md.

Namun, belum ada ID keputusan BL khusus yang tercatat untuk status tersebut dalam Decision Log ini.

Tidak ada keputusan baru yang dibuat melalui catatan ini. Status dan pencatatan formalnya menunggu konfirmasi Project Owner.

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
