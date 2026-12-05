import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const NetDeskIspApp());
}

class NetDeskIspApp extends StatelessWidget {
  const NetDeskIspApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NetDesk ISP Helpdesk',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1565C0),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          centerTitle: false,
          elevation: 0,
        ),
      ),
      home: const SplashScreen(),
    );
  }
}
