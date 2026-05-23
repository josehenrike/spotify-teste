import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import '../stores/home_store.dart';
import '../widgets/widgets.dart';
import 'tela_player.dart';

class TelaBusca extends StatefulWidget {
  const TelaBusca({super.key});

  @override
  State<TelaBusca> createState() => _TelaBuscaState();
}

class _TelaBuscaState extends State<TelaBusca> {
  final _controlador = TextEditingController();
  String _busca = '';

  final List<Map<String, dynamic>> _categorias = [
    {'titulo': 'Podcasts', 'cor': Color(0xFF8D67AB)},
    {'titulo': 'Ao vivo', 'cor': Color(0xFFBA5D07)},
    {'titulo': 'Feito para voce', 'cor': Color(0xFF1F3264)},
    {'titulo': 'Novo lançamento', 'cor': Color(0xFF148A08)},
    {'titulo': 'Pop', 'cor': Color(0xFFBC5900)},
    {'titulo': 'Hip-Hop', 'cor': Color(0xFF7D4B00)},
    {'titulo': 'Musica eletronica', 'cor': Color(0xFF0D73EC)},
    {'titulo': 'Latin', 'cor': Color(0xFFC10B4F)},
    {'titulo': 'Rock', 'cor': Color(0xFFE8115B)},
    {'titulo': 'Indie', 'cor': Color(0xFF27856A)},
    {'titulo': 'Funk & Soul', 'cor': Color(0xFFE91429)},
    {'titulo': 'R&B', 'cor': Color(0xFF8C1932)},
  ];

  @override
  void dispose() {
    _controlador.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 16, 16, 12),
              child: Text(
                'Buscar',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: TextField(
                controller: _controlador,
                style: const TextStyle(color: Colors.black, fontSize: 15),
                onChanged: (v) => setState(() => _busca = v),
                decoration: InputDecoration(
                  hintText: 'O que voce quer ouvir?',
                  hintStyle: const TextStyle(color: Colors.black54),
                  prefixIcon: const Icon(Icons.search, color: Colors.black54),
                  suffixIcon: _busca.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.close, color: Colors.black54),
                          onPressed: () {
                            _controlador.clear();
                            setState(() => _busca = '');
                          },
                        )
                      : null,
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(vertical: 0),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(6),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 24),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'Explorar tudo',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 12),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                    childAspectRatio: 1.7,
                  ),
                  itemCount: _categorias.length,
                  itemBuilder: (context, index) {
                    final cat = _categorias[index];
                    return ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Container(
                        color: cat['cor'] as Color,
                        padding: const EdgeInsets.all(12),
                        child: Text(
                          cat['titulo'] as String,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TelaBiblioteca extends StatelessWidget {
  final HomeStore store;

  const TelaBiblioteca({super.key, required this.store});

  Color _obterCor(String nomeCor) {
    switch (nomeCor) {
      case 'azul':
        return Colors.blue.shade700;
      case 'verde':
        return Colors.green.shade700;
      case 'vermelho':
        return Colors.red.shade700;
      case 'roxo':
        return Colors.purple.shade700;
      case 'laranja':
        return Colors.orange.shade700;
      case 'rosa':
        return Colors.pink.shade700;
      case 'amarelo':
        return Colors.amber.shade700;
      default:
        return Colors.grey.shade700;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text(
          'Sua Biblioteca',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
      ),
      body: Observer(
        builder: (_) {
          final playlists = store.suasPlaylists;
          return ListView.builder(
            padding: const EdgeInsets.symmetric(vertical: 8),
            itemCount: playlists.length,
            itemBuilder: (context, index) {
              final playlist = playlists[index];
              final cor = _obterCor(playlist['cor'] ?? 'cinza');
              return ListTile(
                onTap: () {
                  store.tocarMusica(playlist);
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => TelaPlayer(store: store)),
                  );
                },
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 4,
                ),
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: SizedBox(
                    width: 56,
                    height: 56,
                    child: playlist['imagem'] != null && playlist['imagem']!.isNotEmpty
                        ? Image.network(
                            playlist['imagem']!,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Container(
                              color: cor,
                              child: const Icon(Icons.music_note, color: Colors.white, size: 28),
                            ),
                          )
                        : Container(
                            color: cor,
                            child: const Icon(Icons.music_note, color: Colors.white, size: 28),
                          ),
                  ),
                ),
                title: Text(
                  playlist['titulo'] ?? '',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                subtitle: Text(
                  playlist['artista'] ?? 'Playlist',
                  style: const TextStyle(color: Colors.grey, fontSize: 13),
                ),
                trailing: const Icon(Icons.more_vert, color: Colors.grey),
              );
            },
          );
        },
      ),
    );
  }
}

class TelaInicial extends StatelessWidget {
  final HomeStore store;

  const TelaInicial({super.key, required this.store});

