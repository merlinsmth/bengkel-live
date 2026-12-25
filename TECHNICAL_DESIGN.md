# BENGKEL LIVE — TECHNICAL DESIGN

**Status Dokumen:** APPROVED ARCHITECTURE DIRECTIONS — IMPLEMENTATION DETAILS PENDING

Dokumen ini menjelaskan rancangan teknis BENGKEL LIVE dan menjadi acuan arsitektur bagi proses pengembangan.

Seluruh teknologi, layanan, dan parameter yang belum disetujui Project Owner tetap berstatus PROPOSED atau PENDING.

Dokumen ini harus dibaca bersama:
- README.md
- PROJECT_ANCHOR.md
- DECISION_LOG.md
- EVENT_CONTRACT.md

Keputusan APPROVED dalam DECISION_LOG.md menjadi acuan utama apabila terdapat perbedaan interpretasi.

---

## 1. Tujuan Arsitektur

Membangun sistem hiburan 3D interaktif yang mampu:

1. Menampilkan lingkungan bengkel virtual.
2. Menampilkan karakter host dan mekanik.
3. Menampilkan kendaraan dengan berbagai variasi.
4. Memproses event melalui sistem simulasi lokal.
5. Mendukung integrasi TikTok LIVE setelah kelayakan diverifikasi dan disetujui.
6. Menghasilkan dialog AI dalam Bahasa Indonesia melalui backend.
7. Mengatur animasi karakter dan kendaraan.
8. Menampilkan informasi interaksi penonton.
9. Berjalan dengan Android sebagai perangkat dan workflow pengembangan utama.

Arsitektur harus modular agar setiap sistem dapat dikembangkan dan diuji secara terpisah.

### Prinsip Utama

- Android-first development.
- Local simulation before LIVE integration.
- Game simulation independent from AI/TTS processing.
- Backend proxy for AI and TTS.
- Event-driven architecture.
- Prinsip pencegahan pertumbuhan resource yang tidak terkendali melalui pengelolaan antrean. Prinsip ini tidak mengotorisasi batas kapasitas runtime atau perilaku overflow produksi pada Core Prototype. Sesuai BL-043, nilai kapasitas sementara hanya boleh digunakan dalam fixture TEST-ONLY terkontrol; kapasitas runtime dan produksi serta kebijakan overflow tetap PENDING.
- No unapproved technology or service selection.

---

## 2. Status Teknologi dan Platform

| Komponen | Teknologi atau Arah | Status |
|---|---|---|
| Primary Development Device | Android | APPROVED |
| External Tools / CI | Limited use for asset production and validation | APPROVED |
| Game Engine | Godot 4 (Core Prototype only) | APPROVED — limited scope |
| Programming Language | GDScript (Core Prototype only) | APPROVED — limited scope |
| Renderer Baseline | Godot Compatibility Renderer | APPROVED |
| Renderer Comparison | Godot Mobile Renderer | APPROVED |
| Final Renderer | Pending real-device testing | PENDING |
| 3D Asset Exchange Format | GLB (Core Prototype only) | APPROVED — limited scope |
| Version Control | GitHub | APPROVED in existing technical record |
| AI Dialogue | Backend AI Service | PROPOSED |
| Text-to-Speech | Indonesian TTS | PENDING |
| LIVE Event Connector | TikTok LIVE Integration | PENDING |
| Backend Hosting | Not selected | PENDING |

### 2.1 Android-First Workflow

Android tetap menjadi perangkat dan workflow pengembangan utama.

External tools dan CI services boleh digunakan secara terbatas apabila diperlukan untuk:

- Produksi aset 3D.
- Validasi GLB.
- Validasi build.
- Automated testing.
- Packaging dan export.
- Pemeriksaan teknis yang tidak praktis dilakukan langsung pada Android.

Pengecualian tersebut tidak mengubah prinsip Android-first.

### 2.2 Renderer Strategy

Godot Compatibility Renderer menjadi baseline pengujian awal Android.

