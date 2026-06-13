import 'package:flutter/material.dart';
import 'package:khomo/core/utils/error_handler.dart';

// ─────────────────────────────────────────────────────────────────────────────
// SnackbarService
// ─────────────────────────────────────────────────────────────────────────────

/// Global snackbar service — no BuildContext required anywhere.
///
/// ### Setup (done once in main.dart)
/// ```dart
/// MaterialApp(
///   scaffoldMessengerKey: SnackbarService.messengerKey,
///   ...
/// )
/// ```
///
/// ### Usage
/// ```dart
/// SnackbarService.showError('Something went wrong.');
/// SnackbarService.showSuccess('Saved successfully!');
/// SnackbarService.showInfo('Loading your data...');
/// SnackbarService.showFromException(e); // converts AppException automatically
/// ```
class SnackbarService {
  SnackbarService._();

  /// Register this key on [MaterialApp.scaffoldMessengerKey].
  static final messengerKey = GlobalKey<ScaffoldMessengerState>();

  static ScaffoldMessengerState? get _messenger =>
      messengerKey.currentState;

  // ── Public API ──────────────────────────────────────────────────────────────

  /// Shows a red error snackbar.
  static void showError(String message) => _show(
        message: message,
        // backgroundColor: const Color(0xFFB00020),
        icon: Icons.error_outline_rounded,
      );

  /// Shows a green success snackbar.
  static void showSuccess(String message) => _show(
        message: message,
        backgroundColor: const Color(0xFF2E7D32),
        icon: Icons.check_circle_outline_rounded,
      );

  /// Shows a blue informational snackbar.
  static void showInfo(String message) => _show(
        message: message,
        // backgroundColor: const Color(0xFF1565C0),
        icon: Icons.info_outline_rounded,
      );

  /// Shows a warning snackbar.
  static void showWarning(String message) => _show(
        message: message,
        // backgroundColor: const Color(0xFFE65100),
        icon: Icons.warning_amber_rounded,
      );

  /// Converts [error] via [ErrorHandler] then shows a red snackbar.
  /// Use this in catch blocks so you never need BuildContext.
  ///
  /// ```dart
  /// } catch (e) {
  ///   SnackbarService.showFromException(e);
  /// }
  /// ```
  static void showFromException(Object error) {
    final appError = ErrorHandler.handle(error);
    showError(appError.message);
  }

  // ── Private ─────────────────────────────────────────────────────────────────

  static void _show({
    required String message,
    Color? backgroundColor,
    IconData? icon,
    Duration duration = const Duration(seconds: 4),
  }) {

    WidgetsBinding.instance.addPostFrameCallback((_){
      final messenger = _messenger;
      if(messenger == null) return;
      final iconColor = Theme.of(messenger.context).colorScheme.surface;

      messenger
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(
            content: Row(
              children: [
                Icon(icon,color: iconColor, size: 20),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    message,
                    style: const TextStyle(
                      // color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
            // backgroundColor: backgroundColor,
            showCloseIcon: true,
            behavior: SnackBarBehavior.floating,
            margin: EdgeInsetsGeometry.all(12),
            duration: duration,
          ),
        );
      });
  }
}
