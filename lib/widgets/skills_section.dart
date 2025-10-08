import 'package:flutter/material.dart';

class SkillsSection extends StatelessWidget {
  final bool isDarkMode;
  const SkillsSection({super.key, required this.isDarkMode});

  final List<Map<String, dynamic>> skills = const [
  {'icon': Icons.blur_on, 'label': 'React'},        
  {'icon': Icons.flash_on, 'label': 'Vite'},      
  {'icon': Icons.coffee, 'label': 'Java'},          
  {'icon': Icons.code, 'label': 'JavaScript'},       
  {'icon': Icons.memory, 'label': 'Python'},         
  {'icon': Icons.developer_mode, 'label': 'C++'},   
  {'icon': Icons.group, 'label': 'Teamwork'},       
];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          'Skills',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: isDarkMode ? Colors.white : Colors.black,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 16,
          runSpacing: 12,
          children: skills
              .map(
                (skill) => Chip(
                  avatar: Icon(skill['icon'], color: Colors.deepPurple),
                  label: Text(skill['label']),
                  backgroundColor: isDarkMode
                      ? Colors.grey[800]
                      : Colors.grey[200],
                ),
              )
              .toList(),
        ),
      ],
    );
  }
}
