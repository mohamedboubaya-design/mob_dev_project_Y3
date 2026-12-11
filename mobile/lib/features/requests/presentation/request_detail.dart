import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:fixy/data/models.dart';

import '../../auth/logic/auth_cubit.dart';
import '../logic/requests_cubit.dart';
import '../../providers/logic/providers_cubit.dart';

import 'package:fixy/core/theme/theme.dart';
import 'package:fixy/core/theme/tokens.dart';
import 'package:fixy/core/util/format.dart';
import 'package:fixy/core/util/native.dart';
import 'package:fixy/core/widgets/icons.dart';
import 'package:fixy/core/widgets/kit.dart';
import 'package:fixy/features/providers/presentation/provider_profile.dart';
import 'package:fixy/features/reviews/presentation/review_form.dart';
import 'package:fixy/core/router/router.dart';
import 'package:fixy/l10n/tongue.dart';

/// Full request: status, the other party, service details, photo, and the
/// actions allowed for this role and status.
class RequestDetailScreen extends StatelessWidget {
  const RequestDetailScreen({super.key, required this.requestId});
  final String requestId;

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthCubit>();
    final requests = context.watch<RequestsCubit>();
    final providers = context.watch<ProvidersCubit>();
    final r = requests.byId(requestId);
    if (r == null)
      return const Scaffold(body: Center(child: Text('Demande introuvable.')));
    final p = providers.byId(r.providerId);
    final asProvider = auth.user?.role == Role.prestataire;

