# EVENT CONTRACT — BENGKEL LIVE

Version: 0.2
Status: CORE CONTRACT DEFINITION — IMPLEMENTATION DETAILS PENDING
Project: BENGKEL LIVE
Owner: Project Owner

---

## 1. PURPOSE

Dokumen ini menetapkan kontrak komunikasi event antar-sistem BENGKEL LIVE agar simulasi game, pemrosesan event, integrasi LIVE, dan sistem dialog AI menggunakan struktur event serta perilaku yang konsisten.

Kontrak ini mencakup:
- Local simulation events
- Vehicle events
- Gift events
- Chat events
- Supporter events
- Mechanic activation events
- System events
- AI dialogue events
- TTS events

Dokumen ini **tidak mengizinkan integrasi TikTok LIVE**. Connector eksternal harus diverifikasi kelayakan, ketersediaan, risiko operasional, dan persetujuannya secara terpisah.

---

## 2. ARCHITECTURE PRINCIPLES

1. Core game harus tetap berjalan tanpa TikTok LIVE.
2. Local event simulation wajib dibangun dan diuji sebelum connector LIVE.
3. Event yang masuk harus melalui validasi dasar sebelum diproses.
4. Event duplikat tidak boleh memicu aksi berulang.
5. Pemrosesan event tidak boleh memblokir simulasi game.
6. AI dan TTS harus berjalan secara asynchronous.
7. API credentials tidak boleh ditanam di aplikasi Android atau di-commit ke repository.
8. Input yang tidak valid atau tidak aman tidak boleh langsung mengendalikan game logic.
9. Simulasi kendaraan harus tetap berjalan ketika AI, TTS, backend, atau connector eksternal gagal.
10. Keputusan APPROVED dalam `DECISION_LOG.md` tetap menjadi acuan dan tidak boleh diubah oleh dokumen ini.

---

## 3. CANONICAL EVENT ENVELOPE

**Status: CANONICAL — REQUIRED**

Semua event internal wajib menggunakan satu envelope berikut. Contoh atau definisi lama yang tidak menyertakan `schema_version` dianggap digantikan oleh bagian ini.

```json
{
  "schema_version": "1.0",
  "event_id": "evt_000001",
  "event_type": "vehicle_arrival",
  "timestamp": 1760000000000,
  "source": "simulation",
  "payload": {
    "vehicle_id": "sedan_001",
    "viewer_id": "viewer_001",
    "display_name_raw": "Viewer",
    "display_name_safe": "Viewer"
  }
}
```

### 3.1 Common Field Rules

| Field | Type | Requirement |
|---|---|---|
| `schema_version` | string | Required; versi envelope/schema yang didukung |
| `event_id` | string | Required; identifier unik untuk setiap event |
| `event_type` | string | Required; harus terdaftar dalam kontrak |
| `timestamp` | integer | Required; Unix timestamp dalam milliseconds saat event dibuat |
| `source` | string | Required; harus salah satu sumber resmi |
| `payload` | object | Required; data khusus sesuai `event_type` |

Semua field envelope wajib ada. Field di dalam `payload` mengikuti definisi event masing-masing.

`timestamp` menunjukkan waktu pembuatan event, bukan waktu pemrosesan. Contoh timestamp dalam dokumen ini adalah fixture ilustratif, bukan waktu aktual.

### 3.2 Canonical Event Sources

Daftar berikut membedakan source aktif internal dari source masa depan yang dicadangkan:

| Source | Penggunaan |
|---|---|
| `simulation` | Local simulator dan mock event selama pengembangan |
| `tiktok_connector` | RESERVED/FUTURE; hanya untuk integrasi masa depan setelah verifikasi/persetujuan terpisah. Tidak aktif dan tidak diterima sebagai source Core Prototype |
| `game_system` | Event internal yang dibuat oleh game |
| `ai_backend` | Respons atau notifikasi dari backend AI/TTS |

Pemetaan nama:
- Istilah `local_simulator` pada contoh atau catatan lama berarti `simulation`.
- Istilah `backend` pada contoh atau catatan lama berarti `ai_backend`.

Keduanya bukan nilai `source` tambahan yang sah.

Source aktif Core Prototype hanya `simulation`, `game_system`, dan `ai_backend` (untuk stub/simulasi lokal). `tiktok_connector` tetap RESERVED/FUTURE: tidak aktif, tidak boleh dipancarkan local simulator, dan harus ditolak validasi source Core Prototype. Aktivasi masa depan memerlukan verifikasi dan persetujuan terpisah.

