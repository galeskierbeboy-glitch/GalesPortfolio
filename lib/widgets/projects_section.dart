import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ProjectsSection extends StatelessWidget {
  final bool isDarkMode;
  const ProjectsSection({super.key, required this.isDarkMode});

  final List<Map<String, String>> projects = const [
    {
      'title': 'PortFolio App',
      'description':
          'Portfolio app where your skills and achievements are displayed.',
      'github': 'https://github.com/galeskierbeboy-glitch/GalesPortfolio.git',
    },
    {
      'title': 'E learning System with security features',
      'description':
          'A learning app that keeps your tracks, learn and secure .',
      'github': 'https://github.com/galeskierbeboy-glitch/Elearning-System.git',
    },
    {
      'title': 'Test your TypeSpeed',
      'description':
          'A Test typing Website that tracks your Word per second and seconds(I reset my PC because of malecious attack forgot to backup it and save into github).',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          'Projects',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: isDarkMode ? Colors.white : Colors.black,
          ),
        ),
        const SizedBox(height: 12),
        ...projects.map(
          (project) => Card(
            color: isDarkMode ? Colors.grey[850] : Colors.white,
            elevation: 2,
            margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
            child: ListTile(
              title: Text(
                project['title']!,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: isDarkMode ? Colors.white : Colors.black,
                ),
              ),
              subtitle: Text(
                project['description']!,
                style: TextStyle(
                  color: isDarkMode ? Colors.white70 : Colors.black87,
                ),
              ),
              trailing: IconButton(
                icon: const Icon(Icons.link),
                color: Colors.deepPurple,
                onPressed: () async {
                  final url = Uri.parse(project['github']!);
                  if (await canLaunchUrl(url)) {
                    await launchUrl(url);
                  }
                },
              ),
            ),
          ),
        ),
      ],
    );
  }
}
