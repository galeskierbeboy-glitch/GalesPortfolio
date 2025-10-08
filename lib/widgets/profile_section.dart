import 'package:flutter/material.dart';

class ProfileSection extends StatelessWidget {
  final bool isDarkMode;
  const ProfileSection({super.key, required this.isDarkMode});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: isDarkMode ? Colors.grey[900] : Colors.white,
      elevation: 4,
      margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            CircleAvatar(
              radius: 48,
              backgroundImage: AssetImage(
                'assets/gales.jpg',
              ), // Add your image to assets
            ),
            const SizedBox(height: 16),
            Text(
              'KEIR STEVEN A. GALES',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: isDarkMode ? Colors.white : Colors.black,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'BSIT 3rd Year • Aspiring Dev',
              style: TextStyle(
                color: isDarkMode ? Colors.white70 : Colors.black87,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '"Even I am Kupal Person but I Striving to be a great developer one line of code at a time."',
              style: TextStyle(
                color: isDarkMode ? Colors.white54 : Colors.black54,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