### 3.3 Envelope Validation

Event harus ditolak dengan aman apabila:
- Envelope tidak lengkap.
- `schema_version` tidak didukung.
- `event_id` kosong atau tidak valid.
- `event_type` tidak dikenal.
- `source` tidak termasuk daftar resmi.
- `timestamp` tidak valid.
- `payload` bukan object atau tidak sesuai kontrak event.

Event malformed tidak boleh menyebabkan crash. Penanganan field tambahan yang tidak dikenal harus konservatif: jangan pernah mempercayainya atau menggunakannya untuk mengubah game state.

---

## 4. EVENT TYPES

Daftar awal event:

### 4.1 Vehicle Events
- `vehicle_arrival`
- `vehicle_service_started`
- `vehicle_service_completed`
- `vehicle_departure`
- `vehicle_service_failed`

### 4.2 Gift Events
- `gift_received`
- `gift_processed`
- `mechanic_activation_requested`
- `mechanic_activated`
- `mechanic_expired`

### 4.3 Chat Events
- `chat_received`
- `chat_moderated`
- `chat_rejected`

### 4.4 Supporter Events
- `supporter_updated`
- `leaderboard_updated`

### 4.5 AI and Dialogue Events
- `ai_dialogue_requested`
- `ai_dialogue_ready`
- `ai_dialogue_failed`
- `tts_requested`
- `tts_ready`
- `tts_failed`
- `dialogue_started`
- `dialogue_completed`

### 4.6 System Events
- `connection_lost`
- `connection_restored`
- `queue_overflow`
- `asset_load_failed`
- `system_warning`

Event type baru harus didokumentasikan dan ditinjau sebelum implementasi. Penambahan event tidak otomatis menyetujui fitur baru.

---

## 5. CORE EVENT PAYLOAD CONTRACTS

Bagian ini menetapkan field inti untuk event yang diperlukan dalam alur prototype dan integrasi berikutnya. Ini adalah kontrak struktur, bukan izin untuk membangun seluruh fitur produksi.

Field wajib yang belum memiliki batas panjang atau rentang numerik final harus mengikuti status PENDING pada Bagian 17. Validator produksi lengkap berada di luar cakupan core prototype.

### 5.1 `vehicle_arrival`

Contoh:

```json
{
  "schema_version": "1.0",
  "event_id": "evt_vehicle_001",
  "event_type": "vehicle_arrival",
  "timestamp": 1760000000000,
  "source": "simulation",
  "payload": {
    "vehicle_id": "sedan_001",
    "viewer_id": "viewer_001",
    "display_name_raw": "Viewer",
    "display_name_safe": "Viewer"
  }
}
```

Field payload:
- `vehicle_id`: required; identifier jenis/asset kendaraan.
- `viewer_id`: required untuk kendaraan yang dikirim viewer.
- `display_name_raw`: data asal yang tidak boleh langsung ditampilkan atau dikirim ke AI.
- `display_name_safe`: nama yang sudah diproses untuk kebutuhan tampilan.

Game harus membuat `vehicle_instance_id` unik saat instance kendaraan dibuat. Event kedatangan tidak boleh membuat kendaraan kedua jika `event_id` yang sama telah diproses.

### 5.2 `vehicle_service_started`

Contoh:

```json
{
  "schema_version": "1.0",
  "event_id": "evt_service_started_001",
  "event_type": "vehicle_service_started",
  "timestamp": 1760000000000,
  "source": "game_system",
  "payload": {
    "correlation_id": "corr_session_001",
    "vehicle_instance_id": "vehicle_instance_001",
    "service_session_id": "service_session_001",
    "expires_at": 1760000006000
  }
}
```

Field payload:
- `correlation_id`: required; identifier korelasi untuk sesi/request terkait.
- `vehicle_instance_id`: required; identifier instance kendaraan yang sedang dilayani.
- `service_session_id`: required; identifier unik untuk sesi servis.
- `expires_at`: required; Unix timestamp milliseconds yang menandai batas validitas sesi servis untuk menerima hasil asynchronous.

`expires_at` pada event ini adalah batas validitas sesi servis, bukan perintah untuk menahan kendaraan di area servis. Pergerakan kendaraan tetap mengikuti state machine dan target durasi servis yang telah disetujui.

### 5.3 `gift_received`

Contoh:

