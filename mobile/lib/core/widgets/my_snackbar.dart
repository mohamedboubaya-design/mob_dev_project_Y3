import 'package:flutter/material.dart';

import '../theme/theme.dart';
import '../theme/tokens.dart';

class MySnackBar extends SnackBar {
  MySnackBar._({
    required String message,
    required bool isError,
    super.duration = const Duration(seconds: 3),
  }) : super(
          backgroundColor: isError ? C.red : C.green,
          behavior: SnackBarBehavior.floating,
          elevation: 0,
          margin: const EdgeInsets.fromLTRB(S.lg, 0, S.lg, S.lg),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(R.sm),
          ),
          content: Row(
            children: [
              Icon(
                isError
                    ? Icons.error_outline_rounded
                    : Icons.check_circle_outline_rounded,
                color: C.white,
                size: 18,
              ),
              const SizedBox(width: S.sm),
              Expanded(
                child: Text(
                  message,
                  style: body(
                    size: 13.5,
                    color: C.white,
                    weight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        );

  static void show(
    BuildContext context, {
    required String message,
    bool isError = false,
    Duration duration = const Duration(seconds: 3),
  }) {
    if (!context.mounted || message.trim().isEmpty) return;
    final messenger = ScaffoldMessenger.maybeOf(context);
    showWithMessenger(
      messenger,
      message: message,
      isError: isError,
      duration: duration,
    );
  }

  static void success(
    BuildContext context,
    String message, {
    Duration duration = const Duration(seconds: 3),
  }) {
    show(context, message: message, isError: false, duration: duration);
  }

  static void error(
    BuildContext context,
    String message, {
    Duration duration = const Duration(seconds: 4),
  }) {
    show(context, message: message, isError: true, duration: duration);
  }

  static void showWithMessenger(
    ScaffoldMessengerState? messenger, {
    required String message,
    bool isError = false,
    Duration duration = const Duration(seconds: 3),
  }) {
    if (messenger == null || !messenger.mounted || message.trim().isEmpty) {
      return;
    }
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        MySnackBar._(
          message: message,
          isError: isError,
          duration: duration,
        ),
      );
  }
}
