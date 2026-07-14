class BadgeModel {
  const BadgeModel({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.earned,
  });

  final String id;
  final String title;
  final String description;
  final String icon;
  final bool earned;

  BadgeModel copyWith({
    String? id,
    String? title,
    String? description,
    String? icon,
    bool? earned,
  }) {
    return BadgeModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      icon: icon ?? this.icon,
      earned: earned ?? this.earned,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'description': description,
    'icon': icon,
    'earned': earned,
  };

  factory BadgeModel.fromJson(Map<String, dynamic> json) {
    return BadgeModel(
      id: json['id'] as String,
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      icon: json['icon'] as String? ?? 'military_tech',
      earned: json['earned'] as bool? ?? false,
    );
  }
}
