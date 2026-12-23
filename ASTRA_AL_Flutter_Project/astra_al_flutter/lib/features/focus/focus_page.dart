import 'dart:async';
import 'package:flutter/material.dart';
import '../../core/app_theme.dart';

class FocusPage extends StatefulWidget {
  const FocusPage({super.key});

  @override
  State<FocusPage> createState() => _FocusPageState();
}

class _FocusPageState extends State<FocusPage> {
  static const int sessionSeconds = 25 * 60;
  int remaining = sessionSeconds;
  Timer? timer;
  bool running = false;

  String get timeText {
    final m = (remaining ~/ 60).toString().padLeft(2, '0');
    final s = (remaining % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  void startPause() {
    if (running) {
      timer?.cancel();
      setState(() => running = false);
      return;
    }
    setState(() => running = true);
    timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (remaining <= 1) {
        t.cancel();
        setState(() { remaining = 0; running = false; });
      } else {
        setState(() => remaining--);
      }
    });
  }

  void reset() {
    timer?.cancel();
    setState(() { remaining = sessionSeconds; running = false; });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final progress = 1 - remaining / sessionSeconds;
    return Scaffold(
      appBar: AppBar(title: const Text('Focus Timer', style: TextStyle(fontWeight: FontWeight.bold))),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            const Text('POMODORO SESSION', style: TextStyle(color: AppTheme.muted, letterSpacing: 2, fontSize: 12)),
            const SizedBox(height: 35),
            SizedBox(
              width: 250,
              height: 250,
              child: Stack(alignment: Alignment.center, children: [
                SizedBox.expand(child: CircularProgressIndicator(value: progress, strokeWidth: 9, backgroundColor: AppTheme.panel, color: AppTheme.purple)),
                Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                  Text(timeText, style: const TextStyle(fontSize: 54, fontWeight: FontWeight.w300, letterSpacing: 2)),
                  const Text('Focus on one thing', style: TextStyle(color: AppTheme.muted)),
                ]),
              ]),
            ),
            const SizedBox(height: 38),
            Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              FilledButton.icon(onPressed: startPause, icon: Icon(running ? Icons.pause : Icons.play_arrow), label: Text(running ? 'Pause' : 'Start')),
              const SizedBox(width: 12),
              OutlinedButton.icon(onPressed: reset, icon: const Icon(Icons.refresh), label: const Text('Reset')),
            ]),
            const SizedBox(height: 20),
            const Text('25-minute focus session • 5-minute break suggestion', textAlign: TextAlign.center, style: TextStyle(color: AppTheme.muted)),
          ]),
        ),
      ),
    );
  }
}
