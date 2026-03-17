import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'screens/home_screen.dart';
import 'screens/skill_universe_screen.dart';
import 'screens/ability_radar_screen.dart';
import 'screens/career_match_screen.dart';
import 'screens/ai_tutor_screen.dart';

void main() {
  runApp(const NexusMajorApp());
}

class NexusMajorApp extends StatelessWidget {
  const NexusMajorApp({super.key});

  @override
  Widget build(BuildContext context) {
    final GoRouter router = GoRouter(
      initialLocation: '/',
      routes: [
        GoRoute(path: '/', builder: (context, state) => const HomeScreen()),
        GoRoute(path: '/skill-universe', builder: (context, state) => const SkillUniverseScreen()),
        GoRoute(path: '/ability-radar', builder: (context, state) => const AbilityRadarScreen()),
        GoRoute(path: '/career-match', builder: (context, state) => const CareerMatchScreen()),
        GoRoute(path: '/ai-tutor', builder: (context, state) => const AITutorScreen()),
      ],
    );

    return MaterialApp.router(
      title: 'NexusMajor',
      theme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.purple,
        fontFamily: 'Geist',
      ),
      routerConfig: router,
      debugShowCheckedModeBanner: false,
    );
  }
}
