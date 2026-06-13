import 'dart:async';
import 'dart:io';

import 'package:supabase_flutter/supabase_flutter.dart';

// ─────────────────────────────────────────────────────────────────────────────
// AppException
// ─────────────────────────────────────────────────────────────────────────────

/// A typed exception used app-wide.
///
/// All service-layer errors are converted to [AppException] before bubbling
/// up to the UI, so the UI only ever needs to handle one error type.
class AppException implements Exception {
  const AppException({
    required this.message,
    this.code,
    this.originalError,
  });

  /// Human-readable message safe to display directly to the user.
  final String message;

  /// Machine-readable code (Supabase code, HTTP status, or a custom key).
  final String? code;

  /// The original exception before conversion, kept for logging/debugging.
  final Object? originalError;

  @override
  String toString() => 'AppException(code: $code, message: $message)';
}

// ─────────────────────────────────────────────────────────────────────────────
// ErrorHandler
// ─────────────────────────────────────────────────────────────────────────────

/// Centralised error handling utility.
///
/// ### Service layer — convert & rethrow
/// ```dart
/// try {
///   return await Supabase.instance.client.auth.signIn(...);
/// } catch (e) {
///   throw ErrorHandler.handle(e);
/// }
/// ```
///
/// ### UI layer — show to user
/// ```dart
/// } catch (e) {
///   ErrorHandler.show(context, e);
/// }
/// ```
class ErrorHandler {
  ErrorHandler._(); // static-only class

  // ── Core converter ────────────────────────────────────────────────────────

  /// Converts *any* caught error into an [AppException] with a friendly
  /// message. Already-converted [AppException]s are passed through unchanged.
  static AppException handle(Object error, [StackTrace? stackTrace]) {
    if (error is AppException) return error;

    // Supabase errors
    if (error is AuthException) return _fromAuth(error);
    if (error is PostgrestException) return _fromPostgrest(error);
    if (error is StorageException) return _fromStorage(error);

    // Dart / IO errors
    if (error is SocketException) {
      return const AppException(
        message: 'No internet connection',
        code: 'network_error',
      );
    }
    if (error is TimeoutException) {
      return const AppException(
        message: 'The request timed out. Please try again.',
        code: 'timeout',
      );
    }
    if(error is PathNotFoundException){
      return const AppException(
        message: "Couldn't upload images. Please re-select them and try again.",
        code:'image_path'
      );
    }
    if (error is FileSystemException) {
      return const AppException(
        message: "Couldn't access the selected image.",
        code: 'file_system_error',
      );
    }
    if (error is FormatException) {
      return AppException(
        message: 'Unexpected data format received.',
        code: 'format_error',
        originalError: error,
      );
    }

    // Fallback
    return AppException(
      message: 'An unexpected error occurred. Please try again.',
      code: 'unknown',
      originalError: error,
    );
  }

  // ── Private converters ────────────────────────────────────────────────────
  static String messageOf(Object error) {
    return handle(error).message;
  }

  static AppException _fromAuth(AuthException e) {
    final raw = e.message.toLowerCase();

    final message = switch (raw) {
      String s when s.contains('invalid login credentials') =>
        'Incorrect email or password.',
      String s when s.contains('email not confirmed') =>
        'Please verify your email before signing in.',
      String s when s.contains('user already registered') =>
        'An account with this email already exists.',
      String s when s.contains('weak') && s.contains('password') =>
        'Password is too weak. Use at least 8 characters.',
      String s when s.contains('invalid') && s.contains('email') =>
        'Please enter a valid email address.',
      String s when s.contains('clientexception with socketexception') || s.contains("socketexception") =>
        'No internet connection',
      String s when s.contains('rate limit') =>
        'Too many attempts. Please wait a moment and try again.',
      String s when s.contains('token') || s.contains('session') =>
        'Your session has expired. Please sign in again.',
      String s when s.contains('otp') || s.contains('expired') =>
        'The code has expired. Please request a new one.',
      _ => e.message,
    };

    return AppException(
      message: message,
      code: e.code ?? 'auth_error',
      originalError: e,
    );
  }

  static AppException _fromPostgrest(PostgrestException e) {
    final message = switch (e.code) {
      '23505' => 'This record already exists.',             // unique_violation
      '23503' => 'A related record was not found.',         // foreign_key_violation
      '23502' => 'A required field is missing.',            // not_null_violation
      '42501' => "You don't have permission to do this.",   // insufficient_privilege
      'PGRST116' => 'Record not found.',                    // single row expected, 0 returned
      _ => 'A database error occurred. Please try again.',
    };

    return AppException(
      message: message,
      code: e.code ?? 'db_error',
      originalError: e,
    );
  }

  static AppException _fromStorage(StorageException e) {
    final raw = e.message.toLowerCase();

    final message = raw.contains('not found')
        ? 'The requested file was not found.'
        : (raw.contains('payload too large') || raw.contains('size'))
            ? 'File is too large to upload.'
            : (raw.contains('mime') || raw.contains('content-type'))
                ? 'Unsupported file type.'
                : 'File upload failed. Please try again.';

    return AppException(
      message: message,
      code: 'storage_error',
      originalError: e,
    );
  }
}
