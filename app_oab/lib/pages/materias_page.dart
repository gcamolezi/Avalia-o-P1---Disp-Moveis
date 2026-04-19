import 'dart:math';
import 'package:flutter/material.dart';

class MateriasPage extends StatefulWidget {
  const MateriasPage({super.key});

  @override
  State<MateriasPage> createState() => _MateriasPageState();
}

class _MateriasPageState extends State<MateriasPage>
    with TickerProviderStateMixin {
  int _navSelecionado = 1;
  int _materiaSelecionada = 0;

  late final AnimationController _roletaController;
  late Animation<double> _rotationAnimation;

  late final AnimationController _ponteiroController;
  late Animation<double> _ponteiroAnimation;

  double _currentAngle = 0;
  double _ponteiroOffset = 0;

  final List<String> _materias = const [
    'Ética Profissional',
    'Direito Constitucional',
    'Direito Civil',
    'Direito Penal',
    'Direito do Trabalho',
    'Processo Civil',
  ];

  final List<Color> _cores = const [
    Color(0xFFBFF146),
    Color(0xFFE6FF4D),
    Color(0xFFFF7A3D),
    Color(0xFFFF4D4F),
    Color(0xFF7C4DFF),
    Color(0xFF2D9CDB),
  ];

  final List<IconData> _icones = const [
    Icons.gavel_rounded,
    Icons.account_balance_rounded,
    Icons.description_rounded,
    Icons.local_police_rounded,
    Icons.work_rounded,
    Icons.balance_rounded,
  ];

  static const double _anguloPonteiro = -pi / 2;

  @override
  void initState() {
    super.initState();

    _roletaController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3400),
    );

    _rotationAnimation = Tween<double>(
      begin: 0.0,
      end: 0.0,
    ).animate(
      CurvedAnimation(
        parent: _roletaController,
        curve: Curves.easeOutQuart,
      ),
    )..addListener(() {
        setState(() {
          _currentAngle = _rotationAnimation.value;
        });
      });

    _ponteiroController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 90),
    );

    _ponteiroAnimation = Tween<double>(
      begin: 0.0,
      end: 0.0,
    ).animate(_ponteiroController)
      ..addListener(() {
        setState(() {
          _ponteiroOffset = _ponteiroAnimation.value;
        });
      });
  }

  @override
  void dispose() {
    _roletaController.dispose();
    _ponteiroController.dispose();
    super.dispose();
  }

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

  double _normalizar(double angulo) {
    double a = angulo % (2 * pi);
    if (a < 0) a += 2 * pi;
    return a;
  }

  void _iniciarBatidaPonteiro() {
    _ponteiroAnimation = Tween<double>(
      begin: 0.0,
      end: 10.0,
    ).animate(
      CurvedAnimation(
        parent: _ponteiroController,
        curve: Curves.easeInOut,
      ),
    )..addListener(() {
        setState(() {
          _ponteiroOffset = _ponteiroAnimation.value;
        });
      });

    _ponteiroController.repeat(reverse: true);
  }

  Future<void> _finalizarBatidaPonteiro() async {
    _ponteiroController.stop();

    _ponteiroAnimation = TweenSequence<double>([
      TweenSequenceItem<double>(
        tween: Tween<double>(
          begin: _ponteiroOffset,
          end: 14.0,
        ).chain(
          CurveTween(curve: Curves.easeOut),
        ),
        weight: 25,
      ),
      TweenSequenceItem<double>(
        tween: Tween<double>(
          begin: 14.0,
          end: 0.0,
        ).chain(
          CurveTween(curve: Curves.easeOutBack),
        ),
        weight: 75,
      ),
    ]).animate(_ponteiroController)
      ..addListener(() {
        setState(() {
          _ponteiroOffset = _ponteiroAnimation.value;
        });
      });

    _ponteiroController.duration = const Duration(milliseconds: 320);
    await _ponteiroController.forward(from: 0);
  }

  void _girarRoleta() {
    if (_roletaController.isAnimating) return;

    final random = Random();
    final indiceSorteado = random.nextInt(_materias.length);
    final sliceAngle = (2 * pi) / _materias.length;

    final double centroSetor =
        -pi / 2 + (indiceSorteado * sliceAngle) + (sliceAngle / 2);

    final double atualNormalizado = _normalizar(_currentAngle);
    final double alvoNormalizado = _normalizar(_anguloPonteiro - centroSetor);

    double delta = alvoNormalizado - atualNormalizado;
    if (delta < 0) delta += 2 * pi;

    final int voltasExtras = 5 + random.nextInt(2);
    final double finalAngle =
        _currentAngle + delta + (voltasExtras * 2 * pi);

    _rotationAnimation = Tween<double>(
      begin: _currentAngle,
      end: finalAngle,
    ).animate(
      CurvedAnimation(
        parent: _roletaController,
        curve: Curves.easeOutQuart,
      ),
    )..addListener(() {
        setState(() {
          _currentAngle = _rotationAnimation.value;
        });
      });

    _iniciarBatidaPonteiro();

    _roletaController.forward(from: 0).whenComplete(() async {
      setState(() {
        _currentAngle = _normalizar(finalAngle);
        _materiaSelecionada = indiceSorteado;
      });

      await _finalizarBatidaPonteiro();
    });
  }

  void _selecionarMateria(int index) {
    setState(() {
      _materiaSelecionada = index;
    });
  }

  void _iniciarQuestoes() {
    final materia = _materias[_materiaSelecionada];

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A1A),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
        ),
        title: const Text(
          'Treino iniciado',
          style: TextStyle(
            fontFamily: 'ClashDisplay',
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        content: Text(
          'Matéria escolhida: $materia',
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
    final materiaAtual = _materias[_materiaSelecionada];
    final corAtual = _cores[_materiaSelecionada];
    final iconeAtual = _icones[_materiaSelecionada];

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
                        'Questões por matéria',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: 'ClashDisplay',
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(width: 44),
                  ],
                ),
                const SizedBox(height: 28),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF181818),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Column(
                    children: [
                      const Text(
                        'Escolha uma matéria para treinar',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: 'ClashDisplay',
                          color: Colors.white,
                          fontSize: 24,
                          height: 1.1,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        'Você pode tocar nas matérias abaixo ou girar a roleta.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white54,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 24),
                      SizedBox(
                        width: 300,
                        height: 330,
                        child: Stack(
                          alignment: Alignment.center,
                          clipBehavior: Clip.none,
                          children: [
                            Transform.rotate(
                              angle: _currentAngle,
                              child: CustomPaint(
                                size: const Size(280, 280),
                                painter: _RoletaPainter(
                                  cores: _cores,
                                  icones: _icones,
                                ),
                              ),
                            ),
                            Positioned(
                              top: 3.0 + _ponteiroOffset,
                              child: const _PonteiroRoleta(),
                            ),
                            Container(
                              width: 90,
                              height: 90,
                              decoration: BoxDecoration(
                                color: const Color(0xFF0E0E0E),
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.black,
                                  width: 5,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.35),
                                    blurRadius: 16,
                                    offset: const Offset(0, 8),
                                  ),
                                ],
                              ),
                              child: Center(
                                child: FilledButton(
                                  onPressed: _roletaController.isAnimating
                                      ? null
                                      : _girarRoleta,
                                  style: FilledButton.styleFrom(
                                    backgroundColor: const Color(0xFFF2C94C),
                                    foregroundColor: Colors.black,
                                    shape: const CircleBorder(),
                                    padding: const EdgeInsets.all(0),
                                    minimumSize: const Size(64, 64),
                                  ),
                                  child: const Text(
                                    'GIRAR',
                                    style: TextStyle(
                                      fontFamily: 'ClashDisplay',
                                      fontWeight: FontWeight.w700,
                                      fontSize: 13,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 6),
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 180),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: corAtual.withOpacity(0.16),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              iconeAtual,
                              color: corAtual,
                              size: 18,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              materiaAtual,
                              style: TextStyle(
                                color: corAtual,
                                fontWeight: FontWeight.w700,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF181818),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'MATÉRIAS DISPONÍVEIS',
                        style: TextStyle(
                          color: Colors.white54,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.1,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: List.generate(_materias.length, (index) {
                          final selecionada = index == _materiaSelecionada;
                          return GestureDetector(
                            onTap: () => _selecionarMateria(index),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 180),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 12,
                              ),
                              decoration: BoxDecoration(
                                color: selecionada
                                    ? _cores[index].withOpacity(0.16)
                                    : const Color(0xFF222222),
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: selecionada
                                      ? _cores[index]
                                      : Colors.white10,
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    _icones[index],
                                    color: selecionada
                                        ? _cores[index]
                                        : Colors.white60,
                                    size: 18,
                                  ),
                                  const SizedBox(width: 8),
                                  ConstrainedBox(
                                    constraints: const BoxConstraints(
                                      maxWidth: 160,
                                    ),
                                    child: Text(
                                      _materias[index],
                                      style: TextStyle(
                                        color: selecionada
                                            ? _cores[index]
                                            : Colors.white70,
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: const Color(0xFF181818),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'CONFIGURAÇÃO DO TREINO',
                        style: TextStyle(
                          color: Colors.white54,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.1,
                        ),
                      ),
                      const SizedBox(height: 14),
                      _ConfigRow(
                        icon: Icons.menu_book_outlined,
                        label: 'Matéria',
                        value: materiaAtual,
                      ),
                      const SizedBox(height: 10),
                      const _ConfigRow(
                        icon: Icons.quiz_outlined,
                        label: 'Questões',
                        value: '20 perguntas',
                      ),
                      const SizedBox(height: 10),
                      const _ConfigRow(
                        icon: Icons.schedule_rounded,
                        label: 'Tempo estimado',
                        value: '30 minutos',
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 28),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: _iniciarQuestoes,
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFFF2C94C),
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(vertical: 18),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                    child: const Text(
                      'INICIAR TREINO',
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

class _PonteiroRoleta extends StatelessWidget {
  const _PonteiroRoleta();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 16,
          height: 16,
          decoration: BoxDecoration(
            color: const Color(0xFFF2C94C),
            shape: BoxShape.circle,
            border: Border.all(
              color: const Color(0xFF111111),
              width: 2,
            ),
          ),
        ),
        CustomPaint(
          size: const Size(28, 36),
          painter: _PonteiroPainter(),
        ),
      ],
    );
  }
}

class _PonteiroPainter extends CustomPainter {
  const _PonteiroPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(size.width / 2, size.height)
      ..lineTo(0, 0)
      ..lineTo(size.width, 0)
      ..close();

    final fill = Paint()
      ..color = const Color(0xFFF2C94C)
      ..style = PaintingStyle.fill;

    final border = Paint()
      ..color = const Color(0xFF111111)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    canvas.drawShadow(path, Colors.black, 6, false);
    canvas.drawPath(path, fill);
    canvas.drawPath(path, border);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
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
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.right,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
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

class _RoletaPainter extends CustomPainter {
  final List<Color> cores;
  final List<IconData> icones;

  _RoletaPainter({
    required this.cores,
    required this.icones,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;
    final rect = Rect.fromCircle(center: center, radius: radius);
    final sliceAngle = (2 * pi) / cores.length;

    final borderPaint = Paint()
      ..color = const Color(0xFF8D8A72)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6;

    for (int i = 0; i < cores.length; i++) {
      final paint = Paint()
        ..color = cores[i]
        ..style = PaintingStyle.fill;

      final startAngle = -pi / 2 + (i * sliceAngle);

      canvas.drawArc(
        rect,
        startAngle,
        sliceAngle,
        true,
        paint,
      );

      final dividerPaint = Paint()
        ..color = Colors.black.withOpacity(0.18)
        ..strokeWidth = 2;

      canvas.drawLine(
        center,
        Offset(
          center.dx + cos(startAngle) * radius,
          center.dy + sin(startAngle) * radius,
        ),
        dividerPaint,
      );

      final iconAngle = startAngle + (sliceAngle / 2);
      final iconRadius = radius * 0.66;
      final iconOffset = Offset(
        center.dx + cos(iconAngle) * iconRadius,
        center.dy + sin(iconAngle) * iconRadius,
      );

      _drawIcon(canvas, iconOffset, icones[i]);
    }

    canvas.drawCircle(center, radius - 3, borderPaint);

    final innerCirclePaint = Paint()
      ..color = Colors.black.withOpacity(0.10)
      ..style = PaintingStyle.fill;

    canvas.drawCircle(center, radius * 0.28, innerCirclePaint);
  }

  void _drawIcon(Canvas canvas, Offset center, IconData icon) {
    final textPainter = TextPainter(
      textDirection: TextDirection.ltr,
      text: TextSpan(
        text: String.fromCharCode(icon.codePoint),
        style: TextStyle(
          fontSize: 28,
          fontFamily: icon.fontFamily,
          package: icon.fontPackage,
          color: Colors.white.withOpacity(0.82),
        ),
      ),
    );

    textPainter.layout();
    textPainter.paint(
      canvas,
      Offset(
        center.dx - textPainter.width / 2,
        center.dy - textPainter.height / 2,
      ),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}