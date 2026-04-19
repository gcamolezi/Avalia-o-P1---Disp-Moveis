import 'dart:math';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _cardSelecionado = -1;
  int _navSelecionado = 0;

  int _gerarPontuacao() {
    final random = Random();
    return 650 + random.nextInt(251);
  }

  void _irParaAba(int index) {
    if (index == _navSelecionado) return;

    switch (index) {
      case 1:
        Navigator.pushReplacementNamed(context, '/agenda-estudos');
        break;
      case 2:
        Navigator.pushReplacementNamed(context, '/desempenho');
        break;
      case 3:
        Navigator.pushReplacementNamed(context, '/profile');
        break;
    }
  }

  void _abrirCard(int index, String route) {
    setState(() {
      _cardSelecionado = index;
    });
    Navigator.pushNamed(context, route);
  }

  void _mostrarDialogSair() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A1A),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: const Text(
          'Sair',
          style: TextStyle(
            fontFamily: 'ClashDisplay',
            color: Colors.white,
          ),
        ),
        content: const Text(
          'Deseja realmente sair da sua conta?',
          style: TextStyle(
            fontFamily: 'ClashDisplay',
            color: Colors.white70,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'Cancelar',
              style: TextStyle(
                fontFamily: 'ClashDisplay',
                color: Colors.white70,
              ),
            ),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pushNamedAndRemoveUntil(
                context,
                '/login',
                (route) => false,
              );
            },
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFFF2C94C),
              foregroundColor: Colors.black,
            ),
            child: const Text(
              'Sair',
              style: TextStyle(
                fontFamily: 'ClashDisplay',
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pontuacao = _gerarPontuacao();

    final cards = [
      (
        icon: Icons.quiz_outlined,
        title: 'Simulados',
        subtitle: 'Treine com provas',
        route: '/simulados',
      ),
      (
        icon: Icons.menu_book_outlined,
        title: 'Questões',
        subtitle: 'Pratique matérias',
        route: '/materias',
      ),
      (
        icon: Icons.calendar_month_outlined,
        title: 'Plano',
        subtitle: 'Organize rotina',
        route: '/agenda-estudos',
      ),
      (
        icon: Icons.library_books_outlined,
        title: 'Biblioteca',
        subtitle: 'Resumos e materiais',
        route: '/livros',
      ),
      (
        icon: Icons.bar_chart_rounded,
        title: 'Desempenho',
        subtitle: 'Veja evolução',
        route: '/desempenho',
      ),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      body: SafeArea(
        child: Stack(
          children: [
            ListView(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 110),
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _TopIconButton(
                      icon: Icons.exit_to_app_rounded,
                      onTap: _mostrarDialogSair,
                    ),
                    const Text(
                      'JusPass',
                      style: TextStyle(
                        fontFamily: 'ClashDisplay',
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    _TopIconButton(
                      icon: Icons.help_outline,
                      onTap: () {
                        Navigator.pushNamed(context, '/about');
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 28),
                Container(
                  padding: const EdgeInsets.fromLTRB(20, 22, 20, 22),
                  decoration: BoxDecoration(
                    color: const Color(0xFF181818),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Seu progresso',
                        style: TextStyle(
                          fontFamily: 'ClashDisplay',
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 22),
                      Center(
                        child: _FriendlyScoreCircle(score: pontuacao),
                      ),
                      const SizedBox(height: 16),
                      const Center(
                        child: Text(
                          'Pontuação geral',
                          style: TextStyle(
                            fontFamily: 'ClashDisplay',
                            color: Colors.white70,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 26),
                const Text(
                  'Funcionalidades',
                  style: TextStyle(
                    fontFamily: 'ClashDisplay',
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Escolha uma área para continuar.',
                  style: TextStyle(
                    fontFamily: 'ClashDisplay',
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 18),
                GridView.builder(
                  itemCount: cards.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 14,
                    crossAxisSpacing: 14,
                    childAspectRatio: 1.08,
                  ),
                  itemBuilder: (context, index) {
                    final item = cards[index];
                    return _HomeCard(
                      icon: item.icon,
                      title: item.title,
                      subtitle: item.subtitle,
                      selected: _cardSelecionado == index,
                      onTap: () => _abrirCard(index, item.route),
                    );
                  },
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

class _TopIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _TopIconButton({
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(999),
      onTap: onTap,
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
        child: Icon(
          icon,
          color: Colors.white,
          size: 21,
        ),
      ),
    );
  }
}

class _FriendlyScoreCircle extends StatelessWidget {
  final int score;

  const _FriendlyScoreCircle({required this.score});

  @override
  Widget build(BuildContext context) {
    final double progress = (score / 1000).clamp(0.0, 1.0);

    final materias = [
      Icons.account_balance_outlined,
      Icons.gavel_outlined,
      Icons.menu_book_outlined,
      Icons.description_outlined,
    ];

    return SizedBox(
      width: 220,
      height: 220,
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox(
            width: 170,
            height: 170,
            child: CircularProgressIndicator(
              value: progress,
              strokeWidth: 16,
              backgroundColor: const Color(0xFF2B2B2B),
              valueColor: const AlwaysStoppedAnimation(Color(0xFFF2C94C)),
            ),
          ),
          ...List.generate(materias.length, (index) {
            final double angle = (-90 + index * 90) * pi / 180;
            const double radius = 84;

            return Transform.translate(
              offset: Offset(cos(angle) * radius, sin(angle) * radius),
              child: Container(
                width: 34,
                height: 34,
                decoration: const BoxDecoration(
                  color: Color(0xFF1E1E1E),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  materias[index],
                  size: 18,
                  color: const Color(0xFFF2C94C),
                ),
              ),
            );
          }),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                (score / 100).toStringAsFixed(1),
                style: const TextStyle(
                  fontFamily: 'ClashDisplay',
                  color: Colors.white,
                  fontSize: 44,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 2),
              const Text(
                'your study score',
                style: TextStyle(
                  fontFamily: 'ClashDisplay',
                  color: Colors.white70,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _HomeCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final bool selected;

  const _HomeCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    required this.selected,
  });

  @override
  Widget build(BuildContext context) {
    final bgColor =
        selected ? const Color(0xFFF2C94C) : const Color(0xFF121212);
    final textColor = selected ? const Color(0xFF121212) : Colors.white;
    final subColor = selected ? Colors.black87 : Colors.white70;
    final iconColor =
        selected ? const Color(0xFF121212) : const Color(0xFFF2C94C);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(22),
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(
              color: const Color(0xFFF2C94C),
              width: 1.2,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                icon,
                color: iconColor,
                size: 24,
              ),
              const Spacer(),
              Text(
                title,
                style: TextStyle(
                  fontFamily: 'ClashDisplay',
                  color: textColor,
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: TextStyle(
                  fontFamily: 'ClashDisplay',
                  color: subColor,
                  fontSize: 12,
                  height: 1.25,
                ),
              ),
            ],
          ),
        ),
      ),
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