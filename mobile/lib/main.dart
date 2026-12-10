import 'package:flutter/material.dart';

import 'package:fieldtrack/views/splash_screen.dart';
import 'package:fieldtrack/session_timeout.dart';
import 'package:fieldtrack/activity_detector.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addObserver(this);

    SessionTimeout.initialize(navigatorKey);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);

    SessionTimeout.dispose();

    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);

    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.inactive) {
      SessionTimeout.onPaused();
    } else if (state == AppLifecycleState.resumed) {
      SessionTimeout.onResumed();
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Ajukan Apps',
      navigatorKey: navigatorKey,
      theme: ThemeData(
        primaryColor: const Color(0xFFF7931E),

        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: Colors.black87),
        ),
      ),

      builder: (context, child) {
        return ActivityDetector(child: child ?? const SizedBox());
      },

      home: const SplashScreen(),
    );
  }
}
