import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:queueless/main.dart';

Future<void> _openWelcomeScreen(WidgetTester tester) async {
  await tester.pumpWidget(const MyApp());
  await tester.pump(const Duration(milliseconds: 3400));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('splash opens welcome and login opens dashboard', (
    WidgetTester tester,
  ) async {
    await _openWelcomeScreen(tester);
    expect(find.text('Skip the line.\nSave your time.'), findsOneWidget);

    await tester.ensureVisible(find.widgetWithText(ElevatedButton, 'Login'));
    await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
    await tester.pumpAndSettle();
    expect(find.text('Welcome back'), findsOneWidget);

    await tester.ensureVisible(find.widgetWithText(ElevatedButton, 'Login'));
    await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
    await tester.pumpAndSettle();
    expect(find.text('Good Morning, Arpit!'), findsOneWidget);
    expect(find.text('Doctor Appointment'), findsWidgets);
    expect(find.text('Current Queue'), findsOneWidget);
    expect(find.text('Recent Activity'), findsOneWidget);
  });

  testWidgets('login and signup password visibility toggles independently', (
    WidgetTester tester,
  ) async {
    await _openWelcomeScreen(tester);
    await tester.ensureVisible(find.widgetWithText(ElevatedButton, 'Login'));
    await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
    await tester.pumpAndSettle();

    var passwordField = tester.widget<TextField>(find.byType(TextField).last);
    expect(passwordField.obscureText, isTrue);
    await tester.ensureVisible(find.byTooltip('Show password'));
    await tester.tap(find.byTooltip('Show password'));
    await tester.pumpAndSettle();
    passwordField = tester.widget<TextField>(find.byType(TextField).last);
    expect(passwordField.obscureText, isFalse);

    await tester.ensureVisible(find.text('Create account'));
    await tester.tap(find.text('Create account'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byTooltip('Show password').first);
    await tester.tap(find.byTooltip('Show password').first);
    await tester.pumpAndSettle();

    final passwordFields = tester.widgetList<TextField>(find.byType(TextField));
    expect(passwordFields.elementAt(3).obscureText, isFalse);
    expect(passwordFields.elementAt(4).obscureText, isTrue);
  });

  testWidgets('dashboard navigation and signup fit a narrow viewport', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await _openWelcomeScreen(tester);
    expect(tester.takeException(), isNull);
    await tester.ensureVisible(find.text('Create Account'));
    await tester.tap(find.text('Create Account'));
    await tester.pumpAndSettle();
    expect(find.text('Create account'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.ensureVisible(find.text('Register'));
    await tester.tap(find.text('Register'));
    await tester.pumpAndSettle();
    expect(find.text('Good Morning, Arpit!'), findsOneWidget);

    for (final tab in ['My Queue', 'History', 'Profile', 'Home']) {
      await tester.tap(find.text(tab).last);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    }

    expect(find.text('Available Services'), findsOneWidget);
    expect(find.text('Current Queue'), findsOneWidget);
    expect(find.text('Recent Activity'), findsOneWidget);
  });
}
