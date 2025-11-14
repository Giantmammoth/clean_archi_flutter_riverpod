import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'connection_service.g.dart';

/// Service pour gérer l'état de connexion internet
class ConnectionService {
  ConnectionService._();

  /// Vérifie si l'appareil est connecté à internet
  /// 
  /// Pour l'instant, on simule toujours une connexion.
  /// TODO: Implémenter avec connectivity_plus package
  Future<bool> checkConnection() async {
    // Simulation - toujours connecté pour l'instant
    return true;
  }

  /// Stream de l'état de connexion
  /// 
  /// Émet true quand connecté, false quand déconnecté
  Stream<bool> get connectionStream async* {
    // Simulation - émet toujours true pour l'instant
    yield true;
  }
}

@Riverpod(keepAlive: true)
ConnectionService connectionService(Ref _) {
  return ConnectionService._();
}

@riverpod
Stream<bool> connectionStatus(Ref ref) async* {
  final connectionService = ref.watch(connectionServiceProvider);
  
  // Écouter les changements de connexion
  yield* connectionService.connectionStream;
}

