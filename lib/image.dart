import 'package:flutter/material.dart';

void main() {
  runApp(const MeuAppDesktop());
}

class MeuAppDesktop extends StatelessWidget {
  const MeuAppDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blue,
        brightness: Brightness.dark, // Fica ótimo em ambientes Linux
      ),
      home: const TelaPrincipal(),
    );
  }
}

class TelaPrincipal extends StatefulWidget {
  const TelaPrincipal({super.key});

  @override
  State<TelaPrincipal> createState() => _TelaPrincipalState();
}

class _TelaPrincipalState extends State<TelaPrincipal> {
  int _indiceSelecionado = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          // Barra de navegação lateral típica de sistemas desktop
          NavigationRail(
            selectedIndex: _indiceSelecionado,
            onDestinationSelected: (int index) {
              setState(() {
                _indiceSelecionado = index;
              });
            },
            labelType: NavigationRailLabelType.all,
            destinations: const [
              NavigationRailDestination(
                icon: Icon(Icons.dashboard_outlined),
                selectedIcon: Icon(Icons.dashboard),
                label: Text('Painel'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.settings_outlined),
                selectedIcon: Icon(Icons.settings),
                label: Text('Ajustes'),
              ),
            ],
          ),
          const VerticalDivider(thickness: 1, width: 1),
          // Conteúdo principal que se expande para ocupar o restante da tela
          Expanded(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    _indiceSelecionado == 0 ? 'Bem-vindo ao Painel Desktop' : 'Configurações do Sistema',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 24), // Dá um espaço entre o texto e a imagem

                  // OPÇÃO A: Imagem da internet com tamanho controlado para desktop
                  Image.asset(
                    'assets/images/nobara-42-1.png', // URL de exemplo
                    width: 400,
                    height: 250,
                    fit: BoxFit.cover,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
