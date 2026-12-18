# Tilawati Quest – UTS & UAS

Aplikasi Flutter untuk belajar Tilawati melalui materi PDF dan kuis bertingkat.

## Fitur
- Materi Pra Tilawati, Jilid 1–6, dan Al-Qur'an dalam bentuk PDF.
- Kuis pilihan ganda berdasarkan 8 level.
- Profil pengguna: nama disimpan menggunakan Shared Preferences.
- Riwayat nilai kuis: hasil kuis disimpan menggunakan SQLite.
- Halaman Riwayat Nilai sebagai route tambahan UAS, dapat dibuka dari Home dan halaman hasil kuis.

## Konsep pemrograman
- Asynchronous Programming: operasi baca/tulis Shared Preferences dan SQLite menggunakan `Future`, `async`, dan `await`. Halaman riwayat menggunakan `FutureBuilder` untuk menampilkan data secara asinkron.
- Data Persistence 1 – Shared Preferences: menyimpan nama pengguna pada perangkat.
- Data Persistence 2 – SQLite: menyimpan level, jumlah jawaban benar, total soal, nilai, dan tanggal pengerjaan kuis.

## Menjalankan project
1. Install Flutter SDK dan Android Studio.
2. Ekstrak project.
3. Jalankan `flutter pub get`.
4. Jalankan emulator atau hubungkan perangkat Android.
5. Jalankan `flutter run`.

## Pengujian manual
1. Buka Profil, ubah nama, simpan, lalu kembali ke Home. Nama harus tampil.
2. Tutup dan buka kembali aplikasi. Nama harus tetap tersimpan.
3. Kerjakan kuis sampai halaman hasil. Tunggu sampai pesan penyimpanan berhasil.
4. Buka Riwayat Nilai. Data kuis harus muncul.
5. Tutup dan buka kembali aplikasi. Riwayat harus tetap ada.
6. Hapus salah satu riwayat dan pastikan item hilang.
