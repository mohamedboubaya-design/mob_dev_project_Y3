import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/models.dart';
import '../../features/auth/logic/auth_cubit.dart';
import '../../features/providers/logic/providers_cubit.dart';

import 'package:fixy/features/auth/presentation/account_type.dart';
import 'package:fixy/features/auth/presentation/auth_screen.dart';
import 'package:fixy/features/auth/presentation/onboarding.dart';
import 'package:fixy/features/providers/presentation/client_shell.dart';
import 'package:fixy/features/providers/presentation/provider_form.dart';
import 'package:fixy/features/providers/presentation/provider_shell.dart';

/// Where a user belongs right now, given what they have completed.
Widget homeFor(BuildContext context) {
  final auth = context.read<AuthCubit>();
  final providers = context.read<ProvidersCubit>();
  final u = auth.user;
  if (!auth.onboarded) return const OnboardingScreen();
  if (u == null) return const AuthScreen();
  if (u.role == null) return const AccountTypeScreen();
  if (u.role == Role.client) return const ClientShell();
  if (providers.myProvider == null) return const ProviderFormScreen.register();
  return const ProviderShell();
}

/// Replace the whole stack with the right home (after login, logout, sign-up steps).
void goHome(BuildContext context) {
  Navigator.of(context)
      .pushAndRemoveUntil(fadeRoute(homeFor(context)), (_) => false);
}

Route<T> fadeRoute<T>(Widget page) => PageRouteBuilder<T>(
  transitionDuration: const Duration(milliseconds: 380),
  pageBuilder: (_, _, _) => page,
  transitionsBuilder: (_, a, _, child) => FadeTransition(
    opacity: CurvedAnimation(parent: a, curve: Curves.easeOut),
    child: SlideTransition(
      position: Tween(begin: const Offset(0, .03), end: Offset.zero).animate(
        CurvedAnimation(parent: a, curve: const Cubic(0.22, 1, 0.36, 1)),
      ),
      child: child,
    ),
  ),
);

Future<T?> push<T>(BuildContext context, Widget page) =>
    Navigator.of(context).push<T>(MaterialPageRoute(builder: (_) => page));
