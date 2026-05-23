import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'stores/home_store.dart';
import 'telas/telas.dart';
import 'widgets/widgets.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final store = HomeStore();
  await store.carregarPreferencias();

  runApp(MeuApp(store: store));
}

class MeuApp extends StatelessWidget {
  final HomeStore store;

  const MeuApp({super.key, required this.store});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Spotify Prova',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.green,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: TelaPrincipal(store: store),
    );
  }
}

class TelaPrincipal extends StatelessWidget {
  final HomeStore store;

  const TelaPrincipal({super.key, required this.store});

  @override
  Widget build(BuildContext context) {
    final telas = [
      TelaInicial(store: store),
      const TelaBusca(),
      TelaBiblioteca(store: store),
    ];

    return Observer(
      builder: (_) {
        return Scaffold(
          backgroundColor: Colors.black,
          body: Column(
            children: [
              Expanded(child: telas[store.abaNavegacaoAtual]),
              if (store.abaNavegacaoAtual == 0) MiniPlayer(store: store),
            ],
          ),
          bottomNavigationBar: BottomNavigationBar(
            backgroundColor: const Color(0xFF121212),
            selectedItemColor: Colors.white,
            unselectedItemColor: Colors.grey,
            currentIndex: store.abaNavegacaoAtual,
            onTap: (index) => store.mudarAbaNavegacao(index),
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Início'),
              BottomNavigationBarItem(
                icon: Icon(Icons.search),
                label: 'Buscar',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.library_music),
                label: 'Sua Biblioteca',
              ),
            ],
          ),
        );
      },
    );
  }
}
