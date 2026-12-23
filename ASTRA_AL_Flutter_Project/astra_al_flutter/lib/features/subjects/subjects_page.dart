import 'package:flutter/material.dart';
import '../../core/app_theme.dart';

class SubjectsPage extends StatelessWidget {
  const SubjectsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final subjects = [
      ('Combined Mathematics', 'Pure Mathematics • Applied Mathematics', Icons.functions, const Color(0xFF9B87F5)),
      ('Chemistry', 'Physical • Inorganic • Organic', Icons.science_outlined, const Color(0xFF5BC8B0)),
      ('Physics', 'Mechanics • Waves • Electricity', Icons.bolt_outlined, const Color(0xFFFFC36A)),
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('My Subjects', style: TextStyle(fontWeight: FontWeight.bold))),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text('Physical Science', style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          const Text('Your three core A/L subjects.', style: TextStyle(color: AppTheme.muted)),
          const SizedBox(height: 20),
          ...subjects.map((s) => Card(
            margin: const EdgeInsets.only(bottom: 13),
            child: ListTile(
              contentPadding: const EdgeInsets.all(14),
              leading: CircleAvatar(backgroundColor: s.$4.withValues(alpha: .15), child: Icon(s.$3, color: s.$4)),
              title: Text(s.$1, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Padding(padding: const EdgeInsets.only(top: 5), child: Text(s.$2)),
              trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
              onTap: () => showModalBottomSheet(
                context: context,
                backgroundColor: AppTheme.panel,
                builder: (_) => Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(s.$1, style: const TextStyle(fontSize: 21, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 10),
                    const Text('Syllabus chapters and verified learning resources will be added in the next content phase.', style: TextStyle(color: AppTheme.muted)),
                    const SizedBox(height: 20),
                  ]),
                ),
              ),
            ),
          )),
          const SizedBox(height: 8),
          const Text('Note: This starter build contains the subject structure, not the complete official NIE syllabus.', style: TextStyle(color: AppTheme.muted, height: 1.5)),
        ],
      ),
    );
  }
}
