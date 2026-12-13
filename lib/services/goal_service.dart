import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';
import '../data/global_goals.dart';
import '../models/goal.dart';

class GoalService extends ChangeNotifier {
  final List<Goal> _userGoals = [];
  final _uuid = const Uuid();

  List<Goal> get globalGoals => kGlobalGoals;
  List<Goal> get activeGoals => _userGoals.where((g) => g.isActive).toList();
  List<Goal> get allUserGoals => List.unmodifiable(_userGoals);

  double get overallProductivity {
    if (activeGoals.isEmpty) return 0.0;
    final sum = activeGoals.fold(0.0, (s, g) => s + g.progress);
    return sum / activeGoals.length;
  }

  int get maxCurrentStreak {
    if (activeGoals.isEmpty) return 0;
    return activeGoals.map((g) => g.currentStreak).reduce((a, b) => a > b ? a : b);
  }

  Goal activateGlobalGoal(String globalId) {
    final global = kGlobalGoals.firstWhere((g) => g.id == globalId);
    final userGoal = global.copyWith(
      id: _uuid.v4(),
      isGlobal: false,
      isActive: true,
      createdAt: DateTime.now(),
    );
    _userGoals.add(userGoal);
    notifyListeners();
    return userGoal;
  }

  Goal createCustomGoal({
    required String title,
    required String description,
    required GoalCategory category,
    DateTime? targetDate,
  }) {
    final goal = Goal(
      id: _uuid.v4(),
      title: title,
      description: description,
      category: category,
      isActive: true,
      targetDate: targetDate,
    );
    _userGoals.add(goal);
    notifyListeners();
    return goal;
  }

  void updateProgress(String goalId, double progress) {
    final index = _userGoals.indexWhere((g) => g.id == goalId);
    if (index == -1) return;
    final g = _userGoals[index];
    _userGoals[index] = g.copyWith(
      progress: progress.clamp(0.0, 1.0),
    );
    notifyListeners();
  }

  void incrementStreak(String goalId) {
    final index = _userGoals.indexWhere((g) => g.id == goalId);
    if (index == -1) return;
    final g = _userGoals[index];
    final newStreak = g.currentStreak + 1;
    _userGoals[index] = g.copyWith(
      currentStreak: newStreak,
      bestStreak: newStreak > g.bestStreak ? newStreak : g.bestStreak,
    );
    notifyListeners();
  }
}
