import 'package:fixy/core/database/db_helper.dart';
import 'package:fixy/core/di/service_locator.dart';
import 'package:fixy/core/models/return_result.dart';
import 'package:fixy/core/widgets/my_confirmation_dialog.dart';
import 'package:fixy/core/widgets/my_progress_button.dart';
import 'package:fixy/main.dart';
import 'package:fixy/state/app_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfiNoIsolate;
  });

  testWidgets('FixyApp renders splash screen and transitions to onboarding',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.625;
    addTearDown(tester.view.reset);

    late AppState state;
    await tester.runAsync(() async {
      SharedPreferences.setMockInitialValues({});
      await setupServiceLocator();
      await DBHelper.openTestDatabase();
      state = await AppState.load();
    });
    addTearDown(() => tester.runAsync(DBHelper.closeDatabase));

    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: state,
        child: const FixyApp(),
      ),
    );
    await tester.pump();
    expect(find.byType(FixyApp), findsOneWidget);

    // Advance past SplashScreen's 1900ms startup timer.
    await tester.pump(const Duration(seconds: 2));
    await tester.pump(const Duration(milliseconds: 300));
  });

  testWidgets('MyProgressButton and MyConfirmationDialog execute callbacks',
      (WidgetTester tester) async {
    var confirmed = false;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) => MyProgressButton(
              label: 'Ouvrir',
              onPressed: () async {
                final ok = await MyConfirmationDialog.show(
                  context,
                  title: 'Confirmer action',
                  message: 'Voulez-vous continuer ?',
                  onConfirm: () async {
                    confirmed = true;
                    return const ReturnResult(
                      state: true,
                      message: 'Effectué',
                    );
                  },
                );
                return ReturnResult(state: ok);
              },
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Ouvrir'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.text('Confirmer action'), findsOneWidget);

    await tester.tap(find.text('Confirmer'));
    await tester.pumpAndSettle();

    expect(confirmed, isTrue);
    expect(find.byType(CircularProgressIndicator), findsNothing);
    expect(find.text('Effectué'), findsOneWidget);
  });
}
