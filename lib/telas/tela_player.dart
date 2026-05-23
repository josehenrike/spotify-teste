import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import '../stores/home_store.dart';

class TelaPlayer extends StatefulWidget {
  final HomeStore store;

  const TelaPlayer({super.key, required this.store});

  @override
  State<TelaPlayer> createState() => _TelaPlayerState();
}

class _TelaPlayerState extends State<TelaPlayer> {
  double _progresso = 0.0;
  Timer? _timer;

  static const int _duracaoTotal = 214;

  @override
  void initState() {
    super.initState();
    _progresso = widget.store.segundosDecorridos / _duracaoTotal;
    _iniciarTimerSeNecessario();
  }

  void _iniciarTimerSeNecessario() {
    if (widget.store.tocando) {
      _timer?.cancel();
      _timer = Timer.periodic(const Duration(seconds: 1), (_) {
        if (widget.store.tocando) {
          widget.store.incrementarSegundos();
          if (mounted) {
            setState(() {
              _progresso = widget.store.segundosDecorridos / _duracaoTotal;
              if (_progresso >= 1.0) {
                _progresso = 1.0;
                _timer?.cancel();
              }
            });
          }
        }
      });
    }
  }

  void _togglePlay() {
    widget.store.alternarTocando();
    if (widget.store.tocando) {
      _iniciarTimerSeNecessario();
    } else {
      _timer?.cancel();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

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

  String _formatarSegundos(int totalSegundos) {
    final minutos = totalSegundos ~/ 60;
    final segundos = totalSegundos % 60;
    return '${minutos.toString().padLeft(1, '0')}:${segundos.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Observer(
      builder: (_) {
        final musica = widget.store.musicaAtual;
        final corPrincipal = _obterCor(musica['cor'] ?? 'verde');
        final tocando = widget.store.tocando;
        final segundos = widget.store.segundosDecorridos;

        return Scaffold(
          backgroundColor: Colors.black,
          body: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [corPrincipal.withOpacity(0.8), Colors.black],
                stops: const [0.0, 0.5],
              ),
            ),
            child: SafeArea(
              child: Column(
                children: [
                  _construirBarraSuperior(context),

                  const Spacer(),

                  _construirCapa(musica, corPrincipal, tocando),

                  const Spacer(),

                  _construirInfoMusica(musica),

                  const SizedBox(height: 16),

                  _construirBarraProgresso(corPrincipal, segundos),

                  const SizedBox(height: 16),

                  _construirControles(corPrincipal, tocando),

                  const SizedBox(height: 16),

                  _construirOpcoesExtras(),

                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _construirBarraSuperior(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            icon: const Icon(
              Icons.keyboard_arrow_down,
              color: Colors.white,
              size: 32,
            ),
            onPressed: () => Navigator.pop(context),
          ),
          const Column(
            children: [
              Text(
                'TOCANDO AGORA',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 11,
                  letterSpacing: 1.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 2),
              Text(
                'Playlist',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          IconButton(
            icon: const Icon(Icons.more_vert, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  Widget _construirCapa(
    Map<String, String> musica,
    Color corPrincipal,
    bool tocando,
  ) {
    final urlImagem = musica['imagem'];

    return Center(
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        width: tocando ? 280 : 240,
        height: tocando ? 280 : 240,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: corPrincipal,
          boxShadow: [
            BoxShadow(
              color: corPrincipal.withOpacity(tocando ? 0.6 : 0.3),
              blurRadius: tocando ? 50 : 30,
              spreadRadius: tocando ? 15 : 5,
            ),
          ],
        ),
        child: ClipOval(
          child: urlImagem != null && urlImagem.isNotEmpty
              ? Image.network(
                  urlImagem,
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return Center(
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        value: loadingProgress.expectedTotalBytes != null
                            ? loadingProgress.cumulativeBytesLoaded /
                                  loadingProgress.expectedTotalBytes!
                            : null,
                      ),
                    );
                  },
                  errorBuilder: (context, error, stackTrace) {
                    return Icon(
                      Icons.music_note,
                      color: Colors.white,
                      size: 100,
                    );
                  },
                )
              : const Icon(Icons.music_note, color: Colors.white, size: 100),
        ),
      ),
    );
  }

  Widget _construirInfoMusica(Map<String, String> musica) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  musica['titulo'] ?? 'Desconhecida',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  musica['artista'] ?? 'Artista desconhecido',
                  style: const TextStyle(color: Colors.white60, fontSize: 15),
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(
              Icons.favorite_border,
              color: Colors.white,
              size: 28,
            ),
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  Widget _construirBarraProgresso(Color corPrincipal, int segundosDecorridos) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          SliderTheme(
            data: SliderThemeData(
              trackHeight: 3,
              thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
              overlayShape: const RoundSliderOverlayShape(overlayRadius: 14),
              activeTrackColor: Colors.white,
              inactiveTrackColor: Colors.white24,
              thumbColor: Colors.white,
              overlayColor: Colors.white24,
            ),
            child: Slider(
              value: _progresso.clamp(0.0, 1.0),
              onChanged: (valor) {
                setState(() {
                  _progresso = valor;
                  widget.store.resetarSegundos();
                  final novosSegundos = (valor * _duracaoTotal).toInt();
                  for (int i = 0; i < novosSegundos; i++) {
                    widget.store.incrementarSegundos();
                  }
                });
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.timer_outlined,
                      color: Colors.white60,
                      size: 14,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      _formatarSegundos(segundosDecorridos),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const Text(
                  '3:34',
                  style: TextStyle(color: Colors.white60, fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _construirControles(Color corPrincipal, bool tocando) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          IconButton(
            icon: const Icon(Icons.shuffle, color: Colors.white60, size: 24),
            onPressed: () {},
          ),

          IconButton(
            icon: const Icon(
              Icons.skip_previous,
              color: Colors.white,
              size: 42,
            ),
            onPressed: () {},
          ),

          GestureDetector(
            onTap: _togglePlay,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: tocando ? 72 : 68,
              height: tocando ? 72 : 68,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.white.withOpacity(tocando ? 0.5 : 0.3),
                    blurRadius: tocando ? 25 : 20,
                    spreadRadius: tocando ? 4 : 2,
                  ),
                ],
              ),
              child: Icon(
                tocando ? Icons.pause : Icons.play_arrow,
                color: Colors.black,
                size: 38,
              ),
            ),
          ),

          IconButton(
            icon: const Icon(Icons.skip_next, color: Colors.white, size: 42),
            onPressed: () {},
          ),

          IconButton(
            icon: const Icon(Icons.repeat, color: Colors.white60, size: 24),
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  Widget _construirOpcoesExtras() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            icon: const Icon(Icons.devices, color: Colors.white60, size: 22),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(
              Icons.queue_music,
              color: Colors.white60,
              size: 22,
            ),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.share, color: Colors.white60, size: 22),
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}