Godot Mobile Renderer tetap menjadi pembanding.

Renderer final belum ditetapkan.

Pemilihan final harus didasarkan pada hasil pengujian nyata, bukan asumsi.

### 2.3 Catatan Status Teknologi

Godot 4 dan GDScript disetujui khusus Core Prototype berdasarkan BL-037 dan BL-038. GLB disetujui sebagai format pertukaran aset khusus Core Prototype berdasarkan BL-039.

Persetujuan terbatas tersebut tidak menetapkan engine, bahasa pemrograman, atau pipeline aset produksi/final. Status setiap keputusan mengikuti DECISION_LOG.md. GitHub tetap tercatat sebagai APPROVED.

---

## 3. Gambaran Arsitektur

Sistem direncanakan memiliki beberapa komponen utama.

### A. Presentation Layer

Bertanggung jawab atas tampilan visual.

Komponen:

- Garage Environment.
- Host Character.
- Mechanic Characters.
- Vehicle Models.
- Animation Controller.
- Camera Controller.
- LIVE Overlay UI.

### B. Game Logic Layer

Bertanggung jawab atas perilaku dan logika simulasi.

Komponen:

- Vehicle Manager.
- Garage Manager.
- Mechanic Manager.
- Animation Manager.
- Event Manager.
- Queue Manager.
- Timer Manager.
- Vehicle State Machine.

### C. Event Processing Layer

Bertanggung jawab menerima, memvalidasi, dan memproses event.

Komponen:

- Local Event Simulator.
- Event Receiver.
- Event Validator.
- Event Deduplication.
- Event Queue.
- Deterministic FIFO Event Queue.
- Gift Event Handler.
- Comment Event Handler.

Local Event Simulator wajib tersedia dan menjadi sumber event utama selama tahap prototype.

### D. LIVE Integration Layer

Bertanggung jawab menerima event dari platform LIVE melalui konektor yang kompatibel.

Komponen yang direncanakan:

- LIVE Event Receiver.
- LIVE Connector Interface.
- External Event Adapter.
- Event Validator.
- Connection Monitor.

Ketentuan:

- Core game tidak boleh bergantung pada koneksi TikTok LIVE.
- Connector harus terpisah dari logika inti game.
- Jangan mengasumsikan akses API TikTok LIVE tersedia otomatis.
- Metode dan kelayakan integrasi harus diverifikasi terlebih dahulu.
- Implementasi connector memerlukan persetujuan terpisah.

### E. AI Service Layer

Bertanggung jawab menghasilkan dialog dan respons karakter.

Komponen yang direncanakan:

- AI Dialogue Controller.
- Character Personality Manager.
- Prompt Manager.
- Response Validator.
- Dialogue Queue.
- Cooldown Controller.

AI tidak boleh mengendalikan sistem game secara langsung.

### F. Audio Layer

Bertanggung jawab atas keluaran suara.

Komponen:

- Text-to-Speech Controller.
- Voice Manager.
- Audio Queue.
- TTS Cache.
- Sound Effects Manager.

Penyedia TTS final masih PENDING.

### G. Backend Layer

Backend menjadi perantara untuk layanan AI dan TTS.

Tanggung jawab:

- Menerima permintaan dari aplikasi.
- Mengelola komunikasi dengan penyedia AI/TTS.
- Mengelola antrean permintaan yang diperlukan.
- Mengembalikan hasil yang sudah divalidasi.
- Mengelola cache audio.
- Menjaga API credentials dan secret.

API key, token, password, dan credential tidak boleh dimasukkan ke APK atau repository GitHub.

Backend hosting dan provider belum ditentukan.

---

## 4. Fast Path dan Slow Path

Arsitektur harus memisahkan proses simulasi utama dari proses AI dan TTS.

### 4.1 Fast Path

Fast Path bertanggung jawab atas:

- Kendaraan masuk.
- Kendaraan berhenti di area servis.
- Animasi mekanik.
- Perubahan state kendaraan.
- Kendaraan meninggalkan area servis.
- Cleanup kendaraan.
- Pembaruan tampilan simulasi.

