# BENGKEL LIVE — P1-05A FIFO SPECIFICATION

**Status:** APPROVED FOR DOCUMENTATION — IMPLEMENTATION HOLD  
**Work Package:** P1-05A — Deterministic FIFO  
**Governing Decisions:** BL-042 and BL-043  
**Scope:** Core Prototype only

Dokumen ini menetapkan spesifikasi dan kriteria penerimaan untuk pemrosesan event normal menggunakan FIFO deterministik pada Core Prototype. Dokumen ini merupakan spesifikasi dokumentasi, bukan izin memulai implementasi.

Phase 1 tetap HOLD sampai Project Owner memberikan instruksi eksplisit terpisah untuk memulai implementasi.

---

## 1. Tujuan

Memastikan event normal Core Prototype yang berhasil diterima oleh antrean diproses satu per satu sesuai urutan penerimaannya. Urutan tersebut tidak ditentukan oleh timestamp event.

Spesifikasi ini harus dibaca bersama `TECHNICAL_DESIGN.md`, `EVENT_CONTRACT.md`, dan `DECISION_LOG.md`. Jika terdapat perbedaan, keputusan APPROVED dalam `DECISION_LOG.md`, khususnya BL-042 dan BL-043, menjadi acuan.

## 2. Definisi dan Aturan FIFO

1. FIFO berlaku untuk event normal yang valid dan berhasil diterima ke antrean.
2. Urutan pemrosesan mengikuti urutan event berhasil diterima oleh antrean, bukan timestamp yang dibawa event.
3. Event yang diterima lebih dahulu ditempatkan lebih dahulu dan diproses lebih dahulu.
4. Pemrosesan event normal bersifat sekuensial: hanya satu event normal yang sedang diproses pada satu waktu.
5. Event normal baru yang diterima ketika event lain sedang diproses ditempatkan di bagian belakang antrean.
6. Setelah pemrosesan event aktif selesai, event normal berikutnya diambil dari bagian depan antrean.
7. Event tidak valid ditolak sebelum masuk ke antrean FIFO.
8. Kegagalan pemrosesan satu event tidak boleh mengubah urutan relatif event normal berikutnya.
9. Spesifikasi ini tidak menetapkan retry otomatis. Penanganan kegagalan tidak boleh diasumsikan melakukan retry.

## 3. Contoh Urutan

Jika event A, B, lalu C berhasil diterima dalam urutan tersebut, urutan pemrosesannya adalah A, B, C.

Timestamp A, B, dan C tidak mengubah urutan tersebut, termasuk ketika timestamp tidak berurutan.

Jika A sedang diproses dan B kemudian C diterima, B dan C menunggu dalam urutan tersebut. Setelah A selesai, B diproses sebelum C.

## 4. Direct Lifecycle Path — BL-042

Operasi lifecycle berikut tidak boleh menunggu atau dimasukkan ke antrean FIFO event normal:

- Failure cleanup.
- Session invalidation atau cancellation.
- Pelepasan resource.
- Penyelesaian lifecycle yang diperlukan agar kendaraan berikutnya dapat diproses.

Ketentuan:

1. Jalur lifecycle langsung terpisah dari jalur FIFO event normal.
2. Cleanup harus idempotent. Pemanggilan berulang tidak boleh menggandakan pelepasan resource atau menghasilkan transisi state yang bertentangan.
3. Session aktif harus diinvalidate/dibatalkan sebelum respons asynchronous yang sudah tidak relevan dapat memengaruhi state kendaraan.
4. Respons asynchronous yang datang untuk session tidak aktif atau sudah tidak berlaku harus ditolak dan tidak boleh menghidupkan kembali kendaraan.
5. State terminal `completed` atau `failed` tidak boleh kembali ke state aktif.
6. Jalur lifecycle langsung bukan jalan pintas untuk memproses event normal atau mengubah urutan FIFO.

## 5. Batasan dan Hal yang Tidak Diotorisasi

Spesifikasi ini tidak menetapkan atau mengotorisasi:

