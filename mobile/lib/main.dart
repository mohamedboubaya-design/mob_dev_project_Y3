import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/di/service_locator.dart';
import 'core/sync/sync_worker.dart';
import 'core/theme/theme.dart';
import 'core/theme/tokens.dart';
import 'core/util/format.dart';
import 'features/auth/presentation/splash.dart';
import 'l10n/app_localizations.dart';
import 'core/di/app_dependencies.dart';
import 'core/notifications/fixy_messaging.dart';
import 'features/settings/logic/locale_cubit.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupServiceLocator();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarColor: C.card,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  final app = await AppDependencies.load();
  await SyncScheduler.initialize();
  await FixyMessaging.initialize(app.store);
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider.value(value: app.auth),
        BlocProvider.value(value: app.providers),
        BlocProvider.value(value: app.requests),
        BlocProvider.value(value: app.reviews),
        BlocProvider.value(value: app.favorites),
        BlocProvider.value(value: app.locale),
      ],
      child: const FixyApp(),
    ),
  );
}

class FixyApp extends StatelessWidget {
  const FixyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final localeCode = context.select<LocaleCubit, String>(
      (c) => c.state.locale,
    );
    speakDates(localeCode);
    return MaterialApp(
      scaffoldMessengerKey: FixyMessaging.messengerKey,
      title: 'Fixy',
      onGenerateTitle: (context) =>
          AppLocalizations.of(context)?.appTitle ?? 'Fixy',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(),
      locale: Locale(localeCode),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      // In a desktop browser, frame the app at phone width (the product is Android-only).
      builder: (context, child) {
        final mq = MediaQuery.of(context);
        if (mq.size.width <= 520) return child!;
        return ColoredBox(
          color: const Color(0xFFDDE3E9),
          child: Center(
            child: Container(
              width: 412,
              decoration: const BoxDecoration(boxShadow: lift),
              child: MediaQuery(
                data: mq.copyWith(size: Size(412, mq.size.height)),
                child: child!,
              ),
            ),
          ),
        );
      },
      home: const SplashScreen(),
    );
  }
}
