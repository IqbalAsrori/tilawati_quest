
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tilawati_quest/main.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('Dashboard Tilawati Quest menampilkan menu utama',
          (tester) async {
        tester.view.physicalSize = const Size(1080, 1920);
        tester.view.devicePixelRatio = 2;

        await tester.pumpWidget(const TilawatiQuestApp());
        await tester.pumpAndSettle();

        expect(find.text('Tilawati Quest'), findsOneWidget);
        expect(find.text('Materi Tilawati'), findsOneWidget);
        expect(find.text('Quiz'), findsOneWidget);
        expect(find.text('Riwayat Quiz'), findsOneWidget);
        expect(find.text('Statistik'), findsOneWidget);
        expect(find.text('Audio'), findsOneWidget);
        expect(find.text('Profil'), findsOneWidget);
        expect(find.text('Atur target'), findsOneWidget);

        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

  testWidgets('Menu materi membuka daftar materi asli', (tester) async {
    tester.view.physicalSize = const Size(1080, 1920);
    tester.view.devicePixelRatio = 2;

    await tester.pumpWidget(const TilawatiQuestApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Materi Tilawati'));
    await tester.pumpAndSettle();

    expect(find.text('Pra Tilawati'), findsOneWidget);
    expect(find.text('Jilid 6'), findsOneWidget);
    expect(find.text("Al-Qur'an"), findsOneWidget);

    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
  });
}
