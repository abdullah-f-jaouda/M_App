import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

class UserProvider extends ChangeNotifier {
  UserProvider(this._auth) {
    if (_auth == null) {
      ready = true;
    } else {
      _subscription = _auth.authStateChanges().listen(
        (value) {
          user = value;
          ready = true;
          notifyListeners();
        },
        onError: (Object _) {
          ready = true;
          error = 'auth_error';
          notifyListeners();
        },
      );
    }
  }

  final FirebaseAuth? _auth;
  StreamSubscription<User?>? _subscription;
  User? user;
  bool ready = false;
  bool loading = false;
  String? error;
  bool get configured => _auth != null;

  String _message(FirebaseAuthException e) => switch (e.code) {
    'email-already-in-use' => 'email_used',
    'invalid-email' => 'invalid_email',
    'weak-password' => 'weak_password',
    'wrong-password' ||
    'user-not-found' ||
    'invalid-credential' => 'invalid_credentials',
    'network-request-failed' => 'network_error',
    'too-many-requests' => 'too_many_requests',
    'operation-not-allowed' => 'auth_disabled',
    _ => 'auth_error',
  };

  Future<void> authenticate(
    String email,
    String password, {
    bool signUp = false,
    String? name,
  }) async {
    if (loading) return;
    error = null;
    if (_auth == null) {
      error = 'firebase_setup';
      notifyListeners();
      return;
    }
    loading = true;
    notifyListeners();
    try {
      final credential = signUp
          ? await _auth.createUserWithEmailAndPassword(
              email: email.trim(),
              password: password,
            )
          : await _auth.signInWithEmailAndPassword(
              email: email.trim(),
              password: password,
            );
      user = credential.user;
      if (signUp && name != null && name.trim().isNotEmpty) {
        await user?.updateDisplayName(name.trim());
      }
    } on FirebaseAuthException catch (e) {
      error = _message(e);
    } catch (_) {
      error = 'auth_error';
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  Future<void> logout() async {
    if (_auth == null) return;
    try {
      await _auth.signOut();
      user = null;
      error = null;
    } catch (_) {
      error = 'auth_error';
    }
    notifyListeners();
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }
}
