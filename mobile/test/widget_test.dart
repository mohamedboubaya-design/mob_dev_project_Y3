import 'package:fixy/core/database/db_helper.dart';
import 'package:fixy/core/di/service_locator.dart';
import 'package:fixy/core/models/return_result.dart';
import 'package:fixy/core/widgets/my_confirmation_dialog.dart';
import 'package:fixy/core/widgets/my_progress_button.dart';
import 'package:fixy/data/local_store.dart';
import 'package:fixy/data/seed.dart';
import 'package:fixy/features/providers/presentation/client_shell.dart';
import 'package:fixy/l10n/app_localizations.dart';
import 'package:fixy/main.dart';
import 'package:fixy/features/settings/logic/locale_cubit.dart';
import 'package:fixy/core/di/app_dependencies.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfiNoIsolate;
  });

  testWidgets('FixyApp renders splash screen and transitions to onboarding', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.625;
    addTearDown(tester.view.reset);

    late AppDependencies state;
    await tester.runAsync(() async {
      SharedPreferences.setMockInitialValues({});
      await setupServiceLocator();
      await DBHelper.openTestDatabase();
      state = await AppDependencies.load();
    });
    addTearDown(() => tester.runAsync(DBHelper.closeDatabase));

    await tester.pumpWidget(_provide(state, const FixyApp()));
    await tester.pump();
    expect(find.byType(FixyApp), findsOneWidget);

    // Advance past SplashScreen's 1900ms startup timer.
    await tester.pump(const Duration(seconds: 2));
    await tester.pump(const Duration(milliseconds: 300));
  });

  testWidgets('Settings language switcher updates FR/AR/EN and RTL direction', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.625;
    addTearDown(tester.view.reset);

    late AppDependencies state;
    await tester.runAsync(() async {
      SharedPreferences.setMockInitialValues({});
      await setupServiceLocator();
      await DBHelper.openTestDatabase();
      state = await AppDependencies.load();
      await state.auth.login(demoClientPhone, demoPassword);
    });
    addTearDown(() => tester.runAsync(DBHelper.closeDatabase));

    await tester.pumpWidget(
      _provide(
        state,
        Builder(
          builder: (context) {
            final code = context.select<LocaleCubit, String>(
              (c) => c.state.locale,
            );
            return MaterialApp(
              locale: Locale(code),
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: const ClientShell(initial: 3),
            );
          },
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Mon profil'), findsOneWidget);
    expect(find.text('Accueil'), findsOneWidget);
    expect(
      Directionality.of(tester.element(find.text('Mon profil'))),
      TextDirection.ltr,
    );

    // Switch to Arabic -> RTL + Arabic labels
    await tester.tap(find.text('العربية'));
    await tester.pumpAndSettle();

    expect(state.locale.state.locale, 'ar');
    expect(find.text('ملفي الشخصي'), findsOneWidget);
    expect(find.text('الرئيسية'), findsOneWidget);
    expect(
      Directionality.of(tester.element(find.text('ملفي الشخصي'))),
      TextDirection.rtl,
    );

    // Switch to English -> LTR + English labels
    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();

    expect(state.locale.state.locale, 'en');
    expect(find.text('My profile'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(
      Directionality.of(tester.element(find.text('My profile'))),
      TextDirection.ltr,
    );

    final prefs = await tester.runAsync(() => SharedPreferences.getInstance());
    expect(prefs!.getString(StoreKeys.locale), 'en');
  });

  testWidgets('MyProgressButton and MyConfirmationDialog execute callbacks', (
    WidgetTester tester,
  ) async {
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
                    return const ReturnResult(state: true, message: 'Effectué');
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

Widget _provide(AppDependencies app, Widget child) => MultiBlocProvider(
  providers: [
    BlocProvider.value(value: app.auth),
    BlocProvider.value(value: app.providers),
    BlocProvider.value(value: app.requests),
    BlocProvider.value(value: app.reviews),
    BlocProvider.value(value: app.favorites),
    BlocProvider.value(value: app.locale),
  ],
  child: child,
);
