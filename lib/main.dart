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
        brightness: Brightness.dark,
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
      // Removi o body direto e criamos uma estrutura vertical completa
      body: Column(
        children: [
          // --- BARRA SUPERIOR ESTILO GNOME DESKTOP ---
          Container(
            height: 28, // Altura discreta típica do GNOME
            color: Colors.black, // Cor preta pura da barra superior
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Canto Esquerdo: Menu Atividades / Nome do App
                Text(
                  'Atividades',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                // Centro: Relógio / Data
                Text(
                  'Dom 16:30', // Exemplo estático estilo GNOME
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                // Canto Direito: Ícones de Status (Bateria, Wifi, Desligar)
                Row(
                  children: const [
                    Icon(Icons.wifi, size: 14, color: Colors.white),
                    SizedBox(width: 8),
                    Icon(Icons.battery_full, size: 14, color: Colors.white),
                    SizedBox(width: 8),
                    Icon(Icons.power_settings_new, size: 14, color: Colors.white),
                  ],
                ),
              ],
            ),
          ),

          // O Expanded faz o resto do aplicativo ocupar todo o espaço restante abaixo da barra
          Expanded(
            child: Row(
              children: [
                // Barra de navegação lateral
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

                // Conteúdo principal
                Expanded(
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          _indiceSelecionado == 0
                          ? 'Bem-vindo ao Painel Desktop'
                        : 'Configurações do Sistema',
                        style: Theme.of(context).textTheme.headlineMedium,
                        ),
                        const SizedBox(height: 24),
                        Image.asset(
                          'assets/images/gophers.jpg',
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
          ),
        ],
      ),
    );
  }
}