  Color _obterCor(String nomeCor) {
    switch (nomeCor) {
      case 'azul':
        return Colors.blue.shade700;
      case 'verde':
        return Colors.green.shade700;
      case 'vermelho':
        return Colors.red.shade700;
      case 'roxo':
        return Colors.purple.shade700;
      case 'laranja':
        return Colors.orange.shade700;
      case 'rosa':
        return Colors.pink.shade700;
      case 'amarelo':
        return Colors.amber.shade700;
      default:
        return Colors.grey.shade700;
    }
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          backgroundColor: Colors.black,
          leading: Padding(
            padding: const EdgeInsets.all(10),
            child: CircleAvatar(
              backgroundColor: Colors.green.shade700,
              child: const Text(
                'H',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.settings, color: Colors.white),
              onPressed: () {},
            ),
          ],
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(48),
            child: Observer(
              builder: (_) {
                return TabBar(
                  onTap: (index) {
                    store.mudarAbaTab(index);
                  },
                  indicatorColor: Colors.white,
                  labelColor: Colors.white,
                  unselectedLabelColor: Colors.grey,
                  tabs: const [
                    Tab(text: 'Tudo'),
                    Tab(text: 'Música'),
                    Tab(text: 'Podcasts'),
                  ],
                );
              },
            ),
          ),
        ),
        body: TabBarView(
          children: [
            _construirConteudoTudo(),
            _construirConteudoMusica(),
            _construirConteudoPodcasts(),
          ],
        ),
      ),
    );
  }

  Widget _construirConteudoTudo() {
    final itensBoaNoite = [
      {
        'titulo': 'Deephouse',
        'artista': 'Various Artists',
        'cor': 'azul',
        'imagem': 'https://images.unsplash.com/photo-1470225620780-dba8ba36b745?w=400',
      },
      {
        'titulo': 'Músicas Curtidas',
        'artista': 'Playlist',
        'cor': 'roxo',
        'imagem': 'https://images.unsplash.com/photo-1511671782779-c97d3d27a1d4?w=400',
      },
      {
        'titulo': 'Pop (English)',
        'artista': 'Various Artists',
        'cor': 'rosa',
        'imagem': 'https://images.unsplash.com/photo-1524368535928-5b5e00ddc76b?w=400',
      },
      {
        'titulo': '100% Lounge',
        'artista': 'Various Artists',
        'cor': 'verde',
        'imagem': 'https://images.unsplash.com/photo-1519892300165-cb5542fb47c7?w=400',
      },
      {
        'titulo': 'Flute Music',
        'artista': 'Karunesh',
        'cor': 'laranja',
        'imagem': 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=400',
      },
      {
        'titulo': 'My Shazam Tracks',
        'artista': 'Playlist',
        'cor': 'cinza',
        'imagem': 'https://images.unsplash.com/photo-1508700115892-45ecd05ae2ad?w=400',
      },
    ];

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Text(
              _obterSaudacao(),
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 26,
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                childAspectRatio: 3.2,
              ),
              itemCount: itensBoaNoite.length,
              itemBuilder: (context, index) {
                final item = itensBoaNoite[index];
                return GestureDetector(
                  onTap: () {
                    store.tocarMusica(item);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => TelaPlayer(store: store),
                      ),
                    );
                  },
                  child: ItemGrade(
                    titulo: item['titulo']!,
                    cor: _obterCor(item['cor']!),
                    imagemUrl: item['imagem'],
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 24),

          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'Tocados recentemente',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 22,
              ),
            ),
          ),
          const SizedBox(height: 12),

          Observer(
            builder: (_) {
              return SizedBox(
                height: 200,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal, // SCROLL HORIZONTAL
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: store.tocadosRecentemente.length,
                  itemBuilder: (context, index) {
                    final item = store.tocadosRecentemente[index];
                    return GestureDetector(
                      onTap: () {
                        store.tocarMusica(item);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => TelaPlayer(store: store),
                          ),
                        );
                      },
                      child: CardRecente(
                        titulo: item['titulo']!,
                        cor: _obterCor(item['cor']!),
                        imagemUrl: item['imagem'],
                      ),
                    );
                  },
                ),
              );
            },
          ),

          const SizedBox(height: 24),

          SecaoSuasPlaylists(store: store),

          const SizedBox(height: 16),
        ],
      ),
    );
  }

  String _obterSaudacao() {
    final hora = DateTime.now().hour;
    if (hora < 12) {
      return 'Bom dia';
    } else if (hora < 18) {
      return 'Boa tarde';
    } else {
      return 'Boa noite';
    }
  }

  Widget _construirConteudoMusica() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.music_note, color: Colors.white, size: 64),
          SizedBox(height: 16),
          Text(
            'Suas músicas',
            style: TextStyle(color: Colors.white, fontSize: 18),
          ),
        ],
      ),
    );
  }

  Widget _construirConteudoPodcasts() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.podcasts, color: Colors.white, size: 64),
          SizedBox(height: 16),
          Text(
            'Seus podcasts',
            style: TextStyle(color: Colors.white, fontSize: 18),
          ),
        ],
      ),
    );
  }
}
