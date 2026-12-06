import 'package:material_ui/material_ui.dart';

import 'core/theme/app_theme.dart';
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
      home: const LoginScreen(),
    );
  }
}
