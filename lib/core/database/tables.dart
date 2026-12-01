import 'package:drift/drift.dart';

/// Estado de sincronização de um registro com o Supabase.
enum SyncStatus { synced, pendingCreate, pendingUpdate, pendingDelete }

/// Colunas de controle presentes em toda tabela sincronizável (seção 4 da proposta).
mixin SyncColumns on Table {
  /// UUID gerado no próprio aparelho.
  TextColumn get id => text()();

  /// Data da última alteração; vence a mais recente em caso de conflito.
  DateTimeColumn get updatedAt => dateTime()();

  /// Exclusão lógica: o registro some das listas, mas continua no banco.
  DateTimeColumn get deletedAt => dateTime().nullable()();

  TextColumn get syncStatus => textEnum<SyncStatus>().withDefault(
    Constant(SyncStatus.pendingCreate.name),
  )();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('ExercicioData')
class Exercicios extends Table with SyncColumns {
  TextColumn get nome => text().withLength(min: 1, max: 100)();
  TextColumn get grupoMuscular => text()();
  TextColumn get equipamento => text()();

  /// Ajustes da máquina anotados pelo usuário (altura do banco, encosto...).
  TextColumn get ajustes => text().nullable()();

  /// Caminho da foto no aparelho.
  TextColumn get fotoLocal => text().nullable()();

  /// Caminho da foto no Supabase Storage (preenchido após o upload).
  TextColumn get fotoUrl => text().nullable()();
}

@DataClassName('TreinoData')
class Treinos extends Table with SyncColumns {
  TextColumn get nome => text().withLength(min: 1, max: 100)();
  TextColumn get objetivo => text().nullable()();

  /// 1 = segunda ... 7 = domingo (igual a DateTime.weekday). Nulo = sem dia fixo.
  IntColumn get diaSemana => integer().nullable()();
  BoolColumn get ativo => boolean().withDefault(const Constant(true))();
}

/// Tabela de apoio: resolve o N:N entre Treino e Exercicio.
@DataClassName('TreinoExercicioData')
class TreinoExercicios extends Table with SyncColumns {
  TextColumn get treinoId => text().references(Treinos, #id)();
  TextColumn get exercicioId => text().references(Exercicios, #id)();
  IntColumn get ordem => integer()();
  IntColumn get series => integer()();
  IntColumn get repeticoes => integer()();
}

@DataClassName('AcademiaData')
class Academias extends Table with SyncColumns {
  TextColumn get nome => text().withLength(min: 1, max: 100)();
  TextColumn get endereco => text().nullable()();
  RealColumn get latitude => real().nullable()();
  RealColumn get longitude => real().nullable()();
}

@DataClassName('SessaoTreinoData')
class SessoesTreino extends Table with SyncColumns {
  TextColumn get treinoId => text().references(Treinos, #id)();

  /// Opcional: o usuário pode treinar sem academia cadastrada.
  TextColumn get academiaId => text().nullable().references(Academias, #id)();
  DateTimeColumn get dataHora => dateTime()();

  /// Nulo enquanto a sessão está em andamento.
  DateTimeColumn get fim => dateTime().nullable()();

  /// Calculada ao finalizar; pode ser corrigida na edição.
  IntColumn get duracaoMinutos => integer().nullable()();
  TextColumn get observacoes => text().nullable()();
}

/// Tabela de apoio: cada série executada numa sessão.
@DataClassName('SerieRealizadaData')
class SeriesRealizadas extends Table with SyncColumns {
  TextColumn get sessaoId => text().references(SessoesTreino, #id)();
  TextColumn get exercicioId => text().references(Exercicios, #id)();
  IntColumn get numeroSerie => integer()();
  IntColumn get repeticoes => integer().nullable()();
  RealColumn get cargaKg => real().nullable()();
}

/// Chave-valor local, não sincronizada (ex.: data da última sincronização).
@DataClassName('ConfigData')
class Configs extends Table {
  TextColumn get chave => text()();
  TextColumn get valor => text()();

  @override
  Set<Column> get primaryKey => {chave};
}
