import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'screens/onboarding_screen.dart';
import 'package:intl/date_symbol_data_local.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await initializeDateFormatting();

  await Supabase.initialize(
    url: 'https://yqxcelychboykdhzehxd.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InlxeGNlbHljaGJveWtkaHplaHhkIiwicm9sZSI6ImFub24iLCJpYXQiOjE3Nzk0MzA4OTksImV4cCI6MjA5NTAwNjg5OX0.J5Qf5BCX_4SFGLFbApNubWanXbg9wJseU47fleB9jeg',
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MedCal',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF5F6FF),
      ),
      home: const OnboardingScreen(),
    );
  }
}