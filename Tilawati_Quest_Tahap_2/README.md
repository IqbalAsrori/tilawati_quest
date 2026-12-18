# Tilawati Quest

Tilawati Quest adalah aplikasi Flutter untuk mendukung pembelajaran Tilawati melalui materi PDF, kuis per level, audio bacaan, profil, target harian, riwayat, dan statistik belajar.

## Fitur

- Materi Pra Tilawati, Jilid 1–6, dan Al-Qur'an dalam format PDF.
- Kuis bertingkat beserta hasil penilaian.
- Audio bacaan surah secara streaming (memerlukan internet).
- Profil pengguna dan target belajar harian.
- Riwayat hasil kuis serta statistik lokal.

## Teknologi utama

- Flutter dan Dart.
- Asynchronous programming dengan `Future`, `async`, dan `await`.
- Shared Preferences untuk nama, level terakhir, dan target harian.
- Read & Write Files untuk menyimpan riwayat kuis dalam JSON.
- `path_provider` untuk direktori dokumen aplikasi.
- `audioplayers` untuk audio streaming.
- `syncfusion_flutter_pdfviewer` untuk membaca PDF.

## Menjalankan project

Pastikan Flutter SDK telah terpasang, lalu jalankan dari direktori project ini:

```bash
flutter pub get
flutter analyze
flutter test
flutter run
```

Untuk membuat APK release:

```bash
flutter build apk --release
```

## Struktur penting

```text
lib/
  data/        # Bank soal
  models/      # Model pertanyaan
  pages/       # Halaman aplikasi
  services/    # Shared Preferences dan file JSON
  main.dart
assets/
  materi/      # PDF materi Tilawati
  ngaji.png
```

## Catatan

Data pengguna dan riwayat disimpan lokal pada perangkat. Audio streaming membutuhkan koneksi internet. Pastikan penggunaan materi dan rekaman audio sesuai izin/lisensi sumber masing-masing sebelum distribusi publik.
