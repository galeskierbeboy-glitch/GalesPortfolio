import 'package:flutter/material.dart';

class DarkModeToggle extends StatelessWidget {
  final bool isDarkMode;
  final ValueChanged<bool> onChanged;

  const DarkModeToggle({
    super.key,
    required this.isDarkMode,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(Icons.light_mode, color: Colors.amber),
        Switch(
          value: isDarkMode,
          onChanged: onChanged,
          activeThumbColor: Colors.deepPurple, // updated property
        ),
        const Icon(Icons.dark_mode, color: Colors.deepPurple),
      ],
    );
  }
}
