import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:fixy/core/widgets/icons.dart';
import 'package:fixy/core/widgets/shell.dart';
import 'package:fixy/data/models.dart';
import 'package:fixy/features/requests/logic/requests_cubit.dart';
import 'package:fixy/features/favorites/presentation/favorites.dart';
import 'package:fixy/features/providers/presentation/home.dart';
import 'package:fixy/features/requests/presentation/my_requests.dart';
import 'package:fixy/features/settings/presentation/settings.dart';
import 'package:fixy/l10n/app_localizations.dart';

/// Client area: Home · Requests · Favorites · Profile.
class ClientShell extends StatelessWidget {
  const ClientShell({super.key, this.initial = 0});
  final int initial;

  @override
  Widget build(BuildContext context) {
    final requests = context.watch<RequestsCubit>();
    final l10n = AppLocalizations.of(context)!;
    final toRate = requests.myRequests
        .where((r) => r.status == RequestStatus.terminee && !r.reviewed)
        .length;
    return AppShell(
      initial: initial,
      items: [
        NavItem(
          l10n.navHome,
          PhosphorIconsBold.house,
          PhosphorIconsFill.house,
          const ClientHome(),
        ),
        NavItem(
          l10n.navRequests,
          PhosphorIconsBold.clipboardText,
          PhosphorIconsFill.clipboardText,
          const MyRequestsScreen(),
          badge: toRate,
        ),
        NavItem(
          l10n.navFavorites,
          PhosphorIconsBold.heart,
          PhosphorIconsFill.heart,
          const FavoritesScreen(),
        ),
        NavItem(
          l10n.navProfile,
          PhosphorIconsBold.user,
          PhosphorIconsFill.user,
          const SettingsScreen(),
        ),
      ],
    );
  }
}
