import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:airotrack/main.dart';

void main() {
  testWidgets('SHOWFOLIO landing page renders title and logo', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const ShowfolioApp());

    // Verify brand title presence
    expect(find.text('SHOWFOLIO'), findsWidgets);
    expect(find.text('Your career deserves more than a resume.'), findsOneWidget);
    expect(find.text('Create My Portfolio'), findsWidgets);
  });
}
