import 'package:flutter/material.dart';
import 'package:flutter_shimmer_demo/demo_page.dart';
import 'package:flutter_shimmer_demo/skeletons/skeletons.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shimmer/shimmer.dart';

Widget _app({ThemeMode mode = ThemeMode.light}) => MaterialApp(
  themeMode: mode,
  theme: ThemeData(brightness: Brightness.light),
  darkTheme: ThemeData(brightness: Brightness.dark),
  home: DemoPage(onToggleTheme: () {}),
);

void main() {
  testWidgets('awalnya menampilkan skeleton dengan shimmer aktif', (
    tester,
  ) async {
    await tester.pumpWidget(_app());

    expect(find.byType(ProfileSkeleton), findsOneWidget);
    final shimmer = tester.widget<Shimmer>(find.byType(Shimmer).first);
    expect(shimmer.enabled, isTrue);

    // Habiskan timer simulasi loading agar tidak tertinggal.
    await tester.pump(const Duration(seconds: 3));
  });

  testWidgets('konten asli muncul setelah loading selesai', (tester) async {
    await tester.pumpWidget(_app());
    await tester.pump(const Duration(seconds: 3));

    expect(find.byType(ProfileSkeleton), findsNothing);
    expect(find.byType(Shimmer), findsNothing);
    expect(find.text('Aulia Rahman'), findsOneWidget);
  });

  testWidgets('saklar Loading mengembalikan skeleton', (tester) async {
    await tester.pumpWidget(_app());
    await tester.pump(const Duration(seconds: 3));
    expect(find.byType(Shimmer), findsNothing);

    await tester.tap(find.byKey(const Key('loading-switch')));
    await tester.pump();

    expect(find.byType(Shimmer), findsOneWidget);
  });

  testWidgets('saklar Animasi mematikan shimmer', (tester) async {
    await tester.pumpWidget(_app());

    await tester.tap(find.byKey(const Key('animate-switch')));
    await tester.pump();

    final shimmer = tester.widget<Shimmer>(find.byType(Shimmer).first);
    expect(shimmer.enabled, isFalse);

    await tester.pump(const Duration(seconds: 3));
  });

  testWidgets('keempat tab menampilkan skeleton masing-masing', (tester) async {
    await tester.pumpWidget(_app());

    for (final (tab, type) in [
      ('List', ListSkeleton),
      ('Card', CardSkeleton),
      ('Produk', ProductGridSkeleton),
    ]) {
      await tester.tap(find.text(tab));
      // Animasi tab lalu animasi halaman (masing-masing ~300 ms).
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.byType(type), findsOneWidget, reason: 'tab $tab');
    }

    await tester.pump(const Duration(seconds: 3));
  });

  testWidgets('shimmer memakai warna berbeda di mode gelap', (tester) async {
    await tester.pumpWidget(_app());
    final light = tester.widget<Shimmer>(find.byType(Shimmer).first).gradient;

    await tester.pumpWidget(_app(mode: ThemeMode.dark));
    // Transisi tema beranimasi (~200 ms).
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pump();
    final dark = tester.widget<Shimmer>(find.byType(Shimmer).first).gradient;

    expect(dark.colors, isNot(equals(light.colors)));

    await tester.pump(const Duration(seconds: 3));
  });
}