```json
{
  "schema_version": "1.0",
  "event_id": "evt_gift_001",
  "event_type": "gift_received",
  "timestamp": 1760000000000,
  "source": "simulation",
  "payload": {
    "sender_id": "viewer_001",
    "display_name_raw": "ViewerName",
    "gift_id": "gift_001",
    "gift_name": "Example Gift",
    "quantity": 1
  }
}
```

Field payload:
- `sender_id`: required.
- `display_name_raw`: required bila disediakan sumber; tetap dianggap untrusted.
- `gift_id`: required.
- `gift_name`: descriptive field.
- `quantity`: required; integer lebih besar dari nol.

Gift event harus memiliki `event_id` unik. Pemrosesan ulang event yang sama tidak boleh memberikan reward atau aksi ganda.

### 5.4 `mechanic_activation_requested`

Contoh:

```json
{
  "schema_version": "1.0",
  "event_id": "evt_mechanic_request_001",
  "event_type": "mechanic_activation_requested",
  "timestamp": 1760000000000,
  "source": "game_system",
  "payload": {
    "sender_id": "viewer_001",
    "display_name_safe": "ViewerName",
    "duration_seconds": 180
  }
}
```

Field payload:
- `sender_id`: required.
- `display_name_safe`: required untuk nama yang akan ditampilkan.
- `duration_seconds`: target awal sekitar 180 detik.

Batas maksimal tiga additional viewer-triggered mechanics aktif secara bersamaan tetap berlaku. Perilaku ketika semua slot terisi, gift berulang, atau beberapa permintaan datang bersamaan masih PENDING persetujuan Project Owner. Contoh ini mendefinisikan bentuk permintaan, bukan kebijakan penerimaan saat slot penuh.

### 5.5 `chat_received`

Contoh:

```json
{
  "schema_version": "1.0",
  "event_id": "evt_chat_001",
  "event_type": "chat_received",
  "timestamp": 1760000000000,
  "source": "simulation",
  "payload": {
    "sender_id": "viewer_001",
    "display_name_raw": "ViewerName",
    "display_name_safe": "ViewerName",
    "message": "Example chat message"
  }
}
```

Field payload:
- `sender_id`: required.
- `display_name_raw`: data asal, tidak boleh langsung ditampilkan atau digunakan sebagai instruksi AI.
- `display_name_safe`: nama yang telah diproses untuk tampilan.
- `message`: untrusted viewer text; wajib dimoderasi dan diproses sebelum digunakan AI.

Chat tidak boleh langsung mengubah vehicle state, gift state, atau instruksi internal.

### 5.6 `ai_dialogue_requested`

Contoh:

```json
{
  "schema_version": "1.0",
  "event_id": "evt_ai_request_001",
  "event_type": "ai_dialogue_requested",
  "timestamp": 1760000000000,
  "source": "game_system",
  "payload": {
    "correlation_id": "corr_ai_001",
    "vehicle_instance_id": "vehicle_instance_001",
    "service_session_id": "service_session_001",
    "expires_at": 1760000005000
  }
}
```

Field payload:
- `correlation_id`: required; unik untuk request ini.
- `vehicle_instance_id`: required.
- `service_session_id`: required.
- `expires_at`: required; batas waktu respons masih dapat diterima, Unix milliseconds.

Request harus membawa identifier yang sama dengan konteks sesi kendaraan yang sedang aktif. Request tidak boleh menahan atau memperlambat vehicle state machine.

### 5.7 `ai_dialogue_ready`

Contoh:

```json
{
  "schema_version": "1.0",
  "event_id": "evt_ai_ready_001",
  "event_type": "ai_dialogue_ready",
  "timestamp": 1760000001000,
  "source": "ai_backend",
  "payload": {
    "correlation_id": "corr_ai_001",
    "vehicle_instance_id": "vehicle_instance_001",
    "service_session_id": "service_session_001",
    "expires_at": 1760000005000,
    "dialogue_text": "Waduh, mobilnya butuh perhatian nih!"
  }
}
```

Field payload:
- `correlation_id`: required; harus cocok dengan request aktif.
- `vehicle_instance_id`: required; harus cocok dengan instance kendaraan.
- `service_session_id`: required; harus cocok dengan sesi servis aktif.
- `expires_at`: required; batas waktu respons masih valid.
- `dialogue_text`: required; teks dialog hasil AI.

Respons harus dibuang jika request tidak dikenal, identifier tidak cocok, sesi sudah tidak aktif, atau respons telah kedaluwarsa.

### 5.8 `tts_requested`

Contoh:

