import 'package:flutter/material.dart';
import '../widgets/profile_section.dart';
import '../widgets/projects_section.dart';
import '../widgets/skills_section.dart';
import '../widgets/dark_mode_toggle.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _isDarkMode = false;

  void _toggleDarkMode(bool value) {
    setState(() {
      _isDarkMode = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _isDarkMode ? Colors.black : Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              ProfileSection(isDarkMode: _isDarkMode),
              const SizedBox(height: 24),
              ProjectsSection(isDarkMode: _isDarkMode),
              const SizedBox(height: 24),
              SkillsSection(isDarkMode: _isDarkMode),
              const SizedBox(height: 24),
              DarkModeToggle(
                isDarkMode: _isDarkMode,
                onChanged: _toggleDarkMode,
              ),
              const SizedBox(height: 16),
              // Contact Info
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Icon(Icons.email, color: Colors.deepPurple),
                    SizedBox(width: 8),
                    Text('kier.gales@gmail.com'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
