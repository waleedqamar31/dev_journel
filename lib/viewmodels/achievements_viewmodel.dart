import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/badge_model.dart';
import '../repositories/badge_repository.dart';

class AchievementsState {
  const AchievementsState({required this.badges, required this.earnedCount});

  final List<BadgeModel> badges;
  final int earnedCount;

  factory AchievementsState.initial() =>
      const AchievementsState(badges: [], earnedCount: 0);
}

class AchievementsViewModel extends StateNotifier<AchievementsState> {
  AchievementsViewModel(this._repository) : super(AchievementsState.initial()) {
    refresh();
  }

  final BadgeRepository _repository;

  void refresh() {
    final badges = _repository.getBadges();
    state = AchievementsState(
      badges: badges,
      earnedCount: badges.where((badge) => badge.earned).length,
    );
  }
}
