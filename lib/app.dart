import 'package:flutter/material.dart';

import 'screens/tracker_screen.dart';

class MerlinoTrackerApp extends StatelessWidget {
  const MerlinoTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Merlino Tracker',
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.dark,
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFF0D1014),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF68D391),
          brightness: Brightness.dark,
          surface: const Color(0xFF161B22),
        ),
      ),
      home: const TrackerScreen(),
    );
  }
}