```json
{
  "schema_version": "1.0",
  "event_id": "evt_tts_request_001",
  "event_type": "tts_requested",
  "timestamp": 1760000002000,
  "source": "game_system",
  "payload": {
    "correlation_id": "corr_tts_001",
    "vehicle_instance_id": "vehicle_instance_001",
    "service_session_id": "service_session_001",
    "expires_at": 1760000005000
  }
}
```

Field payload:
- `correlation_id`: required; unik untuk request TTS.
- `vehicle_instance_id`: required.
- `service_session_id`: required.
- `expires_at`: required; batas waktu hasil TTS masih dapat diterima.

### 5.9 `tts_ready`

Contoh:

```json
{
  "schema_version": "1.0",
  "event_id": "evt_tts_ready_001",
  "event_type": "tts_ready",
  "timestamp": 1760000003000,
  "source": "ai_backend",
  "payload": {
    "correlation_id": "corr_tts_001",
    "vehicle_instance_id": "vehicle_instance_001",
    "service_session_id": "service_session_001",
    "expires_at": 1760000005000,
    "audio_cache_key": "audio_001"
  }
}
```

Field payload:
- `correlation_id`: required; harus cocok dengan request TTS aktif.
- `vehicle_instance_id`: required.
- `service_session_id`: required.
- `expires_at`: required.
- `audio_cache_key`: required; key untuk mengambil audio dari cache/backend sesuai implementasi yang kelak dipilih.

Audio response harus dibuang jika sesi servis tidak lagi aktif atau response telah kedaluwarsa. Simulasi tetap berjalan jika TTS tidak tersedia.

### 5.10 Failure Events

`ai_dialogue_failed` dan `tts_failed` harus membawa correlation fields yang sama dengan request terkait:
- `correlation_id`
- `vehicle_instance_id`
- `service_session_id`
- `expires_at`
- `failure_code` atau informasi kegagalan non-sensitif

Detail kode kegagalan dan skema lengkap masih memerlukan spesifikasi teknis sebelum integrasi produksi.

---

## 6. EVENT VALIDATION

Setiap event yang masuk harus divalidasi sebelum diproses.

Persyaratan kontrak:
1. Envelope wajib lengkap.
2. `schema_version` harus didukung.
3. `event_id` harus tersedia dan valid.
4. `event_type` harus terdaftar.
5. `source` harus termasuk daftar resmi.
6. `timestamp` harus valid.
7. `payload` harus sesuai kontrak event.
8. Field string dan numeric harus memiliki batas yang ditetapkan sebelum validator produksi dibuat.
9. Field yang tidak dikenal tidak boleh dipercaya.
10. Input invalid harus ditolak dengan aman dan tidak boleh menyebabkan crash.

**Batas panjang, rentang numerik, dan validator produksi lengkap tetap PENDING.** Core prototype hanya memerlukan validasi dasar yang diperlukan untuk local simulator.

---

## 7. EVENT DEDUPLICATION

Sistem harus mencegah event yang sama memicu aksi berulang.

Persyaratan:
- Setiap event memiliki `event_id`.
- Identifier event yang telah diproses dilacak.
- Duplikat dalam periode retensi harus diabaikan.
- Catatan deduplikasi harus memiliki penyimpanan terbatas.
- Pengiriman ulang event yang sama tidak boleh membuat kendaraan atau reward ganda.
- Connector eksternal nantinya harus menggunakan identifier sumber yang stabil untuk membentuk internal event ID.

**Usulan teknis — belum disetujui:**
- Bounded LRU cache atau ring buffer.
- Kapasitas kandidat 500–1000 event ID.
- TTL pendek dan dapat dikonfigurasi.

Kapasitas dan TTL final tetap PENDING dan harus ditentukan melalui pengujian serta persetujuan. Angka usulan ini bukan parameter final dan tidak wajib diterapkan dalam core prototype.

---

## 8. EVENT ORDERING — CORE PROTOTYPE

Event normal dalam antrean Core Prototype diproses dengan FIFO deterministik: event yang diterima lebih dahulu diproses lebih dahulu.

Operasi lifecycle berikut tidak boleh menunggu atau dimasukkan ke antrean FIFO normal:
- Failure cleanup kendaraan.
- Session invalidation/cancellation.
- Pelepasan resource untuk menyelesaikan cleanup.
- Pelepasan alur agar kendaraan berikutnya dapat diproses.

Operasi tersebut berjalan melalui jalur lifecycle langsung, terpisah dari urutan FIFO event normal. AI/TTS tidak boleh memblokir vehicle state machine.

