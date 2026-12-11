import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fixy/features/favorites/logic/favorites_cubit.dart';

import 'package:fixy/core/theme/tokens.dart';
import 'package:fixy/core/widgets/icons.dart';
import 'package:fixy/core/widgets/kit.dart';
import 'package:fixy/core/widgets/shell.dart';
import 'package:fixy/features/providers/presentation/provider_card.dart';

/// Screen 13: saved artisans with "Appeler" and "Voir le profil".
class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final list = context.watch<FavoritesCubit>().favoriteProviders;
    return Scaffold(
      appBar: AppBar(title: const Text('Mes favoris')),
      body: list.isEmpty
          ? Center(
              child: SingleChildScrollView(
                child: EmptyState(
                  icon: PhosphorIconsBold.heart,
                  title: 'Pas encore de favoris',
                  text: 'Touchez le cœur sur un artisan pour le retrouver ici et l’appeler en un geste.',
                  action: 'Explorer les artisans',
                  onAction: () => AppShell.of(context)?.go(0),
                ),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.fromLTRB(
                S.gutter,
                S.xs,
                S.gutter,
                S.xl,
              ),
              itemCount: list.length,
              separatorBuilder: (_, _) => const SizedBox(height: S.md),
              itemBuilder: (_, i) =>
                  Rise(index: i, child: ProviderCard(list[i])),
            ),
    );
  }
}
