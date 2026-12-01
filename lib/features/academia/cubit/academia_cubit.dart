import '../../../core/cubit/crud_cubit.dart';
import '../../../core/database/app_database.dart';
import '../data/academia_repository.dart';

export '../../../core/cubit/crud_cubit.dart';

class AcademiaCubit extends CrudCubit<AcademiaData> {
  AcademiaCubit(this._repo);

  final AcademiaRepository _repo;

  @override
  Stream<List<AcademiaData>> observarItens() => _repo.watchTodas();

  Future<bool> salvar({
    String? id,
    required String nome,
    String? endereco,
    double? latitude,
    double? longitude,
  }) {
    final nomeLimpo = nome.trim();
    if (nomeLimpo.isEmpty) {
      falhar('Informe o nome da academia.');
      return Future.value(false);
    }
    final enderecoLimpo = endereco?.trim();
    return executar(
      () => _repo.salvar(
        id: id,
        nome: nomeLimpo,
        endereco: (enderecoLimpo?.isEmpty ?? true) ? null : enderecoLimpo,
        latitude: latitude,
        longitude: longitude,
      ),
      sucesso: id == null ? 'Academia cadastrada.' : 'Academia atualizada.',
    );
  }

  Future<bool> remover(String id) =>
      executar(() => _repo.remover(id), sucesso: 'Academia removida.');

  Future<int> contarSessoes(String id) => _repo.contarSessoes(id);
}
