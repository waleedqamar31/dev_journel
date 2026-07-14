class UserProfile {
  const UserProfile({
    required this.id,
    required this.name,
    required this.bio,
    required this.internship,
    required this.skills,
    required this.github,
    required this.linkedin,
    required this.portfolio,
    required this.avatarUrl,
    required this.xp,
    required this.level,
    required this.streak,
  });

  final String id;
  final String name;
  final String bio;
  final String internship;
  final List<String> skills;
  final String github;
  final String linkedin;
  final String portfolio;
  final String avatarUrl;
  final int xp;
  final int level;
  final int streak;

  factory UserProfile.seed() {
    return const UserProfile(
      id: 'profile-1',
      name: 'Waleed',
      bio: 'Flutter intern building a high-signal learning system.',
      internship: 'Mobile Engineering Intern',
      skills: ['Flutter', 'Dart', 'Riverpod', 'Firebase', 'Git'],
      github: 'github.com/waleed',
      linkedin: 'linkedin.com/in/waleed',
      portfolio: 'waleed.dev',
      avatarUrl: '',
      xp: 420,
      level: 6,
      streak: 8,
    );
  }

  UserProfile copyWith({
    String? id,
    String? name,
    String? bio,
    String? internship,
    List<String>? skills,
    String? github,
    String? linkedin,
    String? portfolio,
    String? avatarUrl,
    int? xp,
    int? level,
    int? streak,
  }) {
    return UserProfile(
      id: id ?? this.id,
      name: name ?? this.name,
      bio: bio ?? this.bio,
      internship: internship ?? this.internship,
      skills: skills ?? this.skills,
      github: github ?? this.github,
      linkedin: linkedin ?? this.linkedin,
      portfolio: portfolio ?? this.portfolio,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      xp: xp ?? this.xp,
      level: level ?? this.level,
      streak: streak ?? this.streak,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'bio': bio,
    'internship': internship,
    'skills': skills,
    'github': github,
    'linkedin': linkedin,
    'portfolio': portfolio,
    'avatarUrl': avatarUrl,
    'xp': xp,
    'level': level,
    'streak': streak,
  };

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      id: json['id'] as String,
      name: json['name'] as String? ?? '',
      bio: json['bio'] as String? ?? '',
      internship: json['internship'] as String? ?? '',
      skills: List<String>.from(json['skills'] as List? ?? const []),
      github: json['github'] as String? ?? '',
      linkedin: json['linkedin'] as String? ?? '',
      portfolio: json['portfolio'] as String? ?? '',
      avatarUrl: json['avatarUrl'] as String? ?? '',
      xp: json['xp'] as int? ?? 0,
      level: json['level'] as int? ?? 1,
      streak: json['streak'] as int? ?? 0,
    );
  }
}
