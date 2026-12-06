import 'package:material_ui/material_ui.dart';

import 'core/theme/app_theme.dart';
import 'data/mock_portal_data.dart';
import 'models/customer.dart';
import 'screens/customer_detail_screen.dart';
import 'screens/customer_list_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/login_screen.dart';

void main() {
  runApp(const RmFieldPortalApp());
}

class RmFieldPortalApp extends StatelessWidget {
  const RmFieldPortalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'RM Field Portal',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: LoginScreen.routeName,
      routes: {
        LoginScreen.routeName: (_) => const LoginScreen(),
        DashboardScreen.routeName: (_) => DashboardScreen(
              customersDirectoryBuilder: (_) => const CustomerListScreen(
                showBackButton: false,
              ),
            ),
        CustomerListScreen.routeName: (_) => const CustomerListScreen(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == CustomerDetailScreen.routeName) {
          final customer = settings.arguments is Customer
              ? settings.arguments! as Customer
              : MockPortalData.customers.first;
          return MaterialPageRoute<void>(
            settings: settings,
            builder: (_) => CustomerDetailScreen(customer: customer),
          );
        }
        return null;
      },
    );
  }
}