Fast Path tidak boleh menunggu hasil AI atau TTS.

### 4.2 Slow Path

Slow Path bertanggung jawab atas:

- Pemrosesan chat.
- Pembuatan dialog AI.
- Moderasi.
- Pengaturan kepribadian karakter.
- Pembuatan audio TTS.
- Penjadwalan dialog.
- Pengelolaan cache audio.

Slow Path berjalan secara asynchronous.

### 4.3 Fallback

Jika AI atau TTS terlambat, gagal, atau tidak tersedia:

- Simulasi kendaraan tetap berjalan.
- Dialog fallback dapat digunakan.
- TTS dapat dilewati.
- UI dapat menampilkan teks dialog.
- Kegagalan Slow Path tidak boleh menghentikan Fast Path.

---

## 5. Alur Interaksi Utama

### 5.1 Alur Kendaraan

1. Event kendaraan diterima dari simulator lokal.
2. Event divalidasi.
3. Event duplikat diperiksa.
4. Kendaraan masuk antrean.
5. Garage Manager memeriksa ketersediaan area servis.
6. Kendaraan muncul dari sisi kanan.
7. Kendaraan berhenti di area servis.
8. Mekanik menjalankan animasi pemeriksaan dan perbaikan.
9. Sistem dapat meminta dialog AI secara asynchronous.
10. Kendaraan meninggalkan area servis.
11. Sistem melakukan cleanup.
12. Sistem siap memproses kendaraan berikutnya.

Durasi visual servis:

- Normal: sekitar 3 detik.
- Maksimal target: sekitar 6 detik.

Durasi tersebut merupakan target animasi visual, bukan batas waktu untuk menunggu respons AI atau TTS.

### 5.2 Vehicle State Machine

State awal:

- waiting
- entering
- servicing
- leaving
- completed
- failed

Alur normal:

waiting -> entering -> servicing -> leaving -> completed

Kegagalan dapat terjadi dari seluruh state aktif:

- entering -> failed
- servicing -> failed
- leaving -> failed

Jalur kegagalan:

active_state -> failed -> cleanup

Ketentuan:

- Cleanup harus melepaskan resource kendaraan secara aman dan idempotent.
- Cleanup harus menginvalidasi/membatalkan service session aktif sebelum respons asynchronous dapat diterima.
- Pemanggilan cleanup berulang tidak boleh menggandakan pelepasan resource atau mengubah hasil terminal.
- Kendaraan completed atau failed tidak boleh kembali ke state aktif.
- Failure cleanup dan session invalidation berjalan melalui jalur lifecycle langsung, tidak menunggu FIFO.
- Kendaraan berikutnya dapat diproses setelah lifecycle kendaraan sebelumnya dibersihkan.
- Respons AI/TTS yang terlambat harus dibuang setelah session tidak aktif.

Detail event dan korelasi mengikuti EVENT_CONTRACT.md.

### 5.3 Alur Gift Mekanik

Alur yang direncanakan:

1. Gift event diterima.
2. Event divalidasi.
3. Sistem membaca identitas pengirim.
4. Username melalui proses sanitasi.
5. Sistem memeriksa kapasitas mekanik tambahan.
6. Jika tersedia, karakter mekanik tambahan dapat dibuat.
7. Karakter menjalankan perilaku sesuai sistem yang disetujui.
8. Karakter aktif sekitar 3 menit.
9. Setelah durasi berakhir, karakter dinonaktifkan.

Batas maksimal mekanik tambahan aktif: 3 karakter.

Kebijakan ketika seluruh slot penuh dan pengiriman gift berulang belum diputuskan.

Sistem gift lengkap belum termasuk scope Core Prototype.

---

## 6. Sistem Antrean Event

Semua event harus diproses secara teratur.

Kategori event:

- Vehicle Event.
- Gift Event.
- Comment Event.
- AI Dialogue Event.
- TTS Event.
- System Event.

Ketentuan:

- Event tidak boleh menyebabkan sistem macet.
- Event duplikat harus ditangani.
- Event tidak valid harus ditolak dengan aman.
- Event queue Core Prototype memakai FIFO deterministik untuk event normal.
- Kapasitas antrean dan kebijakan overflow produksi tetap PENDING.
- Nilai kapasitas TEST-ONLY hanya boleh berada pada fixture pengujian terkontrol.
- Failure cleanup dan session invalidation tidak boleh menunggu antrean event normal.

### 6.1 FIFO Event Queue dan Jalur Lifecycle

- Event normal Core Prototype diproses berurutan dengan FIFO deterministik.
- Failure cleanup, session invalidation, dan pelepasan resource tidak boleh menunggu atau masuk ke antrean FIFO normal.
- Jalur lifecycle langsung harus membatalkan sesi aktif dan memungkinkan kendaraan berikutnya diproses tanpa tertahan event normal.
- Cleanup harus idempotent: pemanggilan berulang tidak boleh menggandakan pelepasan resource, menghidupkan kembali kendaraan, atau menghasilkan transisi state yang bertentangan.
- State terminal `completed` atau `failed` tidak boleh kembali ke state aktif.
- Ketentuan ini adalah pengamanan lifecycle dan tidak mengubah urutan FIFO event normal.

Kapasitas dan overflow produksi tetap PENDING. Kapasitas TEST-ONLY hanya diperbolehkan di fixture pengujian terkontrol.

### 6.2 Duplicate Protection

Event yang memiliki event_id sama tidak boleh diproses dua kali selama periode deduplikasi yang berlaku.

Strategi dan nilai numerik deduplikasi masih PROPOSED/PENDING.

### 6.3 Queue Overflow

Core Prototype tidak mengimplementasikan batas kapasitas antrean runtime atau kebijakan overflow produksi.

Nilai kapasitas hanya boleh digunakan dalam fixture pengujian terkontrol yang secara eksplisit ditandai TEST-ONLY. Fixture pengujian tidak boleh menetapkan atau menyiratkan perilaku antrean penuh pada runtime.

Kapasitas antrean runtime dan produksi serta kebijakan overflow tetap PENDING sampai disetujui secara eksplisit oleh Project Owner.

Failure cleanup, session invalidation, pelepasan resource, dan pemrosesan lifecycle kendaraan berikutnya harus berjalan independen dari pemrosesan FIFO normal. Operasi tersebut tidak boleh menunggu atau terhambat oleh antrean event normal.

Persyaratan lifecycle BL-042 yang telah disetujui, termasuk cleanup idempotent dan konsistensi state kendaraan, tetap berlaku.

---

## 7. Sistem Dialog AI

AI tidak boleh langsung mengendalikan seluruh sistem game.

AI hanya memberikan konten respons yang dibatasi dan divalidasi.

Contoh tanggung jawab AI:

- Mengomentari kondisi kendaraan.
- Memberikan roasting lucu.
- Membuat percakapan antar mekanik.
- Merespons komentar penonton.
- Memberikan reaksi terhadap gift.

Batasan:

- AI tidak boleh mengubah data internal game secara bebas.
- Output AI harus divalidasi.
- Dialog harus melalui antrean.
- Dialog memiliki cooldown.
- Karakter memiliki kepribadian berbeda.
- Dialog tidak boleh menghina penonton.
- AI tidak boleh mengubah keputusan proyek atau instruksi sistem.
- Input penonton harus dianggap sebagai data tidak tepercaya.

### 7.1 Dialogue Scheduling

Sistem dialog harus mengatur:

- Prioritas dialog.
- Giliran berbicara.
- Cooldown karakter.
- Pencegahan dialog bertumpuk.
- Pembatalan dialog yang sudah tidak relevan.
- Fallback jika AI tidak tersedia.

Provider AI belum dipilih.

---

## 8. Keamanan dan Validasi

Sistem harus memperhatikan:

- Validasi seluruh event eksternal.
- Input username dan komentar merupakan perhatian keamanan integrasi eksternal/produksi; implementasi sanitizer tidak termasuk scope Core Prototype.
- Pembatasan panjang teks.
- Pencegahan event duplikat.
- Rate limiting.
- Pengamanan API key.
- Penanganan koneksi terputus.
- Penanganan respons AI yang gagal.
- Pemisahan data rahasia dari repository GitHub.
- Pencegahan prompt injection.
- Validasi korelasi respons AI/TTS.

API key, token, password, dan credential tidak boleh dimasukkan ke source code, APK, atau repository.

### 8.1 Input Safety

Username dan komentar merupakan input tidak tepercaya pada integrasi eksternal/produksi. Sanitizer atau pipeline moderasi tidak ditambahkan ke scope Core Prototype.

Raw input harus dipisahkan dari safe display value.

Sistem harus menangani:

- Karakter kontrol.
- Unicode.
- Emoji.
- Karakter RTL.
- Panjang teks.
- Konten berbahaya.
- Input yang mencoba memengaruhi instruksi AI.

Detail implementasi sanitasi mengikuti EVENT_CONTRACT.md.

Batas numerik karakter dan aturan pemotongan final masih PENDING.

---

## 9. Penanganan Kegagalan

Sistem harus tetap memiliki mode simulasi apabila integrasi eksternal belum tersedia.

| Kondisi | Perilaku Sistem |
|---|---|
| LIVE terputus | Tetap berjalan dengan simulator lokal |
| AI tidak merespons | Gunakan dialog fallback |
| TTS gagal | Tampilkan teks dialog atau lewati audio |
| Event duplikat | Abaikan event duplikat |
| Antrean penuh | Tidak menetapkan perilaku antrean penuh pada runtime Core Prototype. Kapasitas sementara hanya boleh digunakan dalam fixture pengujian terkontrol yang ditandai TEST-ONLY sesuai BL-043. Kapasitas runtime dan produksi serta kebijakan overflow tetap PENDING. |
| Username tidak valid | Kebijakan produksi mengikuti keputusan dan validasi terpisah; bukan deliverable Core Prototype |
| Kendaraan gagal dimuat | Gunakan kendaraan default jika tersedia |
| AI/TTS terlambat | Buang respons yang sudah tidak relevan |
| Kendaraan gagal saat aktif | Masuk failed lalu cleanup |
| Backend tidak tersedia | Simulasi tetap berjalan |

Mode simulasi diperlukan agar pengembangan visual dan gameplay tidak bergantung pada integrasi TikTok LIVE.

---

## 10. Performa dan Optimasi

Prioritas optimasi:

1. Jumlah polygon kendaraan dan karakter.
2. Jumlah draw calls.
3. Penggunaan tekstur.
4. Kompleksitas shader.
5. Jumlah animasi aktif.
6. Penggunaan memori.
7. Beban pemrosesan event.
8. Pengelolaan audio.
9. Loading dan resource lifecycle.

Prinsip:

- Gunakan aset 3D yang efisien.
- Hindari objek yang tidak terlihat kamera.
- Gunakan ulang resource yang memungkinkan.
- Batasi efek visual yang tidak diperlukan.
- Hindari pemrosesan AI berlebihan.
- Uji performa pada perangkat Android nyata.
- Bandingkan Compatibility Renderer dengan Mobile Renderer.

Target numerik FPS, memori, dan suhu perangkat belum ditetapkan.

Target harus dibuat berdasarkan hasil pengujian perangkat nyata.

---

## 11. Struktur Modul yang Direncanakan

Struktur berikut merupakan rancangan, bukan perintah untuk langsung membuat seluruh folder.

