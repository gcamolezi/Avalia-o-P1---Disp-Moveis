import 'package:flutter/material.dart';

class LivrosPage extends StatefulWidget {
  const LivrosPage({super.key});

  @override
  State<LivrosPage> createState() => _LivrosPageState();
}

class _LivrosPageState extends State<LivrosPage> {
  int _navSelecionado = 1;
  String _filtroSelecionado = 'Todos';

  final List<Map<String, String>> _livros = const [
    {
      'titulo': 'Ética Profissional OAB',
      'autor': 'Equipe Jurídica',
      'materia': 'Ética',
      'capa': 'ET',
      'cor': '0xFF232323',
    },
    {
      'titulo': 'Curso de Direito Constitucional',
      'autor': 'Alexandre de Moraes',
      'materia': 'Constitucional',
      'capa': 'DC',
      'cor': '0xFF1A1A1A',
    },
    {
      'titulo': 'Direito Civil Esquematizado',
      'autor': 'Carlos Roberto Gonçalves',
      'materia': 'Civil',
      'capa': 'CV',
      'cor': '0xFF262626',
    },
    {
      'titulo': 'Manual de Direito Penal',
      'autor': 'Guilherme Nucci',
      'materia': 'Penal',
      'capa': 'PN',
      'cor': '0xFF202020',
    },
    {
      'titulo': 'Direito do Trabalho',
      'autor': 'Sérgio Pinto Martins',
      'materia': 'Trabalho',
      'capa': 'TB',
      'cor': '0xFF2A2A2A',
    },
    {
      'titulo': 'Novo Processo Civil',
      'autor': 'Fredie Didier',
      'materia': 'Processo Civil',
      'capa': 'PC',
      'cor': '0xFF1F1F1F',
    },
    {
      'titulo': 'Vade Mecum OAB',
      'autor': 'Editora Jurídica',
      'materia': 'Todos',
      'capa': 'VM',
      'cor': '0xFF151515',
    },
    {
      'titulo': 'Prática Constitucional',
      'autor': 'Autores Associados',
      'materia': 'Constitucional',
      'capa': 'CT',
      'cor': '0xFF242424',
    },
    {
      'titulo': 'Peças de Direito Penal',
      'autor': 'Doutrina Aplicada',
      'materia': 'Penal',
      'capa': 'PP',
      'cor': '0xFF1D1D1D',
    },
  ];

  List<String> get _filtros => const [
        'Todos',
        'Ética',
        'Constitucional',
        'Civil',
        'Penal',
        'Trabalho',
        'Processo Civil',
      ];

