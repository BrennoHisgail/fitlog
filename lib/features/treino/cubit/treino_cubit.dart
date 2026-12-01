import '../../../core/cubit/crud_cubit.dart';
import '../data/treino_repository.dart';

export '../../../core/cubit/crud_cubit.dart';

class TreinoCubit extends CrudCubit<Ficha> {
  TreinoCubit(this._repo);

  final TreinoRepository _repo;

  @override
  Stream<List<Ficha>> observarItens() => _repo.watchFichas();

  Ficha? porId(String id) {
    for (final f in itens) {
      if (f.treino.id == id) return f;
    }
    return null;
  }

  /// Ficha ativa marcada para o dia de hoje (1 = segunda ... 7 = domingo).
  Ficha? fichaDoDia(int diaSemana) {
    for (final f in itens) {
      if (f.treino.ativo &&
          f.treino.diaSemana == diaSemana &&
          f.itens.isNotEmpty) {
        return f;
      }
    }
    return null;
  }

  Future<bool> salvar({
    String? id,
    required String nome,
    String? objetivo,
    int? diaSemana,
    required bool ativo,
    required List<ItemEdicao> itens,
  }) {
    final nomeLimpo = nome.trim();
    if (nomeLimpo.isEmpty) {
      falhar('Informe o nome da ficha.');
      return Future.value(false);
    }
    if (itens.isEmpty) {
      falhar('Adicione pelo menos um exercício.');
      return Future.value(false);
    }
    if (itens.any(
      (i) =>
          i.series < 1 ||
          i.series > 20 ||
          i.repeticoes < 1 ||
          i.repeticoes > 100,
    )) {
      falhar('Séries de 1 a 20 e repetições de 1 a 100.');
      return Future.value(false);
    }
    final objetivoLimpo = objetivo?.trim();
    return executar(
      () => _repo.salvar(
        id: id,
        nome: nomeLimpo,
        objetivo: (objetivoLimpo?.isEmpty ?? true) ? null : objetivoLimpo,
        diaSemana: diaSemana,
        ativo: ativo,
        itens: itens,
      ),
      sucesso: id == null ? 'Ficha criada.' : 'Ficha atualizada.',
    );
  }

  Future<bool> remover(String id) =>
      executar(() => _repo.remover(id), sucesso: 'Ficha removida.');

  Future<int> contarSessoes(String id) => _repo.contarSessoes(id);
}
