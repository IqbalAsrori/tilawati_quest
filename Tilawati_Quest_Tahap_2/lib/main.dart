import 'package:flutter/material.dart';
import 'pages/home_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const TilawatiQuestApp());
}

class TilawatiQuestApp extends StatelessWidget {
  const TilawatiQuestApp({super.key});

  @override
  Widget build(BuildContext context) {
    const brand = Color(0xFF087F70);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tilawati Quest',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: brand),
        scaffoldBackgroundColor: const Color(0xFFF5FAF8),
        appBarTheme: const AppBarTheme(
          backgroundColor: brand,
          foregroundColor: Colors.white,
          centerTitle: false,
        ),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}
