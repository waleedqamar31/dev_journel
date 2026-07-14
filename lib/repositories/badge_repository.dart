import 'package:hive/hive.dart';

import '../core/constants/app_constants.dart';
import '../models/badge_model.dart';

class BadgeRepository {
  Box<dynamic> get _box => Hive.box<dynamic>(AppConstants.badgeBox);

  List<BadgeModel> getBadges() {
    return _box.values
        .whereType<Map>()
        .map((badge) => BadgeModel.fromJson(Map<String, dynamic>.from(badge)))
        .toList();
  }

  Future<void> save(BadgeModel badge) async {
    await _box.put(badge.id, badge.toJson());
  }

  Future<void> earn(String id) async {
    final badge = getBadges().firstWhere((entry) => entry.id == id);
    await save(badge.copyWith(earned: true));
  }
}
