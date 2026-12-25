# BENGKEL LIVE — TECHNICAL DESIGN

Dokumen ini menjelaskan rancangan teknis awal BENGKEL LIVE.

Status dokumen: INITIAL PROPOSAL

Seluruh teknologi yang belum disetujui Project Owner harus dianggap sebagai PROPOSED.

---

## 1. Tujuan Arsitektur

Membangun sistem hiburan 3D interaktif yang mampu:

1. Menampilkan lingkungan bengkel virtual.
2. Menampilkan karakter host dan mekanik.
3. Menampilkan kendaraan dengan berbagai variasi.
4. Memproses event dari TikTok LIVE.
5. Menghasilkan dialog AI dalam Bahasa Indonesia.
6. Mengatur animasi karakter dan kendaraan.
7. Menampilkan informasi interaksi penonton.
8. Beroperasi dengan workflow pengembangan Android-only.

Arsitektur harus modular agar setiap sistem dapat dikembangkan dan diuji secara terpisah.

---

## 2. Rekomendasi Teknologi

| Komponen | Rekomendasi | Status |
|---|---|---|
| Game Engine | Godot 4 | PROPOSED |
| Programming Language | GDScript | PROPOSED |
| Renderer | Mobile Renderer | PROPOSED |
| 3D Asset Format | GLB | PROPOSED |
| Version Control | GitHub | APPROVED |
| AI Dialogue | Backend AI Service | PROPOSED |
| Text-to-Speech | Indonesian TTS | PENDING |
| LIVE Event Connector | TikTok LIVE Integration | PENDING |

Pemilihan teknologi final menunggu audit teknis Gemini dan persetujuan Project Owner.

---

## 3. Gambaran Arsitektur

Sistem direncanakan memiliki beberapa komponen utama:

### A. Presentation Layer

Bertanggung jawab atas tampilan visual.

Komponen:
- Garage Environment
- Host Character
- Mechanic Characters
- Vehicle Models
- Animation Controller
- Camera Controller
- LIVE Overlay UI

### B. Game Logic Layer

Bertanggung jawab atas perilaku dan logika simulasi.

Komponen:
- Vehicle Manager
- Garage Manager
- Mechanic Manager
- Animation Manager
- Event Manager
- Queue Manager
- Timer Manager

### C. LIVE Integration Layer

Bertanggung jawab menerima event dari platform LIVE melalui konektor yang kompatibel.

Komponen:
- LIVE Event Receiver
- Event Validator
- Username Sanitizer
- Gift Event Handler
- Comment Event Handler
- Event Queue

Integrasi harus menggunakan metode yang sah dan tersedia. Jangan mengasumsikan akses API TikTok LIVE tersedia secara otomatis.

### D. AI Service Layer

Bertanggung jawab menghasilkan dialog dan respons karakter.

Komponen:
- AI Dialogue Controller
- Character Personality Manager
- Prompt Manager
- Response Validator
- Dialogue Queue
- Cooldown Controller

### E. Audio Layer

Bertanggung jawab atas keluaran suara.

Komponen:
- Text-to-Speech Controller
- Voice Manager
- Audio Queue
- Sound Effects Manager

Teknologi TTS final masih menunggu evaluasi.

---

## 4. Alur Interaksi Utama

### Alur Kendaraan

1. Event kendaraan diterima.
2. Event divalidasi.
3. Kendaraan masuk antrean.
4. Garage Manager memeriksa ketersediaan area servis.
5. Kendaraan muncul dari sisi kanan.
6. Kendaraan berhenti di area servis.
7. Mekanik menjalankan animasi pemeriksaan dan perbaikan.
8. AI menghasilkan dialog sesuai konteks.
9. Kendaraan meninggalkan area servis.
10. Sistem kembali siap menerima kendaraan berikutnya.

Durasi:
- Normal: sekitar 3 detik.
- Maksimal: sekitar 6 detik.

### Alur Gift Mekanik

