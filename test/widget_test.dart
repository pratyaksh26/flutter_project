import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:rm_field_portal/main.dart';

void main() {
  Future<void> runFullPortalFlow(
    WidgetTester tester, {
    required Size viewportSize,
  }) async {
    tester.view.physicalSize = viewportSize;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
      tester.view.resetViewInsets();
    });

    await tester.pumpWidget(const RmFieldPortalApp());
    await tester.pumpAndSettle();

    // Screen 1: LoginScreen assertions
    expect(find.text('RM Field Portal'), findsOneWidget);
    expect(
      find.text('Sign in to manage daily customer visits'),
      findsOneWidget,
    );
    expect(find.text('Employee ID'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
    expect(find.text('Keep me signed in'), findsOneWidget);
    expect(find.text('Forgot Password?'), findsOneWidget);
    expect(find.text('Sign In'), findsOneWidget);
    expect(find.text('Internal Use Only • v1.0.0'), findsOneWidget);

    // Simulate soft keyboard opening on LoginScreen
    tester.view.viewInsets = const FakeViewPadding(bottom: 280);
    await tester.pumpAndSettle();

    // Verify password visibility toggle works
    final passwordField = find.widgetWithText(TextFormField, 'Password');
    await tester.ensureVisible(passwordField);
    await tester.tap(passwordField);
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.visibility_outlined), findsOneWidget);
    await tester.tap(find.byIcon(Icons.visibility_outlined));
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.visibility_off_outlined), findsOneWidget);

    // Close keyboard before navigating
    tester.view.resetViewInsets();
    await tester.pumpAndSettle();

    // Navigate to DashboardScreen
    await tester.ensureVisible(find.text('Sign In'));
    await tester.tap(find.text('Sign In'));
    await tester.pumpAndSettle();

    // Screen 2: DashboardScreen assertions
    expect(find.text('Good Morning,'), findsOneWidget);
    expect(find.text('Rahul Sharma'), findsOneWidget);
    expect(find.text('14'), findsOneWidget);
    expect(find.text('Assigned Leads'), findsOneWidget);
    expect(find.text('₹18.5L'), findsOneWidget);
    expect(find.text('Monthly Target'), findsOneWidget);
    expect(find.text('Quick Actions'), findsOneWidget);
    expect(find.text('New Lead'), findsOneWidget);
    expect(find.text('Visit Log'), findsOneWidget);
    expect(find.text('EMI Calc'), findsOneWidget);
    expect(find.text("Today's Follow-ups"), findsOneWidget);
    expect(find.text('View All'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Customers'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);

    // Navigate to CustomerListScreen via "View All"
    await tester.ensureVisible(find.text('View All'));
    await tester.tap(find.text('View All'));
    await tester.pumpAndSettle();

    // Screen 3: CustomerListScreen assertions
    expect(find.text('Customer Directory'), findsOneWidget);
    expect(find.text('All (14)'), findsOneWidget);
    expect(find.text('Hot Leads (5)'), findsOneWidget);
    expect(find.text('Pending KYC (4)'), findsOneWidget);
    expect(find.text('Closed (5)'), findsOneWidget);
    expect(find.text('Thane West'), findsWidgets);
    expect(find.text('View Details >'), findsWidgets);

    // Test ChoiceChip + Search filtering
    await tester.tap(find.text('Hot Leads (5)'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), '88492014');
    await tester.pumpAndSettle();
    expect(find.text('Vikramaditya Deshmukh'), findsOneWidget);

    // Navigate to CustomerDetailScreen
    await tester.tap(find.text('Vikramaditya Deshmukh'));
    await tester.pumpAndSettle();

    // Screen 4: CustomerDetailScreen assertions
    expect(find.text('Customer Profile'), findsOneWidget);
    expect(find.text('Vikramaditya Deshmukh'), findsOneWidget);
    expect(find.text('CIF: 88492014'), findsOneWidget);
    expect(find.text('Call'), findsOneWidget);
    expect(find.text('Email'), findsNWidgets(2));
    expect(find.text('Overview'), findsOneWidget);
    expect(find.text('Activity Log'), findsOneWidget);
    expect(find.text('Contact & KYC Details'), findsOneWidget);
    expect(find.text('Mobile'), findsOneWidget);
    expect(find.text('PAN Status'), findsOneWidget);

    await tester.drag(find.byType(TabBarView), const Offset(0, -250));
    await tester.pumpAndSettle();

    expect(find.text('Product Portfolio'), findsOneWidget);
    expect(find.text('Current Product'), findsOneWidget);
    expect(find.text('Eligible Limit'), findsOneWidget);
    expect(find.text('Log Visit'), findsOneWidget);
    expect(find.text('Update Status'), findsOneWidget);

    // Switch to Activity Log tab
    await tester.tap(find.text('Activity Log'));
    await tester.pumpAndSettle();
    expect(find.text('Field Visit Completed'), findsOneWidget);
    expect(find.text('KYC Documents Collected'), findsOneWidget);
    await tester.drag(find.byType(TabBarView), const Offset(0, -150));
    await tester.pumpAndSettle();
    expect(find.text('Initial Advisory Call'), findsOneWidget);
  }

  testWidgets(
    'RM Field Portal renders all 4 screens cleanly on compact 360x640 viewport',
    (tester) async {
      await runFullPortalFlow(tester, viewportSize: const Size(360, 640));
    },
  );

  testWidgets(
    'RM Field Portal renders all 4 screens cleanly on standard 412x915 viewport',
    (tester) async {
      await runFullPortalFlow(tester, viewportSize: const Size(412, 915));
    },
  );
}
