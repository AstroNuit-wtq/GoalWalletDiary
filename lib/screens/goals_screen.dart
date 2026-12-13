import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/goal_service.dart';
import '../services/notification_service.dart';
import '../models/goal.dart';
import '../theme/app_theme.dart';
import '../widgets/motivation_animation.dart';

class GoalsScreen extends StatefulWidget {
  const GoalsScreen({super.key});

  @override
  State<GoalsScreen> createState() => _GoalsScreenState();
}

class _GoalsScreenState extends State<GoalsScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final service = context.watch<GoalService>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Цели'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Мои цели'),
            Tab(text: '100 глобальных'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // Active goals
          service.activeGoals.isEmpty
              ? const Center(child: Text('Пока нет активных целей.\nВыбери из глобальных!'))
              : ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: service.activeGoals.length,
                  itemBuilder: (context, i) {
                    final g = service.activeGoals[i];
                    return _GoalCard(
                      goal: g,
                      onProgress: (p) {
                        final old = g.progress;
                        service.updateProgress(g.id, p);
                        if (p > old && p >= 0.25 && (p * 4).floor() > (old * 4).floor()) {
                          showMotivationOverlay(
                            context,
                            type: MotivationType.progress,
                            message: 'Прогресс по «${g.title}»!',
                          );
                          NotificationService().showCelebration(g.title);
                        }
                        if (p >= 1.0) {
                          showMotivationOverlay(
                            context,
                            type: MotivationType.celebration,
                            message: 'Цель «${g.title}» выполнена! 🎉',
                          );
                        }
                      },
                      onStreak: () {
                        service.incrementStreak(g.id);
                        showMotivationOverlay(
                          context,
                          type: MotivationType.streak,
                          message: 'Стрик +1! Не останавливайся 🔥',
                        );
                      },
                    );
                  },
                ),

          // Global goals
          ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: service.globalGoals.length,
            itemBuilder: (context, i) {
              final g = service.globalGoals[i];
              return Card(
                child: ListTile(
                  title: Text(g.title),
                  subtitle: Text(g.description, maxLines: 2, overflow: TextOverflow.ellipsis),
                  trailing: IconButton(
                    icon: const Icon(Icons.add_circle, color: AppColors.mint),
                    onPressed: () {
                      service.activateGlobalGoal(g.id);
                      showMotivationOverlay(
                        context,
                        type: MotivationType.nudge,
                        message: 'Цель «${g.title}» добавлена! Вперёд! 🌱',
                      );
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Цель «${g.title}» добавлена!')),
                      );
                    },
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _GoalCard extends StatelessWidget {
  final Goal goal;
  final ValueChanged<double> onProgress;
  final VoidCallback onStreak;

  const _GoalCard({
    required this.goal,
    required this.onProgress,
    required this.onStreak,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(goal.title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 4),
            Text(goal.description, style: Theme.of(context).textTheme.bodySmall),
            const SizedBox(height: 12),
            LinearProgressIndicator(
              value: goal.progress,
              color: AppTheme.indicatorColor(goal.progress),
              backgroundColor: Colors.grey.withOpacity(0.2),
              minHeight: 8,
              borderRadius: BorderRadius.circular(4),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('${(goal.progress * 100).toInt()}% • Стрик: ${goal.currentStreak}'),
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.local_fire_department, color: Colors.orange),
                      tooltip: 'Отметить стрик',
                      onPressed: onStreak,
                    ),
                    IconButton(
                      icon: const Icon(Icons.remove),
                      onPressed: () => onProgress((goal.progress - 0.1).clamp(0.0, 1.0)),
                    ),
                    IconButton(
                      icon: const Icon(Icons.add),
                      onPressed: () => onProgress((goal.progress + 0.1).clamp(0.0, 1.0)),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
