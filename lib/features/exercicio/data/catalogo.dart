import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/sync/sync_utils.dart';

const gruposMusculares = [
  'Peito',
  'Costas',
  'Ombros',
  'Bíceps',
  'Tríceps',
  'Pernas',
  'Glúteos',
  'Panturrilha',
  'Abdômen',
  'Antebraço',
  'Corpo inteiro',
];

const equipamentos = [
  'Barra',
  'Halteres',
  'Máquina',
  'Polia',
  'Peso corporal',
  'Kettlebell',
  'Elástico',
  'Outro',
];

/// Catálogo criado na primeira abertura: só nome, grupo e equipamento.
/// O app não ensina execução; o usuário edita, apaga ou adiciona à vontade.
const _catalogoInicial = [
  ('Supino reto', 'Peito', 'Barra'),
  ('Supino inclinado', 'Peito', 'Halteres'),
  ('Crucifixo', 'Peito', 'Máquina'),
  ('Puxada frontal', 'Costas', 'Máquina'),
  ('Remada baixa', 'Costas', 'Polia'),
  ('Remada curvada', 'Costas', 'Barra'),
  ('Barra fixa', 'Costas', 'Peso corporal'),
  ('Desenvolvimento', 'Ombros', 'Halteres'),
  ('Elevação lateral', 'Ombros', 'Halteres'),
  ('Rosca direta', 'Bíceps', 'Barra'),
  ('Rosca martelo', 'Bíceps', 'Halteres'),
  ('Tríceps na polia', 'Tríceps', 'Polia'),
  ('Tríceps francês', 'Tríceps', 'Halteres'),
  ('Agachamento livre', 'Pernas', 'Barra'),
  ('Leg press 45°', 'Pernas', 'Máquina'),
  ('Cadeira extensora', 'Pernas', 'Máquina'),
  ('Mesa flexora', 'Pernas', 'Máquina'),
  ('Elevação pélvica', 'Glúteos', 'Barra'),
  ('Panturrilha em pé', 'Panturrilha', 'Máquina'),
  ('Abdominal supra', 'Abdômen', 'Peso corporal'),
];

/// Cria o catálogo inicial se o usuário nunca teve nenhum exercício
/// (contando os removidos, para não recriar o que ele apagou).
Future<bool> criarCatalogoInicialSeVazio(AppDatabase db) async {
  final total = db.exercicios.id.count();
  final existentes =
      (await (db.selectOnly(
        db.exercicios,
      )..addColumns([total])).getSingle()).read(total) ??
      0;
  if (existentes > 0) return false;
  final agora = agoraUtc();
  await db.batch((b) {
    b.insertAll(db.exercicios, [
      for (final (nome, grupo, equipamento) in _catalogoInicial)
        ExerciciosCompanion.insert(
          id: novoId(),
          updatedAt: agora,
          nome: nome,
          grupoMuscular: grupo,
          equipamento: equipamento,
        ),
    ]);
  });
  return true;
}
