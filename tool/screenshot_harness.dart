import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:preservant/app.dart';
import 'package:preservant/login.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: 'https://bwwzrofzbjelcspivlhp.supabase.co',
    anonKey: 'sb_publishable_8Tt410qhjElaxjbauLIh2Q_JInIaoCz',
  );
  final screen = Uri.base.queryParameters['screen'] ?? 'opening';
  runApp(ProviderScope(child: _ScreenshotApp(screen: screen)));
}

class _ScreenshotApp extends StatelessWidget {
  const _ScreenshotApp({required this.screen});
  final String screen;

  @override
  Widget build(BuildContext context) {
    final Widget page = switch (screen) {
      'login' => const LoginScreen(),
      'home' => const GeneralHome(),
      'cours' => const CoursProfsPage(),
      'rendu-devoir' => const RenduCoursTab(),
      'versets' => const VersetsPage(),
      'parametres' => const ParametresPage(),
      'absences' => const GestionAbsencePage(role: "Profs"),
      _ => const OpeningScreen(),
    };
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Ui.violet,
          brightness: Brightness.dark,
          primary: Ui.violet,
          surface: Ui.surface,
        ),
        scaffoldBackgroundColor: Ui.bg,
        cardColor: Ui.surface,
      ),
      home: Stack(
        fit: StackFit.expand,
        children: [
          const CopticBackground(),
          page,
        ],
      ),
    );
  }
}
