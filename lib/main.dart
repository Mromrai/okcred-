import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

// --- Main App ---

void main() {
  runApp(const OkCreditCloneApp());
}

class OkCreditCloneApp extends StatelessWidget {
  const OkCreditCloneApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'OkCredit Clone',
      theme: ThemeData(
        primarySwatch: Colors.green,
        fontFamily: 'Roboto',
        scaffoldBackgroundColor: Colors.grey.shade100,
      ),
      debugShowCheckedModeBanner: false,
      home: const SplashScreen(),
    );
  }
}
