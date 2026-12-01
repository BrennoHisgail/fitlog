import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

enum ConexaoStatus { verificando, online, offline }

/// Indica se o aparelho está conectado a alguma rede.
class ConexaoCubit extends Cubit<ConexaoStatus> {
  ConexaoCubit({Connectivity? connectivity})
    : _connectivity = connectivity ?? Connectivity(),
      super(ConexaoStatus.verificando);

  final Connectivity _connectivity;
  StreamSubscription<List<ConnectivityResult>>? _sub;

  Future<void> iniciar() async {
    _sub = _connectivity.onConnectivityChanged.listen(
      _atualizar,
      onError: (_) {}, // plugin indisponível: mantém o último estado
    );
    try {
      _atualizar(await _connectivity.checkConnectivity());
    } catch (_) {
      // Sem como verificar: assume online; se não houver rede, as chamadas ao
      // servidor falham e os dados continuam pendentes no aparelho.
      if (!isClosed) emit(ConexaoStatus.online);
    }
  }

  void _atualizar(List<ConnectivityResult> resultados) {
    if (isClosed) return;
    final online = resultados.any((r) => r != ConnectivityResult.none);
    emit(online ? ConexaoStatus.online : ConexaoStatus.offline);
  }

  @override
  Future<void> close() {
    _sub?.cancel();
    return super.close();
  }
}
