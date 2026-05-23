import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import '../stores/home_store.dart';
import '../telas/tela_player.dart';

// ─────────────────────────────────────────────────────────
// Widget auxiliar para exibir imagem de rede com fallback
// ─────────────────────────────────────────────────────────
class _ImagemMusica extends StatelessWidget {
  final String? url;
  final Color cor;
  final double? iconSize;
  final BorderRadius borderRadius;

  const _ImagemMusica({
    required this.cor,
    this.url,
    this.iconSize,
    required this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius,
      child: Container(
        color: cor,
        child: url != null && url!.isNotEmpty
            ? Image.network(
                url!,
                fit: BoxFit.cover,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return Center(
                    child: SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                        value: loadingProgress.expectedTotalBytes != null
                            ? loadingProgress.cumulativeBytesLoaded /
                                  loadingProgress.expectedTotalBytes!
                            : null,
                      ),
                    ),
                  );
                },
                errorBuilder: (_, __, ___) => Icon(
                  Icons.music_note,
                  color: Colors.white,
                  size: iconSize ?? 24,
                ),
              )
            : Icon(Icons.music_note, color: Colors.white, size: iconSize ?? 24),
      ),
    );
  }
}

class ItemGrade extends StatelessWidget {
  final String titulo;
  final Color cor;
  final String? imagemUrl;

  const ItemGrade({
    super.key,
    required this.titulo,
    required this.cor,
    this.imagemUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF282828),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 56,
            height: 56,
            child: _ImagemMusica(
              cor: cor,
              url: imagemUrl,
              iconSize: 24,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(4),
                bottomLeft: Radius.circular(4),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              titulo,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 13,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
    );
  }
}

class CardRecente extends StatelessWidget {
  final String titulo;
  final Color cor;
  final String? imagemUrl;

  const CardRecente({
    super.key,
    required this.titulo,
    required this.cor,
    this.imagemUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      margin: const EdgeInsets.only(right: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 150,
            height: 150,
            child: _ImagemMusica(
              cor: cor,
              url: imagemUrl,
              iconSize: 48,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            titulo,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 13,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class MiniPlayer extends StatelessWidget {
  final HomeStore store;

  const MiniPlayer({super.key, required this.store});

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
    return Observer(
      builder: (_) {
        final musica = store.musicaAtual;
        final corCapa = _obterCor(musica['cor'] ?? 'verde');
        final urlImagem = musica['imagem'];

        return GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => TelaPlayer(store: store)),
            );
          },
          child: Container(
            height: 64,
            margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFF535353),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                // Imagem da capa
                Container(
                  width: 56,
                  height: 56,
                  margin: const EdgeInsets.all(4),
                  child: _ImagemMusica(
                    cor: corCapa,
                    url: urlImagem,
                    iconSize: 24,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        musica['titulo'] ?? 'Dream Apprentice',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        musica['artista'] ?? 'Artista',
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.favorite_border, color: Colors.white),
                  onPressed: () {},
                ),
                IconButton(
                  icon: Icon(
                    store.tocando ? Icons.pause : Icons.play_arrow,
                    color: Colors.white,
                    size: 32,
                  ),
                  onPressed: () => store.alternarTocando(),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class SecaoSuasPlaylists extends StatelessWidget {
  final HomeStore store;

  const SecaoSuasPlaylists({super.key, required this.store});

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
    return Observer(
      builder: (_) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Text(
                'Suas playlists',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                ),
              ),
            ),
            SizedBox(
              height: 180,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: store.suasPlaylists.length,
                itemBuilder: (context, index) {
                  final playlist = store.suasPlaylists[index];
                  return GestureDetector(
                    onTap: () {
                      store.tocarMusica(playlist);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => TelaPlayer(store: store),
                        ),
                      );
                    },
                    child: CardRecente(
                      titulo: playlist['titulo']!,
                      cor: _obterCor(playlist['cor']!),
                      imagemUrl: playlist['imagem'],
                    ),
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}
