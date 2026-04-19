import 'package:flutter/material.dart';

class SimuladosPage extends StatefulWidget {
  const SimuladosPage({super.key});

  @override
  State<SimuladosPage> createState() => _SimuladosPageState();
}

class _SimuladosPageState extends State<SimuladosPage> {
  int _navSelecionado = 1;
  int _nivelSelecionado = 1;

  final List<String> _niveis = [
    'Muito fácil',
    'Fácil',
    'Médio',
    'Difícil',
    'Muito difícil',
  ];

  final List<Color> _cores = const [
    Color(0xFFD4F24A),
    Color(0xFF55E6C1),
    Color(0xFFBDBDBD),
    Color(0xFFFF8A80),
    Color(0xFFFF0000),
  ];

  void _irParaAba(int index) {
    if (index == _navSelecionado) return;

    switch (index) {
      case 0:
        Navigator.pushReplacementNamed(context, '/home');
        break;
      case 1:
        break;
      case 2:
        Navigator.pushReplacementNamed(context, '/desempenho');
        break;
      case 3:
        Navigator.pushReplacementNamed(context, '/profile');
        break;
    }
  }

  void _iniciarSimulado() {
    final dificuldade = _niveis[_nivelSelecionado];

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A1A),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
        ),
        title: const Text(
          'Simulado pronto',
          style: TextStyle(
            fontFamily: 'ClashDisplay',
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        content: Text(
          'Dificuldade escolhida: $dificuldade',
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 15,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'Fechar',
              style: TextStyle(color: Colors.white70),
            ),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(context);
            },
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFFF2C94C),
              foregroundColor: Colors.black,
            ),
            child: const Text('Começar'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const double tamanhoCirculo = 58;
    final double trilhaLargura = MediaQuery.of(context).size.width * 0.65;
    final double espacamento = trilhaLargura / 4;

    double centroBolinha = _nivelSelecionado * espacamento;
    double posicaoCirculo = centroBolinha - (tamanhoCirculo / 2);

    if (posicaoCirculo < 0) posicaoCirculo = 0;
    if (posicaoCirculo > trilhaLargura - tamanhoCirculo) {
      posicaoCirculo = trilhaLargura - tamanhoCirculo;
    }

    return Scaffold(
      backgroundColor: const Color(0xFF090909),
      body: SafeArea(
        child: Stack(
          children: [
            ListView(
              padding: const EdgeInsets.fromLTRB(24, 18, 24, 130),
              children: [
                Row(
                  children: [
                    InkWell(
                      borderRadius: BorderRadius.circular(999),
                      onTap: () {
                        Navigator.pushReplacementNamed(context, '/home');
                      },
                      child: Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: const Color(0xFF181818),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: const Color(0x22F2C94C),
                            width: 1,
                          ),
                        ),
                        child: const Icon(
                          Icons.arrow_back_rounded,
                          color: Colors.white,
                          size: 21,
                        ),
                      ),
                    ),
                    const Expanded(
                      child: Text(
                        'Simulados',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: 'ClashDisplay',
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(width: 44),
                  ],
                ),
                const SizedBox(height: 22),
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 4,
                        decoration: BoxDecoration(
                          color: Colors.white10,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Container(
                            width: 68,
                            decoration: BoxDecoration(
                              color: const Color(0xFFD4F24A),
                              borderRadius: BorderRadius.circular(999),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 44),
                const Text(
                  'Qual dificuldade de simulado você quer fazer hoje?',
                  style: TextStyle(
                    fontFamily: 'ClashDisplay',
                    color: Colors.white,
                    fontSize: 34,
                    height: 1.05,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 70),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'MUITO FÁCIL',
                      style: TextStyle(
                        color: Colors.white54,
                        fontSize: 12,
                        letterSpacing: 1.2,
                      ),
                    ),
                    Text(
                      'MÉDIO',
                      style: TextStyle(
                        color: Colors.white54,
                        fontSize: 12,
                        letterSpacing: 1.2,
                      ),
                    ),
                    Text(
                      'MUITO DIFÍCIL',
                      style: TextStyle(
                        color: Colors.white54,
                        fontSize: 12,
                        letterSpacing: 1.2,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 26),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 26,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1B1B1F),
                    borderRadius: BorderRadius.circular(40),
                  ),
                  child: Column(
                    children: [
                      SizedBox(
                        height: 96,
                        width: trilhaLargura,
                        child: Stack(
                          alignment: Alignment.centerLeft,
                          children: [
                            Positioned(
                              left: 0,
                              right: 0,
                              child: Container(
                                height: 2,
                                decoration: BoxDecoration(
                                  color: Colors.white10,
                                  borderRadius: BorderRadius.circular(999),
                                ),
                              ),
                            ),
                            Positioned(
                              left: 0,
                              right: 0,
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: List.generate(5, (index) {
                                  final selecionado =
                                      index == _nivelSelecionado;

                                  return GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        _nivelSelecionado = index;
                                      });
                                    },
                                    child: AnimatedContainer(
                                      duration: const Duration(
                                        milliseconds: 180,
                                      ),
                                      width: selecionado ? 18 : 12,
                                      height: selecionado ? 18 : 12,
                                      decoration: BoxDecoration(
                                        color: _cores[index],
                                        shape: BoxShape.circle,
                                        boxShadow: selecionado
                                            ? [
                                                BoxShadow(
                                                  color: _cores[index]
                                                      .withOpacity(0.35),
                                                  blurRadius: 10,
                                                  spreadRadius: 1,
                                                ),
                                              ]
                                            : null,
                                      ),
                                    ),
                                  );
                                }),
                              ),
                            ),
                            AnimatedPositioned(
                              duration: const Duration(milliseconds: 220),
                              curve: Curves.easeInOut,
                              left: posicaoCirculo,
                              child: Container(
                                width: tamanhoCirculo,
                                height: tamanhoCirculo,
                                decoration: BoxDecoration(
                                  color: const Color(0xFF0E0E0E),
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: const Color(0x22F2C94C),
                                    width: 1,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.35),
                                      blurRadius: 3,
                                      spreadRadius: -2,
                                      offset: const Offset(0, 8),
                                    ),
                                  ],
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(12),
                                  child: Image.asset(
                                    'assets/images/logo_white.png',
                                    fit: BoxFit.contain,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        _niveis[_nivelSelecionado].toUpperCase(),
                        style: TextStyle(
                          color: _cores[_nivelSelecionado],
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.1,
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        'TOQUE NO NÍVEL PARA AJUSTAR A DIFICULDADE',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white54,
                          fontSize: 12,
                          letterSpacing: 1.1,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 34),
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: const Color(0xFF131313),
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.04),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'CONFIGURAÇÃO DO SIMULADO',
                        style: TextStyle(
                          color: Colors.white54,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.1,
                        ),
                      ),
                      const SizedBox(height: 14),
                      const _ConfigRow(
                        icon: Icons.menu_book_outlined,
                        label: 'Questões',
                        value: '40 perguntas',
                      ),
                      const SizedBox(height: 10),
                      const _ConfigRow(
                        icon: Icons.schedule_rounded,
                        label: 'Tempo estimado',
                        value: '60 minutos',
                      ),
                      const SizedBox(height: 10),
                      const _ConfigRow(
                        icon: Icons.gavel_rounded,
                        label: 'Modelo',
                        value: 'Estilo OAB',
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 28),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: _iniciarSimulado,
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFFF2C94C),
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(vertical: 18),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                    child: const Text(
                      'INICIAR SIMULADO',
                      style: TextStyle(
                        fontFamily: 'ClashDisplay',
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Positioned(
              left: 20,
              right: 20,
              bottom: 18,
              child: _BottomNavBar(
                selectedIndex: _navSelecionado,
                onChanged: _irParaAba,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ConfigRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _ConfigRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          icon,
          color: const Color(0xFFF2C94C),
          size: 18,
        ),
        const SizedBox(width: 10),
        Text(
          label,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 14,
          ),
        ),
        const Spacer(),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _BottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onChanged;

  const _BottomNavBar({
    required this.selectedIndex,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final items = [
      Icons.home_outlined,
      Icons.calendar_today_outlined,
      Icons.bar_chart_outlined,
      Icons.person_outline,
    ];

    return Container(
      height: 66,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF0E0E0E),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
          color: const Color(0x22F2C94C),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(items.length, (index) {
          final selected = selectedIndex == index;

          return IconButton(
            onPressed: () => onChanged(index),
            icon: Icon(
              items[index],
              color: selected ? const Color(0xFFF2C94C) : Colors.white70,
              size: 22,
            ),
          );
        }),
      ),
    );
  }
}