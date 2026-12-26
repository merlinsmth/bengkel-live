
# BENGKEL LIVE — PROJECT ANCHOR

## 1. Identitas Proyek

- Nama proyek: BENGKEL LIVE
- Slogan: MASUK RUSAK, KELUAR NGAKAK!
- Jenis proyek: Interactive 3D LIVE Entertainment
- Platform utama produk: TikTok LIVE
- Perangkat dan workflow pengembangan utama: Android-first
- Perangkat Android utama untuk validasi fisik: vivo Y19s (RAM 8 GB / storage 256 GB, sesuai informasi yang dilaporkan).
- External tools dan CI: Boleh digunakan secara terbatas untuk produksi aset dan validasi bila diperlukan, tanpa mengubah prinsip Android-first.
- Project Owner: User

## 2. Visi Proyek

Membangun bengkel virtual 3D interaktif yang menghadirkan hiburan melalui karakter mekanik AI, kendaraan virtual, animasi servis, dan interaksi penonton secara real-time.

## 3. Keputusan Visual yang Disetujui

- Bengkel semi-outdoor modern dengan nuansa pit garage, berada di samping jalan umum biasa; bukan sirkuit balap, pit lane, paddock, atau area grandstand.
- Gaya karakter semi-chibi 3D.
- Suasana cahaya sore menjelang senja, hangat, dengan lampu bengkel mulai menyala.
- Kamera elevated three-quarter, sedikit di atas tinggi karakter dan mengarah diagonal ke dalam bengkel; bukan side-view murni, top-down, bird's-eye, atau CCTV.
- Kendaraan dan area servis menjadi fokus utama.
- RONNN/host berada di kanan bawah; area komentar LIVE disediakan di kiri bawah.
- Tidak ada jalan umum tepat di depan bengkel. Akses kendaraan melalui jalan belakang/samping: masuk dari akses belakang melalui pintu masuk sisi kanan, menuju area servis, lalu keluar melalui jalur terpisah ke arah jalan umum (preferensi tata letak: entrance kanan, exit kiri).
- Jangan tampilkan antrean kendaraan panjang atau staging kendaraan di foreground.
- Hingga tiga posisi mekanik sementara tersedia; hanya diisi donatur yang memenuhi syarat, dan boleh kosong jika tidak ada donatur eligible.

## 4. Karakter Utama

### RONNN

- Host utama BENGKEL LIVE.
- Menggunakan wearpack abu-abu.
- Rambut terlihat tanpa topi.
- Membawa kunci pas.
- Berinteraksi dengan penonton melalui meja host.

### Posisi Mekanik Sementara

- Terdapat hingga tiga posisi mekanik yang dapat diisi karakter donatur yang memenuhi syarat.
- Karakter mekanik bersifat sementara, bukan kru NPC permanen.
- Desain semi-chibi 3D, wearpack abu-abu, dan topi mekanik.
- Setiap karakter menggunakan username donatur sebagai nama.
- Karakter aktif sekitar tiga menit menurut konsep saat ini; setelah waktunya habis, karakter pergi dan posisi dapat diisi donatur eligible berikutnya.
- Jika tidak ada donatur yang memenuhi syarat, posisi mekanik dibiarkan kosong; tidak ada mekanik latar permanen di belakang RONNN.
- Detail eligibility, antrean pengganti, urutan pengisian, timer, dan kebijakan ketika semua posisi terisi masih perlu dirinci dan disetujui.

## 5. Aturan Kendaraan

- Mendukung sedan, SUV, sport car, pickup, mobil tua, mobil modifikasi, mobil mewah, dan mobil absurd.
- Kendaraan dalam tier gift yang sama dapat memiliki variasi body, siluet, trim, dan warna; variasi visual tidak boleh mengubah kesetaraan reward dalam tier tersebut.
- Tidak menggunakan monster truck.
- Tidak menggunakan roda berukuran ekstrem.
- Skala kendaraan harus konsisten.
- Siluet pengemudi tetap terlihat di kabin.
- Kendaraan ditampilkan dari samping saat berada di area servis.

## 6. Aturan Servis dan Kunjungan Kendaraan

- Animasi servis harus cepat, sederhana, dan menghibur.
- Konsep gift terbaru mengarahkan total kunjungan kendaraan mengikuti tier gift; kendaraan tier lebih tinggi dapat memperoleh waktu showcase/kunjungan lebih panjang.
- Angka 3 detik normal dan 6 detik maksimal dari konsep awal tidak diperlakukan sebagai batas final total kunjungan.
- **Durasi animasi servis**, **durasi showcase**, dan **total waktu kendaraan berada di bengkel** adalah tiga parameter berbeda yang harus ditentukan terpisah.
- Contoh kunjungan sekitar 20 detik untuk gift tier sangat tinggi masih ilustrasi owner proposal, bukan nilai yang disetujui.
- Nilai durasi, pemicu transisi, dan kebijakan antrean tetap TBD/PENDING.
- Tidak menggunakan dongkrak hidrolik atau peralatan bengkel rumit.

