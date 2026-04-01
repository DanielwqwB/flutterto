import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'screens/main_screen.dart';
import 'theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );
  runApp(const SkillsTrackApp());
}

class SkillsTrackApp extends StatelessWidget {
  const SkillsTrackApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SkillsTrack',
      theme: AppTheme.dark,
      debugShowCheckedModeBanner: false,
      home: const MainScreen(),
    );
  }
}
