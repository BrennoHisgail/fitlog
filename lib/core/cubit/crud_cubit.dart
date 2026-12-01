import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Estados de toda tela de CRUD (seção 2 da proposta).
sealed class CrudState<T> extends Equatable {
  const CrudState();

  @override
  List<Object?> get props => [];
}

/// Antes de começar a carregar.
final class CrudInicial<T> extends CrudState<T> {
  const CrudInicial();
}

final class CrudCarregando<T> extends CrudState<T> {
  const CrudCarregando();
}

final class CrudCarregado<T> extends CrudState<T> {
  const CrudCarregado(this.itens);
  final List<T> itens;

  @override
  List<Object?> get props => [itens];
}

/// Lista carregada, mas sem nenhum item.
final class CrudVazio<T> extends CrudState<T> {
  const CrudVazio();
}

final class CrudErro<T> extends CrudState<T> {
  const CrudErro(this.mensagem, {this.deAcao = false});
  final String mensagem;

  /// `true` quando o erro veio de uma gravação (mostra aviso e a lista
  /// continua na tela); `false` quando a própria lista não carregou.
  final bool deAcao;

  @override
  List<Object?> get props => [mensagem, deAcao];
}

/// Emitido depois de uma gravação bem-sucedida (criar, editar, remover).
final class CrudSucesso<T> extends CrudState<T> {
  const CrudSucesso(this.mensagem);
  final String mensagem;

  @override
  List<Object?> get props => [mensagem];
}

/// Base dos Cubits de CRUD: observa a lista no banco local (que se atualiza
/// sozinha a cada mudança, inclusive vinda da sincronização) e padroniza os
/// estados de sucesso e erro das gravações.
abstract class CrudCubit<T> extends Cubit<CrudState<T>> {
  CrudCubit() : super(CrudInicial<T>());

  StreamSubscription<List<T>>? _sub;
  List<T> _itens = const [];

  List<T> get itens => _itens;

  @protected
  Stream<List<T>> observarItens();

  void carregar() {
    emit(CrudCarregando<T>());
    _sub?.cancel();
    _sub = observarItens().listen(
      (lista) {
        _itens = lista;
        _emitirLista();
      },
      onError: (Object e) =>
          emit(CrudErro<T>('Não foi possível carregar os dados.\n$e')),
    );
  }

  /// Executa uma gravação e emite Sucesso ou Erro. Retorna se deu certo.
  @protected
  Future<bool> executar(
    Future<void> Function() acao, {
    required String sucesso,
  }) async {
    try {
      await acao();
      emit(CrudSucesso<T>(sucesso));
      _emitirLista();
      return true;
    } catch (e) {
      falhar(
        e is ArgumentError ? '${e.message}' : 'Não foi possível salvar: $e',
      );
      return false;
    }
  }

  /// Erro de validação ou de gravação: avisa sem tirar a lista da tela.
  @protected
  void falhar(String mensagem) {
    emit(CrudErro<T>(mensagem, deAcao: true));
    _emitirLista();
  }

  void _emitirLista() {
    if (isClosed) return;
    emit(_itens.isEmpty ? CrudVazio<T>() : CrudCarregado<T>(_itens));
  }

  @override
  Future<void> close() {
    _sub?.cancel();
    return super.close();
  }
}
