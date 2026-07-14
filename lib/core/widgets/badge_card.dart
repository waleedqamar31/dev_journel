import 'package:flutter/material.dart';

import '../../models/badge_model.dart';
import '../utils/icon_mapper.dart';

class BadgeCard extends StatelessWidget {
  const BadgeCard({super.key, required this.badge});

  final BadgeModel badge;

  @override
  Widget build(BuildContext context) {
    return AnimatedScale(
      duration: const Duration(milliseconds: 250),
      scale: badge.earned ? 1 : 0.98,
      child: Opacity(
        opacity: badge.earned ? 1 : 0.65,
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(IconMapper.fromName(badge.icon), size: 28),
                const SizedBox(height: 12),
                Text(
                  badge.title,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 6),
                Text(badge.description),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
