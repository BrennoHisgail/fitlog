import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/database/app_database.dart';
import '../../../core/fotos/foto_service.dart';
import '../../../core/sync/sync_utils.dart';
import '../../../core/theme/app_theme.dart';
import '../cubit/exercicio_cubit.dart';
import '../data/catalogo.dart';
import 'foto_exercicio.dart';

/// Cadastro e edição de exercício, com a foto da máquina e os ajustes.
class ExercicioFormPage extends StatefulWidget {
  const ExercicioFormPage({super.key, this.exercicio});

  final ExercicioData? exercicio;

  @override
  State<ExercicioFormPage> createState() => _ExercicioFormPageState();
}

class _ExercicioFormPageState extends State<ExercicioFormPage> {
  late final _nome = TextEditingController(text: widget.exercicio?.nome);
  late final _ajustes = TextEditingController(text: widget.exercicio?.ajustes);
  late String? _grupo = widget.exercicio?.grupoMuscular;
  late String? _equipamento = widget.exercicio?.equipamento;

  /// Foto escolhida agora (ainda não salva).
  String? _fotoNova;
  bool _salvando = false;

  bool get _editando => widget.exercicio != null;

  @override
  void dispose() {
    _nome.dispose();
    _ajustes.dispose();
    super.dispose();
  }

  Future<void> _escolherFoto(OrigemFoto origem) async {
    try {
      final caminho = await context.read<FotoService>().obter(
        origem,
        nomeBase: widget.exercicio?.id ?? novoId(),
      );
      if (caminho != null && mounted) setState(() => _fotoNova = caminho);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString().replaceFirst('Exception: ', '')),
          backgroundColor: AppCores.erro,
        ),
      );
    }
  }

  Future<void> _salvar() async {
    setState(() => _salvando = true);
    final ok = await context.read<ExercicioCubit>().salvar(
      id: widget.exercicio?.id,
      nome: _nome.text,
      grupoMuscular: _grupo,
      equipamento: _equipamento,
      ajustes: _ajustes.text,
      fotoLocal: _fotoNova,
    );
    if (!mounted) return;
    setState(() => _salvando = false);
    if (ok) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_editando ? 'Editar exercício' : 'Novo exercício'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          FotoExercicio(
            fotoLocal: _fotoNova ?? widget.exercicio?.fotoLocal,
            fotoUrl: _fotoNova == null ? widget.exercicio?.fotoUrl : null,
            altura: 220,
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(48),
                    textStyle: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                    ),
                    backgroundColor: AppCores.texto,
                  ),
                  onPressed: () => _escolherFoto(OrigemFoto.camera),
                  icon: const Icon(Icons.photo_camera_outlined),
                  label: const Text('Fotografar máquina'),
                ),
              ),
              const SizedBox(width: 8),
              IconButton.filledTonal(
                tooltip: 'Escolher da galeria',
                style: IconButton.styleFrom(
                  backgroundColor: Colors.white,
                  minimumSize: const Size(48, 48),
                ),
                onPressed: () => _escolherFoto(OrigemFoto.galeria),
                icon: const Icon(Icons.photo_library_outlined),
              ),
            ],
          ),
          const SizedBox(height: 20),
          TextField(
            controller: _nome,
            textCapitalization: TextCapitalization.sentences,
            decoration: const InputDecoration(labelText: 'Nome *'),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            initialValue: _grupo,
            decoration: const InputDecoration(labelText: 'Grupo muscular *'),
            items: [
              for (final g in {...gruposMusculares, ?_grupo})
                DropdownMenuItem(value: g, child: Text(g)),
            ],
            onChanged: (v) => setState(() => _grupo = v),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            initialValue: _equipamento,
            decoration: const InputDecoration(labelText: 'Equipamento *'),
            items: [
              for (final e in {...equipamentos, ?_equipamento})
                DropdownMenuItem(value: e, child: Text(e)),
            ],
            onChanged: (v) => setState(() => _equipamento = v),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _ajustes,
            minLines: 3,
            maxLines: 6,
            textCapitalization: TextCapitalization.sentences,
            decoration: const InputDecoration(
              labelText: 'Ajustes da máquina',
              hintText: 'Ex.: banco no 3º furo, encosto na posição 2',
              alignLabelWithHint: true,
            ),
          ),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: _salvando ? null : _salvar,
            child: const Text('Salvar'),
          ),
        ],
      ),
    );
  }
}