- Kapasitas antrean runtime.
- Batas operasional antrean.
- Kebijakan overflow runtime atau produksi.
- TTL atau retention policy event.
- Retry otomatis.
- Prioritas event atau jalur bypass untuk event normal.
- Kebijakan scheduling produksi.
- Integrasi TikTok LIVE atau backend AI/TTS produksi.
- Perubahan keputusan APPROVED atau perluasan scope Core Prototype.

Sesuai BL-043, nilai kapasitas sementara hanya boleh digunakan di fixture pengujian terkontrol yang secara eksplisit ditandai **TEST-ONLY**. Nilai tersebut bukan konfigurasi runtime dan tidak boleh menyiratkan kebijakan antrean penuh. Kapasitas runtime/produksi dan kebijakan overflow tetap PENDING.

Duplicate protection merupakan bagian terpisah pada P1-05B dan tidak ditetapkan oleh spesifikasi FIFO ini.

## 6. Skenario Pengujian

Pengujian berikut merupakan kriteria dokumentasi untuk implementasi setelah izin Phase 1 diberikan. Pengujian tidak mengizinkan pembuatan kebijakan runtime yang masih PENDING.

| ID | Skenario | Hasil yang Diharapkan |
|---|---|---|
| FIFO-01 | A, B, C berhasil diterima berurutan | Diproses A, B, C |
| FIFO-02 | Timestamp A, B, C tidak berurutan | Tetap diproses menurut urutan penerimaan |
| FIFO-03 | B diterima ketika A sedang diproses | B menunggu sampai A selesai |
| FIFO-04 | B lalu C diterima ketika A sedang diproses | Setelah A selesai, B diproses sebelum C |
| FIFO-05 | Pemrosesan satu event normal gagal | Urutan relatif event berikutnya tidak berubah; tidak ada retry otomatis yang diasumsikan |
| FIFO-06 | Event tidak valid diterima | Ditolak sebelum masuk FIFO |
| FIFO-07 | Cleanup dipicu saat masih ada event normal yang menunggu | Cleanup berjalan melalui direct lifecycle path dan tidak menunggu FIFO |
| FIFO-08 | Cleanup yang sama dipanggil berulang | Pelepasan resource tidak terjadi ganda; hasil lifecycle tetap konsisten |
| FIFO-09 | Respons asynchronous tiba setelah session diinvalidate | Respons stale ditolak dan tidak mengubah/menghidupkan kembali state kendaraan |
| FIFO-10 | Beberapa event normal diterima dalam burst | Urutan pemrosesan tetap mengikuti urutan penerimaan yang berhasil |

## 7. Acceptance Criteria

Spesifikasi dinyatakan terpenuhi apabila:

1. Event normal valid diproses sesuai urutan penerimaan yang berhasil.
2. Pemrosesan event normal tidak berjalan paralel.
3. Timestamp event tidak memengaruhi urutan FIFO.
4. Event yang datang saat pemrosesan berlangsung ditempatkan di belakang event yang sudah menunggu.
5. Event tidak valid tidak masuk ke FIFO.
6. Kegagalan satu event tidak mengubah urutan relatif event berikutnya.
7. Tidak ada retry otomatis yang diasumsikan atau ditambahkan oleh spesifikasi ini.
8. Failure cleanup, session invalidation, dan pelepasan resource berjalan melalui direct lifecycle path.
9. Cleanup idempotent dan respons stale tidak dapat menghidupkan kembali session/kendaraan yang sudah tidak aktif.
10. Tidak ada kapasitas runtime, overflow, TTL, prioritas, atau kebijakan produksi baru yang ditetapkan.

## 8. Referensi

- `DECISION_LOG.md` — BL-042: FIFO Deterministik dan Jalur Lifecycle Langsung.
- `DECISION_LOG.md` — BL-043: Kapasitas Antrean TEST-ONLY.
- `TECHNICAL_DESIGN.md` — §6 Sistem Antrean Event, §6.1 FIFO Event Queue dan Jalur Lifecycle, §6.3 Queue Overflow, §9 Penanganan Kegagalan.
- `EVENT_CONTRACT.md` — envelope event, korelasi/session, dan stale-response protection.

---

**Implementation Gate:** Phase 1 implementation remains HOLD. This specification does not authorize coding.
