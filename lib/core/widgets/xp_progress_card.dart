import 'package:flutter/material.dart';

class XpProgressCard extends StatelessWidget {
  const XpProgressCard({
    super.key,
    required this.xp,
    required this.level,
    required this.progress,
  });

  final int xp;
  final int level;
  final double progress;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Level $level', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            Text('$xp XP'),
            const SizedBox(height: 12),
            LinearProgressIndicator(value: progress),
          ],
        ),
      ),
    );
  }
}
