import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:jdonuts/app/app.dart';
import 'package:jdonuts/app/localization/locale_cubit.dart';
import 'package:jdonuts/core/config/app_config.dart';
import 'package:jdonuts/core/database/database_seeder.dart';
import 'package:jdonuts/core/di/service_locator.dart';
import 'package:jdonuts/l10n/generated/app_localizations.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    await setupLocator(AppConfig.defaults());

    // Start with a clean authentication session.
    await sl<FlutterSecureStorage>().deleteAll();

    // Ensure offline seed data is available.
    await sl<DatabaseSeeder>().seedIfEmpty();

    await sl<LocaleCubit>().init();
  });

  testWidgets(
    'registering a new member allows them to open a product from Home',
    (tester) async {
      final phone =
          '9${DateTime.now().microsecondsSinceEpoch.toString().substring(7, 16)}';

      await tester.pumpWidget(App(initialLocation: '/auth/register'));

      await tester.pumpAndSettle();

      // 1. Enter phone number.
      final phoneField = find.byType(TextField).first;
      final continueLabel = AppLocalizations.of(
        tester.element(find.byType(TextField).first),
      )!.continueLabel;
      await tester.enterText(phoneField, phone);

      await tester.tap(
        find.widgetWithText(ElevatedButton, continueLabel.toUpperCase()),
      );
      await tester.pumpAndSettle();

      // 2. Enter the demo OTP.
      final otpField = find.byType(TextField).first;
      await tester.enterText(otpField, '123456');

      // OTP verification is triggered automatically.
      await tester.pumpAndSettle();

      // 3. Enter member name.
      expect(find.text('First name'), findsOneWidget);

      final nameFields = find.byType(TextField);
      await tester.enterText(nameFields.at(0), 'Integration');
      await tester.enterText(nameFields.at(1), 'Tester');

      await tester.tap(
        find.widgetWithText(ElevatedButton, continueLabel.toUpperCase()),
      );
      await tester.pumpAndSettle();

      // 4. Select date of birth.
      final dropdowns = find.byType(DropdownButtonFormField<int>);

      expect(dropdowns, findsNWidgets(3));

      await tester.tap(dropdowns.at(0));
      await tester.pumpAndSettle();
      await tester.tap(find.text('January').last);
      await tester.pumpAndSettle();

      await tester.tap(dropdowns.at(1));
      await tester.pumpAndSettle();
      await tester.tap(find.text('1').last);
      await tester.pumpAndSettle();

      await tester.tap(dropdowns.at(2));
      await tester.pumpAndSettle();

      // Scroll until 2005 is comfortably visible.
      final yearOption = find.text('2005');

      await tester.scrollUntilVisible(
        yearOption,
        200,
        scrollable: find.byType(Scrollable).last,
      );

      await tester.pumpAndSettle();

      // Confirm the option is visible before tapping.
      expect(yearOption, findsWidgets);

      final yearPosition = tester.getCenter(yearOption.last);
      await tester.tapAt(yearPosition);
      await tester.pumpAndSettle();

      await tester.tap(
        find.widgetWithText(ElevatedButton, continueLabel.toUpperCase()),
      );
      await tester.pumpAndSettle();

      debugPrint('===== CURRENT SCREEN TEXTS =====');

      for (final element in find.byType(Text).evaluate()) {
        final widget = element.widget as Text;
        debugPrint('TEXT: ${widget.data}');
      }

      debugPrint('===== END SCREEN TEXTS =====');

      debugPrint('Exception: ${tester.takeException()}');

      // 5. Continue from Welcome.
      expect(find.text('Welcome to J’Donuts, Integration!'), findsOneWidget);

      await tester.tap(find.text("LET'S EXPLORE"));
      await tester.pumpAndSettle();

      // 6. Verify Home screen.
      expect(
        find.byWidgetPredicate(
          (widget) => widget.runtimeType.toString() == 'HomeScreen',
        ),
        findsOneWidget,
      );

      // 7. Open the first product.
      final productCard = find.byWidgetPredicate(
        (widget) => widget.runtimeType.toString() == 'HomeProductCard',
      );

      expect(productCard, findsWidgets);

      await tester.tap(productCard.first);
      await tester.pumpAndSettle();

      // 8. Verify Product Detail screen.
      expect(
        find.byWidgetPredicate(
          (widget) => widget.runtimeType.toString() == 'ProductDetailScreen',
        ),
        findsOneWidget,
      );
    },
  );
}