Kebijakan penjadwalan event untuk sistem produksi masa depan tetap PENDING dan tidak ditentukan oleh kontrak Core Prototype.

---

## 9. QUEUE MANAGEMENT

Event queue Core Prototype mendukung:
- FIFO deterministik untuk event normal.
- Duplicate detection.
- Safe event rejection untuk validasi dasar local simulator.

Failure cleanup dan session invalidation tidak bergantung pada slot antrean FIFO normal dan berjalan melalui jalur lifecycle langsung.

Kapasitas antrean dan kebijakan overflow produksi tetap PENDING. Kapasitas sementara hanya boleh ditetapkan dalam fixture pengujian terkontrol dan wajib berlabel TEST-ONLY; nilai fixture bukan konfigurasi runtime atau batas operasional.

### 9.1 Overflow Policy

**Status: PROPOSED — PENDING PROJECT OWNER APPROVAL**

**Batas penerapan:** Seluruh usulan pada bagian ini semata-mata untuk pembahasan kemungkinan kebijakan sistem produksi masa depan. Tidak satu pun merupakan kebijakan Core Prototype, telah disetujui, atau boleh diimplementasikan pada Phase 1. Seluruh usulan tetap berstatus PENDING sampai memperoleh persetujuan eksplisit Project Owner.

Usulan perilaku untuk pembahasan sistem produksi masa depan:
1. Critical interruption dan vehicle cleanup tidak boleh bergantung pada ketersediaan slot antrean biasa.
2. Vehicle state harus tetap konsisten.
3. Event kosmetik duplikat dapat digabungkan bila aman.
4. Chat berprioritas rendah dapat ditolak atau dibuang saat kapasitas penuh.
5. Gift event tidak boleh hilang secara diam-diam; hasil penerimaan atau penolakannya harus dapat ditelusuri.
6. Event yang ditolak/dibuang harus dihitung atau dicatat tanpa membocorkan data sensitif.
7. Queue overflow tidak boleh membuat simulasi crash.

Tidak ada butir di atas yang menjadi aturan operasional Core Prototype atau izin implementasi Phase 1. Kapasitas dan ambang overflow produksi tetap PENDING dan tidak ditentukan oleh fixture TEST-ONLY. Fixture hanya menguji test harness dan tidak menyetujui kapasitas atau kebijakan overflow produksi.

---

## 10. VEHICLE STATE CONTRACT

State kendaraan:

- `waiting`
- `entering`
- `servicing`
- `leaving`
- `completed`
- `failed`

Alur normal:

```text
waiting
  -> entering
  -> servicing
  -> leaving
  -> completed
```

Alur kegagalan kanonis:

```text
any active state (entering, servicing, leaving)
  -> failed
  -> cleanup
  -> next available vehicle
```

Dengan demikian, kegagalan dapat terjadi dari **setiap state aktif**, bukan hanya `servicing`. Definisi ini menggantikan contoh alur kegagalan yang lebih sempit pada catatan rekonsiliasi sebelumnya.

Aturan:
- Maksimal satu kendaraan menempati posisi servis utama, kecuali desain masa depan disetujui secara eksplisit.
- Transisi state harus deterministik.
- Kendaraan tidak boleh menunggu respons AI/TTS untuk bergerak.
- Kegagalan asset loading tidak boleh menghentikan antrean bengkel.
- Kendaraan yang macet harus memiliki timeout dan cleanup path yang aman.
- Saat departure/cleanup, sesi servis aktif harus diinvalidasi melalui jalur lifecycle langsung agar respons asynchronous yang datang belakangan ditolak.
- Cleanup harus idempotent: pengulangan cleanup tidak menggandakan pelepasan resource atau mengubah state terminal.
- Failure cleanup dan session invalidation tidak boleh menunggu FIFO; kendaraan berikutnya harus dapat diproses setelah cleanup selesai.
- Kendaraan yang telah selesai atau gagal tidak boleh dihidupkan kembali oleh respons AI/TTS yang terlambat.

Durasi servis normal tetap sekitar 3 detik dengan target maksimum 6 detik, sesuai desain proyek yang telah disetujui. Batas timeout teknis rinci tetap perlu diuji.

---

## 11. CORRELATION AND STALE RESPONSE PROTECTION

AI/TTS bersifat asynchronous. Setiap request dan response yang terkait dengan sesi kendaraan wajib membawa:
- `correlation_id`
- `vehicle_instance_id`
- `service_session_id`
- `expires_at`

