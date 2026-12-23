import 'package:flutter/material.dart';
import '../../core/app_theme.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
      children: [
        Row(
          children: [
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('ASTRA A/L', style: TextStyle(color: AppTheme.purple, fontWeight: FontWeight.w800, letterSpacing: 2)),
                  SizedBox(height: 8),
                  Text('Your learning universe.', style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
                  SizedBox(height: 4),
                  Text('Small steps. Strong results.', style: TextStyle(color: AppTheme.muted)),
                ],
              ),
            ),
            CircleAvatar(
              radius: 24,
              backgroundColor: AppTheme.panel,
              child: Icon(Icons.person_outline, color: AppTheme.purple),
            ),
          ],
        ),
        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: const LinearGradient(
              colors: [Color(0xFF30265E), Color(0xFF172747)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("TODAY'S FOCUS", style: TextStyle(color: Colors.white70, letterSpacing: 1.4, fontSize: 11)),
              SizedBox(height: 12),
              Text('Make today count.', style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
              SizedBox(height: 8),
              Text('Choose one topic, focus deeply, and build momentum.', style: TextStyle(color: Colors.white70)),
              SizedBox(height: 18),
              Row(
                children: [
                  Icon(Icons.bolt_rounded, color: Color(0xFFFFD479)),
                  SizedBox(width: 8),
                  Text('Your study journey starts here', style: TextStyle(fontWeight: FontWeight.w600)),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 22),
        const Text('Quick overview', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        const Row(
          children: [
            Expanded(child: _StatCard(icon: Icons.timer_outlined, value: '00:00', label: 'Study today')),
            SizedBox(width: 12),
            Expanded(child: _StatCard(icon: Icons.flag_outlined, value: '0', label: 'Goals completed')),
          ],
        ),
        const SizedBox(height: 24),
        const Text('Your core subjects', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        const _SubjectTile(name: 'Combined Mathematics', subtitle: 'Pure & Applied Mathematics', icon: Icons.functions, color: Color(0xFF9B87F5)),
        const _SubjectTile(name: 'Chemistry', subtitle: 'Physical, Inorganic & Organic', icon: Icons.science_outlined, color: Color(0xFF5BC8B0)),
        const _SubjectTile(name: 'Physics', subtitle: 'Explore the laws of nature', icon: Icons.bolt_outlined, color: Color(0xFFFFC36A)),
        const SizedBox(height: 16),
        const Text('More learning tools will be added in upcoming development phases.', style: TextStyle(color: AppTheme.muted, height: 1.5)),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  const _StatCard({required this.icon, required this.value, required this.label});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(color: AppTheme.panel, borderRadius: BorderRadius.circular(18)),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Icon(icon, color: AppTheme.purple),
      const SizedBox(height: 14),
      Text(value, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
      Text(label, style: const TextStyle(color: AppTheme.muted, fontSize: 12)),
    ]),
  );
}

class _SubjectTile extends StatelessWidget {
  final String name;
  final String subtitle;
  final IconData icon;
  final Color color;
  const _SubjectTile({required this.name, required this.subtitle, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 10),
    padding: const EdgeInsets.all(15),
    decoration: BoxDecoration(color: AppTheme.panel, borderRadius: BorderRadius.circular(17)),
    child: Row(children: [
      Container(width: 44, height: 44, decoration: BoxDecoration(color: color.withValues(alpha: .14), borderRadius: BorderRadius.circular(13)), child: Icon(icon, color: color)),
      const SizedBox(width: 13),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 3),
        Text(subtitle, style: const TextStyle(color: AppTheme.muted, fontSize: 12)),
      ])),
      const Icon(Icons.chevron_right, color: AppTheme.muted),
    ]),
  );
}
