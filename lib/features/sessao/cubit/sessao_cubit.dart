import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/cubit/crud_cubit.dart';
import '../../treino/data/treino_repository.dart';
import '../data/sessao_repository.dart';

export '../../../core/cubit/crud_cubit.dart';

/// Histórico de sessões (CRUD) e início de novas sessões.
class SessaoCubit extends CrudCubit<SessaoResumo> {
  SessaoCubit(this._repo);

  final SessaoRepository _repo;

  @override
  Stream<List<SessaoResumo>> observarItens() => _repo.watchHistorico();

  /// Cria a sessão e devolve o id (ou `null` se falhou).
  Future<String?> iniciar(Ficha ficha, {String? academiaId}) async {
    if (ficha.itens.isEmpty) {
      falhar('Esta ficha não tem exercícios.');
      return null;
    }
    try {
      return await _repo.iniciar(ficha, academiaId: academiaId);
    } catch (e) {
      falhar('Não foi possível iniciar o treino: $e');
      return null;
    }
  }

  Future<bool> atualizar(
    String id, {
    required String? academiaId,
    required int? duracaoMinutos,
    required String? observacoes,
  }) {
    if (duracaoMinutos != null &&
        (duracaoMinutos < 1 || duracaoMinutos > 600)) {
      falhar('Duração entre 1 e 600 minutos.');
      return Future.value(false);
    }
    final obs = observacoes?.trim();
    return executar(
      () => _repo.atualizar(
        id,
        academiaId: academiaId,
        duracaoMinutos: duracaoMinutos,
        observacoes: (obs?.isEmpty ?? true) ? null : obs,
      ),
      sucesso: 'Sessão atualizada.',
    );
  }

  Future<bool> remover(String id) =>
      executar(() => _repo.remover(id), sucesso: 'Sessão removida.');
}

/// Sessão em andamento (ou nenhuma): alimenta o card "Continuar treino".
class SessaoAtivaCubit extends Cubit<SessaoAtiva?> {
  SessaoAtivaCubit(SessaoRepository repo) : super(null) {
    _sub = repo.watchEmAndamento().listen(emit);
  }

  late final StreamSubscription<SessaoAtiva?> _sub;

  @override
  Future<void> close() {
    _sub.cancel();
    return super.close();
  }
}
