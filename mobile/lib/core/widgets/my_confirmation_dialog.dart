import 'package:flutter/material.dart';

import '../models/return_result.dart';
import '../theme/theme.dart' as app_theme;
import '../theme/tokens.dart';
import 'my_progress_button.dart';

class MyConfirmationDialog extends StatelessWidget {
  const MyConfirmationDialog({
    super.key,
    required this.title,
    required this.message,
    this.dialogType = 'confirm',
    this.confirmLabel = 'Confirmer',
    this.cancelLabel = 'Annuler',
    required this.onConfirm,
    this.onClose,
    this.silent = false,
    this.popAfterConfirm = true,
  });

  final String title;
  final String message;
  final String dialogType;
  final String confirmLabel;
  final String cancelLabel;
  final Future<ReturnResult> Function() onConfirm;
  final VoidCallback? onClose;
  final bool silent;
  final bool popAfterConfirm;

  static Future<bool> show(
    BuildContext context, {
    required String title,
    required String message,
    String dialogType = 'confirm',
    String confirmLabel = 'Confirmer',
    String cancelLabel = 'Annuler',
    required Future<ReturnResult> Function() onConfirm,
    bool silent = false,
    bool barrierDismissible = true,
  }) async {
    final result = await showDialog<bool>(
      context: context,
      barrierDismissible: barrierDismissible,
      builder: (dialogContext) => MyConfirmationDialog(
        title: title,
        message: message,
        dialogType: dialogType,
        confirmLabel: confirmLabel,
        cancelLabel: cancelLabel,
        onConfirm: onConfirm,
        silent: silent,
        onClose: () => Navigator.of(dialogContext).pop(false),
      ),
    );
    return result ?? false;
  }

  @override
  Widget build(BuildContext context) {
    final isDelete = dialogType == 'delete' || dialogType == 'danger';
    final isWarning = dialogType == 'warning';
    final accentColor = isDelete
        ? C.red
        : (isWarning ? C.amber : C.navy);
    final iconData = isDelete
        ? Icons.delete_outline_rounded
        : (isWarning
            ? Icons.warning_amber_rounded
            : Icons.help_outline_rounded);

    return Dialog(
      backgroundColor: C.card,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(R.lg),
        side: const BorderSide(color: C.line),
      ),
      insetPadding: const EdgeInsets.symmetric(horizontal: S.xl),
      child: Padding(
        padding: const EdgeInsets.all(S.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: accentColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(R.sm),
                  ),
                  child: Icon(iconData, color: accentColor, size: 22),
                ),
                const SizedBox(width: S.md),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Text(
                      title,
                      style: app_theme.title(
                        size: 18,
                        color: C.ink,
                        weight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
                IconButton(
                  onPressed: onClose ?? () => Navigator.of(context).maybePop(false),
                  icon: const Icon(Icons.close_rounded, size: 20, color: C.inkSoft),
                  visualDensity: VisualDensity.compact,
                  tooltip: cancelLabel,
                ),
              ],
            ),
            const SizedBox(height: S.md),
            Text(
              message,
              style: app_theme.body(
                size: 14,
                color: C.inkSoft,
                height: 1.45,
              ),
            ),
            const SizedBox(height: S.xl),
            Row(
              children: [
                Expanded(
                  child: MyProgressButton(
                    label: cancelLabel,
                    buttonType: 'cancel',
                    compact: true,
                    silent: true,
                    onPressed: () async {
                      if (onClose != null) {
                        onClose!();
                      } else if (context.mounted) {
                        Navigator.of(context).maybePop(false);
                      }
                      return const ReturnResult.ok();
                    },
                  ),
                ),
                const SizedBox(width: S.md),
                Expanded(
                  child: MyProgressButton(
                    label: confirmLabel,
                    buttonType: isDelete ? 'delete' : 'action',
                    compact: true,
                    silent: silent,
                    onPressed: () async {
                      final result = await onConfirm();
                      if (popAfterConfirm && context.mounted) {
                        Navigator.of(context).maybePop(result.state);
                      }
                      return result;
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
