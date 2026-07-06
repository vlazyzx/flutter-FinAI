import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile/features/splash/presentation/pages/splash_page.dart';

void main() {
  runApp(const ProviderScope(child: FinAiApp()));
}

class FinAiApp extends StatelessWidget {
  const FinAiApp({super.key});

  @override
  Widget build(BuildContext context) {
    const surface = Color(0xFFF9F9FF);
    const onSurface = Color(0xFF111C2D);
    const outline = Color(0xFF727786);
    const primary = Color(0xFF0057C1);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'FinAI',
      theme: ThemeData(
        colorScheme: const ColorScheme.light(
          primary: primary,
          surface: surface,
          onSurface: onSurface,
          outline: outline,
        ),
        scaffoldBackgroundColor: surface,
        fontFamily: 'Inter',
        useMaterial3: true,
      ),
      home: const SplashPage(),
    );
  }
}
