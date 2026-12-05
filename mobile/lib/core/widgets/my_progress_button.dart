import 'package:flutter/material.dart';

import '../models/return_result.dart';
import '../theme/theme.dart';
import '../theme/tokens.dart';
import 'my_snackbar.dart';

class MyProgressButton extends StatefulWidget {
  const MyProgressButton({
    super.key,
    required this.label,
    this.buttonType = 'action',
    this.onPressed,
    this.icon,
    this.expand = true,
    this.compact = false,
    this.silent = false,
    this.onResult,
  });

  final String label;
  final String buttonType;
  final Future<ReturnResult> Function()? onPressed;
  final IconData? icon;
  final bool expand;
  final bool compact;
  final bool silent;
  final ValueChanged<ReturnResult>? onResult;

  @override
  State<MyProgressButton> createState() => _MyProgressButtonState();
}

class _MyProgressButtonState extends State<MyProgressButton> {
  bool _isLoading = false;

  Future<void> _handleTap() async {
    final callback = widget.onPressed;
    if (_isLoading || callback == null) return;

    final messenger = ScaffoldMessenger.maybeOf(context);
    setState(() => _isLoading = true);

    try {
      final result = await callback();
      if (!widget.silent && result.message.trim().isNotEmpty) {
        MySnackBar.showWithMessenger(
          messenger,
          message: result.message,
          isError: !result.state,
        );
      }
      widget.onResult?.call(result);
    } catch (error) {
      final message = error.toString();
      if (!widget.silent) {
        MySnackBar.showWithMessenger(
          messenger,
          message: message,
          isError: true,
        );
      }
      widget.onResult?.call(ReturnResult.fail(message));
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  (Color bg, Color fg, Color? border) _palette() {
    switch (widget.buttonType) {
      case 'delete':
      case 'danger':
        return (C.red, C.white, null);
      case 'cancel':
      case 'secondary':
      case 'outline':
        return (C.card, C.ink, C.lineStrong);
      case 'turq':
      case 'accent':
      case 'primary':
        return (C.turq, C.navy, null);
      case 'action':
      default:
        return (C.navy, C.white, null);
    }
  }

  @override
  Widget build(BuildContext context) {
    final (bg, fg, borderColor) = _palette();
    final enabled = widget.onPressed != null && !_isLoading;
    final minHeight = widget.compact ? 42.0 : 52.0;
    final padding = widget.compact
        ? const EdgeInsets.symmetric(horizontal: S.lg, vertical: S.sm)
        : const EdgeInsets.symmetric(horizontal: S.xl, vertical: 14);
    final radius = BorderRadius.circular(R.md);

    return Semantics(
      button: true,
      enabled: enabled,
      label: widget.label,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          minHeight: minHeight,
          minWidth: widget.expand ? double.infinity : 0,
        ),
        child: AnimatedOpacity(
          duration: M.fast,
          opacity: widget.onPressed == null ? 0.45 : (_isLoading ? 0.85 : 1.0),
          child: Material(
            color: bg,
            shape: RoundedRectangleBorder(
              borderRadius: radius,
              side: borderColor == null
                  ? BorderSide.none
                  : BorderSide(color: borderColor),
            ),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: enabled ? _handleTap : null,
              child: Padding(
                padding: padding,
                child: Center(
                  heightFactor: 1.0,
                  widthFactor: widget.expand ? null : 1.0,
                  child: _isLoading
                      ? SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.2,
                            valueColor: AlwaysStoppedAnimation<Color>(fg),
                          ),
                        )
                      : Row(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            if (widget.icon != null) ...[
                              Icon(
                                widget.icon,
                                size: widget.compact ? 17 : 19,
                                color: fg,
                              ),
                              const SizedBox(width: S.sm),
                            ],
                            Flexible(
                              child: Text(
                                widget.label,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: body(
                                  size: widget.compact ? 14 : 15,
                                  color: fg,
                                  weight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