Persyaratan:
- `ai_dialogue_requested` dan `ai_dialogue_ready` harus membawa keempat field tersebut.
- `tts_requested` dan `tts_ready` harus membawa keempat field tersebut.
- `vehicle_service_started` harus menetapkan identifier sesi dan batas validitas sesi.
- `correlation_id` harus cocok dengan request yang masih outstanding.
- `vehicle_instance_id` harus cocok dengan kendaraan yang masih ada.
- `service_session_id` harus cocok dengan sesi servis yang masih aktif.
- Waktu saat ini harus belum melewati `expires_at`.
- Identifier yang sama harus dipertahankan sepanjang request-response terkait.

Jika salah satu pemeriksaan gagal, response harus dibuang dengan aman. Response yang dibuang tidak boleh mengubah state kendaraan, memulai dialog, atau memutar audio.

`expires_at` menggunakan Unix timestamp milliseconds. Pada AI/TTS, field ini menandai batas penerimaan response. Pada `vehicle_service_started`, field ini menandai batas validitas sesi servis untuk menerima hasil asynchronous; field ini tidak boleh memperpanjang animasi atau menahan kendaraan.

Core prototype cukup menyiapkan identifier/session tracking dan stub/local test untuk memastikan response stale dapat dikenali. Implementasi produksi AI/TTS tetap di luar scope.

---

## 12. MECHANIC ACTIVATION CONTRACT

Batas yang telah ditetapkan:
- Maksimal tiga additional viewer-triggered mechanics aktif bersamaan.
- Target durasi aktif sekitar tiga menit.
- Mekanik tambahan tidak boleh mengganggu alur kendaraan utama.
- Display name harus melalui sanitasi.
- Mekanik yang kedaluwarsa harus dinonaktifkan atau dibersihkan dengan aman.

Alur konseptual:

```text
gift_received
  -> gift_processed
  -> mechanic_activation_requested
  -> mechanic_activated
  -> mechanic_expired
```

Kasus berikut masih **PENDING persetujuan Project Owner**:
- Permintaan aktivasi baru ketika ketiga slot sudah terisi.
- Gift berulang dari viewer yang mekaniknya masih aktif.
- Beberapa permintaan aktivasi yang tiba bersamaan.
- Kebijakan antrean tunggu, penolakan, refresh durasi, atau penggantian slot.

Tidak boleh ada mekanik keempat yang aktif secara diam-diam. Tidak boleh ada kebijakan penerimaan/replacement yang dibuat sendiri oleh implementasi.

Full viewer mechanic gift activation tidak termasuk scope core prototype.

---

## 13. CHAT INPUT AND DISPLAY-NAME SECURITY

Semua komentar dan display name dari viewer adalah untrusted input.

Persyaratan:
- Pisahkan nilai mentah (`display_name_raw`) dari nilai aman (`display_name_safe`).
- Batasi panjang teks sebelum ditampilkan atau diproses AI.
- Hapus atau encode control characters yang tidak didukung.
- Normalisasi teks secara aman.
- Tangani Unicode dan emoji tanpa memotong karakter secara rusak.
- Tangani arah teks kanan-ke-kiri secara aman pada tampilan.
- Jangan mengeksekusi teks sebagai script, command, atau instruksi internal.
- Moderasi komentar sebelum diteruskan ke AI.
- Jangan menggunakan raw viewer text sebagai system/developer instruction.
- Batasi prompt injection dengan memperlakukan komentar sebagai data, bukan instruksi.

**Usulan batas display name 16–20 karakter masih PROPOSED.** Cara menghitung karakter, termasuk grapheme cluster dan emoji, serta batas chat final masih PENDING validasi teknis.

Roasting harus menargetkan kondisi kendaraan, bukan menyerang viewer secara pribadi.

---

## 14. AI AND TTS EVENT CONTRACT

AI dan TTS harus berjalan asynchronous melalui backend proxy sesuai keputusan BL-036.

Prinsip:
- Game simulation tidak menunggu AI/TTS.
- API credentials hanya berada di backend, bukan APK atau repository.
- Dialogue memiliki batas panjang yang akan ditentukan.
- Setiap karakter memiliki speaking cooldown.
- Hanya karakter yang diizinkan yang boleh berbicara.
- Dialog bersamaan harus dikendalikan oleh dialogue queue.
- AI failure menggunakan fallback dialogue lokal.
- TTS failure tidak boleh menahan kendaraan atau menghambat departure.
- Audio yang berhasil dibuat dapat disimpan dalam TTS cache.
- Respons yang terlambat atau kedaluwarsa harus dibuang.

Alur normal:

