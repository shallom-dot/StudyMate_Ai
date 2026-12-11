
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:studymate_ai/features/services/auth/auth.dart';

final authServiceProvider = Provider<AuthService>((ref) {
  return AuthService();
});


final authStateChangesProvider = StreamProvider<User?>((ref) {
  final authService = ref.watch(authServiceProvider);
  return authService.authStateChanges;
});

final authProvider =
    StateNotifierProvider<AuthNotifier, AsyncValue<User?>>((ref) {
  final authService = ref.watch(authServiceProvider);
  return AuthNotifier(authService);
});

class AuthNotifier extends StateNotifier<AsyncValue<User?>> {
  AuthNotifier(this._authService)
      : super(const AsyncValue.data(null));

  final AuthService _authService;

  
Future<void> signInWithGoogle() async {
  state = const AsyncValue.loading();

  try {
    final user = await _authService.signInWithGoogle();

    if (user == null) {
      throw Exception('Google sign-in failed.');
    }
await _authService.saveUserProfile(
  user: user,
  fullName: user.displayName ?? '',
);
    state = AsyncValue.data(user);
  } catch (error, stackTrace) {
    state = AsyncValue.error(error, stackTrace);
  }
}




Future<void> signUp(
  String email,
  String password, {
  required String fullName,
}) async {
  state = const AsyncValue.loading();

  try {
    final user = await _authService.signUpWithEmailAndPassword(
      email,
      password,
      fullName: fullName,
    );

    if (user == null) {
      throw Exception('Unable to create your account.');
    }

    await _authService.saveUserProfile(
      user: user,
      fullName: fullName,
    );

    state = AsyncValue.data(user);
  } catch (error, stackTrace) {
    state = AsyncValue.error(error, stackTrace);
  }
}



  Future<void> signIn(String email, String password) async {
    state = const AsyncValue.loading();

    try {
      final user = await _authService
          .signInWithEmailAndPassword(email, password);

      if (user == null) {
        throw Exception('Unable to sign in. Please check your credentials.');
      }

      state = AsyncValue.data(user);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> signOut() async {
    state = const AsyncValue.loading();

    try {
      await _authService.signOut();
      state = const AsyncValue.data(null);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }
}
