import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Мотивирующие анимации (celebration, streak, nudge)
enum MotivationType { celebration, streak, nudge, progress }

class MotivationAnimation extends StatefulWidget {
  final MotivationType type;
  final String? message;
  final VoidCallback? onComplete;

  const MotivationAnimation({
    super.key,
    required this.type,
    this.message,
    this.onComplete,
  });

  @override
  State<MotivationAnimation> createState() => _MotivationAnimationState();
}

class _MotivationAnimationState extends State<MotivationAnimation>
    with TickerProviderStateMixin {
  late AnimationController _scaleController;
  late AnimationController _fadeController;
  late Animation<double> _scale;
  late Animation<double> _fade;

  @override
  void initState() {
    super.initState();
    _scaleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );

    _scale = Tween<double>(begin: 0.3, end: 1.0).animate(
      CurvedAnimation(parent: _scaleController, curve: Curves.elasticOut),
    );
    _fade = Tween<double>(begin: 0.0, end: 1.0).animate(_fadeController);

    _fadeController.forward();
    _scaleController.forward().then((_) {
      Future.delayed(const Duration(milliseconds: 1800), () {
        if (mounted) {
          _fadeController.reverse().then((_) {
            widget.onComplete?.call();
          });
        }
      });
    });
  }

  @override
  void dispose() {
    _scaleController.dispose();
    _fadeController.dispose();
    super.dispose();
  }

  IconData get _icon {
    switch (widget.type) {
      case MotivationType.celebration:
        return Icons.celebration;
      case MotivationType.streak:
        return Icons.local_fire_department;
      case MotivationType.nudge:
        return Icons.notifications_active;
      case MotivationType.progress:
        return Icons.trending_up;
    }
  }

  Color get _color {
    switch (widget.type) {
      case MotivationType.celebration:
        return AppColors.success;
      case MotivationType.streak:
        return Colors.orange;
      case MotivationType.nudge:
        return AppColors.mint;
      case MotivationType.progress:
        return AppColors.info;
    }
  }

  String get _defaultMessage {
    switch (widget.type) {
      case MotivationType.celebration:
        return 'Отлично! Так держать! 🎉';
      case MotivationType.streak:
        return 'Стрик растёт! Не останавливайся 🔥';
      case MotivationType.nudge:
        return 'Пора действовать!';
      case MotivationType.progress:
        return 'Прогресс есть! Продолжай 📈';
    }
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fade,
      child: ScaleTransition(
        scale: _scale,
        child: Container(
          margin: const EdgeInsets.all(24),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: _color.withOpacity(0.3),
                blurRadius: 20,
                spreadRadius: 2,
              ),
            ],
            border: Border.all(color: _color.withOpacity(0.5), width: 2),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(_icon, size: 56, color: _color),
              const SizedBox(height: 12),
              Text(
                widget.message ?? _defaultMessage,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Показать анимацию поверх экрана
void showMotivationOverlay(
  BuildContext context, {
  required MotivationType type,
  String? message,
}) {
  late OverlayEntry entry;
  entry = OverlayEntry(
    builder: (ctx) => Positioned(
      top: MediaQuery.of(ctx).padding.top + 80,
      left: 0,
      right: 0,
      child: Material(
        color: Colors.transparent,
        child: MotivationAnimation(
          type: type,
          message: message,
          onComplete: () => entry.remove(),
        ),
      ),
    ),
  );
  Overlay.of(context).insert(entry);
}
