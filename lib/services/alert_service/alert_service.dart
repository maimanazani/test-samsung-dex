import 'package:flutter/material.dart';

class AlertService {
  AlertService._();

  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();
  static final GlobalKey<ScaffoldMessengerState> scaffoldMessengerKey =
      GlobalKey<ScaffoldMessengerState>();

  static void showToast({
    required String message,
    Color background = Colors.red,
    Duration duration = const Duration(seconds: 2),
  }) {
    final messenger = scaffoldMessengerKey.currentState;
    if (messenger == null) return;

    messenger.showSnackBar(
      SnackBar(
        content: Text(message, style: const TextStyle(color: Colors.white)),
        backgroundColor: background,
        duration: duration,
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 8,
        animation: CurvedAnimation(
          parent: AnimationController(
            vsync:
                messenger, // ⚠️ optional; Flutter animates internally if omitted
            duration: const Duration(milliseconds: 300),
          ),
          curve: Curves.easeInOut,
        ),
      ),
    );
  }
}
