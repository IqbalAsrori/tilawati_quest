# Catatan Pengembangan Tahap 2

Nama produk yang digunakan di seluruh antarmuka: **Tilawati Quest**.

## Penyempurnaan

1. Dashboard lama yang hanya menampilkan dua tombol dirapikan menjadi dashboard terpadu dengan sapaan pengguna, ringkasan total quiz, progres target harian, dan enam pintasan fitur.
2. Menu dashboard menyediakan akses langsung ke Materi Tilawati, Quiz, Riwayat Quiz, Statistik, Audio, dan Profil. Target belajar dapat diatur dari kartu target.
3. Dashboard memuat ulang ringkasan setelah halaman lain ditutup dan mendukung tarik-untuk-muat-ulang.
4. Pemanggilan halaman PDF pada `MateriDetailScreen` disesuaikan dengan konstruktor `PDFViewPage(pdfPath: ...)`.
5. Metadata web diperbarui agar nama dan warna merek Tilawati Quest konsisten.
6. Widget test diperluas untuk memeriksa menu dashboard dan navigasi ke daftar materi.

## Pemeriksaan yang perlu dijalankan pada komputer dengan Flutter SDK

```bash
flutter pub get
flutter analyze
flutter test
flutter run
```

Build Android:

```bash
flutter build apk --release
```

Belum ada klaim bahwa perintah-perintah tersebut telah berhasil dijalankan pada lingkungan penyusunan arsip ini. Simpan screenshot hasil aktual dari emulator/perangkat sebagai bukti laporan.
