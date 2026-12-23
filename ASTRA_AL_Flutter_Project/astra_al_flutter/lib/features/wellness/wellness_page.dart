import 'package:flutter/material.dart';
import '../../core/app_theme.dart';

class WellnessPage extends StatelessWidget {
  const WellnessPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mind & Wellness', style: TextStyle(fontWeight: FontWeight.bold))),
      body: ListView(padding: const EdgeInsets.all(20), children: [
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            gradient: const LinearGradient(colors: [Color(0xFF173C48), Color(0xFF24234B)]),
          ),
          child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(Icons.spa_outlined, size: 34, color: Color(0xFF8FE0CC)),
            SizedBox(height: 16),
            Text('Take a gentle pause.', style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text('A short break can help you return to learning with a clearer mind.', style: TextStyle(color: Colors.white70)),
          ]),
        ),
        const SizedBox(height: 22),
        const Text('Wellness tools', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        _WellnessTile(icon: Icons.air_rounded, title: 'Breathing break', subtitle: 'A simple guided breathing activity', onTap: () {
          showDialog(context: context, builder: (_) => const _BreathingDialog());
        }),
        const _WellnessTile(icon: Icons.headphones_rounded, title: 'Ambient sounds', subtitle: 'Sound options can be added in a future update'),
        const _WellnessTile(icon: Icons.nights_stay_outlined, title: 'Wind-down routine', subtitle: 'Build a calm evening study routine'),
      ]),
    );
  }
}

class _WellnessTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;
  const _WellnessTile({required this.icon, required this.title, required this.subtitle, this.onTap});

  @override
  Widget build(BuildContext context) => Card(
    margin: const EdgeInsets.only(bottom: 10),
    child: ListTile(
      onTap: onTap,
      leading: Icon(icon, color: AppTheme.purple),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.chevron_right),
    ),
  );
}

class _BreathingDialog extends StatefulWidget {
  const _BreathingDialog();

  @override
  State<_BreathingDialog> createState() => _BreathingDialogState();
}

class _BreathingDialogState extends State<_BreathingDialog> {
  bool inhale = true;

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: const Text('Breathing break'),
    content: Column(mainAxisSize: MainAxisSize.min, children: [
      const Icon(Icons.air, size: 54, color: AppTheme.purple),
      const SizedBox(height: 12),
      Text(inhale ? 'Breathe in gently' : 'Breathe out gently', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      const SizedBox(height: 8),
      const Text('Follow a comfortable, natural rhythm. Stop if you feel uncomfortable.', textAlign: TextAlign.center),
    ]),
    actions: [
      TextButton(onPressed: () => setState(() => inhale = !inhale), child: const Text('Next')),
      FilledButton(onPressed: () => Navigator.pop(context), child: const Text('Close')),
    ],
  );
}
