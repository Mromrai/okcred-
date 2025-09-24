import 'dart:async';
import 'package:flutter/material.dart';
import 'mobile_number_screen.dart';

class LanguageSelectionScreen extends StatefulWidget {
  const LanguageSelectionScreen({super.key});
  @override
  State<LanguageSelectionScreen> createState() =>
      _LanguageSelectionScreenState();
}

class _LanguageSelectionScreenState extends State<LanguageSelectionScreen> {
  String _selectedLanguage = 'English';
  final Map<String, String> languages = {
    'English': 'English',
    'Hindi': 'हिंदी',
    'Marathi': 'मराठी',
    'Hinglish': 'Hinglish',
    'Gujarati': 'ગુજરાતી',
    'Tamil': 'தமிழ்',
    'Telugu': 'తెలుగు',
    'Punjabi': 'ਪੰਜਾਬੀ',
    'Malayalam': 'മലയാളം',
    'Kannada': 'ಕನ್ನಡ',
    'Bangla': 'বাংলা',
  };
  final List<Color> cardColors = [
    Colors.red.shade50,
    Colors.blue.shade50,
    Colors.purple.shade50,
    Colors.cyan.shade50,
    Colors.green.shade50,
    Colors.orange.shade50,
    Colors.deepPurple.shade50,
    Colors.pink.shade50,
    Colors.purple.shade50,
    Colors.grey.shade200,
    Colors.brown.shade50,
  ];
  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 40),
              const Text(
                'Select your Language',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 30),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15,
                  childAspectRatio: 1.6,
                ),
                itemCount: languages.length,
                itemBuilder: (context, index) {
                  String key = languages.keys.elementAt(index);
                  String value = languages.values.elementAt(index);
                  return LanguageCard(
                    language: key,
                    nativeName: value,
                    color: cardColors[index % cardColors.length],
                    isSelected: _selectedLanguage == key,
                    onTap: () {
                      setState(() => _selectedLanguage = key);
                      Timer(const Duration(milliseconds: 300), () {
                        if (mounted) {
                          Navigator.of(context).pushReplacement(
                            MaterialPageRoute(
                              builder: (context) => const MobileNumberScreen(),
                            ),
                          );
                        }
                      });
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

class LanguageCard extends StatelessWidget {
  final String language, nativeName;
  final Color color;
  final bool isSelected;
  final VoidCallback onTap;
  const LanguageCard({
    super.key,
    required this.language,
    required this.nativeName,
    required this.color,
    required this.isSelected,
    required this.onTap,
  });
  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Container(
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
        border: isSelected
            ? Border.all(color: const Color(0xFF0A7B3E), width: 2)
            : null,
      ),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Flexible(
                  child: Text(
                    language,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: language == 'English'
                          ? Colors.red.shade400
                          : Colors.black87,
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                Flexible(
                  child: Text(
                    nativeName,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 16,
                      color: language == 'Hindi'
                          ? Colors.blue.shade600
                          : Colors.black54,
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (isSelected)
            const Positioned(
              top: 8,
              right: 8,
              child: Icon(
                Icons.check_circle,
                color: Color(0xFF0A7B3E),
                size: 24,
              ),
            ),
        ],
      ),
    ),
  );
}
