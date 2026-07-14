import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/badge_model.dart';
import '../models/user_profile.dart';
import '../repositories/badge_repository.dart';
import '../repositories/profile_repository.dart';

class ProfileState {
  const ProfileState({
    required this.profile,
    required this.badges,
    required this.contributionGraph,
  });

  final UserProfile profile;
  final List<BadgeModel> badges;
  final List<List<int>> contributionGraph;

  factory ProfileState.initial() => ProfileState(
    profile: UserProfile.seed(),
    badges: const [],
    contributionGraph: const [],
  );

  ProfileState copyWith({
    UserProfile? profile,
    List<BadgeModel>? badges,
    List<List<int>>? contributionGraph,
  }) {
    return ProfileState(
      profile: profile ?? this.profile,
      badges: badges ?? this.badges,
      contributionGraph: contributionGraph ?? this.contributionGraph,
    );
  }
}

class ProfileViewModel extends StateNotifier<ProfileState> {
  ProfileViewModel({
    required ProfileRepository profileRepository,
    required BadgeRepository badgeRepository,
    required void Function() onChanged,
  }) : _profileRepository = profileRepository,
       _badgeRepository = badgeRepository,
       _onChanged = onChanged,
       super(ProfileState.initial()) {
    load();
  }

  final ProfileRepository _profileRepository;
  final BadgeRepository _badgeRepository;
  final void Function() _onChanged;

  void load() {
    final profile = _profileRepository.getProfile();
    final badges = _badgeRepository.getBadges();
    state = state.copyWith(
      profile: profile,
      badges: badges,
      contributionGraph: _profileRepository.buildContributionGraph(35),
    );
  }

  Future<void> updateProfile(UserProfile profile) async {
    await _profileRepository.save(profile);
    load();
    _onChanged();
  }
}
