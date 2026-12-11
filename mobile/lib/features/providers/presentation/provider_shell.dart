import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:fixy/core/widgets/icons.dart';
import 'package:fixy/core/widgets/shell.dart';
import 'package:fixy/data/models.dart';
import 'package:fixy/features/auth/logic/auth_cubit.dart';
import 'package:fixy/features/requests/logic/requests_cubit.dart';
import 'package:fixy/features/providers/presentation/dashboard.dart';
import 'package:fixy/features/requests/presentation/manage_requests.dart';
import 'package:fixy/features/reviews/presentation/provider_reviews.dart';
import 'package:fixy/features/settings/presentation/settings.dart';
import 'package:fixy/l10n/app_localizations.dart';

/// Prestataire area: Home · Requests · Reviews · Profile.
class ProviderShell extends StatelessWidget {
  const ProviderShell({super.key, this.initial = 0});
  final int initial;

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthCubit>();
    final requests = context.watch<RequestsCubit>();
    final l10n = AppLocalizations.of(context)!;
    return AppShell(
      initial: initial,
      items: [
        NavItem(
          l10n.navHome,
          PhosphorIconsBold.squaresFour,
          PhosphorIconsFill.squaresFour,
          const ProviderDashboard(),
        ),
        NavItem(
          l10n.navRequests,
          PhosphorIconsBold.clipboardText,
          PhosphorIconsFill.clipboardText,
          const ManageRequestsScreen(),
          badge: requests.incomingCount(RequestStatus.enAttente),
        ),
        NavItem(
          l10n.navReviews,
          PhosphorIconsBold.star,
          PhosphorIconsFill.star,
          ProviderReviewsScreen(
            providerId: auth.user?.id ?? '',
            embedded: true,
          ),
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