1. Gift event diterima.
2. Event divalidasi.
3. Sistem membaca username pengirim.
4. Username dibersihkan dan divalidasi.
5. Sistem memeriksa kapasitas mekanik tambahan.
6. Jika tersedia, karakter mekanik tambahan dibuat.
7. Karakter dikendalikan melalui AI.
8. Karakter aktif sekitar 3 menit.
9. Setelah waktu habis, karakter dinonaktifkan.

Batas maksimal mekanik tambahan aktif: 3 karakter.

---

## 5. Sistem Antrean dan Prioritas Event

Semua event harus diproses secara teratur.

Kategori event:
- Vehicle Event
- Gift Event
- Comment Event
- Special Event
- System Event

Ketentuan:
- Event tidak boleh menyebabkan sistem macet.
- Event duplikat harus ditangani.
- Event yang tidak valid harus ditolak.
- Antrean harus memiliki batas kapasitas.
- Event yang gagal harus memiliki mekanisme penanganan.
- Prioritas event harus dapat dikonfigurasi.

Sistem tidak boleh menganggap seluruh komentar harus dijawab oleh AI.

---

## 6. Sistem Dialog AI

AI tidak boleh langsung mengendalikan seluruh sistem game.

AI hanya memberikan instruksi atau konten respons yang sudah dibatasi.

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

---

## 7. Keamanan dan Validasi

Sistem harus memperhatikan:

- Validasi seluruh event eksternal.
- Sanitasi username dan komentar.
- Pembatasan panjang teks.
- Pencegahan event duplikat.
- Rate limiting.
- Pengamanan API key.
- Penanganan koneksi terputus.
- Penanganan respons AI yang gagal.
- Pemisahan data rahasia dari repository GitHub.

API key, token, password, dan credential tidak boleh dimasukkan ke source code atau repository.

---

## 8. Performa dan Optimasi

Prioritas optimasi:

1. Jumlah polygon kendaraan dan karakter.
2. Jumlah draw calls.
3. Penggunaan tekstur.
4. Kompleksitas shader.
5. Jumlah animasi aktif.
6. Penggunaan memori.
7. Beban pemrosesan AI dan event.
8. Pengelolaan audio.

Prinsip:
- Gunakan aset 3D yang efisien.
- Hindari objek yang tidak terlihat kamera.
- Gunakan ulang resource yang memungkinkan.
- Batasi efek visual yang tidak diperlukan.
- Hindari pemrosesan AI berlebihan.
- Uji performa pada perangkat Android nyata.

Target performa numerik belum ditetapkan. Target harus dibuat setelah pengujian perangkat.

---

## 9. Penanganan Kegagalan

Sistem harus tetap memiliki mode simulasi apabila integrasi eksternal belum tersedia.

Skenario yang harus ditangani:

| Kondisi | Perilaku Sistem |
|---|---|
| LIVE terputus | Masuk mode simulasi atau menunggu koneksi |
| AI tidak merespons | Gunakan dialog fallback |
| TTS gagal | Tampilkan teks dialog |
| Event duplikat | Abaikan event duplikat |
| Antrean penuh | Terapkan kebijakan antrean |
| Username tidak valid | Gunakan nama pengganti |
| Kendaraan gagal dimuat | Gunakan kendaraan default |

Mode simulasi diperlukan agar pengembangan visual dan gameplay tidak bergantung pada integrasi TikTok LIVE.

---

## 10. Struktur Modul yang Direncanakan

Struktur awal masih bersifat usulan.

