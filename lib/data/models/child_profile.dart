class ChildProfile {
  final String id;
  final String name;
  final String avatarId;
  final String ageGroup;
  final DateTime createdAt;

  const ChildProfile({
    required this.id,
    required this.name,
    required this.avatarId,
    required this.ageGroup,
    required this.createdAt,
  });

  int get numericAgeBand {
    if (ageGroup.startsWith('2')) return 1;
    if (ageGroup.startsWith('4')) return 2;
    return 3;
  }

  ChildProfile copyWith({
    String? id,
    String? name,
    String? avatarId,
    String? ageGroup,
    DateTime? createdAt,
  }) {
    return ChildProfile(
      id: id ?? this.id,
      name: name ?? this.name,
      avatarId: avatarId ?? this.avatarId,
      ageGroup: ageGroup ?? this.ageGroup,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'avatarId': avatarId,
        'ageGroup': ageGroup,
        'createdAt': createdAt.toIso8601String(),
      };

  factory ChildProfile.fromJson(Map<String, dynamic> json) => ChildProfile(
        id: json['id'] as String,
        name: json['name'] as String,
        avatarId: json['avatarId'] as String? ?? 'lion',
        ageGroup: json['ageGroup'] as String? ?? '4-5 yrs (Preschool)',
        createdAt: DateTime.tryParse(json['createdAt'] as String? ?? '') ??
            DateTime.now(),
      );
}
