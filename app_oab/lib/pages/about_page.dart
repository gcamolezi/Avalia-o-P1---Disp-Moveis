import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      body: SafeArea(
        child: Stack(
          children: [
            ListView(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 110),
              children: [
                // HEADER
                Row(
                  children: [
                    InkWell(
                      borderRadius: BorderRadius.circular(999),
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: const Color(0xFF181818),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: const Color(0x22F2C94C),
                          ),
                        ),
                        child: const Icon(
                          Icons.arrow_back_rounded,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const Expanded(
                      child: Text(
                        'Sobre',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: 'ClashDisplay',
                          color: Colors.white,
                          fontSize: 26,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(width: 44),
                  ],
                ),

                const SizedBox(height: 30),

                // CARD
                Container(
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    color: const Color(0xFF181818),
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.04),
                    ),
                  ),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'JusPass',
                        style: TextStyle(
                          fontFamily: 'ClashDisplay',
                          color: Color(0xFFF2C94C),
                          fontSize: 28,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 14),
                      Text(
                        'Aplicativo multiplataforma desenvolvido para auxiliar estudantes de Direito na preparação para o exame final da Ordem, contribuindo também com o desempenho ao longo do curso.',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 15,
                          height: 1.5,
                        ),
                      ),
                      SizedBox(height: 22),

                      Text(
                        'Equipe de desenvolvimento',
                        style: TextStyle(
                          fontFamily: 'ClashDisplay',
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Gabriela Camolezi - ADS Noturno',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                        ),
                      ),

                      SizedBox(height: 22),

                      Text(
                        'Versão',
                        style: TextStyle(
                          fontFamily: 'ClashDisplay',
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        '1.0.0',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                        ),
                      ),

                      SizedBox(height: 22),

                      Text(
                        'Disciplina',
                        style: TextStyle(
                          fontFamily: 'ClashDisplay',
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Dispositivos Móveis\nProfessor Rodrigo Plotze',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // LOGO OPCIONAL
                Center(
                  child: Column(
                    children: [
                      const SizedBox(height: 20),
                      Image.asset(
                        'assets/images/logo.png',
                        width: 70,
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        'JusPass',
                        style: TextStyle(
                          fontFamily: 'ClashDisplay',
                          color: Color(0xFFF2C94C),
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            // NAV BAR
            Positioned(
              left: 20,
              right: 20,
              bottom: 18,
              child: _BottomNavBar(),
            ),
          ],
        ),
      ),
    );
  }
}

class _BottomNavBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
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
        children: [
          IconButton(
            onPressed: () =>
                Navigator.pushReplacementNamed(context, '/home'),
            icon: const Icon(Icons.home_outlined, color: Colors.white70),
          ),
          IconButton(
            onPressed: () =>
                Navigator.pushReplacementNamed(context, '/agenda-estudos'),
            icon: const Icon(Icons.calendar_today_outlined,
                color: Colors.white70),
          ),
          IconButton(
            onPressed: () =>
                Navigator.pushReplacementNamed(context, '/desempenho'),
            icon:
                const Icon(Icons.bar_chart_outlined, color: Colors.white70),
          ),
          IconButton(
            onPressed: () =>
                Navigator.pushReplacementNamed(context, '/profile'),
            icon: const Icon(Icons.person_outline, color: Colors.white70),
          ),
        ],
      ),
    );
  }
}