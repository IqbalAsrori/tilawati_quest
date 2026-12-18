import 'package:flutter/material.dart';
import 'pages/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const TilawatiQuest());
}

class TilawatiQuest extends StatelessWidget {
  const TilawatiQuest({super.key});

  @override
  Widget build(BuildContext context) {
    const teal = Color(0xFF087F75);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tilawati Quest',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: teal),
        scaffoldBackgroundColor: const Color(0xFFF1FAF8),
        appBarTheme: const AppBarTheme(
          backgroundColor: teal, foregroundColor: Colors.white,
          centerTitle: true, elevation: 0,
        ),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}