```text
BENGKEL_LIVE/
|
|-- README.md
|-- PROJECT_ANCHOR.md
|-- DECISION_LOG.md
|-- TECHNICAL_DESIGN.md
|-- EVENT_CONTRACT.md
|
|-- Game_Project/
|   |
|   |-- Scenes/
|   |   |-- garage/
|   |   |-- characters/
|   |   |-- vehicles/
|   |   |-- ui/
|   |
|   |-- Scripts/
|   |   |-- core/
|   |   |-- garage/
|   |   |-- vehicles/
|   |   |-- characters/
|   |   |-- events/
|   |   |-- ai/
|   |   |-- audio/
|   |
|   |-- Assets/
|   |   |-- characters/
|   |   |-- vehicles/
|   |   |-- environment/
|   |   |-- ui/
|   |   |-- audio/
|   |
|   |-- Resources/
|   |
|   |-- Project_Config/
|
|-- Backend/
|   |-- README.md
|
|-- Documentation/
|   |-- architecture/
|   |-- testing/
|   |-- integration/
|
|-- Tests/
|   |-- README.md
|
|-- .gitignore
```

Ketentuan:

- Folder dan modul hanya dibuat ketika implementasinya diperlukan dan telah disetujui.
- Jangan membuat seluruh struktur sekaligus tanpa kebutuhan.
- Jangan membuat folder kosong yang belum memiliki fungsi.
- Perubahan struktur harus didokumentasikan.

---

## 12. Strategi Pengembangan

Pengembangan dilakukan bertahap.

### Pre-Implementation — Project Foundation

Status: Documentation reconciliation completed. This is a preparation stage, not an implementation phase. No coding authorization is implied.

- Menyelesaikan dokumentasi.
- Menyelaraskan Decision Log.
- Menyelaraskan Technical Design.
- Menyelaraskan Event Contract.
- Memastikan scope prototype jelas.

### Phase 1 — Core Prototype & Local Simulator

Status: SCOPE APPROVED (BL-040); IMPLEMENTATION ON HOLD. No coding may begin until the Project Owner explicitly instructs the team to start Phase 1.

The approved scope is recorded in AUTHORIZATION_CORE_PROTOTYPE.md. Scope approval alone is not implementation authorization.

Scope:

1. Android test scene.
2. Compatibility Renderer sebagai baseline.
3. Mobile Renderer sebagai pembanding.
4. Satu kendaraan uji.
5. Vehicle state machine.
6. Basic event queue.
7. Local event simulator.
8. Vehicle lifecycle dan cleanup.
9. Basic event validation yang diperlukan untuk simulator.
10. Stub/guard untuk korelasi dan stale response AI/TTS.

Target visual servis sekitar 3 detik dengan maksimal target 6 detik, sesuai BL-014.

Scene awal boleh memakai geometri 3D primitif sementara sesuai BL-044. vivo Y19s menjadi perangkat validasi fisik utama sesuai BL-045.

Prototype ini tidak memerlukan koneksi TikTok LIVE atau layanan AI/TTS produksi.

### Phase 2 — Visual and Character Development

Setelah scope dan kebutuhan disetujui:

- Lingkungan bengkel.
- Karakter RONNN.
- Tiga mekanik utama.
- Kendaraan.
- Kamera dan komposisi visual.
- Animasi servis.

### Phase 3 — AI and TTS Backend

Memerlukan spesifikasi dan persetujuan terpisah.

- Backend proxy.
- Dialogue Controller.
- Character Personality.
- Dialogue Queue.
- TTS Integration.
- Audio Cache.
- Fallback Dialogue.
- Failure Handling.

### Phase 4 — LIVE Integration

Memerlukan verifikasi dan persetujuan terpisah.

- LIVE Connector.
- Gift Event.
- Comment Event.
- Username Validation.
- External Event Adapter.
- Connection Handling.

### Phase 5 — Optimization and Validation

- Pengujian performa.
- Pengujian stabilitas.
- Perbaikan bug.
- Evaluasi penggunaan memori.
- Evaluasi kesiapan LIVE.
- Validasi build pada perangkat target.

Tahapan berikutnya tidak otomatis mendapat izin hanya karena tahapan sebelumnya selesai.

---

## 13. Pengujian

Setiap modul wajib memiliki:

