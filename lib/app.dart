import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/conexao/conexao_cubit.dart';
import 'core/database/app_database.dart';
import 'core/fotos/foto_service.dart';
import 'core/localizacao/busca_academias_service.dart';
import 'core/localizacao/localizacao_service.dart';
import 'core/sync/remote_gateway.dart';
import 'core/sync/sync_cubit.dart';
import 'core/sync/sync_service.dart';
import 'core/theme/app_theme.dart';
import 'features/academia/cubit/academia_cubit.dart';
import 'features/academia/data/academia_repository.dart';
import 'features/auth/cubit/auth_cubit.dart';
import 'features/exercicio/cubit/exercicio_cubit.dart';
import 'features/exercicio/data/catalogo.dart';
import 'features/exercicio/data/exercicio_repository.dart';
import 'features/sessao/cubit/sessao_cubit.dart';
import 'features/sessao/data/sessao_repository.dart';
import 'features/treino/cubit/treino_cubit.dart';
import 'features/treino/data/treino_repository.dart';
import 'features/auth/data/auth_repository.dart';
import 'features/auth/ui/boas_vindas_page.dart';
import 'features/home/ui/home_page.dart';

class FitLogApp extends StatelessWidget {
  const FitLogApp({
    super.key,
    required this.database,
    required this.authRepository,
    required this.remoteGateway,
    this.localizacao,
    this.fotos,
    this.buscaAcademias,
  });

  /// Recursos nativos; os testes passam versões falsas.
  final LocalizacaoService? localizacao;
  final FotoService? fotos;
  final BuscaAcademiasService? buscaAcademias;

  final AppDatabase database;
  final AuthRepository authRepository;
  final RemoteGateway remoteGateway;

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider.value(value: database),
        RepositoryProvider.value(value: authRepository),
        RepositoryProvider<LocalizacaoService>(
          create: (_) => localizacao ?? GeolocatorLocalizacaoService(),
        ),
        RepositoryProvider<BuscaAcademiasService>(
          create: (_) => buscaAcademias ?? OpenStreetMapBuscaAcademias(),
        ),
        RepositoryProvider.value(value: remoteGateway),
        RepositoryProvider<FotoService>(
          create: (_) => fotos ?? ImagePickerFotoService(),
        ),
        RepositoryProvider(create: (_) => AcademiaRepository(database)),
        RepositoryProvider(create: (_) => ExercicioRepository(database)),
        RepositoryProvider(create: (_) => TreinoRepository(database)),
        RepositoryProvider(create: (_) => SessaoRepository(database)),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => ConexaoCubit()..iniciar()),
          BlocProvider(
            create: (_) =>
                AuthCubit(repository: authRepository, database: database)
                  ..iniciar(),
          ),
          BlocProvider(
            create: (context) => SyncCubit(
              service: SyncService(database: database, remote: remoteGateway),
              database: database,
              estaOnline: () =>
                  context.read<ConexaoCubit>().state == ConexaoStatus.online,
            ),
          ),
          BlocProvider(
            create: (context) =>
                AcademiaCubit(context.read<AcademiaRepository>())..carregar(),
          ),
          BlocProvider(
            create: (context) =>
                ExercicioCubit(context.read<ExercicioRepository>())..carregar(),
          ),
          BlocProvider(
            create: (context) =>
                TreinoCubit(context.read<TreinoRepository>())..carregar(),
          ),
          BlocProvider(
            create: (context) =>
                SessaoCubit(context.read<SessaoRepository>())..carregar(),
          ),
          BlocProvider(
            create: (context) =>
                SessaoAtivaCubit(context.read<SessaoRepository>()),
          ),
        ],
        child: MaterialApp(
          title: 'FitLog',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.claro,
          home: MultiBlocListener(
            listeners: [
              // Internet voltou: o convidado local ganha um usuário anônimo
              // no Supabase e tudo o que estava pendente é enviado.
              BlocListener<ConexaoCubit, ConexaoStatus>(
                listener: (context, status) {
                  if (status == ConexaoStatus.online) {
                    context.read<AuthCubit>().vincularConvidado();
                    context.read<SyncCubit>().sincronizar();
                  }
                },
              ),
              // Primeira sincronização de uma conta vazia: cria o catálogo
              // inicial de exercícios (quem já tem exercícios não ganha).
              BlocListener<SyncCubit, SyncState>(
                listenWhen: (antes, depois) =>
                    depois.ultimaSync != null &&
                    depois.ultimaSync != antes.ultimaSync,
                listener: (context, _) => criarCatalogoInicialSeVazio(database),
              ),
              // App aberto, login feito ou conta criada: sincroniza.
              BlocListener<AuthCubit, AuthState>(
                listenWhen: (antes, depois) => depois is AuthAtivo,
                listener: (context, _) =>
                    context.read<SyncCubit>().sincronizar(),
              ),
            ],
            child: BlocBuilder<AuthCubit, AuthState>(
              builder: (context, state) => switch (state) {
                AuthVerificando() => const Scaffold(
                  body: Center(child: CircularProgressIndicator()),
                ),
                AuthSemSessao() => const BoasVindasPage(),
                AuthAtivo() => const HomePage(),
              },
            ),
          ),
        ),
      ),
    );
  }
}
