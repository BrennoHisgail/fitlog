import '../../../core/cubit/crud_cubit.dart';
import '../../../core/database/app_database.dart';
import '../data/exercicio_repository.dart';

export '../../../core/cubit/crud_cubit.dart';

class ExercicioCubit extends CrudCubit<ExercicioData> {
  ExercicioCubit(this._repo);

  final ExercicioRepository _repo;

  @override
  Stream<List<ExercicioData>> observarItens() => _repo.watchTodos();

  ExercicioData? porId(String id) {
    for (final e in itens) {
      if (e.id == id) return e;
    }
    return null;
  }

  Future<bool> salvar({
    String? id,
    required String nome,
    required String? grupoMuscular,
    required String? equipamento,
    String? ajustes,
    String? fotoLocal,
  }) {
    final nomeLimpo = nome.trim();
    if (nomeLimpo.isEmpty) {
      falhar('Informe o nome do exercício.');
      return Future.value(false);
    }
    if (grupoMuscular == null || equipamento == null) {
      falhar('Escolha o grupo muscular e o equipamento.');
      return Future.value(false);
    }
    final ajustesLimpos = ajustes?.trim();
    return executar(
      () => _repo.salvar(
        id: id,
        nome: nomeLimpo,
        grupoMuscular: grupoMuscular,
        equipamento: equipamento,
        ajustes: (ajustesLimpos?.isEmpty ?? true) ? null : ajustesLimpos,
        fotoLocal: fotoLocal,
      ),
      sucesso: id == null ? 'Exercício cadastrado.' : 'Exercício atualizado.',
    );
  }

  Future<bool> remover(String id) =>
      executar(() => _repo.remover(id), sucesso: 'Exercício removido.');

  Future<({int fichas, int sessoes})> contarUsos(String id) =>
      _repo.contarUsos(id);

  Stream<List<RegistroCarga>> evolucao(String id) => _repo.watchEvolucao(id);
}
