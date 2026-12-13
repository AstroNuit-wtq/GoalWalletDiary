enum GoalCategory {
  health,
  finance,
  career,
  education,
  relationships,
  personal,
  fitness,
  creativity,
  travel,
  spirituality,
}

class Goal {
  final String id;
  final String title;
  final String description;
  final GoalCategory category;
  final bool isGlobal; // true for the 100 preset goals
  double progress; // 0.0 - 1.0
  int currentStreak;
  int bestStreak;
  DateTime? targetDate;
  bool isActive;
  DateTime createdAt;

  Goal({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    this.isGlobal = false,
    this.progress = 0.0,
    this.currentStreak = 0,
    this.bestStreak = 0,
    this.targetDate,
    this.isActive = false,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  Goal copyWith({
    String? id,
    String? title,
    String? description,
    GoalCategory? category,
    bool? isGlobal,
    double? progress,
    int? currentStreak,
    int? bestStreak,
    DateTime? targetDate,
    bool? isActive,
    DateTime? createdAt,
  }) {
    return Goal(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      isGlobal: isGlobal ?? this.isGlobal,
      progress: progress ?? this.progress,
      currentStreak: currentStreak ?? this.currentStreak,
      bestStreak: bestStreak ?? this.bestStreak,
      targetDate: targetDate ?? this.targetDate,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'description': description,
        'category': category.name,
        'isGlobal': isGlobal,
        'progress': progress,
        'currentStreak': currentStreak,
        'bestStreak': bestStreak,
        'targetDate': targetDate?.toIso8601String(),
        'isActive': isActive,
        'createdAt': createdAt.toIso8601String(),
      };

  factory Goal.fromJson(Map<String, dynamic> json) => Goal(
        id: json['id'],
        title: json['title'],
        description: json['description'],
        category: GoalCategory.values.byName(json['category']),
        isGlobal: json['isGlobal'] ?? false,
        progress: (json['progress'] as num?)?.toDouble() ?? 0.0,
        currentStreak: json['currentStreak'] ?? 0,
        bestStreak: json['bestStreak'] ?? 0,
        targetDate: json['targetDate'] != null
            ? DateTime.parse(json['targetDate'])
            : null,
        isActive: json['isActive'] ?? false,
        createdAt: DateTime.parse(json['createdAt']),
      );
}
