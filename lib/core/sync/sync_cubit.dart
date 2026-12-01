import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../database/app_database.dart';
import 'remote_gateway.dart';
import 'sync_service.dart';

enum EtapaSync { ocioso, sincronizando, erro }

class SyncState extends Equatable {
  const SyncState({
    this.etapa = EtapaSync.ocioso,
    this.pendentes = 0,
    this.ultimaSync,
    this.erro,
  });

  final EtapaSync etapa;

  /// Registros alterados no aparelho e ainda não enviados.
  final int pendentes;
  final DateTime? ultimaSync;
  final String? erro;

  SyncState copyWith({
    EtapaSync? etapa,
    int? pendentes,
    DateTime? ultimaSync,
    String? erro,
  }) => SyncState(
    etapa: etapa ?? this.etapa,
    pendentes: pendentes ?? this.pendentes,
    ultimaSync: ultimaSync ?? this.ultimaSync,
    erro: erro,
  );

  @override
  List<Object?> get props => [etapa, pendentes, ultimaSync, erro];
}

/// Estado da sincronização e quantidade de itens pendentes.
///
/// A sincronização roda ao abrir o app, quando a internet volta, quando o
/// usuário puxa a tela para atualizar e alguns segundos depois de cada
/// alteração feita com internet.
class SyncCubit extends Cubit<SyncState> {
  SyncCubit({
    required SyncService service,
    required AppDatabase database,
    required bool Function() estaOnline,
    this.espera = const Duration(seconds: 3),
  }) : _servico = service,
       _online = estaOnline,
       super(const SyncState()) {
    _sub = database.watchQuantidadePendencias().listen(_pendentesMudaram);
  }

  final SyncService _servico;
  final bool Function() _online;
  final Duration espera;
  StreamSubscription<int>? _sub;
  Timer? _agendada;

  void _pendentesMudaram(int pendentes) {
    if (isClosed) return;
    final aumentou = pendentes > state.pendentes;
    emit(state.copyWith(pendentes: pendentes, erro: state.erro));
    // Alteração nova com internet: envia logo, sem esperar o usuário.
    if (aumentou && _online()) {
      _agendada?.cancel();
      _agendada = Timer(espera, sincronizar);
    }
  }

  Future<void> sincronizar() async {
    if (isClosed || state.etapa == EtapaSync.sincronizando) return;
    if (!_servico.podeSincronizar) return; // convidado ainda sem sessão
    if (!_online()) {
      emit(state.copyWith(etapa: EtapaSync.ocioso));
      return;
    }
    emit(state.copyWith(etapa: EtapaSync.sincronizando));
    try {
      await _servico.sincronizar();
      if (isClosed) return;
      emit(state.copyWith(etapa: EtapaSync.ocioso, ultimaSync: DateTime.now()));
    } on SyncFalha catch (e) {
      if (isClosed) return;
      emit(state.copyWith(etapa: EtapaSync.erro, erro: e.mensagem));
    }
  }

  @override
  Future<void> close() {
    _agendada?.cancel();
    _sub?.cancel();
    return super.close();
  }
}