```text
BENGKEL_LIVE/
|
|-- README.md
|-- PROJECT_ANCHOR.md
|-- DECISION_LOG.md
|-- TECHNICAL_DESIGN.md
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

Folder dan modul hanya dibuat ketika implementasinya diperlukan dan telah disetujui.

---

## 11. Strategi Pengembangan

Pengembangan dilakukan bertahap.

### Phase 1 — Foundation
- Menyelesaikan dokumentasi.
- Audit teknologi.
- Menyetujui arsitektur.
- Menentukan workflow Android-only.

### Phase 2 — Visual Prototype
- Membuat lingkungan bengkel.
- Membuat karakter RONNN.
- Membuat tiga mekanik.
- Membuat kendaraan.
- Membuat kamera dan komposisi visual.

### Phase 3 — Simulation System
- Vehicle Manager.
- Garage Manager.
- Mechanic Manager.
- Animation Controller.
- Event Simulation.

### Phase 4 — AI System
- Dialogue Controller.
- Character Personality.
- Dialogue Queue.
- TTS Integration.

### Phase 5 — LIVE Integration
- LIVE Event Connector.
- Gift Event.
- Comment Event.
- Username Validation.
- Event Queue.

### Phase 6 — Optimization
- Pengujian performa.
- Pengujian stabilitas.
- Perbaikan bug.
- Evaluasi kesiapan LIVE.

---

## 12. Pengujian

Setiap modul wajib memiliki:

1. Spesifikasi.
2. Implementasi.
3. Test case.
4. Hasil pengujian.
5. Catatan bug.
6. Persetujuan sebelum integrasi final.

Tidak boleh menganggap fitur selesai hanya karena kode berhasil dibuat.

---

## 13. Hal yang Belum Diputuskan

- Engine dan renderer final.
- Backend hosting.
- Penyedia AI.
- TTS Bahasa Indonesia.
- Metode integrasi TikTok LIVE.
- Format komunikasi antarmodul.
- Sistem penyimpanan data.
- Target FPS dan batas memori.
- Mekanisme deployment.

Semua keputusan tersebut memerlukan evaluasi dan persetujuan Project Owner.

---

## 14. Aturan Arsitektur

1. Setiap modul harus memiliki tanggung jawab jelas.
2. Hindari ketergantungan langsung yang tidak diperlukan.
3. Sistem eksternal harus dipisahkan dari logika visual.
4. AI tidak boleh mengendalikan game tanpa validasi.
5. Mode simulasi harus tersedia.
6. Semua perubahan arsitektur harus terdokumentasi.
7. Tidak boleh mengubah keputusan APPROVED tanpa izin Project Owner.

---

**END OF TECHNICAL DESIGN**

---

# TECHNICAL ADDENDUM — APPROVED ARCHITECTURE DIRECTIONS

## 1. Android-First Development Workflow

Android remains the primary development environment.

External tools and CI services are permitted only when
necessary for:
- 3D asset production
- GLB validation
- Build validation
- Automated testing
- Packaging and export support

The use of external tooling does not change the
Android-first development requirement.

## 2. Renderer Evaluation

Initial renderer testing must use Godot Compatibility
Renderer as the baseline.

Godot Mobile Renderer must also be tested as a comparison.

The final renderer selection remains pending until
performance tests have been completed on the target
Android device.

Testing must record:
- Average FPS
- Frame-time stability
- Memory usage
- Loading time
- Visual quality
- Device temperature and throttling behavior

Do not assume either renderer is superior without
measured results.

## 3. LIVE Connector Isolation

The core game must not depend on a working TikTok LIVE
connection.

A local event simulation system is mandatory.

The game must support simulated:
- Vehicle arrival
- Gift events
- Chat comments
- Supporter events
- Mechanic activation
- Connection failure scenarios

TikTok LIVE integration must remain behind an
independent connector interface.

No specific connector or API may be treated as
available until verified.

## 4. AI and TTS Separation

AI and TTS processing must run independently from
the core vehicle and garage simulation.

The Android application must communicate with a
backend proxy.

API credentials must remain on the backend.

The architecture must support:
- Dialogue queue
- Character speaking cooldown
- Dialogue priority
- Cached TTS audio
- Fallback dialogue
- AI request timeout
- TTS request timeout

AI or TTS failure must never block vehicle movement
or prevent the garage simulation from continuing.

## 5. Fast Path and Slow Path

### Fast Path

Responsible for:
- Vehicle arrival
- Vehicle service animation
- Mechanic animation
- Vehicle departure
- Garage state transitions

The Fast Path must not wait for an AI or TTS response.

### Slow Path

Responsible for:
- AI dialogue generation
- Chat processing
- Moderation
- TTS generation
- Dialogue scheduling

The Slow Path may operate asynchronously.

If AI or TTS is unavailable, predefined fallback
dialogue must be used where appropriate.

## 6. Initial Performance Test

The first Android prototype must test:
- One vehicle
- RONNN
- Three main mechanics
- Garage environment
- Fixed side-view camera
- Basic LIVE interface

Compatibility Renderer is the baseline.
Mobile Renderer is the comparison build.

Performance targets must be established from
actual device testing before production scaling.

## 7. Pending Technical Specifications

The following details are not yet final:

- Exact event JSON schema
- Event deduplication strategy
- Queue overflow policy
- AI provider
- TTS provider
- Backend hosting provider
- Maximum AI and TTS latency
- Final renderer
- Final Android performance targets
- Verified TikTok LIVE connector

These details require separate technical specification
and Project Owner approval.

## 8. Governance

This addendum records the approved directions
BL-033 through BL-036.

Previously approved decisions remain unchanged.

Any change to an existing approved decision requires
explicit Project Owner approval.
---

# TECHNICAL DESIGN STATUS RECONCILIATION

**Status:** APPROVED DIRECTION — IMPLEMENTATION DETAILS PENDING

This section reconciles earlier technical statements with the
Project Owner's approved decisions BL-033 through BL-036.

## 1. Development Workflow

**Decision:** BL-033 — APPROVED

- Android remains the primary development device and workflow.
- External tools and CI may be used when necessary for asset
  production and validation.
- This exception does not change the Android-first development
  approach.

Any earlier statement that strictly prohibits all external tooling
is SUPERSEDED by BL-033.

## 2. Rendering Strategy

**Decision:** BL-034 — APPROVED

- Godot Compatibility Renderer is the baseline for initial
  Android testing.
- Godot Mobile Renderer remains a comparison candidate.
- Final renderer selection is PENDING real-device testing.

Any earlier statement identifying Mobile Renderer as the
final or mandatory primary renderer is SUPERSEDED.

## 3. Event Simulation Before LIVE Integration

**Decision:** BL-035 — APPROVED

- Local event simulation must be implemented and tested first.
- Core vehicle and event behavior must work without TikTok LIVE.
- TikTok LIVE connector implementation is not yet authorized.
- Connector feasibility, availability, method, and operational
  risks must be verified before integration is proposed.

## 4. AI and TTS Architecture

**Decision:** BL-036 — APPROVED

The approved architectural direction requires:

- AI and TTS requests to use a backend proxy.
- API credentials must never be embedded in the Android APK.
- API credentials must never be committed to the repository.
- Dialogue processing must use a queue.
- TTS audio should use a cache.
- Fallback dialogue must remain available.
- Game simulation must remain separate from AI processing.

Specific AI providers, TTS providers, backend services,
cost limits, latency budgets, and deployment details remain PENDING.

## 5. Core Prototype Scope

**Status:** LIMITED PROTOTYPE AUTHORIZED

The initial prototype may cover:

1. Android test scene.
2. Compatibility Renderer baseline test.
3. Mobile Renderer comparison test.
4. Local event simulator.
5. Basic event queue.
6. Vehicle state machine:
   - waiting
   - entering
   - servicing
   - leaving
   - completed
   - failed

Target service animation duration remains approximately
3 seconds, with a maximum target of 6 seconds.

This duration applies to the visual service sequence.
AI response and TTS generation must not block the vehicle simulation.

## 6. Implementation Restrictions

The following are NOT authorized for implementation yet:

- Full TikTok LIVE integration.
- Production AI/TTS backend integration.
- Final renderer selection.
- Full viewer mechanic activation system.
- Unapproved external service or provider selection.

## 7. Governance

This reconciliation does not revoke or silently modify
any previously approved decision.

All technical implementation must follow the current
approved Decision Log and receive Project Owner approval
when a new decision is required.
