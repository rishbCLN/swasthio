import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

// ── Auth State (Dart 3 sealed class) ─────────────────────────────────────────

sealed class AuthState {
  const AuthState();
}

final class AuthStateInitial extends AuthState {
  const AuthStateInitial();
}

final class AuthStateLoading extends AuthState {
  const AuthStateLoading();
}

final class AuthStateAuthenticated extends AuthState {
  const AuthStateAuthenticated(this.user);
  final AuthUser user;
}

final class AuthStateUnauthenticated extends AuthState {
  const AuthStateUnauthenticated();
}

final class AuthStateError extends AuthState {
  const AuthStateError(this.message);
  final String message;
}

class AuthUser {
  const AuthUser({
    required this.id,
    required this.phone,
    this.displayName,
    this.biometricEnabled = false,
  });

  final String id;
  final String phone;
  final String? displayName;
  final bool biometricEnabled;
}

// ── Auth Notifier ─────────────────────────────────────────────────────────────

class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier() : super(const AuthStateInitial()) {
    _initialize();
  }

  static const _storage = FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
  );
  static const _kAuthKey = 'swasthio_authenticated';
  static const _kPhoneKey = 'swasthio_phone';

  Future<void> _initialize() async {
    state = const AuthStateLoading();
    try {
      final stored = await _storage.read(key: _kAuthKey);
      if (stored == 'true') {
        final phone = await _storage.read(key: _kPhoneKey) ?? '';
        state = AuthStateAuthenticated(AuthUser(id: 'usr_local', phone: phone));
      } else {
        state = const AuthStateUnauthenticated();
      }
    } catch (_) {
      state = const AuthStateUnauthenticated();
    }
  }

  Future<void> signInWithPhone({
    required String phone,
    required String otp,
  }) async {
    state = const AuthStateLoading();
    try {
      // TODO: Replace with real API call
      await Future.delayed(const Duration(milliseconds: 800));
      state = AuthStateAuthenticated(
        AuthUser(
          id: 'usr_${DateTime.now().millisecondsSinceEpoch}',
          phone: phone,
        ),
      );
    } catch (e) {
      state = AuthStateError(e.toString());
    }
  }

  /// Called at the last step of onboarding ("Enter my ecosystem").
  /// Marks the user as authenticated so the router automatically navigates
  /// to the hub — no manual context.go() needed in the screen.
  void completeOnboarding({String phone = ''}) {
    final user = AuthUser(
      id: 'usr_${DateTime.now().millisecondsSinceEpoch}',
      phone: phone,
    );
    // Persist session — survives app process kill / minimize
    _storage.write(key: _kAuthKey, value: 'true');
    _storage.write(key: _kPhoneKey, value: phone);
    state = AuthStateAuthenticated(user);
  }

  Future<void> signOut() async {
    await _storage.write(key: _kAuthKey, value: 'false');
    await _storage.delete(key: _kPhoneKey);
    state = const AuthStateUnauthenticated();
  }
}

// ── Providers ─────────────────────────────────────────────────────────────────

final authNotifierProvider =
    StateNotifierProvider<AuthNotifier, AuthState>((ref) => AuthNotifier());

final authStateProvider = Provider<AuthState>((ref) {
  return ref.watch(authNotifierProvider);
});
