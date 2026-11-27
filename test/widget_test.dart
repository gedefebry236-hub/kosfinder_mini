// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:kosfinder_mini/main.dart';

void main() {
  testWidgets('shows six kos cards with their details', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const KosFinderApp());

    expect(find.text('KosFinder Mini'), findsOneWidget);
    expect(find.text('Kos Melati'), findsOneWidget);
    expect(find.text('Depok'), findsOneWidget);
    expect(find.text('Rp800.000 / bulan'), findsOneWidget);

    await tester.drag(find.byType(ListView), const Offset(0, -1000));
    await tester.pumpAndSettle();

    expect(find.text('Kos Flamboyan'), findsOneWidget);
  });

  testWidgets('searches kos names without case sensitivity', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const KosFinderApp());

    await tester.enterText(find.byType(TextField), 'mELaTi');
    await tester.pump();

    expect(find.text('Kos Melati'), findsOneWidget);
    expect(find.text('Kos Mawar'), findsNothing);
  });

  testWidgets('shows an empty state when search has no matches', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const KosFinderApp());

    await tester.enterText(find.byType(TextField), 'tidak ada');
    await tester.pump();

    expect(find.text('Kos tidak ditemukan'), findsOneWidget);
  });

  testWidgets('clears the search and restores matching kos', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const KosFinderApp());

    await tester.enterText(find.byType(TextField), 'tidak ada');
    await tester.pump();
    await tester.tap(find.byTooltip('Hapus pencarian'));
    await tester.pump();

    expect(find.text('Kos tidak ditemukan'), findsNothing);
    expect(find.text('Kos Melati'), findsOneWidget);
  });

  testWidgets('toggles a kos favorite', (WidgetTester tester) async {
    await tester.pumpWidget(const KosFinderApp());

    await tester.tap(find.byIcon(Icons.favorite_border).first);
    await tester.pump();
    expect(find.byTooltip('Hapus dari favorit'), findsOneWidget);

    await tester.tap(find.byTooltip('Hapus dari favorit'));
    await tester.pump();
    expect(find.byTooltip('Hapus dari favorit'), findsNothing);
  });

  testWidgets('keeps favorite state when filtering the list', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const KosFinderApp());

    await tester.tap(find.byIcon(Icons.favorite_border).first);
    await tester.pump();
    await tester.enterText(find.byType(TextField), 'Kos Mawar');
    await tester.pump();
    await tester.enterText(find.byType(TextField), 'Kos Melati');
    await tester.pump();

    expect(find.byTooltip('Hapus dari favorit'), findsOneWidget);
  });
}