## 7. Sistem Interaksi

- Penonton dapat memicu kendaraan virtual melalui interaksi LIVE.
- Gift tertentu memicu event khusus.
- Donatur yang memenuhi syarat dapat menjadi karakter mekanik sementara.
- Nama karakter mekanik menggunakan username donatur.
- Masa aktif konsep saat ini sekitar 3 menit; setelah berakhir karakter pergi dan posisi dapat diisi donatur eligible berikutnya.
- Maksimal tiga posisi mekanik sementara dapat terisi bersamaan.
- Jika tidak ada donatur eligible, tidak ada karakter mekanik yang mengisi posisi tersebut; tidak disediakan kru mekanik NPC permanen sebagai pengganti.
- Kriteria eligibility, antrean/urutan pengganti, dan kebijakan slot penuh masih PENDING.

## 8. Aturan AI

- Bahasa utama: Indonesia.
- Dialog harus memiliki antrean dan cooldown.
- Karakter tidak boleh berbicara bersamaan tanpa kendali.
- Roasting berfokus pada kendaraan, bukan menghina penonton.
- Komentar dan username harus melalui penyaringan.
- AI harus menjaga suasana tetap lucu dan ramah.

## 9. Batasan Teknologi

Status teknologi dan arah teknis mengikuti DECISION_LOG.md. Keputusan APPROVED menjadi acuan utama; rekomendasi atau rancangan berstatus PROPOSED/PENDING tidak boleh dianggap final.

| Komponen | Arah Saat Ini | Status |
|---|---|---|
| Perangkat dan workflow pengembangan utama | Android-first | APPROVED |
| External tools / CI | Penggunaan terbatas untuk produksi aset dan validasi bila diperlukan | APPROVED |
| Game Engine | Godot 4 (Core Prototype only) | APPROVED — limited scope |
| Bahasa pemrograman | GDScript (Core Prototype only) | APPROVED — limited scope |
| Renderer baseline pengujian Android | Godot Compatibility Renderer | APPROVED |
| Renderer pembanding | Godot Mobile Renderer | APPROVED |
| Renderer final | Menunggu hasil pengujian perangkat nyata | PENDING |
| Format pertukaran aset 3D | GLB (Core Prototype only) | APPROVED — limited scope |

Ketentuan:

- Android tetap menjadi perangkat dan workflow pengembangan utama.
- Penggunaan external tools atau CI secara terbatas tidak membatalkan prinsip Android-first.
- Compatibility Renderer adalah baseline pengujian awal, bukan keputusan renderer final.
- Mobile Renderer tetap menjadi pembanding.
- Godot 4 dan GDScript disetujui khusus Core Prototype berdasarkan BL-037 dan BL-038.
- GLB disetujui sebagai format pertukaran aset khusus Core Prototype berdasarkan BL-039.
- Persetujuan tersebut tidak menetapkan teknologi produksi/final atau pipeline aset produksi.
- Keputusan final renderer menunggu hasil pengujian pada perangkat Android nyata.
- Integrasi TikTok LIVE dan AI/TTS produksi memerlukan verifikasi serta persetujuan terpisah.
- Core Prototype menggunakan local event simulation dan local stubs/simulation untuk AI/TTS/connector.
- Event normal diproses melalui FIFO deterministik. Failure cleanup dan session invalidation memakai jalur lifecycle langsung; cleanup idempotent dan state kendaraan tetap konsisten.
- Kapasitas antrean TEST-ONLY hanya berlaku pada fixture pengujian terkontrol, bukan konfigurasi/kebijakan produksi.
- `tiktok_connector` adalah sumber RESERVED/FUTURE, bukan sumber aktif Core Prototype.
- Geometri 3D primitif sementara diizinkan untuk scene awal/pengujian fungsi, bukan aset final.
- Scope Core Prototype tercatat dalam AUTHORIZATION_CORE_PROTOTYPE.md dan BL-040.
- Pada 2026-12-26, Project Owner secara eksplisit mengangkat HOLD dan mengizinkan implementasi Phase 1 Core Prototype secara bertahap berdasarkan BL-046. Implementasi tetap dibatasi oleh AUTHORIZATION_CORE_PROTOTYPE.md; izin ini bukan persetujuan integrasi produksi, layanan berbayar, deployment, atau kebijakan produksi baru.
- Detail teknis dan status lengkap mengikuti TECHNICAL_DESIGN.md, EVENT_CONTRACT.md, dan DECISION_LOG.md.

## 10. Struktur Tim dan Wewenang

### Project Owner

- Pemegang keputusan akhir.
- Menyetujui perubahan desain dan teknologi.
- Memberikan persetujuan implementasi.