1. Spesifikasi.
2. Implementasi.
3. Test case.
4. Hasil pengujian.
5. Catatan bug.
6. Persetujuan sebelum integrasi final.

Tidak boleh menganggap fitur selesai hanya karena kode berhasil dibuat.

### 13.1 Renderer Testing

Pengujian awal harus membandingkan:

- Godot Compatibility Renderer.
- Godot Mobile Renderer.

Catat:

- Average FPS.
- Frame-time stability.
- Memory usage.
- Loading time.
- Visual quality.
- Device temperature.
- Thermal throttling.

Hasil pengujian harus digunakan untuk evaluasi renderer final.

### 13.2 Core Simulator Testing

Pengujian minimum:

- Kendaraan berhasil masuk.
- Kendaraan berhasil menjalani servis.
- Kendaraan berhasil keluar.
- Kendaraan gagal dimuat.
- Event duplikat ditangani.
- Antrean tetap berjalan.
- Cleanup berjalan.
- Respons terlambat tidak mengaktifkan kembali sesi yang selesai.

---

## 14. Hal yang Belum Diputuskan

Hal-hal berikut tetap PENDING atau PROPOSED:

- Engine final.
- Bahasa pemrograman final.
- Format dan pipeline aset final.
- Backend hosting.
- Penyedia AI.
- Penyedia TTS Bahasa Indonesia.
- Metode integrasi TikTok LIVE.
- Strategi deployment.
- Target FPS dan batas memori.
- Anggaran latensi AI/TTS.
- Kapasitas antrean.
- TTL deduplikasi.
- Circuit breaker dan strategi retry.
- Batas karakter username.
- Kebijakan slot penuh mekanik viewer.
- Detail produksi dan operasional layanan eksternal.

Tidak satu pun parameter di atas boleh dianggap final tanpa persetujuan Project Owner.

---

## 15. Batas Kewenangan Implementasi

### Core Prototype Scope — Approved, Implementation Held

Scope berikut telah disetujui secara terbatas oleh BL-040 dan dijabarkan dalam AUTHORIZATION_CORE_PROTOTYPE.md. Persetujuan ini belum memberi izin untuk memulai coding. Phase 1 Core Prototype implementation tetap HOLD sampai ada instruksi eksplisit terpisah dari Project Owner.

Jika instruksi mulai diberikan, Codex sebagai Lead Coding Agent dapat mengerjakan scope berikut:

- Android test scene.
- Compatibility Renderer baseline test.
- Mobile Renderer comparison test.
- Local Event Simulator.
- Deterministic FIFO Event Queue untuk event normal; jalur lifecycle langsung untuk cleanup/session invalidation.
- Vehicle State Machine.
- Vehicle lifecycle.
- Cleanup.
- Basic validation yang diperlukan untuk simulasi lokal.
- Stub/guard korelasi respons AI/TTS.

### Belum Diizinkan

- Full TikTok LIVE integration.
- Production AI/TTS backend integration atau penggunaan paid API.
- Full viewer mechanic gift system.
- Pemilihan provider AI/TTS.
- Pemilihan backend hosting.
- Final renderer selection.
- Fitur tambahan di luar scope prototype.
- Perubahan keputusan APPROVED.

Setiap perluasan scope membutuhkan persetujuan Project Owner.

---

## 16. Governance

Scope dan technology approvals BL-037 sampai BL-040 hanya berlaku dalam batas AUTHORIZATION_CORE_PROTOTYPE.md. Persetujuan tersebut tidak memulai Phase 1 — Core Prototype implementation. Implementasi tetap HOLD sampai instruksi eksplisit terpisah dari Project Owner.

