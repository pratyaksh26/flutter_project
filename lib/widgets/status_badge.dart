import 'package:material_ui/material_ui.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_spacing.dart';
import '../core/theme/app_theme.dart';
import '../models/customer.dart';

class StatusBadge extends StatelessWidget {
  const StatusBadge({
    super.key,
    required this.label,
    required this.status,
  });

  factory StatusBadge.fromLeadStatus(LeadStatus status) {
    return StatusBadge(
      label: status.badgeLabel,
      status: status,
    );
  }

  final String label;
  final LeadStatus status;

  (Color background, Color foreground) _colorsForStatus() {
    switch (status) {
      case LeadStatus.hot:
        return (AppColors.hotBadgeBg, AppColors.primaryDarkAccent);
      case LeadStatus.verified:
        return (AppColors.verifiedBadgeBg, AppColors.success);
      case LeadStatus.pending:
        return (AppColors.pendingBadgeBg, AppColors.pending);
      case LeadStatus.closed:
        return (AppColors.closedBadgeBg, AppColors.textSecondary);
    }
  }

  @override
  Widget build(BuildContext context) {
    final (bg, fg) = _colorsForStatus();

    return Container(
      padding: AppSpacing.compactPillPadding,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: AppRadii.pillBorder,
      ),
      child: Text(
        label,
        style: AppTextStyles.caption.copyWith(
          color: fg,
          fontWeight: FontWeight.w700,
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}
