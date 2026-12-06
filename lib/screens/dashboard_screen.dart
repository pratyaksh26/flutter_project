import 'package:material_ui/material_ui.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_spacing.dart';
import '../core/theme/app_theme.dart';
import '../data/mock_portal_data.dart';
import '../models/customer.dart';
import '../widgets/follow_up_card.dart';
import '../widgets/info_section_card.dart';
import '../widgets/kpi_card.dart';
import '../widgets/quick_action_tile.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({
    super.key,
    this.customersDirectoryBuilder,
  });

  static const String routeName = '/dashboard';

  final WidgetBuilder? customersDirectoryBuilder;

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedTabIndex = 0;
  bool _hasUnreadAlerts = true;

  void _navigateToCustomers() {
    Navigator.of(context).pushNamed('/customers');
  }

  void _openCustomerDetail(Customer customer) {
    Navigator.of(context).pushNamed('/customer-detail', arguments: customer);
  }

  void _showActionMessage(String title) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$title module ready for Stage 2 integration.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _buildBody(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedTabIndex,
        onTap: (index) {
          setState(() {
            _selectedTabIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.people_outline),
            activeIcon: Icon(Icons.people),
            label: 'Customers',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  Widget _buildBody() {
    if (_selectedTabIndex == 1 && widget.customersDirectoryBuilder != null) {
      return widget.customersDirectoryBuilder!(context);
    }
    if (_selectedTabIndex == 2) {
      return _buildProfileView();
    }
    return _buildHomeView();
  }

  Widget _buildHomeView() {
    final topPadding = MediaQuery.paddingOf(context).top;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Stack(
            children: [
              Container(
                width: double.infinity,
                height: topPadding + AppSpacing.dashboardHeaderHeight,
                color: AppColors.corporateNavy,
                padding: EdgeInsets.only(
                  top: topPadding + AppSpacing.md,
                  left: AppSpacing.md,
                  right: AppSpacing.md,
                  bottom: AppSpacing.lg + AppSpacing.overlap,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      width: AppSpacing.avatarMd,
                      height: AppSpacing.avatarMd,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.primaryBrand,
                        border: Border.all(
                          color: AppColors.white,
                          width: AppSpacing.borderMedium,
                        ),
                      ),
                      alignment: Alignment.center,
                      child: const Text(
                        MockPortalData.rmInitials,
                        style: AppTextStyles.buttonPrimary,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.smMd),
                    const Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Good Morning,',
                            style: AppTextStyles.captionAppBar,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          Text(
                            MockPortalData.rmName,
                            style: AppTextStyles.h2Inverse,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      tooltip: 'Notifications',
                      onPressed: () {
                        setState(() {
                          _hasUnreadAlerts = false;
                        });
                        _showActionMessage('Notifications');
                      },
                      icon: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          const Icon(
                            Icons.notifications_none_outlined,
                            color: AppColors.white,
                          ),
                          if (_hasUnreadAlerts)
                            Positioned(
                              top: AppSpacing.zeroElevation,
                              right: AppSpacing.zeroElevation,
                              child: Container(
                                width: AppSpacing.unreadDotSize,
                                height: AppSpacing.unreadDotSize,
                                decoration: const BoxDecoration(
                                  color: AppColors.error,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.only(
                  top: topPadding +
                      AppSpacing.dashboardHeaderHeight -
                      AppSpacing.overlap,
                  left: AppSpacing.md,
                  right: AppSpacing.md,
                ),
                child: const Row(
                  children: [
                    Expanded(
                      child: KpiCard(
                        value: '14',
                        label: 'Assigned Leads',
                        valueColor: AppColors.corporateNavy,
                      ),
                    ),
                    SizedBox(width: AppSpacing.smMd),
                    Expanded(
                      child: KpiCard(
                        value: '₹18.5L',
                        label: 'Monthly Target',
                        valueColor: AppColors.success,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          Padding(
            padding: AppSpacing.screenHorizontal,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Quick Actions',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: AppSpacing.smMd),
                Row(
                  children: [
                    Expanded(
                      child: QuickActionTile(
                        icon: Icons.person_add_alt_1_outlined,
                        label: 'New Lead',
                        iconColor: AppColors.primaryBrand,
                        tintColor: AppColors.brandTint12,
                        onTap: () => _showActionMessage('New Lead'),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.smMd),
                    Expanded(
                      child: QuickActionTile(
                        icon: Icons.assignment_turned_in_outlined,
                        label: 'Visit Log',
                        iconColor: AppColors.corporateNavy,
                        tintColor: AppColors.navyTint10,
                        onTap: () => _showActionMessage('Visit Log'),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.smMd),
                    Expanded(
                      child: QuickActionTile(
                        icon: Icons.calculate_outlined,
                        label: 'EMI Calc',
                        iconColor: AppColors.success,
                        tintColor: AppColors.verifiedBadgeBg,
                        onTap: () => _showActionMessage('EMI Calculator'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Padding(
            padding: AppSpacing.screenHorizontal,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        "Today's Follow-ups",
                        style: Theme.of(context).textTheme.titleMedium,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    TextButton(
                      onPressed: _navigateToCustomers,
                      child: const Text('View All'),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.sm),
                for (int i = 0; i < MockPortalData.todayFollowUps.length; i++)
                  Padding(
                    padding: EdgeInsets.only(
                      bottom: i == MockPortalData.todayFollowUps.length - 1
                          ? AppSpacing.md
                          : AppSpacing.smMd,
                    ),
                    child: FollowUpCard(
                      task: MockPortalData.todayFollowUps[i],
                      onTap: () {
                        final task = MockPortalData.todayFollowUps[i];
                        final match = MockPortalData.customers.firstWhere(
                          (c) => c.name == task.customerName,
                          orElse: () => MockPortalData.customers.first,
                        );
                        _openCustomerDetail(match);
                      },
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileView() {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text('RM Profile'),
      ),
      body: SingleChildScrollView(
        padding: AppSpacing.screenPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const InfoSectionCard(
              title: 'Relationship Manager Details',
              rows: [
                InfoRowEntry(label: 'Name', value: MockPortalData.rmName),
                InfoRowEntry(label: 'Employee ID', value: 'EMP10429'),
                InfoRowEntry(label: 'Branch', value: 'Thane West Main'),
                InfoRowEntry(label: 'Cluster', value: 'Mumbai Metro North'),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),
            SizedBox(
              height: AppSpacing.buttonHeight,
              child: OutlinedButton(
                onPressed: () {
                  Navigator.of(context).pushReplacementNamed('/login');
                },
                child: const Text('Sign Out'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
