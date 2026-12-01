import 'package:uuid/uuid.dart';

const _uuid = Uuid();

/// UUID gerado no próprio aparelho: dá para criar registros sem internet.
String novoId() => _uuid.v4();

/// Sempre em UTC, para o horário significar a mesma coisa no celular e no
/// servidor (é ele que decide qual alteração vence num conflito).
DateTime agoraUtc() => DateTime.now().toUtc();
