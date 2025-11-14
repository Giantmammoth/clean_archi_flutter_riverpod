// ignore_for_file: unused-code
import 'dart:async';
import 'dart:math';

import 'package:archi_flutter_riverpod/src/models/dto/auth/sign_in/sign_in.dto.dart';
import 'package:archi_flutter_riverpod/src/services/technical/app_shared_preferences.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'sign_in.controller.g.dart';

@riverpod
class SignInController extends _$SignInController {
  Object? _key;

  @override
  FutureOr<void> build() {
    _key = Object();
    ref.onDispose(() => _key = null);
  }

  /// Génère un token d'authentification unique
  String _generateToken() {
    final random = Random();
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final randomPart = random.nextInt(999999);
    return 'token_${timestamp}_$randomPart';
  }

  Future<void> makeUserAuthenticated({
    required SignInDto signInDto,
    void Function(String message)? onError,
    void Function()? onSuccess,
  }) async {
    final key = _key;
    if (key == null) {
      return;
    }

    try {
      state = const AsyncValue.loading();
    } catch (_) {
      // Provider has been disposed, ignore
      return;
    }

    try {
      // Générer un token
      final token = _generateToken();

      // Récupérer les shared preferences
      final appSharedPreferences = await ref.read(
        appSharedPreferencesProvider.future,
      );

      // Mettre à jour l'état d'authentification et sauvegarder le token
      await appSharedPreferences.updateIsAuthenticated(
        isAuthenticated: true,
        token: token,
      );

      // Vérifier que le provider n'a pas été disposé
      if (key != _key || _key == null) {
        return;
      }

      // Invalider le provider pour mettre à jour l'état
      ref.invalidate(isAuthenticatedProvider);

      // Mettre à jour l'état du contrôleur
      state = const AsyncValue.data(null);

      // Appeler le callback de succès
      onSuccess?.call();
    } catch (e) {
      // Vérifier que le provider n'a pas été disposé
      if (key != _key || _key == null) {
        return;
      }

      final errorMessage = 'Erreur lors de la connexion';
      try {
        state = AsyncValue.error(e, StackTrace.current);
        onError?.call(errorMessage);
      } catch (_) {
        // Provider has been disposed, ignore
      }
    }
  }
}