```text
ai_dialogue_requested
  -> ai_dialogue_ready
  -> tts_requested
  -> tts_ready
  -> dialogue_started
  -> dialogue_completed
```

Alur fallback:

```text
AI/TTS failure or timeout
  -> local fallback dialogue / available cached audio
  -> dialogue queue continues
```

Circuit breaker setelah tiga kegagalan berturut-turut dengan jeda 30–60 detik adalah **PROPOSED**, bukan keputusan final. Retry count, timeout, cooldown, dan recovery policy masih PENDING.

---

## 15. EVENT LOGGING

Sistem sebaiknya mencatat:
- Event ID
- Event type
- Event source
- Creation timestamp
- Processing timestamp
- Processing result
- Rejection reason
- Failure reason

Log tidak boleh berisi:
- API secrets
- Authentication tokens
- Private credentials
- Data pribadi yang tidak diperlukan
- Raw viewer content kecuali benar-benar diperlukan dan telah ditinjau dari sisi privasi

Penyimpanan log harus dibatasi agar tidak tumbuh tanpa batas.

---

## 16. FAILURE HANDLING

Sistem harus memiliki penanganan aman untuk:
- Invalid events
- Duplicate events
- Queue overflow
- Missing vehicle assets
- Missing character assets
- Vehicle service timeout
- AI timeout/failure
- TTS timeout/failure
- Backend disconnection
- LIVE connector disconnection

Kegagalan layanan eksternal tidak boleh otomatis menggagalkan core simulation. Local simulation harus tetap dapat digunakan tanpa konektivitas eksternal.

Jika kendaraan gagal dari state aktif mana pun, gunakan alur kanonis:

```text
active vehicle state
  -> failed
  -> cleanup
  -> next available vehicle
```

---

## 17. PENDING SPECIFICATIONS AND PROPOSED VALUES

Nilai dan kebijakan berikut belum final dan tidak boleh diperlakukan sebagai keputusan APPROVED:

| Item | Status |
|---|---|
| Queue capacity | PENDING |
| Queue overflow thresholds/policy details | PROPOSED — PENDING APPROVAL |
| Event deduplication capacity and TTL | PROPOSED — PENDING APPROVAL |
| Future production event scheduling policy | PENDING |
| Chat length limit | PENDING |
| Username/display-name length limit | PENDING |
| Unicode grapheme and RTL handling details | PENDING TECHNICAL VALIDATION |
| AI timeout | PENDING |
| TTS timeout | PENDING |
| Backend retry and recovery policy | PENDING |
| Circuit breaker: 3 failures and 30–60 second pause | PROPOSED — PENDING APPROVAL |
| Gift waitlist behavior | PENDING PROJECT OWNER APPROVAL |
| Gift duration refresh behavior | PENDING PROJECT OWNER APPROVAL |
| Mechanic slot replacement/full-slot behavior | PENDING PROJECT OWNER APPROVAL |
| Complete production schema and field bounds for every event | PENDING |
| Final event priority weights | PENDING |

Usulan angka pada dokumen ini hanya kandidat untuk diuji. Tidak ada nilai usulan yang otomatis menjadi keputusan final.

---

## 18. TESTING REQUIREMENTS

Pengujian bertahap harus mencakup:
1. Valid vehicle arrival.
2. Invalid vehicle event.
3. Unsupported schema version.
4. Unknown event type/source.
5. Duplicate event.
6. Vehicle lifecycle normal.
7. Vehicle failure dari setiap active state.
8. Vehicle cleanup dan pemrosesan kendaraan berikutnya.
9. Queue overflow dan event rejection.
10. Multiple simultaneous gift events pada simulator, tanpa mengimplementasikan kebijakan slot penuh yang belum disetujui.
11. Excessively long username.
12. Unicode, emoji, control characters, dan RTL display handling.
13. Unsafe chat input dan prompt-injection-like text.
14. AI timeout/failure menggunakan stub atau simulasi lokal.
15. TTS failure menggunakan stub atau simulasi lokal.
16. Missing vehicle/character asset.
17. Vehicle service timeout.
18. Backend unavailable/disconnected melalui simulasi.
19. LIVE connector unavailable, tanpa mengimplementasikan connector.

Pengujian harus mencakup event replay dan simulated high-volume bursts. Pengujian AI/TTS dan connector pada tahap core prototype harus menggunakan stub/local simulation, bukan integrasi produksi.

---

## 19. CORE PROTOTYPE SCOPE RESTRICTION

