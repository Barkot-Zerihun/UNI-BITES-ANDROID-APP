import 'package:flutter/material.dart';

import 'app/app_state.dart';
import 'navigation/app_shell.dart';

void main() => runApp(const UniBitesApp());

class UniBitesApp extends StatefulWidget {
  const UniBitesApp({super.key});
  @override
  State<UniBitesApp> createState() => _UniBitesAppState();
}

class _UniBitesAppState extends State<UniBitesApp> {
  final AppState state = AppState();
  @override
  void dispose() {
    state.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AppStateScope(
    state: state,
    child: MaterialApp(
      title: 'Uni Bites',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF8F8F5),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1F6B4A),
          surface: const Color(0xFFF8F8F5),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFF8F8F5),
          foregroundColor: Color(0xFF17231D),
          elevation: 0,
          scrolledUnderElevation: 0,
        ),
      ),
      home: const AppShell(),
    ),
  );
}
