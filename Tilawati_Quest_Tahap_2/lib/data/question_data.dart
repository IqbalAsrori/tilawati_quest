import '../models/question.dart';

List<Question> allQuestions = [
  // 🌿 LEVEL 1 – PRA TILAWATI
  Question(text: 'Huruf pertama dalam hijaiyah adalah?', options: ['Alif', 'Ba', 'Ta', 'Jim'], answer: 'Alif', level: 1),
  Question(text: 'Huruf sesudah Ba adalah?', options: ['Ta', 'Jim', 'Kha', 'Dal'], answer: 'Ta', level: 1),
  Question(text: 'Huruf hijaiyah terakhir adalah?', options: ['Ya', 'Nun', 'Wawu', 'Ha'], answer: 'Ya', level: 1),
  Question(text: 'Huruf sebelum Jim adalah?', options: ['Ba', 'Ta', 'Ha', 'Dal'], answer: 'Ta', level: 1),
  Question(text: 'Huruf ketiga dalam urutan hijaiyah?', options: ['Ta', 'Jim', 'Ba', 'Dal'], answer: 'Ta', level: 1),
  Question(text: 'Huruf hijaiyah yang bentuknya seperti titik satu di bawah?', options: ['Ba', 'Ta', 'Nun', 'Ya'], answer: 'Ba', level: 1),
  Question(text: 'Huruf hijaiyah yang memiliki dua titik di atas?', options: ['Ta', 'Ya', 'Nun', 'Ba'], answer: 'Ta', level: 1),
  Question(text: 'Huruf hijaiyah yang memiliki tiga titik di atas?', options: ['Tsa', 'Jim', 'Kha', 'Ha'], answer: 'Tsa', level: 1),
  Question(text: 'Huruf hijaiyah tanpa titik adalah?', options: ['Alif', 'Ba', 'Ta', 'Tsa'], answer: 'Alif', level: 1),
  Question(text: 'Huruf sebelum Dal adalah?', options: ['Jim', 'Ha', 'Kha', 'Tsa'], answer: 'Tsa', level: 1),

  // 📘 LEVEL 2 – JILID 1
  Question(text: 'بَ dibaca?', options: ['Ba', 'Bi', 'Bu', 'Ab'], answer: 'Ba', level: 2),
  Question(text: 'بُ dibaca?', options: ['Bu', 'Ba', 'Bi', 'Ab'], answer: 'Bu', level: 2),
  Question(text: 'بِ dibaca?', options: ['Bi', 'Bu', 'Ba', 'Ib'], answer: 'Bi', level: 2),
  Question(text: 'تَ dibaca?', options: ['Ta', 'Ti', 'Tu', 'At'], answer: 'Ta', level: 2),
  Question(text: 'تُ dibaca?', options: ['Tu', 'Ti', 'Ta', 'Ut'], answer: 'Tu', level: 2),
  Question(text: 'تِ dibaca?', options: ['Ti', 'Ta', 'Tu', 'It'], answer: 'Ti', level: 2),
  Question(text: 'نَ dibaca?', options: ['Na', 'Ni', 'Nu', 'An'], answer: 'Na', level: 2),
  Question(text: 'مَ dibaca?', options: ['Ma', 'Mi', 'Mu', 'Am'], answer: 'Ma', level: 2),
  Question(text: 'حَ dibaca?', options: ['Ha', 'Hi', 'Hu', 'Ah'], answer: 'Ha', level: 2),
  Question(text: 'خَ dibaca?', options: ['Kha', 'Ha', 'Ka', 'Akh'], answer: 'Kha', level: 2),

  // 📗 LEVEL 3 – JILID 2
  Question(text: 'بَا dibaca?', options: ['Baa', 'Ba', 'Abi', 'Abu'], answer: 'Baa', level: 3),
  Question(text: 'بِي dibaca?', options: ['Bii', 'Bu', 'Bi', 'Ab'], answer: 'Bii', level: 3),
  Question(text: 'بُو dibaca?', options: ['Buu', 'Bu', 'Ba', 'Ub'], answer: 'Buu', level: 3),
  Question(text: 'مَا dibaca?', options: ['Maa', 'Mi', 'Mu', 'Am'], answer: 'Maa', level: 3),
  Question(text: 'نُو dibaca?', options: ['Nuu', 'Na', 'Ni', 'Un'], answer: 'Nuu', level: 3),
  Question(text: 'سَا dibaca?', options: ['Saa', 'Sa', 'Si', 'As'], answer: 'Saa', level: 3),
  Question(text: 'سِي dibaca?', options: ['Sii', 'Si', 'Sa', 'Is'], answer: 'Sii', level: 3),
  Question(text: 'سُو dibaca?', options: ['Suu', 'Su', 'Sa', 'Us'], answer: 'Suu', level: 3),
  Question(text: 'لا dibaca?', options: ['Laa', 'Li', 'Lu', 'Al'], answer: 'Laa', level: 3),
  Question(text: 'كَ dibaca?', options: ['Ka', 'Ki', 'Ku', 'Ak'], answer: 'Ka', level: 3),

  // 📙 LEVEL 4 – JILID 3
  Question(text: 'مَنْ artinya?', options: ['Siapa', 'Apa', 'Dimana', 'Mengapa'], answer: 'Siapa', level: 4),
  Question(text: 'فِي artinya?', options: ['Di dalam', 'Di luar', 'Dengan', 'Ke'], answer: 'Di dalam', level: 4),
  Question(text: 'إِلَى artinya?', options: ['Kepada', 'Dari', 'Untuk', 'Tanpa'], answer: 'Kepada', level: 4),
  Question(text: 'عَلَى artinya?', options: ['Di atas', 'Di bawah', 'Di dalam', 'Di depan'], answer: 'Di atas', level: 4),
  Question(text: 'بِسْمِ artinya?', options: ['Dengan nama', 'Atas nama', 'Demi', 'Tanpa nama'], answer: 'Dengan nama', level: 4),
  Question(text: 'اللّٰهِ artinya?', options: ['Allah', 'Tuhan', 'Rasul', 'Kitab'], answer: 'Allah', level: 4),
  Question(text: 'رَسُولٌ artinya?', options: ['Utusan', 'Malaikat', 'Nabi', 'Orang'], answer: 'Utusan', level: 4),
  Question(text: 'كِتَابٌ artinya?', options: ['Buku', 'Surat', 'Doa', 'Ayat'], answer: 'Buku', level: 4),
  Question(text: 'قَلَمٌ artinya?', options: ['Pena', 'Kertas', 'Tinta', 'Buku'], answer: 'Pena', level: 4),
  Question(text: 'مَسْجِدٌ artinya?', options: ['Masjid', 'Sekolah', 'Rumah', 'Taman'], answer: 'Masjid', level: 4),

  // 📒 LEVEL 5 – JILID 4
  Question(text: 'Bacaan mad di bawah ini yang benar adalah?', options: ['Maa', 'Ma', 'Maaa', 'Maaa’'], answer: 'Maa', level: 5),
  Question(text: 'Huruf mad ada berapa?', options: ['3', '2', '4', '5'], answer: '3', level: 5),
  Question(text: 'Huruf mad yang pertama adalah?', options: ['Alif', 'Wawu', 'Ya', 'Ha'], answer: 'Alif', level: 5),
  Question(text: 'Mad berarti?', options: ['Panjang', 'Pendek', 'Tinggi', 'Berat'], answer: 'Panjang', level: 5),
  Question(text: 'Contoh mad asli?', options: ['قالَ', 'قُلْ', 'قِلَ', 'قَلَ'], answer: 'قالَ', level: 5),
  Question(text: 'Mad thabi’i dibaca berapa harakat?', options: ['2 harakat', '4 harakat', '6 harakat', '1 harakat'], answer: '2 harakat', level: 5),
  Question(text: 'Huruf mad wawu sebelumnya harus berharakat?', options: ['Dhommah', 'Fathah', 'Kasrah', 'Sukun'], answer: 'Dhommah', level: 5),
  Question(text: 'Huruf mad ya sebelumnya harus berharakat?', options: ['Kasrah', 'Fathah', 'Dhommah', 'Sukun'], answer: 'Kasrah', level: 5),
  Question(text: 'Contoh mad ya?', options: ['قِيلَ', 'قَالَ', 'قُولَ', 'قَلَ'], answer: 'قِيلَ', level: 5),
  Question(text: 'Mad hanya dibaca panjang jika?', options: ['Tidak bertemu sukun atau hamzah', 'Bertemu tasydid', 'Di awal ayat', 'Di akhir ayat'], answer: 'Tidak bertemu sukun atau hamzah', level: 5),

  // 📕 LEVEL 6 – JILID 5
  Question(text: 'Tanda tasydid menunjukkan huruf dibaca?', options: ['Dobel', 'Panjang', 'Pendek', 'Berhenti'], answer: 'Dobel', level: 6),
  Question(text: 'Contoh bacaan tasydid pada huruf مَّ adalah?', options: ['Ma + Ma', 'Ma', 'Maa', 'Maha'], answer: 'Ma + Ma', level: 6),
  Question(text: 'Nun mati bertemu ba disebut?', options: ['Ikhfa Syafawi', 'Idgham', 'Idzhar', 'Iqlab'], answer: 'Iqlab', level: 6),
  Question(text: 'Nun mati bertemu ra disebut?', options: ['Idgham bila ghunnah', 'Ikhfa', 'Idzhar', 'Qalqalah'], answer: 'Idgham bila ghunnah', level: 6),
  Question(text: 'Nun mati bertemu ha disebut?', options: ['Idzhar', 'Ikhfa', 'Idgham', 'Iqlab'], answer: 'Idzhar', level: 6),
  Question(text: 'Huruf qalqalah ada berapa?', options: ['5', '4', '3', '6'], answer: '5', level: 6),
  Question(text: 'Huruf qalqalah yang pertama?', options: ['Qaf', 'Tha', 'Ba', 'Dal'], answer: 'Qaf', level: 6),
  Question(text: 'Qalqalah artinya?', options: ['Memantul', 'Memanjang', 'Menahan', 'Menekan'], answer: 'Memantul', level: 6),
  Question(text: 'Contoh bacaan qalqalah?', options: ['أَبَدْ', 'أَبَدَ', 'قَالَ', 'قُلْ'], answer: 'أَبَدْ', level: 6),
  Question(text: 'Huruf idgham ada berapa?', options: ['6', '5', '4', '3'], answer: '6', level: 6),

  // 📔 LEVEL 7 – JILID 6
  Question(text: 'Idgham bila ghunnah terdiri dari huruf?', options: ['Lam dan Ra', 'Ya, Nun, Mim, Wawu', 'Ba dan Ta', 'Ha dan Kha'], answer: 'Lam dan Ra', level: 7),
  Question(text: 'Idgham bila ghunnah dibaca?', options: ['Tanpa dengung', 'Dengan dengung', 'Jelas terpisah', 'Dipantulkan'], answer: 'Tanpa dengung', level: 7),
  Question(text: 'Idgham bila ghunnah disebut juga?', options: ['Idgham tanpa dengung', 'Idgham dengan dengung', 'Idzhar', 'Ikhfa'], answer: 'Idgham tanpa dengung', level: 7),
  Question(text: 'Idgham bila ghunnah terjadi saat nun sukun atau tanwin bertemu?', options: ['Lam atau Ra', 'Ya, Nun, Mim, Wawu', 'Ba atau Mim', 'Ha atau Kha'], answer: 'Lam atau Ra', level: 7),
  Question(text: 'Ikhfa artinya?', options: ['Samar', 'Jelas', 'Dengung', 'Pendek'], answer: 'Samar', level: 7),
  Question(text: 'Contoh bacaan ikhfa?', options: ['مَنْ شَرِّ', 'فِي قُلُوبِ', 'قَالَ', 'أَبَدْ'], answer: 'مَنْ شَرِّ', level: 7),
  Question(text: 'Idgham bila ghunnah memiliki berapa huruf?', options: ['2', '4', '5', '6'], answer: '2', level: 7),
  Question(text: 'Idzhar artinya?', options: ['Jelas', 'Samar', 'Dengung', 'Pendek'], answer: 'Jelas', level: 7),
  Question(text: 'Contoh idzhar?', options: ['مِنْ هُدًى', 'مَنْ شَرِّ', 'فِي قُلُوبِ', 'قَالَ'], answer: 'مِنْ هُدًى', level: 7),
  Question(text: 'Idgham bila ghunnah tidak terjadi bila?', options: ['Ada huruf hijaiyah lain di antaranya', 'Di awal ayat', 'Setelah waqaf', 'Sebelum huruf qalqalah'], answer: 'Ada huruf hijaiyah lain di antaranya', level: 7),

  // 📓 LEVEL 8 – AL-QUR’AN
  Question(text: 'Surah pertama dalam Al-Qur’an adalah?', options: ['Al-Fatihah', 'Al-Baqarah', 'An-Nas', 'Al-Ikhlas'], answer: 'Al-Fatihah', level: 8),
  Question(text: 'Surah terakhir dalam Al-Qur’an adalah?', options: ['An-Nas', 'Al-Falaq', 'Al-Ikhlas', 'Al-Lahab'], answer: 'An-Nas', level: 8),
  Question(text: 'Jumlah juz dalam Al-Qur’an?', options: ['30', '29', '31', '32'], answer: '30', level: 8),
  Question(text: 'Jumlah surat dalam Al-Qur’an?', options: ['114', '112', '116', '120'], answer: '114', level: 8),
  Question(text: 'Surah terpanjang dalam Al-Qur’an?', options: ['Al-Baqarah', 'Ali Imran', 'An-Nisa', 'At-Taubah'], answer: 'Al-Baqarah', level: 8),
  Question(text: 'Surah terpendek dalam Al-Qur’an?', options: ['Al-Kautsar', 'Al-Asr', 'Al-Fil', 'An-Nas'], answer: 'Al-Kautsar', level: 8),
  Question(text: 'Jumlah ayat dalam Al-Fatihah?', options: ['7', '6', '8', '9'], answer: '7', level: 8),
  Question(text: 'Bacaan Basmallah terdapat pada?', options: ['Setiap surat kecuali At-Taubah', 'Setiap surat', 'Hanya di Al-Fatihah', 'Tidak ada'], answer: 'Setiap surat kecuali At-Taubah', level: 8),
  Question(text: 'Al-Qur’an diturunkan di?', options: ['Gua Hira', 'Madinah', 'Thaif', 'Khaibar'], answer: 'Gua Hira', level: 8),
  Question(text: 'Wahyu pertama berupa surat?', options: ['Al-‘Alaq', 'Al-Muddatsir', 'Al-Qalam', 'Al-Fatihah'], answer: 'Al-‘Alaq', level: 8),
];

List<Question> getQuestionsByLevel(int level) {
  // Ambil semua pertanyaan berdasarkan level
  final questions = allQuestions.where((q) => q.level == level).toList();

  // Acak urutan soal biar gak selalu sama
  questions.shuffle();

  // Acak juga urutan pilihan jawaban tiap soal
  for (var q in questions) {
    q.options.shuffle();
  }

  return questions;
}