  List<Map<String, String>> get _livrosFiltrados {
    if (_filtroSelecionado == 'Todos') return _livros;
    return _livros
        .where((livro) => livro['materia'] == _filtroSelecionado)
        .toList();
  }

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
        Navigator.pushReplacementNamed(context, '/desempenho');
        break;
      case 3:
        Navigator.pushReplacementNamed(context, '/profile');
        break;
    }
  }

  void _abrirLivro(Map<String, String> livro) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF181818),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (context) {
        final corCapa = Color(int.parse(livro['cor']!));

        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 22, 20, 26),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 72,
                height: 6,
                decoration: BoxDecoration(
                  color: Colors.white24,
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
              const SizedBox(height: 22),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 90,
                    height: 130,
                    decoration: BoxDecoration(
                      color: corCapa,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: const Color(0x22F2C94C),
                      ),
                    ),
                    child: Stack(
                      children: [
                        Positioned(
                          left: 10,
                          top: 0,
                          child: Container(
                            width: 18,
                            height: 30,
                            decoration: const BoxDecoration(
                              color: Color(0xFFF2C94C),
                              borderRadius: BorderRadius.only(
                                bottomLeft: Radius.circular(6),
                                bottomRight: Radius.circular(6),
                              ),
                            ),
                          ),
                        ),
                        Center(
                          child: Text(
                            livro['capa']!,
                            style: const TextStyle(
                              fontFamily: 'ClashDisplay',
                              color: Color(0xFFF2C94C),
                              fontSize: 28,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          livro['titulo']!,
                          style: const TextStyle(
                            fontFamily: 'ClashDisplay',
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.w600,
                            height: 1.05,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          livro['autor']!,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0x22F2C94C),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            livro['materia']!,
                            style: const TextStyle(
                              color: Color(0xFFF2C94C),
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 22),
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Resumo',
                  style: TextStyle(
                    fontFamily: 'ClashDisplay',
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Livro de apoio para reforçar teoria, revisar fundamentos e aprofundar o conteúdo jurídico da matéria selecionada.',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 14,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 22),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFFF2C94C),
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                  child: const Text(
                    'ABRIR MATERIAL',
                    style: TextStyle(
                      fontFamily: 'ClashDisplay',
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final livros = _livrosFiltrados;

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
                        'Biblioteca Jurídica',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: 'ClashDisplay',
                          color: Colors.white,
                          fontSize: 26,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    InkWell(
                      borderRadius: BorderRadius.circular(999),
                      onTap: () {},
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
                          Icons.search_rounded,
                          color: Colors.white,
                          size: 21,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 28),
                Container(
                  padding: const EdgeInsets.fromLTRB(18, 18, 18, 18),
                  decoration: BoxDecoration(
                    color: const Color(0xFF181818),
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.04),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Acervo jurídico',
                        style: TextStyle(
                          fontFamily: 'ClashDisplay',
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '${livros.length} itens encontrados',
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                SizedBox(
                  height: 48,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: _filtros.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 10),
                    itemBuilder: (context, index) {
                      final filtro = _filtros[index];
                      final selecionado = filtro == _filtroSelecionado;

                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            _filtroSelecionado = filtro;
                          });
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 180),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            color: selecionado
                                ? const Color(0xFFF2C94C)
                                : const Color(0xFF181818),
                            borderRadius: BorderRadius.circular(999),
                            border: Border.all(
                              color: selecionado
                                  ? const Color(0xFFF2C94C)
                                  : const Color(0x22FFFFFF),
                            ),
                          ),
                          child: Center(
                            child: Text(
                              filtro,
                              style: TextStyle(
                                color: selecionado
                                    ? Colors.black
                                    : Colors.white70,
                                fontWeight: FontWeight.w600,
                                fontSize: 13,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 22),
                GridView.builder(
                  itemCount: livros.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 18,
                    crossAxisSpacing: 14,
                    childAspectRatio: 0.56,
                  ),
                  itemBuilder: (context, index) {
                    final livro = livros[index];
                    final cor = Color(int.parse(livro['cor']!));

                    return _BookCard(
                      titulo: livro['titulo']!,
                      autor: livro['autor']!,
                      materia: livro['materia']!,
                      capa: livro['capa']!,
                      cor: cor,
                      onTap: () => _abrirLivro(livro),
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

class _BookCard extends StatelessWidget {
  final String titulo;
  final String autor;
  final String materia;
  final String capa;
  final Color cor;
  final VoidCallback onTap;

  const _BookCard({
    super.key,
    required this.titulo,
    required this.autor,
    required this.materia,
    required this.capa,
    required this.cor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 230,
            decoration: BoxDecoration(
              color: cor,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: const Color(0x22F2C94C),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.22),
                  blurRadius: 12,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Stack(
              children: [
                // 🔥 BANDEIRINHA CLEAN (CANTO DIREITO)
                Positioned(
                  right: 10,
                  top: 10,
                  child: Icon(
                    Icons.bookmark_rounded,
                    color: Color(0xFFF2C94C),
                    size: 22,
                  ),
                ),

                // 🔥 CONTEÚDO DO LIVRO
                Padding(
                  padding: const EdgeInsets.fromLTRB(14, 18, 14, 14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        capa,
                        style: const TextStyle(
                          fontFamily: 'ClashDisplay',
                          color: Colors.white,
                          fontSize: 34,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        titulo,
                        maxLines: 4,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontFamily: 'ClashDisplay',
                          color: Colors.white,
                          fontSize: 20,
                          height: 1.05,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 10),

          Text(
            autor,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 13,
            ),
          ),

          const SizedBox(height: 8),

          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 6,
            ),
            decoration: BoxDecoration(
              color: const Color(0x22F2C94C),
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              materia,
              style: const TextStyle(
                color: Color(0xFFF2C94C),
                fontSize: 11,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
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