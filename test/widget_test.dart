import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:pump_tracker/ui/providers/settings_provider.dart';
import 'package:pump_tracker/ui/screens/home_screen.dart';

void main() {
  testWidgets('HomeScreen displays welcome message', (WidgetTester tester) async {
    // Create a mock settings provider
    final settingsProvider = SettingsProvider();

    // Build our widget and trigger a frame
    await tester.pumpWidget(
      MaterialApp(
        home: ChangeNotifierProvider.value(
          value: settingsProvider,
          child: const HomeScreen(),
        ),
      ),
    );

    // Verify that the welcome message is displayed
    expect(find.text('Welcome!'), findsOneWidget);
    expect(find.text('Pump Tracker'), findsOneWidget);
  });
}
