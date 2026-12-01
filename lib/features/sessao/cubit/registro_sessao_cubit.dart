import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/sessao_repository.dart';

sealed class RegistroState extends Equatable {
  const RegistroState();

  @override
  List<Object?> get props => [];
}

class RegistroCarregando extends RegistroState {
  const RegistroCarregando();
}

class RegistroAtivo extends RegistroState {
  const RegistroAtivo(this.detalhe, {this.aviso});

  final SessaoDetalhe detalhe;

  /// Mensagem passageira (erro ao salvar uma série, por exemplo).
  final String? aviso;

  @override
  List<Object?> get props => [detalhe, aviso];
}

/// Sessão encerrada nesta tela (finalizada ou descartada).
class RegistroEncerrado extends RegistroState {
  const RegistroEncerrado({required this.descartada});
  final bool descartada;

  @override
  List<Object?> get props => [descartada];
}

class RegistroErro extends RegistroState {
  const RegistroErro(this.mensagem);
  final String mensagem;

  @override
  List<Object?> get props => [mensagem];
}

/// Tela de registro: séries de uma sessão (em andamento ou já finalizada).
class RegistroSessaoCubit extends Cubit<RegistroState> {
  RegistroSessaoCubit(this._repo, this.sessaoId)
    : super(const RegistroCarregando()) {
    _sub = _repo.watchDetalhe(sessaoId).listen(
      (d) {
        if (state is RegistroEncerrado) return;
        emit(
          d == null
              ? const RegistroErro('Sessão não encontrada.')
              : RegistroAtivo(d),
        );
      },
      onError: (Object e) =>
          emit(RegistroErro('Não foi possível carregar a sessão.\n$e')),
    );
  }

  final SessaoRepository _repo;
  final String sessaoId;
  late final StreamSubscription<SessaoDetalhe?> _sub;

  Future<void> _tentar(Future<void> Function() acao) async {
    try {
      await acao();
    } catch (e) {
      final atual = state;
      if (atual is RegistroAtivo) {
        emit(
          RegistroAtivo(atual.detalhe, aviso: 'Não foi possível salvar: $e'),
        );
      }
    }
  }

  /// Conclui a série. Sem repetições não dá para concluir.
  Future<bool> concluirSerie(String serieId, double? cargaKg, int? reps) async {
    final atual = state;
    if (reps == null || reps < 1 || reps > 200) {
      if (atual is RegistroAtivo) {
        emit(RegistroAtivo(atual.detalhe, aviso: 'Informe as repetições.'));
      }
      return false;
    }
    if (cargaKg != null && (cargaKg < 0 || cargaKg > 1000)) {
      if (atual is RegistroAtivo) {
        emit(RegistroAtivo(atual.detalhe, aviso: 'Carga inválida.'));
      }
      return false;
    }
    await _tentar(
      () => _repo.registrarSerie(serieId, cargaKg: cargaKg, repeticoes: reps),
    );
    return true;
  }

  Future<void> desmarcarSerie(String serieId, double? cargaKg) => _tentar(
    () => _repo.registrarSerie(serieId, cargaKg: cargaKg, repeticoes: null),
  );

  Future<void> adicionarSerie(String exercicioId) =>
      _tentar(() => _repo.adicionarSerie(sessaoId, exercicioId));

  Future<void> finalizar() async {
    await _repo.finalizar(sessaoId);
    emit(const RegistroEncerrado(descartada: false));
  }

  Future<void> descartar() async {
    await _repo.remover(sessaoId);
    emit(const RegistroEncerrado(descartada: true));
  }

  @override
  Future<void> close() {
    _sub.cancel();
    return super.close();
  }
}
