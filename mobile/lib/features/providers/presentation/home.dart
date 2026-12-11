import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:fixy/data/models.dart';
import 'package:fixy/features/auth/logic/auth_cubit.dart';
import 'package:fixy/features/providers/logic/providers_cubit.dart';
import 'package:fixy/services/provider_service.dart';

import 'package:fixy/core/theme/theme.dart';
import 'package:fixy/core/theme/tokens.dart';
import 'package:fixy/core/widgets/icons.dart';
import 'package:fixy/core/widgets/kit.dart';
import 'package:fixy/features/providers/presentation/provider_card.dart';
import 'package:fixy/core/router/router.dart';
import 'package:fixy/features/providers/presentation/address_sheet.dart';
import 'package:fixy/features/providers/presentation/categories.dart';
import 'package:fixy/features/providers/presentation/filters.dart';
import 'package:fixy/features/providers/presentation/results.dart';
import 'package:fixy/l10n/tongue.dart';

/// Screen 5: greeting, location pill, search bar with filter button,
/// categories, popular artisans.
class ClientHome extends StatelessWidget {
  const ClientHome({super.key});

  ProviderQuery _base(ProvidersCubit s) =>
      ProviderQuery(wilaya: s.location?.wilaya);

  @override
  Widget build(BuildContext context) {
    final s = context.watch<ProvidersCubit>();
    final auth = context.watch<AuthCubit>();
    final popular = s.popular();
    final hour = DateTime.now().hour;
    final dusk = hour < 5 || hour >= 18;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        body: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Container(
                decoration: const BoxDecoration(
                  color: C.navy,
                  borderRadius: BorderRadius.vertical(
                    bottom: Radius.circular(28),
                  ),
                ),
                child: SafeArea(
                  bottom: false,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(
                      S.gutter,
                      S.md,
                      S.gutter,
                      S.xl,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    dusk
                                        ? context.t.homeGreetingEvening(
                                            auth.user?.firstName ?? '',
                                          )
                                        : context.t.homeGreeting(
                                            auth.user?.firstName ?? '',
                                          ),
                                    style: title(size: 24, color: C.white),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    context.t.homeQuestion,
                                    style: body(
                                      size: 14.5,
                                      color: const Color(0xFFB7C4D3),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const FixyMark(size: 40, onDark: true),
                          ],
                        ),
                        const SizedBox(height: S.lg),
                        _LocationPill(
                          address: s.location,
                          onTap: () => showAddressSheet(context),
                        ),
                        const SizedBox(height: S.md),
                        _SearchBar(
                          onSearch: () => push(
                            context,
                            ResultsScreen(initial: _base(s), autofocus: true),
                          ),
                          onFilter: () async {
                            final q = await push<ProviderQuery>(
                              context,
                              FiltersScreen(initial: _base(s)),
                            );
                            if (q != null && context.mounted)
                              push(context, ResultsScreen(initial: q));
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(S.gutter, S.xl, S.gutter, 0),
              sliver: SliverToBoxAdapter(
                child: SectionHeader(
                  context.t.homeCategories,
                  action: context.t.seeAll,
                  onAction: () => push(context, const CategoriesScreen()),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: SizedBox(
                height: 100,
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(horizontal: S.gutter),
                  scrollDirection: Axis.horizontal,
                  itemCount: Category.values.length,
                  separatorBuilder: (_, _) => const SizedBox(width: S.md),
                  itemBuilder: (_, i) {
                    final c = Category.values[i];
                    return Rise(
                      index: i,
                      child: _CategoryChip(
                        c,
                        onTap: () => push(
                          context,
                          ResultsScreen(
                            initial: _base(s).copyWith(category: () => c),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(S.gutter, S.xl, S.gutter, 0),
              sliver: SliverToBoxAdapter(
                child: SectionHeader(
                  context.t.homePopular,
                  action: context.t.seeAll,
                  onAction: () => push(
                    context,
                    ResultsScreen(
                      initial: _base(s).copyWith(sort: SortBy.rating),
                    ),
                  ),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: SizedBox(
                height: 232,
                child: ListView.separated(
                  padding: const EdgeInsets.fromLTRB(
                    S.gutter,
                    0,
                    S.gutter,
                    S.md,
                  ),
                  scrollDirection: Axis.horizontal,
                  clipBehavior: Clip.none,
                  itemCount: popular.length,
                  separatorBuilder: (_, _) => const SizedBox(width: S.md),
                  itemBuilder: (_, i) =>
                      Rise(index: i, child: ProviderMiniCard(popular[i])),
                ),
              ),
            ),
            const SliverPadding(
              padding: EdgeInsets.fromLTRB(S.gutter, S.md, S.gutter, S.xl),
              sliver: SliverToBoxAdapter(child: _HowItWorks()),
            ),
          ],
        ),
      ),
    );
  }
}

class _LocationPill extends StatelessWidget {
  const _LocationPill({required this.address, required this.onTap});
  final SavedAddress? address;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Pressable(
    onTap: onTap,
    semanticLabel: context.t.changeLocation,
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: C.navySoft,
        borderRadius: BorderRadius.circular(R.pill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(PhosphorIconsFill.house, size: 15, color: C.turq),
          const SizedBox(width: 6),
          Text(
            address?.short ?? context.t.chooseAddress,
            style: body(size: 13.5, weight: FontWeight.w600, color: C.white),
          ),
          const SizedBox(width: 4),
          const Icon(
            PhosphorIconsBold.caretDown,
            size: 13,
            color: Color(0xFFB7C4D3),
          ),
        ],
      ),
    ),
  );
}

class _SearchBar extends StatelessWidget {
  const _SearchBar({required this.onSearch, required this.onFilter});
  final VoidCallback onSearch, onFilter;
  @override
  Widget build(BuildContext context) => Row(
    children: [
      Expanded(
        child: Pressable(
          onTap: onSearch,
          scale: .98,
          semanticLabel: context.t.searchArtisan,
          child: Container(
            height: 52,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: C.white,
              borderRadius: BorderRadius.circular(R.md),
            ),
            child: Row(
              children: [
                const Icon(
                  PhosphorIconsBold.magnifyingGlass,
                  size: 20,
                  color: C.inkSoft,
                ),
                const SizedBox(width: S.md),
                Expanded(
                  child: Text(
                    context.t.homeSearchHint,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: body(color: C.inkFaint),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      const SizedBox(width: S.sm),
      Pressable(
        onTap: onFilter,
        semanticLabel: context.t.filtersTitle,
        child: Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            color: C.turq,
            borderRadius: BorderRadius.circular(R.md),
          ),
          child: const Icon(
            PhosphorIconsBold.slidersHorizontal,
            color: C.navy,
            size: 22,
          ),
        ),
      ),
    ],
  );
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip(this.c, {required this.onTap});
  final Category c;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Pressable(
    onTap: onTap,
    semanticLabel: context.t.trade(c),
    child: SizedBox(
      width: 76,
      child: Column(
        children: [
          Container(
            width: 62,
            height: 62,
            decoration: BoxDecoration(
              color: C.card,
              borderRadius: BorderRadius.circular(R.md),
              boxShadow: lift,
            ),
            child: Icon(c.icon, color: C.navy, size: 27),
          ),
          const SizedBox(height: 7),
          Text(
            context.t.trade(c),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: body(size: 12.5, weight: FontWeight.w600),
          ),
        ],
      ),
    ),
  );
}

class _HowItWorks extends StatelessWidget {
  const _HowItWorks();
  @override
  Widget build(BuildContext context) => AppCard(
    border: true,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(context.t.howItWorks, style: title(size: 16)),
        const SizedBox(height: S.md),
        for (final (icon, t) in [
          (PhosphorIconsBold.magnifyingGlass, context.t.howStep1),
          (PhosphorIconsBold.phoneCall, context.t.howStep2),
          (PhosphorIconsBold.star, context.t.howStep3),
        ])
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 5),
            child: Row(
              children: [
                IconTile(icon: icon, size: 34),
                const SizedBox(width: S.md),
                Expanded(
                  child: Text(t, style: body(size: 14, color: C.inkSoft)),
                ),
              ],
            ),
          ),
      ],
    ),
  );
}
