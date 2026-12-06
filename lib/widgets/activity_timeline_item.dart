import 'package:material_ui/material_ui.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_spacing.dart';
import '../core/theme/app_theme.dart';
import '../models/activity_log.dart';

class ActivityTimelineItem extends StatelessWidget {
  const ActivityTimelineItem({
    super.key,
    required this.activity,
    this.isLast = false,
  });

  final ActivityLog activity;
  final bool isLast;

  Color _dotColor() {
    switch (activity.tone) {
      case ActivityTone.success:
        return AppColors.success;
      case ActivityTone.pending:
        return AppColors.pending;
      case ActivityTone.alert:
        return AppColors.error;
    }
  }

  @override
  Widget build(BuildContext context) {
    final dotColor = _dotColor();

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: AppSpacing.lg,
            child: Column(
              children: [
                const SizedBox(height: AppSpacing.xs),
                Container(
                  width: AppSpacing.timelineDotSize,
                  height: AppSpacing.timelineDotSize,
                  decoration: BoxDecoration(
                    color: dotColor,
                    shape: BoxShape.circle,
                  ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: AppSpacing.timelineConnectorWidth,
                      margin: const EdgeInsets.symmetric(
                        vertical: AppSpacing.xs,
                      ),
                      color: AppColors.divider,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(
                bottom: isLast ? AppSpacing.zeroElevation : AppSpacing.md,
              ),
              child: Container(
                padding: AppSpacing.cardPadding,
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: AppRadii.cardBorder,
                  border: Border.all(color: AppColors.divider),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      activity.dateStamp,
                      style: AppTextStyles.caption,
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      activity.title,
                      style: AppTextStyles.customerName,
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      activity.description,
                      style: AppTextStyles.bodySecondary,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
