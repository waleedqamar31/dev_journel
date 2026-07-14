import 'package:hive/hive.dart';

import '../core/constants/app_constants.dart';
import '../models/user_profile.dart';

class ProfileRepository {
  Box<dynamic> get _box => Hive.box<dynamic>(AppConstants.profileBox);

  UserProfile getProfile() {
    final raw = _box.get('profile-1');
    if (raw is Map) {
      return UserProfile.fromJson(Map<String, dynamic>.from(raw));
    }
    return UserProfile.seed();
  }

  Future<void> save(UserProfile profile) async {
    await _box.put(profile.id, profile.toJson());
  }

  List<List<int>> buildContributionGraph(int days) {
    final today = DateTime.now();
    final entries = <List<int>>[];
    for (var week = 0; week < 7; week++) {
      final row = <int>[];
      for (var day = 0; day < 5; day++) {
        final index = (week * 5) + day;
        row.add((today.day + index) % 5);
      }
      entries.add(row);
    }
    return entries;
  }
}
