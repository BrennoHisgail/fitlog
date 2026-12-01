import 'package:flutter/material.dart';

import '../../../core/database/app_database.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/ui/crud_view.dart';
import '../cubit/academia_cubit.dart';
import 'academia_form_page.dart';

class AcademiasTab extends StatelessWidget {
  const AcademiasTab({super.key});

  void _abrir(BuildContext context, [AcademiaData? academia]) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => AcademiaFormPage(academia: academia)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        heroTag: 'nova-academia',
        onPressed: () => _abrir(context),
        icon: const Icon(Icons.add),
        label: const Text('Nova academia'),
      ),
      body: CrudView<AcademiaCubit, AcademiaData>(
        iconeVazio: Icons.place_outlined,
        tituloVazio: 'Nenhuma academia',
        mensagemVazio:
            'Cadastre onde você treina. Ao iniciar um treino, o app sugere '
            'a academia mais próxima.',
        acaoVazio: 'Cadastrar academia',
        onAcaoVazio: () => _abrir(context),
        builder: (context, academias) => ListView.separated(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
          itemCount: academias.length,
          separatorBuilder: (_, _) => const SizedBox(height: 10),
          itemBuilder: (context, i) {
            final a = academias[i];
            final temLocal = a.latitude != null;
            return Card(
              child: ListTile(
                contentPadding: const EdgeInsets.fromLTRB(14, 8, 12, 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                leading: Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: temLocal
                        ? AppCores.laranjaSuave
                        : AppCores.cinzaClaro,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(
                    temLocal ? Icons.place : Icons.location_off_outlined,
                  ),
                ),
                title: Text(
                  a.nome,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                subtitle: Text(
                  a.endereco ??
                      (temLocal ? 'Localização salva' : 'Sem localização'),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (a.syncStatus != SyncStatus.synced)
                      const IconePendente(),
                    const Icon(Icons.chevron_right),
                  ],
                ),
                onTap: () => _abrir(context, a),
              ),
            );
          },
        ),
      ),
    );
  }
}
