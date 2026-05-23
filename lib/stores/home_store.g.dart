// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$HomeStore on _HomeStore, Store {
  late final _$abaNavegacaoAtualAtom = Atom(
    name: '_HomeStore.abaNavegacaoAtual',
    context: context,
  );

  @override
  int get abaNavegacaoAtual {
    _$abaNavegacaoAtualAtom.reportRead();
    return super.abaNavegacaoAtual;
  }

  @override
  set abaNavegacaoAtual(int value) {
    _$abaNavegacaoAtualAtom.reportWrite(value, super.abaNavegacaoAtual, () {
      super.abaNavegacaoAtual = value;
    });
  }

  late final _$abaTabAtualAtom = Atom(
    name: '_HomeStore.abaTabAtual',
    context: context,
  );

  @override
  int get abaTabAtual {
    _$abaTabAtualAtom.reportRead();
    return super.abaTabAtual;
  }

  @override
  set abaTabAtual(int value) {
    _$abaTabAtualAtom.reportWrite(value, super.abaTabAtual, () {
      super.abaTabAtual = value;
    });
  }

  late final _$musicaAtualAtom = Atom(
    name: '_HomeStore.musicaAtual',
    context: context,
  );

  @override
  Map<String, String> get musicaAtual {
    _$musicaAtualAtom.reportRead();
    return super.musicaAtual;
  }

  @override
  set musicaAtual(Map<String, String> value) {
    _$musicaAtualAtom.reportWrite(value, super.musicaAtual, () {
      super.musicaAtual = value;
    });
  }

  late final _$tocandoAtom = Atom(name: '_HomeStore.tocando', context: context);

  @override
  bool get tocando {
    _$tocandoAtom.reportRead();
    return super.tocando;
  }

  @override
  set tocando(bool value) {
    _$tocandoAtom.reportWrite(value, super.tocando, () {
      super.tocando = value;
    });
  }

  late final _$tocadosRecentementeAtom = Atom(
    name: '_HomeStore.tocadosRecentemente',
    context: context,
  );

  @override
  ObservableList<Map<String, String>> get tocadosRecentemente {
    _$tocadosRecentementeAtom.reportRead();
    return super.tocadosRecentemente;
  }

  @override
  set tocadosRecentemente(ObservableList<Map<String, String>> value) {
    _$tocadosRecentementeAtom.reportWrite(value, super.tocadosRecentemente, () {
      super.tocadosRecentemente = value;
    });
  }

  late final _$suasPlaylistsAtom = Atom(
    name: '_HomeStore.suasPlaylists',
    context: context,
  );

  @override
  ObservableList<Map<String, String>> get suasPlaylists {
    _$suasPlaylistsAtom.reportRead();
    return super.suasPlaylists;
  }

  @override
  set suasPlaylists(ObservableList<Map<String, String>> value) {
    _$suasPlaylistsAtom.reportWrite(value, super.suasPlaylists, () {
      super.suasPlaylists = value;
    });
  }

  late final _$mudarAbaNavegacaoAsyncAction = AsyncAction(
    '_HomeStore.mudarAbaNavegacao',
    context: context,
  );

  @override
  Future<void> mudarAbaNavegacao(int novaAba) {
    return _$mudarAbaNavegacaoAsyncAction.run(
      () => super.mudarAbaNavegacao(novaAba),
    );
  }

  late final _$mudarAbaTabAsyncAction = AsyncAction(
    '_HomeStore.mudarAbaTab',
    context: context,
  );

  @override
  Future<void> mudarAbaTab(int novaAba) {
    return _$mudarAbaTabAsyncAction.run(() => super.mudarAbaTab(novaAba));
  }

  late final _$carregarPreferenciasAsyncAction = AsyncAction(
    '_HomeStore.carregarPreferencias',
    context: context,
  );

  @override
  Future<void> carregarPreferencias() {
    return _$carregarPreferenciasAsyncAction.run(
      () => super.carregarPreferencias(),
    );
  }

  late final _$_HomeStoreActionController = ActionController(
    name: '_HomeStore',
    context: context,
  );

  @override
  void tocarMusica(Map<String, String> musica) {
    final _$actionInfo = _$_HomeStoreActionController.startAction(
      name: '_HomeStore.tocarMusica',
    );
    try {
      return super.tocarMusica(musica);
    } finally {
      _$_HomeStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void alternarTocando() {
    final _$actionInfo = _$_HomeStoreActionController.startAction(
      name: '_HomeStore.alternarTocando',
    );
    try {
      return super.alternarTocando();
    } finally {
      _$_HomeStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
abaNavegacaoAtual: ${abaNavegacaoAtual},
abaTabAtual: ${abaTabAtual},
musicaAtual: ${musicaAtual},
tocando: ${tocando},
tocadosRecentemente: ${tocadosRecentemente},
suasPlaylists: ${suasPlaylists}
    ''';
  }
}