1. Project Owner memegang keputusan akhir.
2. ChatGPT bertindak sebagai Project Lead.
3. Codex bertindak sebagai Lead Coding Agent.
4. Gemini bertindak sebagai Technical Reviewer.
5. Semua implementasi harus mengikuti dokumen yang telah disetujui.
6. Tidak boleh mengubah keputusan APPROVED secara sepihak.
7. Rekomendasi reviewer tidak otomatis menjadi keputusan.
8. Perubahan arsitektur harus terdokumentasi.
9. Jika terdapat konflik dokumen, implementasi harus dihentikan pada bagian yang terdampak sampai konflik diselesaikan.
10. EVENT_CONTRACT.md menjadi acuan untuk struktur dan perilaku event.
11. BL-041 sampai BL-045 mengatur struktur tim, FIFO/lifecycle, fixture TEST-ONLY, geometri sementara, dan perangkat validasi.

### Approved Architecture References

- BL-033: Android remains the primary development device and workflow. External tools and CI may be used in a limited manner when needed for asset production and validation. This does not abandon Android-first development.
- BL-034: Godot Compatibility Renderer is the baseline for initial Android testing. Godot Mobile Renderer remains a comparison candidate. This does not establish the final renderer.
- BL-035: Local event simulation must be built and tested before any TikTok LIVE connector is implemented. Connector method, availability, feasibility, and operational risks must be verified before separate approval.
- BL-036: AI/TTS processing uses a backend proxy, dialogue queue, TTS audio cache, fallback dialogue, and separation between game simulation and AI processing. API credentials must never be embedded in the APK or committed to the repository.
- BL-037: Godot 4 is approved as the engine for the Core Prototype only; this does not select the production engine.
- BL-038: GDScript is approved as the programming language for the Core Prototype only; this does not select the production language.
- BL-039: GLB is approved as the 3D asset exchange format for the Core Prototype only; this does not approve the production asset pipeline.
- BL-040: The bounded Core Prototype scope is approved, but implementation remains on hold until a separate, explicit Project Owner instruction to start Phase 1.
- BL-041 — Struktur Tim Proyek (APPROVED): ChatGPT bertindak sebagai Project Lead, Codex sebagai Lead Coding Agent, dan Gemini sebagai Technical Reviewer. Project Owner tetap memegang keputusan akhir. Penugasan ini tidak memberi otorisasi implementasi atau mengubah gerbang Phase 1 pada BL-040.
- BL-042 — FIFO Deterministik dan Jalur Lifecycle Langsung (APPROVED): Event normal Core Prototype diproses dengan FIFO deterministik. Failure cleanup, session invalidation, dan pemrosesan kendaraan berikutnya memiliki jalur lifecycle langsung dan tidak boleh tertahan FIFO. Cleanup wajib idempotent dan state kendaraan harus konsisten. Keputusan ini tidak menetapkan penjadwalan tambahan atau kebijakan antrean produksi.
- BL-043 — Kapasitas Antrean TEST-ONLY (APPROVED): Nilai kapasitas antrean sementara hanya boleh digunakan pada fixture pengujian terkontrol yang ditandai TEST-ONLY. Nilai tersebut bukan kapasitas runtime, konfigurasi, batas operasional, atau kebijakan overflow produksi. Kapasitas dan overflow produksi tetap PENDING.
- BL-044 — Geometri Primitif Sementara (APPROVED): Geometri 3D primitif sementara boleh digunakan untuk scene awal dan pengujian fungsi Core Prototype. Ini tidak menggantikan GLB sebagai format pertukaran aset dan tidak menyetujui aset atau art direction final.
- BL-045 — Perangkat Android Validasi Utama (APPROVED): vivo Y19s menjadi perangkat Android utama untuk validasi fisik Core Prototype. RAM 8 GB dan storage 256 GB dicatat sebagai spesifikasi yang dilaporkan. Chipset, GPU, versi Android, resolusi, dan kondisi uji aktual masih perlu diverifikasi. Keputusan ini tidak menetapkan target FPS, batas memori, atau ambang performa baru.

These references summarize approved directions recorded in DECISION_LOG.md. They do not approve technologies, providers, hosting, numeric parameters, or implementation scope beyond the permissions explicitly stated in this document and the other canonical project documents.

The APPROVED decisions in DECISION_LOG.md remain authoritative. Any change to an APPROVED decision requires explicit Project Owner approval.
