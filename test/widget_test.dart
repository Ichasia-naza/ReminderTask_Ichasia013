import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ichasia013_reminder/main.dart';

void main() {
  testWidgets('Test Home Screen', (WidgetTester tester) async {

    await tester.pumpWidget(const MyApp());

    expect(find.text('Daftar Tugas Hari Ini'), findsOneWidget);

    expect(find.text('Tambah Tugas'), findsOneWidget);

    expect(find.byIcon(Icons.assignment), findsWidgets);
  });
}