    return Scaffold(
      appBar: AppBar(title: const Text('Détails de la demande')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(S.gutter, S.xs, S.gutter, S.xl),
        children: [
          _StatusBanner(r),
          const SizedBox(height: S.lg),
          AppCard(
            onTap: asProvider || p == null
                ? null
                : () => push(context, ProviderProfileScreen(providerId: p.id)),
            child: Row(
              children: [
                if (asProvider)
                  const Avatar(size: 48)
                else
                  Avatar(photo: p?.photo, size: 48),
                const SizedBox(width: S.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        asProvider ? 'Client' : 'Prestataire',
                        style: body(size: 12.5, color: C.inkSoft),
                      ),
                      Text(
                        asProvider ? r.clientName : (p?.name ?? '—'),
                        style: title(size: 16.5),
                      ),
                      Text(
                        phoneLine(
                          asProvider ? r.clientPhone : (p?.phone ?? ''),
                        ),
                        style: figs(
                          size: 14,
                          color: C.inkSoft,
                          weight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                if (!asProvider)
                  const Icon(
                    PhosphorIconsBold.caretRight,
                    size: 18,
                    color: C.inkFaint,
                  ),
              ],
            ),
          ),
          const SizedBox(height: S.md),
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                InfoRow(
                  icon: PhosphorIconsBold.wrench,
                  label: 'Service',
                  value: r.service,
                ),
                InfoRow(
                  icon: PhosphorIconsBold.calendarBlank,
                  label: 'Prévu le',
                  value: when(r.scheduledAt),
                ),
                InfoRow(
                  icon: PhosphorIconsBold.mapPin,
                  label: 'Adresse',
                  value: r.address,
                ),
                InfoRow(
                  icon: PhosphorIconsBold.clock,
                  label: 'Envoyée',
                  value: ago(r.createdAt),
                ),
                const Divider(height: S.xl),
                Text('Problème', style: body(size: 13.5, color: C.inkSoft)),
                const SizedBox(height: 4),
                Text(r.description, style: body()),
              ],
            ),
          ),
          if (r.photo != null) ...[
            const SizedBox(height: S.md),
            ClipRRect(
              borderRadius: BorderRadius.circular(R.md),
              child: AspectRatio(
                aspectRatio: 4 / 3,
                child: StoredImage(r.photo!),
              ),
            ),
          ],
          const SizedBox(height: S.xl),
          ..._actions(context, requests, r, p, asProvider),
        ],
      ),
    );
  }

  List<Widget> _actions(
    BuildContext context,
    RequestsCubit requests,
    ServiceRequest r,
    Provider? p,
    bool asProvider,
  ) {
    const gap = SizedBox(height: S.sm);
    if (asProvider) {
      return switch (r.status) {
        RequestStatus.enAttente => [
          Btn(
            'Accepter',
            icon: PhosphorIconsBold.check,
            onTap: () =>
                attempt(context, () => requests.accept(r.id)).then((ok) {
                  if (ok && context.mounted)
                    toast(
                      context,
                      'Demande acceptée. Appelez le client pour confirmer.',
                    );
                }),
          ),
          gap,
          Btn.danger(
            'Refuser',
            onTap: () async {
              if (await confirmDialog(
                    context,
                    title: 'Refuser la demande ?',
                    text:
                        '${r.clientName} sera informé que vous n’êtes pas disponible.',
                    confirm: 'Refuser',
                    danger: true,
                  ) &&
                  context.mounted) {
                await attempt(context, () => requests.refuse(r.id));
              }
            },
          ),
          gap,
          Btn.outline(
            'Appeler le client',
            icon: PhosphorIconsBold.phone,
            onTap: () => callPhone(context, r.clientPhone),
          ),
        ],
        RequestStatus.acceptee => [
          Btn.accent(
            'Appeler le client',
            icon: PhosphorIconsBold.phone,
            onTap: () => callPhone(context, r.clientPhone),
          ),
          gap,
          Btn(
            'Marquer comme terminée',
            icon: PhosphorIconsBold.checkCircle,
            onTap: () async {
              if (await confirmDialog(
                    context,
                    title: 'Service terminé ?',
                    text: 'Le client pourra ensuite laisser son avis.',
                    confirm: 'Oui, terminé',
                  ) &&
                  context.mounted) {
                await attempt(context, () => requests.finish(r.id));
              }
            },
          ),
        ],
        _ => [],
      };
    }
    return [
      if (p != null && r.status != RequestStatus.annulee) ...[
        Btn.accent(
          'Appeler le prestataire',
          icon: PhosphorIconsBold.phone,
          onTap: () => callPhone(context, p.phone),
        ),
        gap,
      ],
      if (r.status == RequestStatus.terminee && !r.reviewed) ...[
        Btn(
          'Évaluer le service',
          icon: PhosphorIconsBold.star,
          onTap: () => push(context, ReviewFormScreen(requestId: r.id)),
        ),
        gap,
      ],
      if (r.status == RequestStatus.enAttente ||
          r.status == RequestStatus.acceptee)
        Btn.danger(
          'Annuler la demande',
          onTap: () => cancelRequest(context, requests, r),
        ),
    ];
  }
}

Future<void> cancelRequest(
  BuildContext context,
  RequestsCubit requests,
  ServiceRequest r,
) async {
  if (await confirmDialog(
        context,
        title: context.t.cancelRequestTitle,
        text: context.t.cancelRequestText,
        confirm: context.t.cancelRequestConfirm,
        danger: true,
      ) &&
      context.mounted) {
    if (await attempt(context, () => requests.cancel(r.id)) && context.mounted)
      toast(context, context.t.requestCancelled);
  }
}

class _StatusBanner extends StatelessWidget {
  const _StatusBanner(this.r);
  final ServiceRequest r;
  @override
  Widget build(BuildContext context) {
    final text = switch (r.status) {
      RequestStatus.enAttente => 'En attente de la réponse du prestataire.',
      RequestStatus.acceptee =>
        'Acceptée. Le prestataire viendra à la date prévue.',
      RequestStatus.terminee =>
        r.reviewed
            ? 'Service terminé. Merci pour votre avis !'
            : 'Service terminé. Pensez à laisser un avis.',
      RequestStatus.annulee =>
        r.refused
            ? 'Le prestataire n’est pas disponible pour cette demande.'
            : 'Cette demande a été annulée.',
    };
    return Row(
      children: [
        StatusPill(r.status),
        const SizedBox(width: S.md),
        Expanded(
          child: Text(text, style: body(size: 14, color: C.inkSoft)),
        ),
      ],
    );
  }
}
