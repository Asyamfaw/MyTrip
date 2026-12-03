import 'package:flutter/material.dart';
import '../models/booking.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../theme/app_theme.dart';

/// Semantic status badge for booking items.
class StatusBadge extends StatelessWidget {
  const StatusBadge({super.key, required this.status});

  final BookingStatus status;

  @override
  Widget build(BuildContext context) {
    final (bg, fg) = switch (status) {
      BookingStatus.upcoming => (
          AppColors.primaryContainer,
          AppColors.onPrimaryContainer,
        ),
      BookingStatus.completed => (
          AppColors.successContainer,
          AppColors.onSuccessContainer,
        ),
      BookingStatus.cancelled => (
          AppColors.errorContainer,
          AppColors.onErrorContainer,
        ),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(AppRadius.full),
      ),
      child: Text(
        status.label,
        style: AppTextStyles.labelSm.copyWith(
          color: fg,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
