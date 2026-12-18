# Kerangka Laporan UTS – Tilawati Quest

> Lengkapi identitas, screenshot dari aplikasi yang benar-benar dijalankan, hasil pengujian aktual, dan tautan repository sebelum dikumpulkan. Jangan mengisi hasil uji dengan asumsi.

## BAB I PENDAHULUAN

### 1.1 Latar Belakang dan Gambaran Aplikasi

Tilawati Quest merupakan aplikasi pembelajaran berbasis Flutter yang membantu pengguna mengakses materi Pra Tilawati, Jilid 1–6, dan Al-Qur'an, berlatih melalui kuis bertingkat, serta memantau perkembangan belajar.

### 1.2 Fitur Aplikasi

- Materi pembelajaran dalam PDF.
- Kuis berdasarkan level dan tampilan hasil.
- Profil pengguna.
- Target belajar harian.
- Audio bacaan surah secara streaming.
- Riwayat hasil kuis dan statistik.

## BAB II PEMBAHASAN

### 2.1 Desain User Interface

Lampirkan screenshot dashboard, materi, PDF viewer, pemilihan level, soal, hasil, profil, target, audio, riwayat, dan statistik. Jelaskan konsistensi warna hijau-teal, kartu menu, dan navigasi.

### 2.2 Persiapan Project dan Package

Jelaskan Flutter/Dart dan package `shared_preferences`, `path_provider`, `audioplayers`, serta `syncfusion_flutter_pdfviewer`. Lampirkan `pubspec.yaml`.

### 2.3 Implementasi Asynchronous Programming

Uraikan operasi `Future`, `async`, dan `await` pada pembacaan/penulisan Shared Preferences, file JSON, pemuatan dashboard, serta pemutaran audio. Sertakan potongan kode yang relevan.

### 2.4 Implementasi Data Persistence

Jelaskan dua teknik yang digunakan:

1. Shared Preferences: nama pengguna, level terakhir, dan target harian.
2. Read & Write Files: riwayat kuis disimpan sebagai JSON pada direktori dokumen aplikasi.

SQLite tidak digunakan, sehingga jumlah teknik persistence tetap dua.

### 2.5 Pengujian dan Hasil Implementasi

Gunakan tabel berisi skenario, langkah, hasil yang diharapkan, hasil aktual, dan status. Lampirkan screenshot/bukti pengujian dari emulator atau perangkat. Jalankan `flutter analyze`, `flutter test`, dan uji manual.

## BAB III PENUTUP

### 3.1 Kesimpulan

Tuliskan kesimpulan berdasarkan implementasi dan hasil pengujian aktual.

### 3.2 Saran

Contoh pengembangan lanjutan: sinkronisasi cloud, pengelolaan akun, mode audio offline berlisensi, serta penambahan materi dan evaluasi oleh pengajar.

## Lampiran

- Tautan GitHub publik.
- Screenshot aplikasi.
- Bukti hasil pengujian.
- Tautan Google Drive laporan (akses siapa saja yang memiliki link sebagai Viewer).
