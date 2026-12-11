import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/models.dart';
import '../../data/seed.dart';
import '../../services/provider_service.dart';
import '../../features/auth/logic/auth_cubit.dart';
import '../../features/favorites/logic/favorites_cubit.dart';
import '../../features/providers/logic/providers_cubit.dart';

import 'package:fixy/features/auth/presentation/account_type.dart';
import 'package:fixy/features/auth/presentation/auth_screen.dart';
import 'package:fixy/features/auth/presentation/onboarding.dart';
import 'package:fixy/features/providers/presentation/categories.dart';
import 'package:fixy/features/providers/presentation/client_shell.dart';
import 'package:fixy/features/providers/presentation/filters.dart';
import 'package:fixy/features/providers/presentation/provider_form.dart';
import 'package:fixy/features/providers/presentation/provider_profile.dart';
import 'package:fixy/features/providers/presentation/provider_shell.dart';
import 'package:fixy/features/providers/presentation/results.dart';
import 'package:fixy/features/requests/presentation/request_confirmation.dart';
import 'package:fixy/features/requests/presentation/request_detail.dart';
import 'package:fixy/features/requests/presentation/request_form.dart';
import 'package:fixy/features/reviews/presentation/provider_reviews.dart';
import 'package:fixy/features/reviews/presentation/review_form.dart';

import 'router.dart';

/// Web-only shortcuts for screenshots and demos: `?go=<screen>`.
/// Client screens sign in the demo client, provider screens the demo plombier.
/// Does nothing on Android.
Future<bool> openDemoLink(BuildContext context) async {
  if (!kIsWeb) return false;
  final go = Uri.base.queryParameters['go'];
  if (go == null) return false;
  final nav = Navigator.of(context);
  void replace(Widget w) => nav.pushAndRemoveUntil(fadeRoute(w), (_) => false);
  void over(Widget base, Widget top) {
    replace(base);
    nav.push(MaterialPageRoute(builder: (_) => top));
  }

  const providerScreens = {
    'dashboard',
    'manage',
    'edit',
    'proreviews',
    'prosettings',
    'prodetail',
  };
  if (go == 'onboarding') {
    replace(const OnboardingScreen());
    return true;
  }
  final auth = context.read<AuthCubit>();
  final providers = context.read<ProvidersCubit>();
  final favorites = context.read<FavoritesCubit>();
  if (go == 'auth') {
    await auth.logout();
    replace(const AuthScreen());
    return true;
  }
  await auth.finishOnboarding();
  await auth.login(
    providerScreens.contains(go) ? demoProviderPhone : demoClientPhone,
    demoPassword,
  );

  switch (go) {
    case 'type':
      replace(const AccountTypeScreen());
    case 'register':
      replace(const ProviderFormScreen.register());
    case 'home':
      replace(const ClientShell());
    case 'categories':
      over(const ClientShell(), const CategoriesScreen());
    case 'results':
      over(
        const ClientShell(),
        const ResultsScreen(
          initial: ProviderQuery(category: Category.plombier, wilaya: 'Alger'),
        ),
      );
    case 'filters':
      over(
        const ClientShell(),
        const FiltersScreen(
          initial: ProviderQuery(
            category: Category.plombier,
            wilaya: 'Alger',
            minRating: 4.5,
          ),
        ),
      );
    case 'profile':
      over(const ClientShell(), const ProviderProfileScreen(providerId: 'p01'));
    case 'request':
      over(
        const ClientShell(),
        RequestFormScreen(provider: providers.byId('p01')!),
      );
    case 'confirm':
      over(
        const ClientShell(),
        const RequestConfirmationScreen(requestId: 'r_demo2'),
      );
    case 'requests':
      replace(const ClientShell(initial: 1));
    case 'favorites':
      if (favorites.favoriteProviders.isEmpty) {
        await favorites.toggleFavorite('p01');
        await favorites.toggleFavorite('p03');
      }
      replace(const ClientShell(initial: 2));
    case 'review':
      over(
        const ClientShell(initial: 1),
        const ReviewFormScreen(requestId: 'r_demo1'),
      );
    case 'detail':
      over(
        const ClientShell(initial: 1),
        const RequestDetailScreen(requestId: 'r_demo2'),
      );
    case 'settings':
      replace(const ClientShell(initial: 3));
    case 'reviews':
      over(const ClientShell(), const ProviderReviewsScreen(providerId: 'p01'));
    case 'dashboard':
      replace(const ProviderShell());
    case 'manage':
      replace(const ProviderShell(initial: 1));
    case 'proreviews':
      replace(const ProviderShell(initial: 2));
    case 'prosettings':
      replace(const ProviderShell(initial: 3));
    case 'edit':
      over(const ProviderShell(), const ProviderFormScreen.edit());
    case 'prodetail':
      over(
        const ProviderShell(initial: 1),
        const RequestDetailScreen(requestId: 'r_demo3'),
      );
    default:
      return false;
  }
  return true;
}
