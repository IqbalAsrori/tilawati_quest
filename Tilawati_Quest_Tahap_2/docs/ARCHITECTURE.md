# Arsitektur singkat

- `pages/` memuat antarmuka, navigasi, serta interaksi pengguna.
- `services/preferences_service.dart` mengisolasi operasi Shared Preferences.
- `services/history_service.dart` mengisolasi operasi baca/tulis JSON.
- `data/question_data.dart` memuat bank soal per level.
- `models/question.dart` mendefinisikan model soal.

## Alur penyimpanan nilai

1. Pengguna menyelesaikan quiz.
2. `ResultScreen` mengambil nama pengguna dari Shared Preferences.
3. `HistoryService.saveResult()` membaca riwayat lama, menambahkan hasil baru, lalu menulis kembali JSON.
4. `HistoryScreen`, `StatisticsScreen`, dan `TargetScreen` membaca file riwayat melalui `HistoryService`.

## Batasan

Penyimpanan bersifat lokal pada perangkat. Tidak ada sinkronisasi lintas perangkat atau akun cloud. Audio memerlukan internet. Aplikasi merupakan pendamping belajar dan bukan pengganti koreksi langsung dari guru mengaji.
