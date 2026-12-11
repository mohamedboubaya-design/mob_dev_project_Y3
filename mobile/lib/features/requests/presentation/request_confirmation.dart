import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../logic/requests_cubit.dart';
import '../../providers/logic/providers_cubit.dart';

import 'package:fixy/core/theme/theme.dart';
import 'package:fixy/core/theme/tokens.dart';
import 'package:fixy/core/util/format.dart';
import 'package:fixy/core/util/native.dart';
import 'package:fixy/core/widgets/icons.dart';
import 'package:fixy/core/widgets/kit.dart';
import 'package:fixy/features/requests/presentation/request_detail.dart';
import 'package:fixy/core/router/router.dart';
import 'package:fixy/l10n/tongue.dart';

/// Screen 11: success message, provider summary, date/time/place,
/// "Appeler le prestataire" and a details button.
class RequestConfirmationScreen extends StatelessWidget {
  const RequestConfirmationScreen({super.key, required this.requestId});
  final String requestId;

  @override
  Widget build(BuildContext context) {
    final requests = context.watch<RequestsCubit>();
    final providers = context.watch<ProvidersCubit>();
    final r = requests.byId(requestId)!;
    final p = providers.byId(r.providerId)!;
    return Scaffold(
      backgroundColor: C.card,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(S.gutter, S.xxl, S.gutter, S.xl),
          children: [
            const Center(child: _SuccessBadge()),
            const SizedBox(height: S.xl),
            Text(
              context.t.reqSent,
              textAlign: TextAlign.center,
              style: title(size: 26),
            ),
            const SizedBox(height: S.sm),
            Text(
              context.t.reqSentBody(p.name),
              textAlign: TextAlign.center,
              style: body(color: C.inkSoft),
            ),
            const SizedBox(height: S.xl),
            Rise(
              child: AppCard(
                border: true,
                child: Column(
                  children: [
                    Row(
                      children: [
                        Avatar(photo: p.photo, size: 46),
                        const SizedBox(width: S.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(p.name, style: title(size: 16)),
                              Text(
                                context.t.trade(p.category),
                                style: body(size: 13.5, color: C.inkSoft),
                              ),
                            ],
                          ),
                        ),
                        StatusPill(r.status),
                      ],
                    ),
                    const Divider(height: S.xl),
                    InfoRow(
                      icon: PhosphorIconsBold.wrench,
                      label: context.t.reqService,
                      value: r.service,
                    ),
                    InfoRow(
                      icon: PhosphorIconsBold.calendarBlank,
                      label: context.t.dateLabel,
                      value: when(r.scheduledAt),
                    ),
                    InfoRow(
                      icon: PhosphorIconsBold.mapPin,
                      label: context.t.addressLabel,
                      value: r.address,
                    ),
                    InfoRow(
                      icon: PhosphorIconsBold.phone,
                      label: context.t.phoneLabel,
                      value: phoneLine(p.phone),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: S.xl),
            Btn.accent(
              context.t.callProvider,
              icon: PhosphorIconsBold.phone,
              onTap: () => callPhone(context, p.phone),
            ),
            const SizedBox(height: S.sm),
            Btn.outline(
              context.t.seeRequestDetails,
              onTap: () => Navigator.of(context).pushReplacement(
                MaterialPageRoute(
                  builder: (_) => RequestDetailScreen(requestId: r.id),
                ),
              ),
            ),
            const SizedBox(height: S.sm),
            Center(
              child: Btn.ghost(
                context.t.backHome,
                onTap: () => goHome(context),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SuccessBadge extends StatelessWidget {
  const _SuccessBadge();
  @override
  Widget build(BuildContext context) {
    final still = reduceMotion(context);
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: still ? 1 : 0, end: 1),
      duration: const Duration(milliseconds: 700),
      curve: M.spring,
      builder: (_, v, _) => Transform.scale(
        scale: v,
        child: Container(
          width: 96,
          height: 96,
          decoration: BoxDecoration(
            color: C.turqWash,
            shape: BoxShape.circle,
            border: Border.all(color: C.turq, width: 3),
          ),
          child: const Icon(
            PhosphorIconsBold.check,
            size: 46,
            color: C.turqText,
          ),
        ),
      ),
    );
  }
}
