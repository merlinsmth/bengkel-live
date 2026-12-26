# BENGKEL LIVE

**MASUK RUSAK, KELUAR NGAKAK!**

## Tentang Proyek

BENGKEL LIVE adalah proyek hiburan interaktif berbasis 3D yang dirancang untuk TikTok LIVE.

Penonton dapat berinteraksi dengan bengkel virtual melalui komentar dan gift. Mobil virtual akan masuk ke area servis, kemudian karakter mekanik AI memberikan reaksi lucu, komentar, roasting kendaraan, dan animasi perbaikan.

## Konsep Utama

- Bengkel pinggir jalan dengan suasana cerah, colorful, dan menyenangkan.
- Karakter 3D bergaya semi-chibi.
- RONNN sebagai host utama.
- Hingga tiga posisi mekanik sementara yang dapat diisi donatur eligible; posisi boleh kosong dan bukan kru NPC permanen.
- Beragam kendaraan dengan desain dan kondisi berbeda.
- Interaksi penonton melalui komentar dan gift.
- AI untuk dialog, reaksi, dan hiburan.

## Konsep Visual

- RONNN berada di foreground kiri pada meja host.
- Mobil berada di tengah area servis dan terlihat jelas dari samping.
- Hingga tiga posisi mekanik sementara tersedia di sekitar kendaraan; hanya ditempati karakter donatur eligible dan boleh kosong.
- Panel LIVE menampilkan komentar, gift, supporter, dan event.
- Bengkel memiliki suasana cerah, colorful, dan tetap tertata.
- Satu kendaraan ditangani dalam satu sesi servis.

## Karakter

### RONNN

- Host utama BENGKEL LIVE.
- Menggunakan wearpack mekanik abu-abu.
- Rambut terlihat tanpa topi.
- Membawa kunci pas.
- Berada di meja host untuk membaca komentar dan berinteraksi dengan penonton.

### Mekanik Sementara dari Donatur

- Hingga tiga posisi dapat diisi karakter donatur eligible; tidak ada kru mekanik NPC permanen.
- Karakter menggunakan desain semi-chibi 3D, wearpack mekanik abu-abu, dan topi mekanik.
- Username donatur ditampilkan sebagai identitas karakter; role badge menggunakan label MAGANG.
- Masa aktif sekitar tiga menit merupakan konsep awal; aturan eligibility, antrean, penggantian, dan slot penuh masih PENDING.
- Posisi yang tidak memiliki donatur eligible tetap kosong.

## Sistem Kendaraan

Jenis kendaraan yang direncanakan:

- Sedan harian.
- Sedan tua dan berkarat.
- SUV.
- Mobil sport.
- Pickup.
- Mobil modifikasi.
- Mobil mewah.
- Mobil kecil absurd dan lucu.

### Batasan Desain Kendaraan

- Tidak menggunakan monster truck.
- Tidak menggunakan roda berukuran ekstrem.
- Skala kendaraan harus konsisten dengan karakter.
- Siluet pengemudi tetap terlihat di dalam kabin.

## Sistem Servis

- Mobil masuk dari sisi kanan layar.
- Kendaraan berhenti di area servis.
- Karakter mekanik yang sedang aktif melakukan animasi pemeriksaan dan perbaikan; posisi kosong tetap diperbolehkan.
- Durasi kunjungan kendaraan direncanakan mengikuti tier gift. Angka 3–6 detik dari konsep awal tidak dianggap sebagai batas total kunjungan yang sudah final.
- Durasi animasi servis, durasi showcase, dan total waktu kendaraan berada di bengkel harus ditentukan sebagai tiga hal yang berbeda; nilainya masih TBD.
- Animasi dibuat cepat, sederhana, dan menghibur.
- Tidak menggunakan dongkrak hidrolik atau peralatan bengkel yang rumit.

## Sistem Interaksi LIVE

Fitur yang direncanakan:

- Penonton mengirim kendaraan virtual melalui interaksi LIVE.
- Gift kecil mengikuti konsep akumulasi milestone per pengirim; gift bernilai tinggi dapat memicu reward kendaraan langsung sesuai tier gift. Threshold dan jadwal final masih TBD.
- Kendaraan menampilkan username dan foto profil pemilik selama kunjungan; variasi body/warna dapat berbeda dalam tier yang sama tanpa mengubah kesetaraan reward.
- Gift acknowledgement dan panel Recent Supporters memberi pengakuan terpisah dari reward kendaraan.
- Gift tertentu memicu event khusus.
- Gift tertentu dapat mengubah pengirim menjadi karakter mekanik dengan nama username pengirim.
- Karakter mekanik tambahan dikendalikan AI dan aktif sekitar 3 menit.
- Maksimal 3 mekanik tambahan aktif secara bersamaan.
- AI merespons komentar dan event dengan dialog yang menghibur.

