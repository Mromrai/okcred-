import 'dart:async';
import 'package:flutter/material.dart';
import 'onboarding/language_selection_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  bool _showWelcomeContent = false;
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() => _showWelcomeContent = true);
        Timer(const Duration(seconds: 3), () {
          if (mounted) {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(
                builder: (context) => const LanguageSelectionScreen(),
              ),
            );
          }
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: Colors.white,
    body: AnimatedSwitcher(
      duration: const Duration(milliseconds: 500),
      child: _showWelcomeContent ? _buildWelcomeScreen() : _buildLogoScreen(),
    ),
  );

  Widget _buildLogoScreen() => Container(
    key: const ValueKey('logo'),
    color: Colors.white,
    child: Center(
      child: Image.asset(
        "assets/images/app_icon.png",
        width: 120,
        height: 120,
        errorBuilder: (c, e, s) => Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            color: const Color(0xFF0A7B3E),
            borderRadius: BorderRadius.circular(24),
          ),
          child: const Icon(
            Icons.shield_outlined,
            color: Colors.white,
            size: 80,
          ),
        ),
      ),
    ),
  );

  Widget _buildWelcomeScreen() => Container(
    key: const ValueKey('welcome'),
    color: Colors.white,
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Spacer(),
        const Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.shield_outlined, color: Color(0xFF0A7B3E), size: 40),
                SizedBox(width: 8),
                Text(
                  'OkCredit',
                  style: TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF0A7B3E),
                  ),
                ),
              ],
            ),
            SizedBox(height: 8),
            Text(
              'Trusted by 50,00,000+ Businesses',
              style: TextStyle(fontSize: 16, color: Colors.black54),
            ),
          ],
        ),
        const Spacer(),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 40.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              InfoIcon(icon: Icons.shield_outlined, text: 'SECURED'),
              InfoIcon(
                icon: Icons.lock_outline_rounded,
                text: 'SAFE & TRUSTED',
              ),
              InfoIcon(icon: Icons.vpn_key_outlined, text: 'PRIVATE'),
            ],
          ),
        ),
        const Text(
          'Made With ❤️ In India 🇮🇳',
          style: TextStyle(fontSize: 16, color: Colors.black87),
        ),
        const SizedBox(height: 40),
      ],
    ),
  );
}

class InfoIcon extends StatelessWidget {
  final IconData icon;
  final String text;
  const InfoIcon({super.key, required this.icon, required this.text});
  @override
  Widget build(BuildContext context) => Column(
    children: [
      Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: Colors.blue.shade800, width: 1.5),
        ),
        child: Icon(icon, color: Colors.blue.shade800, size: 28),
      ),
      const SizedBox(height: 8),
      Text(
        text,
        style: TextStyle(
          fontSize: 12,
          color: Colors.blue.shade800,
          fontWeight: FontWeight.w500,
        ),
      ),
    ],
  );
}
