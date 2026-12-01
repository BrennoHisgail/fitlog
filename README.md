# FitLog

Aplicativo de acompanhamento de treinos de musculação, **offline-first**.
Trabalho final de Desenvolvimento para Dispositivos Móveis (UniSENAI).

**Integrantes:** Brenno Hisgail Meurer, Pedro Luis Serra e Vinicius Barcellos

## O que o app faz

- **Fichas de treino**: exercícios em ordem com séries e repetições planejadas e dia da semana.
- **Treino de hoje**: o início mostra a ficha do dia com o botão *Iniciar treino*. Se houver uma sessão em andamento, mostra *Continuar treino*.
- **Registro da sessão**: um exercício por vez, com a **foto da máquina** e os **ajustes** (altura do banco, encosto...), carga e repetições de cada série, e o que você fez **na última vez** (um toque copia os valores).
- **Academia mais próxima**: ao iniciar, o GPS sugere a academia cadastrada a até 500 m.
- **Histórico** por semana, com duração, séries e volume, além de edição posterior.
- **Funciona sem internet.** Tudo é salvo no aparelho e sincronizado com o Supabase quando a conexão volta.
- **Convidado**: dá para usar sem conta. Com internet, o convidado vira um usuário anônimo e pode criar uma conta depois sem perder nada.

## Requisitos do trabalho

| Requisito | Onde |
|---|---|
| 4 CRUDs completos | Exercício, Treino (ficha), Sessão de treino, Academia (`lib/features/`) |
| Relacionamentos | Treino ⟷ Exercício (N:N via `TreinoExercicio`), Treino → Sessão, Sessão → Série, Academia → Sessão |
| Cubit | Um por CRUD (`ExercicioCubit`, `TreinoCubit`, `SessaoCubit`, `AcademiaCubit`), mais `SyncCubit`, `ConexaoCubit`, `AuthCubit`, `LoginCubit`, `RegistroSessaoCubit` |
| Estados explícitos na UI | `CrudState`: Inicial, Carregando, Carregado, Vazio, Erro e Sucesso, tratados em `CrudView` |
| Offline-first | As telas leem sempre do SQLite; as gravações ficam pendentes (`sync_status`) |
| Banco local | SQLite com Drift (`lib/core/database/`) |
| API | Supabase: Postgres + RLS, Auth e Storage (`supabase/schema.sql`) |
| Recursos nativos | Câmera/galeria (`image_picker`) e GPS (`geolocator`) |

## Tecnologias

| Camada | Pacote |
|---|---|
| Estado | `flutter_bloc` (Cubit) |
| Banco local | SQLite via `drift` |
| Backend | Supabase (`supabase_flutter`): Postgres, Auth e Storage |
| Conexão | `connectivity_plus` |
| Recursos nativos | `image_picker` (câmera/galeria) e `geolocator` (GPS) |

## Arquitetura

```
Tela (BlocBuilder / BlocListener)
  └─ Cubit (regras de negócio, estados)
       └─ Repository (lê e grava no Drift: fonte da verdade)
            └─ SyncService (envia pendências e baixa alterações do Supabase)
```

```
lib/
  core/
    cubit/        CrudCubit + estados comuns dos CRUDs
    database/     tabelas e banco Drift
    sync/         SyncService, SyncCubit, RemoteGateway (Supabase)
    conexao/      ConexaoCubit (online/offline)
    localizacao/  GPS
    fotos/        câmera e galeria
    theme/        cores e tema
    ui/           CrudView, formatação
  features/
    auth/         boas-vindas, login, convidado
    academia/     CRUD de academias
    exercicio/    CRUD de exercícios, foto, catálogo inicial
    treino/       CRUD de fichas
    sessao/       sessão em andamento, histórico, treino de hoje
    home/         abas
supabase/
  schema.sql      tabelas, RLS, trigger de conflito e bucket de fotos
```

### Sincronização
1. Toda alteração vai primeiro para o SQLite, com `sync_status` pendente.
2. Com internet (ao abrir, ao reconectar, após alterações ou ao puxar a tela), as pendências são enviadas por *upsert*, pais antes dos filhos.
3. As fotos sobem ao Storage depois dos dados.
4. Depois, baixa só o que mudou no servidor (`server_updated_at`).
5. Conflito: vence o `updated_at` mais recente, garantido no servidor por um trigger.

## Como rodar

### 1. Supabase
1. Crie um projeto em [supabase.com](https://supabase.com).
2. Em **SQL Editor**, rode o conteúdo de [supabase/schema.sql](supabase/schema.sql).
3. Em **Authentication > Sign In / Providers**:
   - ative **Allow anonymous sign-ins**;
   - em **Email**, desative **Confirm email**.
4. Em **Project Settings > API Keys**, copie a **URL** e a **publishable key**.

### 2. App
```bash
cp env.example.json env.json   # e preencha com a URL e a chave
flutter pub get
dart run build_runner build     # gera o código do Drift
flutter run --dart-define-from-file=env.json
```

### Testes
```bash
flutter test
```
48 testes: banco, sincronização (com um servidor falso), Cubits, repositórios e um teste de fluxo completo que navega pelo app.
