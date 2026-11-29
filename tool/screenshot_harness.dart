import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../lib/login.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://bwwzrofzbjelcspivlhp.supabase.co',
    anonKey: 'sb_publishable_8Tt410qhjElaxjbauLIh2Q_JInIaoCz',
  );

  final screen = Uri.base.queryParameters['screen'] ?? 'opening';
  runApp(_ScreenshotApp(screen: screen));
}

class _ScreenshotApp extends StatelessWidget {
  const _ScreenshotApp({required this.screen});

  final String screen;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: screen == 'login' ? const LoginScreen() : const OpeningScreen(),
    );
  }
}