Core prototype yang diizinkan setelah dokumen proyek disinkronkan dan disetujui dapat mencakup:
- Android test scene dan renderer comparison sesuai keputusan proyek.
- Local event injection.
- Basic event queue.
- Basic event validation yang diperlukan local simulator.
- Vehicle state machine.
- Vehicle lifecycle, failure path, dan cleanup.
- Identifier/session tracking untuk stale-response protection melalui local stub/test.

Di luar scope core prototype:
- Full TikTok LIVE connector.
- Production AI/TTS backend.
- Production-grade validator untuk seluruh event types.
- Production retry/circuit-breaker infrastructure.
- Full viewer mechanic gift activation.
- Kebijakan final untuk mekanik ketika semua slot penuh.

Scope ini tidak mengubah status teknologi yang masih PROPOSED dan tidak memilih provider, connector, atau renderer final.

---

## 20. GOVERNANCE AND DOCUMENT AUTHORITY

Dokumen ini harus dibaca bersama:
- `PROJECT_ANCHOR.md`
- `DECISION_LOG.md`
- `TECHNICAL_DESIGN.md`

Jika terdapat konflik, keputusan APPROVED dalam `DECISION_LOG.md` menjadi acuan. Dokumen ini tidak boleh mengubah keputusan APPROVED secara sepihak.

BL-033 sampai BL-045 tetap menjadi keputusan yang mengatur:
- Android sebagai perangkat/workflow utama dengan penggunaan alat eksternal terbatas bila diperlukan.
- Compatibility Renderer sebagai baseline pengujian awal; Mobile Renderer tetap pembanding.
- Local event simulation sebelum connector TikTok LIVE.
- Backend proxy, dialogue queue, TTS cache, fallback dialogue, dan pemisahan game simulation dari AI processing; credentials tidak boleh ditanam di APK atau repository.
- Godot 4, GDScript, dan GLB hanya disetujui untuk Core Prototype (BL-037 sampai BL-039).
- Scope Core Prototype disetujui tetapi implementasi Phase 1 tetap HOLD sampai instruksi eksplisit terpisah (BL-040).
- FIFO deterministik/jalur lifecycle langsung, fixture TEST-ONLY, geometri primitif sementara, dan perangkat validasi vivo Y19s (BL-041 sampai BL-045).

Semua kebijakan berstatus PROPOSED atau PENDING harus tetap belum diimplementasikan sampai memperoleh persetujuan yang diperlukan. Perubahan terhadap keputusan APPROVED memerlukan persetujuan eksplisit Project Owner.

---

## 21. CORE PROTOTYPE IMPLEMENTATION GATE

AUTHORIZATION_CORE_PROTOTYPE.md dan BL-040 menetapkan batas scope Core Prototype. Persetujuan scope tidak berarti implementasi telah dimulai.

- Phase 1 implementation tetap HOLD sampai instruksi eksplisit terpisah dari Project Owner.
- Semua AI/TTS dan connector behavior dalam prototype harus menggunakan local stub atau simulasi deterministik.
- Tidak ada production TikTok LIVE connector, production AI/TTS backend, full gift processing/mechanic activation, atau paid API usage dalam scope ini.
- Core Prototype menggunakan FIFO deterministik untuk event normal; cleanup dan session invalidation berjalan melalui jalur lifecycle langsung.
- Queue thresholds, capacities, overflow, TTL, timeouts, retries, circuit breakers, dan mechanic-slot policies produksi yang belum disetujui tetap PENDING dan tidak boleh diimplementasikan sebagai kebijakan final.

## 22. CHANGE SUMMARY — VERSION 0.2

- Menyatukan envelope kanonis dan mempertahankan `schema_version`.
- Menyatukan source identifiers ke `simulation`, `tiktok_connector`, `game_system`, dan `ai_backend`.
- Menetapkan pemetaan istilah lama `local_simulator` -> `simulation` dan `backend` -> `ai_backend`.
- Menyatukan failure flow kendaraan: setiap active state dapat menuju `failed`, lalu cleanup.
- Menambahkan correlation/session/expiry fields pada event start, request, dan response yang terkait AI/TTS.
- Menetapkan stale-response rejection sebagai persyaratan kontrak.
- Menegaskan bahwa kebijakan produksi terkait dedup cache, sanitasi numerik, circuit breaker, overflow, dan slot mekanik tetap PROPOSED/PENDING.
- Membatasi core prototype dan menegaskan bahwa integrasi LIVE serta AI/TTS produksi belum diizinkan oleh dokumen ini.

