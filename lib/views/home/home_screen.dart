import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/providers.dart';
import '../../core/widgets/dashboard_card.dart';
import '../../core/widgets/empty_state.dart';
import '../../core/widgets/section_header.dart';
import '../../core/widgets/statistic_card.dart';
import '../../core/widgets/timeline_item.dart';
import '../../core/widgets/xp_progress_card.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(homeViewModelProvider);
    final quickActions = [
      ('New Journal', Icons.edit_note_rounded),
      ('Add Task', Icons.add_task_rounded),
      ('Continue Yesterday', Icons.history_rounded),
      ('Weekly Reflection', Icons.auto_graph_rounded),
    ];

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text(
              state.greeting,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 20),
            GridView.builder(
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: state.metrics.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.35,
              ),
              itemBuilder: (context, index) {
                final metric = state.metrics[index];
                return StatisticCard(
                  label: metric.label,
                  value: metric.value,
                  icon: metric.icon,
                );
              },
            ),
            const SizedBox(height: 16),
            XpProgressCard(
              xp: state.xp,
              level: state.level,
              progress: state.todayProgress,
            ),
            const SizedBox(height: 16),
            const SectionHeader(title: 'Quick Actions'),
            const SizedBox(height: 12),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                for (final action in quickActions)
                  ActionChip(
                    label: Text(action.$1),
                    avatar: Icon(action.$2, size: 18),
                    onPressed: () {},
                  ),
              ],
            ),
            const SizedBox(height: 20),
            const SectionHeader(title: 'Statistics'),
            const SizedBox(height: 12),
            GridView.builder(
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: state.quickStats.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.25,
              ),
              itemBuilder: (context, index) {
                final metric = state.quickStats[index];
                return StatisticCard(
                  label: metric.label,
                  value: metric.value,
                  icon: metric.icon,
                );
              },
            ),
            const SizedBox(height: 20),
            const SectionHeader(title: 'Recent Activity Timeline'),
            const SizedBox(height: 12),
            if (state.timeline.isEmpty)
              const EmptyState(
                title: 'No activity yet',
                subtitle:
                    'Create your first journal entry or task to populate your timeline.',
                icon: Icons.timeline_rounded,
              )
            else
              ...state.timeline.map(
                (entry) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: TimelineItem(
                    title: entry.title,
                    subtitle: entry.subtitle,
                    icon: entry.icon,
                    color: Color(entry.color),
                  ),
                ),
              ),
            const SizedBox(height: 20),
            DashboardCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SectionHeader(title: 'Daily Quote'),
                  const SizedBox(height: 8),
                  Text(
                    state.quote,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
