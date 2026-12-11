import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fixy/features/auth/logic/auth_cubit.dart';
import 'package:fixy/features/providers/logic/providers_cubit.dart';
import 'package:fixy/features/settings/logic/locale_cubit.dart';
import 'package:fixy/core/notifications/fixy_messaging.dart';

import 'package:fixy/core/router/router.dart';
import 'package:fixy/core/theme/theme.dart';
import 'package:fixy/core/theme/tokens.dart';
import 'package:fixy/core/util/format.dart';
import 'package:fixy/core/widgets/icons.dart';
import 'package:fixy/core/widgets/kit.dart';
import 'package:fixy/data/models.dart';
import 'package:fixy/features/providers/presentation/address_sheet.dart';
import 'package:fixy/features/providers/presentation/provider_form.dart';
import 'package:fixy/features/providers/presentation/provider_profile.dart';
import 'package:fixy/l10n/app_localizations.dart';

/// Screen 20: profile card, editable personal info, saved addresses,
/// language selector, notification switches, account settings, logout.
/// For a prestataire it also links to the profile editor (screen 18).
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthCubit>();
    final providers = context.watch<ProvidersCubit>();
    final locale = context.watch<LocaleCubit>();
    final l10n = AppLocalizations.of(context)!;
    final u = auth.user;
    if (u == null) return const SizedBox.shrink();
    final pro = providers.myProvider;
    final isPro = u.role == Role.prestataire;

    Future<void> save() => attempt(context, () => auth.updateUser(u));

    return Scaffold(
      appBar: AppBar(title: Text(l10n.myProfileTitle)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(S.gutter, S.xs, S.gutter, S.xl),
        children: [
          AppCard(
            child: Row(
              children: [
                Avatar(photo: pro?.photo, size: 60),
                const SizedBox(width: S.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(u.name, style: title(size: 18)),
                      Text(
                        phoneLine(u.phone),
                        style: figs(
                          size: 14,
                          color: C.inkSoft,
                          weight: FontWeight.w500,
                        ),
                      ),
                      if (u.email != null)
                        Text(
                          u.email!,
                          style: body(size: 13.5, color: C.inkSoft),
                        ),
                      const SizedBox(height: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: C.turqWash,
                          borderRadius: BorderRadius.circular(R.pill),
                        ),
                        child: Text(
                          isPro
                              ? '${l10n.roleProvider} · ${pro?.category.label ?? ''}'
                              : l10n.roleClient,
                          style: body(
                            size: 12,
                            weight: FontWeight.w700,
                            color: C.turqText,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: l10n.editMyInfo,
                  icon: const Icon(PhosphorIconsBold.pencilSimple, size: 20),
                  onPressed: () => isPro
                      ? push(context, const ProviderFormScreen.edit())
                      : _editInfo(context, auth, u, l10n),
                ),
              ],
            ),
          ),
          if (isPro && pro != null) ...[
            const SizedBox(height: S.md),
            _Group(
              children: [
                _Tile(
                  icon: PhosphorIconsBold.notePencil,
                  label: l10n.editProProfile,
                  onTap: () => push(context, const ProviderFormScreen.edit()),
                ),
                _Tile(
                  icon: PhosphorIconsBold.eye,
                  label: l10n.viewPublicProfile,
                  onTap: () => push(
                    context,
                    ProviderProfileScreen(providerId: pro.id, preview: true),
                  ),
                ),
              ],
            ),
          ],
          if (!isPro) ...[
            const SizedBox(height: S.xl),
            SectionHeader(
              l10n.savedAddresses,
              action: l10n.add,
              onAction: () async {
                final a = await showAddressEditor(context);
                if (a == null) return;
                u.addresses = [...u.addresses, a];
                await save();
              },
            ),
            if (u.addresses.isEmpty)
              Text(
                l10n.savedAddressesEmpty,
                style: body(size: 14, color: C.inkSoft),
              )
            else
              _Group(
                children: [
                  for (final (i, a) in u.addresses.indexed)
                    _Tile(
                      icon: a.label.toLowerCase().contains('parent')
                          ? PhosphorIconsBold.users
                          : PhosphorIconsBold.houseLine,
                      label: a.label,
                      sub: a.full,
                      trailing: PopupMenuButton<String>(
                        tooltip: l10n.options,
                        color: C.card,
                        icon: const Icon(
                          PhosphorIconsBold.pencilSimple,
                          size: 18,
                          color: C.inkSoft,
                        ),
                        onSelected: (v) async {
                          if (v == 'edit') {
                            final b = await showAddressEditor(
                              context,
                              initial: a,
                            );
                            if (b == null) return;
                            u.addresses = [...u.addresses]..[i] = b;
                          } else {
                            u.addresses = [...u.addresses]..removeAt(i);
                          }
                          await save();
                        },
                        itemBuilder: (_) => [
                          PopupMenuItem(value: 'edit', child: Text(l10n.edit)),
                          PopupMenuItem(
                            value: 'delete',
                            child: Text(l10n.delete),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
          ],
          const SizedBox(height: S.xl),
          SectionHeader(l10n.languageSectionTitle),
          AppCard(
            child: Row(
              children: [
                const IconTile(icon: Icons.language_rounded, size: 34),
                const SizedBox(width: S.md),
                Expanded(
                  child: Wrap(
                    spacing: S.sm,
                    runSpacing: S.sm,
                    children: [
                      ChoicePill(
                        l10n.languageFrench,
                        selected: locale.state.locale == 'fr',
                        onTap: () => locale.setLocale('fr'),
                      ),
                      ChoicePill(
                        l10n.languageArabic,
                        selected: locale.state.locale == 'ar',
                        onTap: () => locale.setLocale('ar'),
                      ),
                      ChoicePill(
                        l10n.languageEnglish,
                        selected: locale.state.locale == 'en',
                        onTap: () => locale.setLocale('en'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: S.xl),
          SectionHeader(l10n.notifications),
          _Group(
            children: [
              _SwitchTile(
                label: isPro
                    ? l10n.notifyNewRequests
                    : l10n.notifyRequestUpdates,
                value: u.notifyRequests,
                onChanged: (v) async {
                  u.notifyRequests = v;
                  await save();
                  if (v && context.mounted) await _prepareFcmDemo(context);
                },
              ),
              _SwitchTile(
                label: l10n.notifyPromos,
                value: u.notifyPromos,
                onChanged: (v) async {
                  u.notifyPromos = v;
                  await save();
                  if (v && context.mounted) await _prepareFcmDemo(context);
                },
              ),
            ],
          ),
          const SizedBox(height: S.xl),
          SectionHeader(l10n.accountSection),
          _Group(
            children: [
              _Tile(
                icon: PhosphorIconsBold.shieldCheck,
                label: l10n.privacyTitle,
                sub: l10n.privacySubtitle,
              ),
              _Tile(
                icon: PhosphorIconsBold.info,
                label: l10n.aboutTitle,
                sub: l10n.aboutSubtitle,
              ),
            ],
          ),
          const SizedBox(height: S.xl),
          Btn.danger(
            l10n.logout,
            icon: PhosphorIconsBold.signOut,
            onTap: () async {
              if (await confirmDialog(
                    context,
                    title: l10n.logoutConfirmTitle,
                    text: l10n.logoutConfirmBody,
                    confirm: l10n.logout,
                    cancel: l10n.cancel,
                    danger: true,
                  ) &&
                  context.mounted) {
                await auth.logout();
                if (context.mounted) goHome(context);
              }
            },
          ),
        ],
      ),
    );
  }

  Future<void> _prepareFcmDemo(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    final messaging = FixyMessaging.instance;
    if (messaging == null) {
      toast(context, l10n.fcmNotConfigured);
      return;
    }
    try {
      final token = await messaging.enable();
      if (!context.mounted) return;
      toast(
        context,
        token == null ? l10n.fcmPermissionDenied : l10n.fcmTokenSaved,
      );
    } catch (_) {
      if (context.mounted) toast(context, l10n.fcmEnableFailed);
    }
  }

  Future<void> _editInfo(
    BuildContext context,
    AuthCubit s,
    AppUser u,
    AppLocalizations l10n,
  ) async {
    final name = TextEditingController(text: u.name);
    final phone = TextEditingController(text: phoneFmt(u.phone));
    final email = TextEditingController(text: u.email ?? '');
    final ok = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(ctx).bottom),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(S.gutter, 0, S.gutter, S.lg),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(l10n.myInfoTitle, style: title(size: 18)),
                const SizedBox(height: S.lg),
                TextField(
                  controller: name,
                  decoration: InputDecoration(labelText: l10n.fullNameLabel),
                  textCapitalization: TextCapitalization.words,
                ),
                const SizedBox(height: S.md),
                TextField(
                  controller: phone,
                  decoration: InputDecoration(labelText: l10n.phoneLabel),
                  keyboardType: TextInputType.phone,
                ),
                const SizedBox(height: S.md),
                TextField(
                  controller: email,
                  decoration: InputDecoration(
                    labelText: l10n.emailOptionalLabel,
                  ),
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: S.xl),
                Btn(l10n.save, onTap: () => Navigator.pop(ctx, true)),
              ],
            ),
          ),
        ),
      ),
    );
    if (ok != true || !context.mounted) return;
    final before = (u.name, u.phone, u.email);
    u
      ..name = name.text.trim().isEmpty ? u.name : name.text.trim()
      ..phone = phone.text
      ..email = email.text.trim().isEmpty
          ? null
          : email.text.trim().toLowerCase();
    if (!await attempt(context, () => s.updateUser(u))) {
      u
        ..name = before.$1
        ..phone = before.$2
        ..email = before.$3;
    } else if (context.mounted) {
      toast(context, l10n.infoSavedToast);
    }
  }
}

class _Group extends StatelessWidget {
  const _Group({required this.children});
  final List<Widget> children;
  @override
  Widget build(BuildContext context) => AppCard(
    padding: EdgeInsets.zero,
    child: Column(
      children: [
        for (final (i, c) in children.indexed) ...[
          if (i > 0) const Divider(height: 1, indent: 60),
          c,
        ],
      ],
    ),
  );
}

class _Tile extends StatelessWidget {
  const _Tile({
    required this.icon,
    required this.label,
    this.sub,
    this.onTap,
    this.trailing,
  });
  final IconData icon;
  final String label;
  final String? sub;
  final VoidCallback? onTap;
  final Widget? trailing;
  @override
  Widget build(BuildContext context) {
    final row = Padding(
      padding: const EdgeInsets.symmetric(horizontal: S.lg, vertical: 12),
      child: Row(
        children: [
          IconTile(icon: icon, size: 34),
          const SizedBox(width: S.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: body(size: 15, weight: FontWeight.w600)),
                if (sub != null)
                  Text(sub!, style: body(size: 13, color: C.inkSoft)),
              ],
            ),
          ),
          ?trailing,
          if (trailing == null && onTap != null)
            const Icon(
              PhosphorIconsBold.caretRight,
              size: 16,
              color: C.inkFaint,
            ),
        ],
      ),
    );
    return onTap == null
        ? row
        : Pressable(onTap: onTap, scale: .99, child: row);
  }
}

class _SwitchTile extends StatelessWidget {
  const _SwitchTile({
    required this.label,
    required this.value,
    required this.onChanged,
  });
  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(S.lg, 6, S.sm, 6),
    child: Row(
      children: [
        const IconTile(icon: PhosphorIconsBold.bell, size: 34),
        const SizedBox(width: S.md),
        Expanded(
          child: Text(label, style: body(size: 15, weight: FontWeight.w600)),
        ),
        Switch(value: value, onChanged: onChanged),
      ],
    ),
  );
}
