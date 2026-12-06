import 'package:material_ui/material_ui.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_spacing.dart';
import '../core/theme/app_theme.dart';
import '../data/mock_portal_data.dart';
import '../models/customer.dart';
import '../widgets/customer_card.dart';

enum CustomerFilter {
  all('All (14)'),
  hot('Hot Leads (5)'),
  pending('Pending KYC (4)'),
  closed('Closed (5)');

  const CustomerFilter(this.label);
  final String label;
}

class CustomerListScreen extends StatefulWidget {
  const CustomerListScreen({
    super.key,
    this.showBackButton = true,
  });

  static const String routeName = '/customers';

  final bool showBackButton;

  @override
  State<CustomerListScreen> createState() => _CustomerListScreenState();
}

class _CustomerListScreenState extends State<CustomerListScreen> {
  final _searchController = TextEditingController();
  CustomerFilter _selectedFilter = CustomerFilter.all;
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Customer> get _filteredCustomers {
    final query = _searchQuery.trim().toLowerCase();
    return MockPortalData.customers.where((customer) {
      final matchesFilter = switch (_selectedFilter) {
        CustomerFilter.all => true,
        CustomerFilter.hot => customer.status == LeadStatus.hot,
        CustomerFilter.pending => customer.status == LeadStatus.pending,
        CustomerFilter.closed => customer.status == LeadStatus.closed,
      };
      if (!matchesFilter) return false;
      if (query.isEmpty) return true;
      return customer.name.toLowerCase().contains(query) ||
          customer.cif.toLowerCase().contains(query);
    }).toList();
  }

  void _openDetail(Customer customer) {
    Navigator.of(context).pushNamed(
      '/customer-detail',
      arguments: customer,
    );
  }

  @override
  Widget build(BuildContext context) {
    final customers = _filteredCustomers;

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: widget.showBackButton,
        title: const Text('Customer Directory'),
        actions: [
          IconButton(
            tooltip: 'Filter options',
            icon: const Icon(Icons.filter_list),
            onPressed: () {
              setState(() {
                _selectedFilter = CustomerFilter.all;
                _searchController.clear();
                _searchQuery = '';
              });
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Filters reset to All (14)')),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          _buildSearchAndFilterHeader(),
          Expanded(
            child: customers.isEmpty
                ? Center(
                    child: Padding(
                      padding: AppSpacing.screenPadding,
                      child: Text(
                        'No matching customers found.',
                        style: Theme.of(context).textTheme.bodyMedium,
                        textAlign: TextAlign.center,
                      ),
                    ),
                  )
                : ListView.builder(
                    padding: AppSpacing.screenPadding,
                    itemCount: customers.length,
                    itemBuilder: (context, index) {
                      final customer = customers[index];
                      return Padding(
                        padding: EdgeInsets.only(
                          bottom: index == customers.length - 1
                              ? AppSpacing.zeroElevation
                              : AppSpacing.smMd,
                        ),
                        child: CustomerCard(
                          customer: customer,
                          onTap: () => _openDetail(customer),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchAndFilterHeader() {
    return Container(
      width: double.infinity,
      color: AppColors.surface,
      padding: AppSpacing.screenPadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            height: AppSpacing.searchFieldHeight,
            child: TextField(
              controller: _searchController,
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                });
              },
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                filled: true,
                fillColor: AppColors.scaffoldBackground,
                hintText: 'Search by name or CIF...',
                prefixIcon: const Icon(
                  Icons.search,
                  color: AppColors.textSecondary,
                ),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        tooltip: 'Clear search',
                        icon: const Icon(Icons.close, size: AppSpacing.iconSm),
                        onPressed: () {
                          _searchController.clear();
                          setState(() {
                            _searchQuery = '';
                          });
                        },
                      )
                    : null,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.smMd,
                  vertical: AppSpacing.sm,
                ),
                border: OutlineInputBorder(
                  borderRadius: AppRadii.inputBorder,
                  borderSide: const BorderSide(color: AppColors.divider),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: AppRadii.inputBorder,
                  borderSide: const BorderSide(color: AppColors.divider),
                ),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.smMd),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                for (int i = 0; i < CustomerFilter.values.length; i++)
                  Padding(
                    padding: EdgeInsets.only(
                      right: i == CustomerFilter.values.length - 1
                          ? AppSpacing.zeroElevation
                          : AppSpacing.sm,
                    ),
                    child: _buildFilterChip(CustomerFilter.values[i]),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(CustomerFilter filter) {
    final isSelected = _selectedFilter == filter;
    return ChoiceChip(
      label: Text(
        filter.label,
        style: isSelected
            ? AppTextStyles.captionPrimary.copyWith(color: AppColors.white)
            : AppTextStyles.caption,
      ),
      selected: isSelected,
      showCheckmark: false,
      selectedColor: AppColors.primaryBrand,
      backgroundColor: AppColors.scaffoldBackground,
      side: BorderSide(
        color: isSelected ? AppColors.primaryBrand : AppColors.divider,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: AppRadii.pillBorder,
      ),
      onSelected: (_) {
        setState(() {
          _selectedFilter = filter;
        });
      },
    );
  }
}
