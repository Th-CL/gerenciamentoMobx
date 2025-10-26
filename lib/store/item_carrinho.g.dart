// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item_carrinho.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$ItemCarrinho on ItemCarrinhoBase, Store {
  late final _$valorContadorAtom =
      Atom(name: 'ItemCarrinhoBase.valorContador', context: context);

  @override
  int get valorContador {
    _$valorContadorAtom.reportRead();
    return super.valorContador;
  }

  @override
  set valorContador(int value) {
    _$valorContadorAtom.reportWrite(value, super.valorContador, () {
      super.valorContador = value;
    });
  }

  late final _$ItemCarrinhoBaseActionController =
      ActionController(name: 'ItemCarrinhoBase', context: context);

  @override
  void adicionaItem() {
    final _$actionInfo = _$ItemCarrinhoBaseActionController.startAction(
        name: 'ItemCarrinhoBase.adicionaItem');
    try {
      return super.adicionaItem();
    } finally {
      _$ItemCarrinhoBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void removerItem() {
    final _$actionInfo = _$ItemCarrinhoBaseActionController.startAction(
        name: 'ItemCarrinhoBase.removerItem');
    try {
      return super.removerItem();
    } finally {
      _$ItemCarrinhoBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
valorContador: ${valorContador}
    ''';
  }
}