## Aturan Perilaku AI

- Dialog karakter menggunakan bahasa Indonesia.
- Tidak semua karakter berbicara secara bersamaan.
- Menggunakan sistem antrean dialog dan cooldown.
- Roasting berfokus pada kondisi kendaraan, bukan menghina penonton.
- Username dan komentar harus melalui penyaringan konten.
- Interaksi harus tetap menghibur dan terkendali.

## Arah Teknologi

Target pengembangan:

- Platform pengembangan utama: Android.
- Engine Core Prototype: Godot 4 (disetujui terbatas; BL-037).
- Bahasa Core Prototype: GDScript (disetujui terbatas; BL-038).
- Renderer baseline pengujian: Compatibility Renderer; Mobile Renderer sebagai pembanding. Renderer final belum dipilih.
- Format pertukaran aset Core Prototype: GLB (disetujui terbatas; BL-039). Pipeline aset produksi belum dipilih.
- Version control: GitHub.
- Core Prototype memakai FIFO deterministik untuk event normal; cleanup dan session invalidation memiliki jalur lifecycle langsung.
- `tiktok_connector` adalah sumber RESERVED/FUTURE, bukan sumber aktif Core Prototype.
- Kapasitas antrean TEST-ONLY hanya untuk fixture pengujian terkontrol; kebijakan produksi tetap PENDING.
- Scene awal boleh memakai geometri 3D primitif sementara, bukan aset final.
- Perangkat validasi Android utama: vivo Y19s (RAM 8 GB / storage 256 GB, sesuai informasi yang dilaporkan).
- Scope Core Prototype disetujui melalui BL-040. BL-046 (2026-12-26) secara eksplisit mengangkat HOLD Phase 1 dan mengizinkan implementasi incremental dalam batas Core Prototype yang telah disetujui.

## Struktur Tim

| Peran | Tanggung Jawab |
|---|---|
| Project Owner | Keputusan dan persetujuan akhir |
| ChatGPT | Project Lead |
| Codex | Lead Coding Agent |
| Gemini | Technical Reviewer |

## Prinsip Pengembangan

1. Semua keputusan penting harus terdokumentasi.
2. Tidak boleh mengubah keputusan yang telah disetujui tanpa izin Project Owner.
3. Setiap fitur harus memiliki spesifikasi dan rencana pengujian.
4. Prioritaskan performa perangkat Android.
5. Hindari implementasi fitur yang belum disetujui.
6. Gunakan GitHub sebagai sumber utama proyek.
7. Setiap perubahan harus dapat ditelusuri dan diperiksa.

## Dokumen Perencanaan Karakter

- [Character Behavior & Interaction Design](CHARACTER_BEHAVIOR_INTERACTION_DESIGN.md) — WORKING DRAFT, NOT APPROVED; mengatur kepribadian, dialog, reaksi, gestur, dan interaksi karakter.
- [UI/UX & Viewer Experience Design](UI_UX_VIEWER_EXPERIENCE_DESIGN.md) — WORKING DRAFT, NOT APPROVED; memetakan pengalaman penonton, hierarki informasi, layout mobile, notifikasi, dan tahapan wireframe.

## Spesifikasi Work Package Core Prototype

