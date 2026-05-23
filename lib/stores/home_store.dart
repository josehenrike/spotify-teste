import 'package:mobx/mobx.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'home_store.g.dart';

class HomeStore = _HomeStore with _$HomeStore;

abstract class _HomeStore with Store {
  static const String _chaveAbaNav = 'aba_navegacao';
  static const String _chaveAbaTab = 'aba_tab';

  @observable
  int abaNavegacaoAtual = 0;

  @observable
  int abaTabAtual = 0;

  @observable
  Map<String, String> musicaAtual = {
    'titulo': 'Dream Apprentice',
    'artista': 'Jessita Reyes',
    'cor': 'verde',
    'imagem': 'https://images.unsplash.com/photo-1493225457124-a3eb161ffa5f?w=400',
  };

  @observable
  bool tocando = false;

  @observable
  int segundosDecorridos = 0;

  @observable
  ObservableList<Map<String, String>> tocadosRecentemente = ObservableList.of([
    {
      'titulo': 'Flute Music',
      'artista': 'Karunesh',
      'cor': 'verde',
      'imagem': 'https://images.unsplash.com/photo-1519892300165-cb5542fb47c7?w=400',
    },
    {
      'titulo': 'Deephouse',
      'artista': 'Various Artists',
      'cor': 'azul',
      'imagem': 'https://images.unsplash.com/photo-1470225620780-dba8ba36b745?w=400',
    },
    {
      'titulo': 'Your Love Is An Echo EP',
      'artista': 'Roo Panes',
      'cor': 'roxo',
      'imagem': 'https://images.unsplash.com/photo-1511671782779-c97d3d27a1d4?w=400',
    },
    {
      'titulo': 'Gratitude',
      'artista': 'Brandon Lake',
      'cor': 'laranja',
      'imagem': 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=400',
    },
    {
      'titulo': 'Pop (English)',
      'artista': 'Various Artists',
      'cor': 'rosa',
      'imagem': 'https://images.unsplash.com/photo-1524368535928-5b5e00ddc76b?w=400',
    },
  ]);

  @observable
  ObservableList<Map<String, String>> suasPlaylists = ObservableList.of([
    {
      'titulo': 'Deephouse',
      'artista': 'Various Artists',
      'cor': 'azul',
      'imagem': 'https://images.unsplash.com/photo-1470225620780-dba8ba36b745?w=400',
    },
    {
      'titulo': 'Flute Music',
      'artista': 'Karunesh',
      'cor': 'verde',
      'imagem': 'https://images.unsplash.com/photo-1519892300165-cb5542fb47c7?w=400',
    },
    {
      'titulo': 'Tum Ho Toh',
      'artista': 'Arijit Singh',
      'cor': 'vermelho',
      'imagem': 'https://images.unsplash.com/photo-1501612780327-45045538702b?w=400',
    },
    {
      'titulo': 'Karunesh',
      'artista': 'World Music',
      'cor': 'amarelo',
      'imagem': 'https://images.unsplash.com/photo-1493225457124-a3eb161ffa5f?w=400',
    },
    {
      'titulo': 'Native Nocturnes',
      'artista': 'Cusco',
      'cor': 'cinza',
      'imagem': 'https://images.unsplash.com/photo-1508700115892-45ecd05ae2ad?w=400',
    },
  ]);

  @action
  void tocarMusica(Map<String, String> musica) {
    musicaAtual = musica;
    tocando = true;
    segundosDecorridos = 0;
  }

  @action
  void alternarTocando() {
    tocando = !tocando;
  }

  @action
  void incrementarSegundos() {
    segundosDecorridos++;
  }

  @action
  void resetarSegundos() {
    segundosDecorridos = 0;
  }

  @action
  Future<void> mudarAbaNavegacao(int novaAba) async {
    abaNavegacaoAtual = novaAba;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_chaveAbaNav, novaAba);
  }

  @action
  Future<void> mudarAbaTab(int novaAba) async {
    abaTabAtual = novaAba;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_chaveAbaTab, novaAba);
  }

  @action
  Future<void> carregarPreferencias() async {
    final prefs = await SharedPreferences.getInstance();
    abaNavegacaoAtual = prefs.getInt(_chaveAbaNav) ?? 0;
    abaTabAtual = prefs.getInt(_chaveAbaTab) ?? 0;
  }
}
