import 'package:material_ui/material_ui.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_spacing.dart';
import '../core/theme/app_theme.dart';
import '../models/customer.dart';
import '../widgets/activity_timeline_item.dart';
import '../widgets/info_section_card.dart';

class CustomerDetailScreen extends StatelessWidget {
  const CustomerDetailScreen({
    super.key,
    required this.customer,
  });

  static const String routeName = '/customer-detail';

  final Customer customer;

  void _showFeedback(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Customer Profile'),
        ),
        body: NestedScrollView(
          headerSliverBuilder: (context, _) {
            return [
              SliverToBoxAdapter(
                child: _buildProfileHeroCard(context),
              ),
              SliverPersistentHeader(
                pinned: true,
                delegate: _PinnedTabBarDelegate(
                  child: Container(
                    decoration: const BoxDecoration(
                      color: AppColors.surface,
                      border: Border(
                        bottom: BorderSide(color: AppColors.divider),
                      ),
                    ),
                    child: const TabBar(
                      indicatorSize: TabBarIndicatorSize.tab,
                      indicatorWeight: AppSpacing.tabIndicatorWeight,
                      tabs: [
                        Tab(text: 'Overview'),
                        Tab(text: 'Activity Log'),
                      ],
                    ),
                  ),
                ),
              ),
            ];
          },
          body: TabBarView(
            children: [
              _buildOverviewTab(),
              _buildActivityLogTab(),
            ],
          ),
        ),
        bottomNavigationBar: _buildStickyBottomBar(context),
      ),
    );
  }

  Widget _buildProfileHeroCard(BuildContext context) {
    return Container(
      margin: AppSpacing.screenPadding,
      padding: AppSpacing.cardPadding,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppRadii.cardBorder,
        border: Border.all(color: AppColors.divider),
      ),
      child: Column(
        children: [
          Container(
            width: AppSpacing.avatarLg,
            height: AppSpacing.avatarLg,
            decoration: const BoxDecoration(
              color: AppColors.navyTint10,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Text(
              customer.initials,
              style: AppTextStyles.h1.copyWith(
                color: AppColors.corporateNavy,
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.smMd),
          Text(
            customer.name,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineLarge,
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            customer.formattedCif,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => _showFeedback(
                    context,
                    'Calling ${customer.phone}...',
                  ),
                  icon: const Icon(
                    Icons.phone_outlined,
                    size: AppSpacing.iconSm,
                  ),
                  label: const Text('Call'),
                ),
              ),
              const SizedBox(width: AppSpacing.smMd),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => _showFeedback(
                    context,
                    'Composing email to ${customer.email}...',
                  ),
                  icon: const Icon(
                    Icons.email_outlined,
                    size: AppSpacing.iconSm,
                  ),
                  label: const Text('Email'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildOverviewTab() {
    return ListView(
      padding: AppSpacing.screenPadding,
      children: [
        InfoSectionCard(
          title: 'Contact & KYC Details',
          rows: [
            InfoRowEntry(label: 'Mobile', value: customer.phone),
            InfoRowEntry(label: 'Email', value: customer.email),
            InfoRowEntry(
              label: 'PAN Status',
              value: customer.panStatus,
              valueColor: customer.status == LeadStatus.pending
                  ? AppColors.pending
                  : AppColors.success,
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        InfoSectionCard(
          title: 'Product Portfolio',
          rows: [
            InfoRowEntry(
              label: 'Current Product',
              value: customer.currentProduct,
            ),
            InfoRowEntry(
              label: 'Eligible Limit',
              value: customer.eligibleLimit,
              valueColor: AppColors.corporateNavy,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildActivityLogTab() {
    final activities = customer.activities;

    return ListView.builder(
      padding: AppSpacing.screenPadding,
      itemCount: activities.length,
      itemBuilder: (context, index) {
        return ActivityTimelineItem(
          activity: activities[index],
          isLast: index == activities.length - 1,
        );
      },
    );
  }

  Widget _buildStickyBottomBar(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(
          top: BorderSide(color: AppColors.divider),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: AppSpacing.screenPadding,
          child: Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => _showFeedback(
                    context,
                    'Visit log modal queued for ${customer.name}.',
                  ),
                  child: const Text('Log Visit'),
                ),
              ),
              const SizedBox(width: AppSpacing.smMd),
              Expanded(
                child: ElevatedButton(
                  onPressed: () => _showFeedback(
                    context,
                    'Status update queued for ${customer.name}.',
                  ),
                  child: const Text('Update Status'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PinnedTabBarDelegate extends SliverPersistentHeaderDelegate {
  const _PinnedTabBarDelegate({required this.child});

  final Widget child;

  @override
  double get minExtent => kTextTabBarHeight;

  @override
  double get maxExtent => kTextTabBarHeight;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return child;
  }

  @override
  bool shouldRebuild(covariant _PinnedTabBarDelegate oldDelegate) {
    return oldDelegate.child != child;
  }
}