- [P1-01 — Godot Project Foundation](P1-01_GODOT_PROJECT_FOUNDATION_SPEC.md)
- [P1-02 — Garage Scene Foundation](P1-02_GARAGE_SCENE_FOUNDATION_SPEC.md)
- [P1-03 — Event Envelope & Basic Validation](P1-03_EVENT_ENVELOPE_VALIDATION_SPEC.md)
- [P1-04 — Local Event Simulator](P1-04_LOCAL_EVENT_SIMULATOR_SPEC.md)
- [P1-05A — FIFO](P1-05A_FIFO_SPEC.md)
- [P1-05B — Duplicate Protection](P1-05B_DUPLICATE_PROTECTION_SPEC.md)
- [P1-06 — Vehicle State Machine](P1-06_VEHICLE_STATE_MACHINE_SPEC.md)
- [P1-07 — Lifecycle & Failure Cleanup](P1-07_LIFECYCLE_FAILURE_CLEANUP_SPEC.md)
- [P1-08 — Correlation & Stale Response](P1-08_CORRELATION_STALE_RESPONSE_SPEC.md)
- [P1-09 — Event Simulator Integration](P1-09_EVENT_SIMULATOR_INTEGRATION_SPEC.md)
- [P1-10 — Android Validation & Renderer Comparison](P1-10_ANDROID_VALIDATION_RENDERER_COMPARISON_SPEC.md)
- [P1-11 — Regression & Acceptance Tests](P1-11_REGRESSION_ACCEPTANCE_TEST_SPEC.md)
- [P1-12 — Phase 1 Readiness & Handoff](P1-12_PHASE1_READINESS_AND_HANDOFF_CHECKLIST.md)

P1-05A sampai P1-08 telah disetujui untuk dokumentasi saja. P1-01 sampai P1-04 dan P1-09 sampai P1-12 tetap berstatus REVIEW DRAFT; audit dokumentasi penuh Gemini menerima paket 19/19 dokumen, tetapi status persetujuan masing-masing spesifikasi tidak berubah.

## Status Proyek

**Phase 1 — Core Prototype & Local Simulator (INCREMENTAL IMPLEMENTATION AUTHORIZED; BL-046)**

- [x] Scope Core Prototype dan batas otorisasi didokumentasikan.
- [x] BL-046 mengangkat HOLD pada 2026-12-26 dan mengizinkan implementasi incremental.
- [x] First Playable Garage awal tersedia pada feature branch untuk review.
- [ ] Validasi Godot runtime, lifecycle regression tests, dan inspeksi visual harus lulus sebelum milestone dinyatakan selesai.
- [ ] Validasi Android fisik pada vivo Y19s dan renderer comparison tetap merupakan pekerjaan validasi tersendiri.

Implementasi tetap dibatasi pada Core Prototype yang telah disetujui. BL-046 tidak mengesahkan integrasi TikTok LIVE produksi, AI/TTS produksi, pemrosesan gift penuh, backend/hosting produksi, API berbayar, keputusan renderer final, kebijakan kapasitas/overflow antrean produksi, atau kebijakan produksi lain yang masih PENDING.

---

**BENGKEL LIVE — MASUK RUSAK, KELUAR NGAKAK!**

## Dokumen Otoritatif

- [Project Anchor](PROJECT_ANCHOR.md)
- [Decision Log](DECISION_LOG.md)
- [Technical Design](TECHNICAL_DESIGN.md)
- [Event Contract](EVENT_CONTRACT.md)
- [Core Prototype Authorization](AUTHORIZATION_CORE_PROTOTYPE.md)

**Catatan penting:** BL-040 mencatat persetujuan scope; BL-046 adalah keputusan berikutnya yang secara eksplisit mengangkat HOLD untuk implementasi incremental. Catatan historis BL-040 tetap dipertahankan di DECISION_LOG.md.

---

## First Playable Garage — Core Prototype (Issue #1)

This incremental prototype milestone is implemented on the feature branch `feature/issue-1-first-playable-garage`. It adds a Godot 4 project foundation, a primitive garage scene, local `vehicle_arrival` simulation, event validation, FIFO processing, duplicate protection, and a placeholder vehicle lifecycle.

### Run locally

1. Open `project.godot` in Godot 4.
2. Press **F5** to launch the garage.
3. Click **Simulate vehicle arrival** to run the vehicle through the rear/right entrance, service bay, and separate left-side exit.
4. Use the duplicate and invalid-event buttons to exercise rejection behavior.

### Headless tests

```sh
godot --headless --path . --script res://tests/run_tests.gd
```

The PR's GitHub Actions workflow records Godot version, project parse, main-scene launch, and headless test results. Physical Android validation remains separate and is not claimed by desktop CI. See `docs/IMPLEMENTATION_NOTES.md` for exact scope boundaries and validation evidence.

## Android Debug Trial

- [First Android Debug Trial — vivo Y19s](docs/ANDROID_DEBUG_TRIAL.md) — download, install, launch, local vehicle-arrival simulation, lifecycle observation, and device evidence checklist. The debug APK is not a release build.
