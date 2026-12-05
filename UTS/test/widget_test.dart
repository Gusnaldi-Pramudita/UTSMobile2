import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:uts_isp_helpdesk/screens/about_screen.dart';
import 'package:uts_isp_helpdesk/screens/main_shell.dart';
import 'package:uts_isp_helpdesk/screens/splash_screen.dart';

void main() {
  testWidgets('SplashScreen displays NetDesk ISP branding and copyright', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: SplashScreen()));
    expect(find.text('NetDesk ISP'), findsOneWidget);
    expect(
      find.text('Copyright by Gusnaldi Pramudita_24552011155'),
      findsOneWidget,
    );
    await tester.pump(const Duration(seconds: 3));
  });

  testWidgets('MainShell switches tabs and shows AboutScreen copyright', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: MainShell()));
    expect(find.text('Dashboard Helpdesk'), findsOneWidget);

    await tester.tap(find.text('Tiket'));
    await tester.pumpAndSettle();
    expect(find.text('Daftar Tiket Gangguan'), findsOneWidget);
    expect(find.text('TKT-2026-001'), findsOneWidget);

    await tester.tap(find.text('About'));
    await tester.pumpAndSettle();
    expect(find.byType(AboutScreen), findsOneWidget);
    final copyrightFinder = find.text(
      'Copyright by Gusnaldi Pramudita_24552011155',
    );
    await tester.scrollUntilVisible(copyrightFinder, 200);
    expect(copyrightFinder, findsOneWidget);
  });
}