### ChatGPT — Project Lead

- Menyusun arsitektur.
- Menjaga konsistensi dokumentasi.
- Membuat spesifikasi fitur.
- Memeriksa implementasi.

### Codex — Lead Coding Agent

- Mengimplementasikan kode hanya setelah otorisasi implementasi terpisah.
- Memperbaiki bug dalam scope yang disetujui.
- Mengelola perubahan file sesuai instruksi.

### Gemini — Technical Reviewer

- Melakukan audit teknis.
- Menemukan risiko dan kelemahan.
- Memberikan rekomendasi tanpa mengubah keputusan secara sepihak.

## 11. Aturan Perubahan Proyek

1. Keputusan yang sudah disetujui tidak boleh diubah tanpa persetujuan Project Owner.
2. Setiap perubahan harus dicatat.
3. Tidak boleh ada perubahan diam-diam pada dokumen utama.
4. Implementasi harus mengikuti spesifikasi yang disetujui.
5. Jika terdapat konflik antar-AI, hentikan perubahan dan minta keputusan Project Owner.
6. GitHub merupakan sumber utama proyek.

## 12. Status Dokumen

### Hasil Audit Dokumentasi Phase 1 — 2026-12-25

- Gemini memberikan verdict akhir **ACCEPT** setelah audit 19/19 dokumen unik, termasuk pemeriksaan tambahan P1-03.
- Readiness: **READY FOR PROJECT OWNER START DECISION**.
- Satu catatan opsional LOW tersisa pada P1-03 §4; tidak ada koreksi wajib menurut laporan audit.
- Hasil dan batas audit dicatat dalam PHASE1_DOCUMENTATION_AUDIT_REPORT.md.
- Hasil audit tidak mengubah status persetujuan spesifikasi, keputusan BL-033 sampai BL-045, atau keputusan PENDING.
- **Phase 1 implementation telah diotorisasi pada 2026-12-26 berdasarkan BL-046**; pekerjaan dimulai bertahap dalam batas Core Prototype.


Dokumen UI/UX & Viewer Experience Design telah dibuat sebagai WORKING DRAFT untuk memetakan alur penonton, prioritas informasi, kebutuhan wireframe, dan batas keterbacaan mobile. Dokumen ini bukan desain final dan tidak memperluas otorisasi implementasi Core Prototype.

Status berikut mencerminkan rekonsiliasi dokumentasi terakhir:

- README.md: Created.
- PROJECT_ANCHOR.md: Reconciled project summary.
- DECISION_LOG.md: Reconciled decision record, termasuk BL-033 sampai BL-045.
- AUTHORIZATION_CORE_PROTOTYPE.md: Batas scope Core Prototype dan gerbang Phase 1 — Core Prototype.
- TECHNICAL_DESIGN.md: Reconciled technical architecture; implementation details remain subject to their stated status.
- EVENT_CONTRACT.md: Reconciled canonical event contract, version 0.2.

Catatan rekonsiliasi:

- Frasa Android-only pada versi historis berarti Android sebagai workflow utama; ketentuan aktifnya adalah Android-first dengan penggunaan external tools/CI secara terbatas sesuai BL-033.
- Rekomendasi Mobile Renderer pada versi historis tidak menetapkan renderer final. Compatibility Renderer menjadi baseline pengujian dan Mobile Renderer menjadi pembanding sesuai BL-034.
- Status TECHNICAL_DESIGN.md: Pending pada versi historis sudah tidak berlaku. Dokumen teknis telah direkonsiliasi; rincian implementasi yang belum disetujui tetap PROPOSED atau PENDING.
- Sistem simulasi event lokal harus dibangun dan diuji sebelum konektor TikTok LIVE sesuai BL-035.
- Pemrosesan AI/TTS produksi dirancang menggunakan backend proxy, dialogue queue, cache audio, fallback, dan pemisahan dari simulasi game sesuai BL-036; integrasi produksi belum diizinkan.
- Godot 4, GDScript, dan GLB hanya disetujui untuk Core Prototype sesuai BL-037 sampai BL-039.
- BL-040 menyetujui scope, bukan memulai implementasi. Phase 1 — Core Prototype memerlukan instruksi mulai yang eksplisit.
- BL-041 sampai BL-045 mencatat struktur tim, FIFO/lifecycle, fixture TEST-ONLY, geometri sementara, dan perangkat validasi vivo Y19s.

**PROJECT_ANCHOR.md merangkum identitas, visi, dan batasan proyek. DECISION_LOG.md merupakan acuan otoritatif untuk status keputusan. Jika terdapat perbedaan, keputusan APPROVED di DECISION_LOG.md yang berlaku.**

**Dokumen ini menjadi ringkasan acuan proyek BENGKEL LIVE dan harus dibaca bersama dokumen teknis lainnya.**
