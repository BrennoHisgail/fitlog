import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'app.dart';
import 'core/config/env.dart';
import 'core/database/app_database.dart';
import 'core/sync/remote_gateway.dart';
import 'features/auth/data/auth_repository.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // App de academia: usado sempre com o celular em pé.
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  if (Env.supabaseConfigurado) {
    // Não faz chamada de rede: só configura o cliente e restaura a sessão salva.
    await Supabase.initialize(
      url: Env.supabaseUrl,
      publishableKey: Env.supabasePublishableKey,
    );
  } else {
    debugPrint(
      'Supabase não configurado: rode com --dart-define-from-file=env.json',
    );
  }

  runApp(
    FitLogApp(
      database: AppDatabase(),
      authRepository: SupabaseAuthRepository(
        disponivel: Env.supabaseConfigurado,
      ),
      remoteGateway: SupabaseRemoteGateway(disponivel: Env.supabaseConfigurado),
    ),
  );
}
