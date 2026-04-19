import 'package:flutter/material.dart';

class DesempenhoPage extends StatefulWidget {
  const DesempenhoPage({super.key});

  @override
  State<DesempenhoPage> createState() => _DesempenhoPageState();
}

class _DesempenhoPageState extends State<DesempenhoPage> {
  int _navSelecionado = 2;

  void _irParaAba(int index) {
    if (index == _navSelecionado) return;

    switch (index) {
      case 0:
        Navigator.pushReplacementNamed(context, '/home');
        break;
      case 1:
        Navigator.pushReplacementNamed(context, '/agenda-estudos');
        break;
      case 2:
        break;
      case 3:
        Navigator.pushReplacementNamed(context, '/profile');
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    const double aproveitamento = 78;
    const int horasEstudadas = 42;
    const int questoesFeitas = 1284;
    const int simuladosConcluidos = 5;
    const int sequenciaDias = 12;

    final evolucaoSemanal = [52, 58, 61, 67, 70, 75, 78];
    final desempenhoMaterias = [
      ('Ética', 91),
      ('Constitucional', 82),
      ('Penal', 74),
      ('Civil', 69),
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
                        'Desempenho',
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
                const SizedBox(height: 28),

                Row(
                  children: [
                    Expanded(
                      child: _MetricCard(
                        title: 'Aproveitamento',
                        value: '${aproveitamento.toStringAsFixed(0)}%',
                        subtitle: 'Acertos gerais',
                        backgroundColor: const Color(0xFFD5F03F),
                        valueColor: Colors.black,
                        textColor: Colors.black87,
                        icon: Icons.trending_up_rounded,
                        iconColor: Colors.black,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: _MetricCard(
                        title: 'Horas estudadas',
                        value: '${horasEstudadas}h',
                        subtitle: 'No último mês',
                        backgroundColor: const Color(0xFFFFC83D),
                        valueColor: Colors.white,
                        textColor: Colors.white70,
                        icon: Icons.schedule_rounded,
                        iconColor: const Color(0xFF1B1B1B),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 14),

                Row(
                  children: [
                    Expanded(
                      child: _MetricCard(
                        title: 'Questões feitas',
                        value: '$questoesFeitas',
                        subtitle: 'Total resolvido',
                        backgroundColor: const Color(0xFF3DA9FC),
                        valueColor: Colors.white,
                        textColor: Colors.white70,
                        icon: Icons.menu_book_rounded,
                        iconColor: const Color(0xFF8FB3FF),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: _MetricCard(
                        title: 'Simulados',
                        value: '$simuladosConcluidos',
                        subtitle: 'Concluídos',
                        backgroundColor: const Color(0xFFFF7A3D),
                        valueColor: Colors.black,
                        textColor: Colors.black87,
                        icon: Icons.quiz_rounded,
                        iconColor: Colors.black,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 14),

                _WideChartCard(
                  title: 'Evolução semanal',
                  trailing: '+9%',
                  values: evolucaoSemanal,
                ),

                const SizedBox(height: 14),

                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: _GaugeCard(
                        progress: aproveitamento / 100,
                        title: 'Meta cumprida',
                        subtitle: 'Desempenho do período',
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: _StreakCard(
                        dias: sequenciaDias,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 14),

                _SubjectPerformanceCard(
                  materias: desempenhoMaterias,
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

class _MetricCard extends StatelessWidget {
  final String title;
  final String value;
  final String subtitle;
  final Color backgroundColor;
  final Color valueColor;
  final Color textColor;
  final IconData icon;
  final Color iconColor;

  const _MetricCard({
    required this.title,
    required this.value,
    required this.subtitle,
    required this.backgroundColor,
    required this.valueColor,
    required this.textColor,
    required this.icon,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 162,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title.toUpperCase(),
            style: TextStyle(
              color: textColor.withOpacity(0.75),
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
          const Spacer(),
          Icon(
            icon,
            color: iconColor,
            size: 28,
          ),
          const SizedBox(height: 10),
          Text(
            value,
            style: TextStyle(
              fontFamily: 'ClashDisplay',
              color: valueColor,
              fontSize: 28,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: TextStyle(
              color: textColor.withOpacity(0.75),
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}

class _WideChartCard extends StatelessWidget {
  final String title;
  final String trailing;
  final List<int> values;

  const _WideChartCard({
    required this.title,
    required this.trailing,
    required this.values,
  });

  @override
  Widget build(BuildContext context) {
    final maxValue = values.reduce((a, b) => a > b ? a : b).toDouble();

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF2D9CDB),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Text(
                title.toUpperCase(),
                style: const TextStyle(
                  color: Colors.black54,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              Text(
                trailing,
                style: const TextStyle(
                  fontFamily: 'ClashDisplay',
                  color: Colors.black87,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          SizedBox(
            height: 90,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: values.map((value) {
                final height = (value / maxValue) * 70 + 12;
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 3),
                    child: Container(
                      height: height,
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFFFFF),
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 12),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _AxisLabel('Seg'),
              _AxisLabel('Ter'),
              _AxisLabel('Qua'),
              _AxisLabel('Qui'),
              _AxisLabel('Sex'),
              _AxisLabel('Sáb'),
              _AxisLabel('Dom'),
            ],
          ),
        ],
      ),
    );
  }
}

class _GaugeCard extends StatelessWidget {
  final double progress;
  final String title;
  final String subtitle;

  const _GaugeCard({
    required this.progress,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    final percentage = (progress * 100).round();

    return Container(
      height: 188,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFD5F03F),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title.toUpperCase(),
            style: const TextStyle(
              color: Colors.black54,
              fontSize: 10,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 10),
          Center(
            child: SizedBox(
              width: 95,
              height: 95,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 84,
                    height: 84,
                    child: CircularProgressIndicator(
                      value: progress,
                      strokeWidth: 9,
                      backgroundColor: Colors.black12,
                      valueColor: const AlwaysStoppedAnimation(Color(0xFF1B1B1B)),
                    ),
                  ),
                  Text(
                    '$percentage%',
                    style: const TextStyle(
                      fontFamily: 'ClashDisplay',
                      color: Colors.black87,
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            subtitle,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: Colors.black54,
              fontSize: 11,
              height: 1.2,
            ),
          ),
        ],
      ),
    );
  }
}

class _StreakCard extends StatelessWidget {
  final int dias;

  const _StreakCard({
    required this.dias,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 220,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1B1B1B),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'SEQUÊNCIA',
            style: TextStyle(
              color: Colors.white54,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
          const Spacer(),
          const Icon(
            Icons.local_fire_department_rounded,
            color: Color(0xFFF2C94C),
            size: 38,
          ),
          const SizedBox(height: 10),
          Text(
            '$dias dias',
            style: const TextStyle(
              fontFamily: 'ClashDisplay',
              color: Colors.white,
              fontSize: 30,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Você estudou todos os dias nesse período.',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 12,
              height: 1.35,
            ),
          ),
          const Spacer(),
        ],
      ),
    );
  }
}

class _SubjectPerformanceCard extends StatelessWidget {
  final List<(String, int)> materias;

  const _SubjectPerformanceCard({
    required this.materias,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFF6B2C),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'DESEMPENHO POR MATÉRIA',
            style: TextStyle(
              color: Colors.black54,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 18),
          ...materias.map((item) {
            final nome = item.$1;
            final valor = item.$2 / 100;

            return Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          nome,
                          style: const TextStyle(
                            fontFamily: 'ClashDisplay',
                            color: Colors.black87,
                            fontSize: 17,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      Text(
                        '${item.$2}%',
                        style: const TextStyle(
                          color: Colors.black87,
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(999),
                    child: LinearProgressIndicator(
                      value: valor,
                      minHeight: 10,
                      backgroundColor: Colors.black12,
                      valueColor:
                          const AlwaysStoppedAnimation<Color>(Colors.black87),
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}

class _AxisLabel extends StatelessWidget {
  final String text;

  const _AxisLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        color: Colors.black45,
        fontSize: 10,
        fontWeight: FontWeight.w600,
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