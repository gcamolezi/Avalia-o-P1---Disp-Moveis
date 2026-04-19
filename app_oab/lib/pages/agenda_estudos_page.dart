import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

class AgendaEstudosPage extends StatefulWidget {
  const AgendaEstudosPage({super.key});

  @override
  State<AgendaEstudosPage> createState() => _AgendaEstudosPageState();
}

class _AgendaEstudosPageState extends State<AgendaEstudosPage> {
  DateTime _focusedDay = DateTime.now();
  DateTime _selectedDay = DateTime.now();
  CalendarFormat _calendarFormat = CalendarFormat.week;
  int _navSelecionado = 1;

  final Map<DateTime, List<EstudoTarefa>> _eventos = {};

  DateTime _normalizarData(DateTime data) {
    return DateTime(data.year, data.month, data.day);
  }

  List<EstudoTarefa> get _tarefasDoDia {
    final chave = _normalizarData(_selectedDay);
    return _eventos[chave] ?? [];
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

  void _adicionarTarefa() {
    final controller = TextEditingController();
    int duracaoSelecionada = 30;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF1A1A1A),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (_) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: EdgeInsets.fromLTRB(
                20,
                20,
                20,
                MediaQuery.of(context).viewInsets.bottom + 20,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Center(
                    child: Text(
                      'Novo estudo',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  TextField(
                    controller: controller,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: 'Ex: Direito Penal',
                      hintStyle: const TextStyle(color: Colors.white38),
                      filled: true,
                      fillColor: const Color(0xFF232323),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  const Text(
                    'Tempo de estudo',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [30, 60, 90].map((tempo) {
                      final selecionado = duracaoSelecionada == tempo;

                      return GestureDetector(
                        onTap: () {
                          setModalState(() {
                            duracaoSelecionada = tempo;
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
                                : const Color(0xFF232323),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: selecionado
                                  ? const Color(0xFFF2C94C)
                                  : Colors.white10,
                            ),
                          ),
                          child: Text(
                            '$tempo min',
                            style: TextStyle(
                              color: selecionado
                                  ? Colors.black
                                  : Colors.white70,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 22),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: () {
                        final texto = controller.text.trim();
                        if (texto.isEmpty) return;

                        final chave = _normalizarData(_selectedDay);

                        setState(() {
                          _eventos.putIfAbsent(chave, () => []);
                          _eventos[chave]!.add(
                            EstudoTarefa(
                              titulo: texto,
                              duracaoMinutos: duracaoSelecionada,
                            ),
                          );
                        });

                        Navigator.pop(context);
                      },
                      style: FilledButton.styleFrom(
                        backgroundColor: const Color(0xFFF2C94C),
                        foregroundColor: Colors.black,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: const Text(
                        'Salvar',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  List<EstudoTarefa> _getEventosDoDia(DateTime day) {
    final chave = _normalizarData(day);
    return _eventos[chave] ?? [];
  }

  int _quantidadeConcluidasDoDia(DateTime day) {
    final tarefas = _getEventosDoDia(day);
    return tarefas.where((t) => t.concluida).length;
  }

  void _toggleConcluida(int index) {
    final chave = _normalizarData(_selectedDay);

    setState(() {
      final tarefa = _eventos[chave]![index];
      tarefa.concluida = !tarefa.concluida;
    });
  }

  void _removerTarefa(int index) {
    final chave = _normalizarData(_selectedDay);

    setState(() {
      _eventos[chave]!.removeAt(index);

      if (_eventos[chave]!.isEmpty) {
        _eventos.remove(chave);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final totalTarefas = _tarefasDoDia.length;
    final concluidas = _tarefasDoDia.where((t) => t.concluida).length;

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: const Color(0xFF121212),
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Agenda de Estudos',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 90),
        child: FloatingActionButton(
          onPressed: _adicionarTarefa,
          backgroundColor: const Color(0xFFF2C94C),
          foregroundColor: Colors.black,
          child: const Icon(Icons.add),
        ),
      ),
      body: SafeArea(
        child: Stack(
          children: [
            ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 120),
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF181818),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: TableCalendar(
                    locale: 'pt_BR',
                    firstDay: DateTime.utc(2020, 1, 1),
                    lastDay: DateTime.utc(2035, 12, 31),
                    focusedDay: _focusedDay,
                    selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
                    calendarFormat: _calendarFormat,
                    eventLoader: _getEventosDoDia,
                    headerStyle: const HeaderStyle(
                      titleCentered: true,
                      formatButtonVisible: false,
                      titleTextStyle: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                      leftChevronIcon:
                          Icon(Icons.chevron_left, color: Colors.white),
                      rightChevronIcon:
                          Icon(Icons.chevron_right, color: Colors.white),
                    ),
                    daysOfWeekStyle: const DaysOfWeekStyle(
                      weekdayStyle: TextStyle(color: Colors.white70),
                      weekendStyle: TextStyle(color: Colors.white70),
                    ),
                    calendarStyle: const CalendarStyle(
                      defaultTextStyle: TextStyle(color: Colors.white),
                      weekendTextStyle: TextStyle(color: Colors.white),
                      outsideTextStyle: TextStyle(color: Colors.white24),
                      todayDecoration: BoxDecoration(
                        color: Color(0x33F2C94C),
                        shape: BoxShape.circle,
                      ),
                      selectedDecoration: BoxDecoration(
                        color: Color(0xFFF2C94C),
                        shape: BoxShape.circle,
                      ),
                      selectedTextStyle: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.w700,
                      ),
                      markerDecoration: BoxDecoration(
                        color: Color(0xFFF2C94C),
                        shape: BoxShape.circle,
                      ),
                    ),
                    calendarBuilders: CalendarBuilders(
                      markerBuilder: (context, day, events) {
                        if (events.isEmpty) return const SizedBox.shrink();

                        final concluidasNoDia = _quantidadeConcluidasDoDia(day);
                        final todasConcluidas =
                            concluidasNoDia == events.length && events.isNotEmpty;

                        return Positioned(
                          bottom: 6,
                          child: Container(
                            width: 7,
                            height: 7,
                            decoration: BoxDecoration(
                              color: todasConcluidas
                                  ? Colors.greenAccent
                                  : const Color(0xFFF2C94C),
                              shape: BoxShape.circle,
                            ),
                          ),
                        );
                      },
                    ),
                    onDaySelected: (selectedDay, focusedDay) {
                      setState(() {
                        _selectedDay = selectedDay;
                        _focusedDay = focusedDay;
                      });
                    },
                    onFormatChanged: (format) {
                      setState(() {
                        _calendarFormat = format;
                      });
                    },
                  ),
                ),
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF181818),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: const Color(0x22F2C94C),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Icon(
                          Icons.checklist_rounded,
                          color: Color(0xFFF2C94C),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'To-do do dia',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '$concluidas de $totalTarefas concluídas',
                              style: const TextStyle(
                                color: Colors.white54,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                if (_tarefasDoDia.isEmpty)
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: const Color(0xFF181818),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: const Text(
                      'Nenhum estudo planejado para este dia.',
                      style: TextStyle(
                        color: Colors.white54,
                        fontSize: 14,
                      ),
                    ),
                  )
                else
                  ...List.generate(_tarefasDoDia.length, (index) {
                    final tarefa = _tarefasDoDia[index];

                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: const Color(0xFF181818),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: tarefa.concluida
                              ? Colors.greenAccent.withOpacity(0.35)
                              : Colors.white10,
                        ),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          GestureDetector(
                            onTap: () => _toggleConcluida(index),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 180),
                              margin: const EdgeInsets.only(top: 2),
                              width: 24,
                              height: 24,
                              decoration: BoxDecoration(
                                color: tarefa.concluida
                                    ? Colors.greenAccent
                                    : Colors.transparent,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: tarefa.concluida
                                      ? Colors.greenAccent
                                      : Colors.white38,
                                  width: 2,
                                ),
                              ),
                              child: tarefa.concluida
                                  ? const Icon(
                                      Icons.check,
                                      size: 16,
                                      color: Colors.black,
                                    )
                                  : null,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  tarefa.titulo,
                                  style: TextStyle(
                                    color: tarefa.concluida
                                        ? Colors.white38
                                        : Colors.white,
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    decoration: tarefa.concluida
                                        ? TextDecoration.lineThrough
                                        : TextDecoration.none,
                                    decorationColor: Colors.white38,
                                    decorationThickness: 2,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 6,
                                  ),
                                  decoration: BoxDecoration(
                                    color: tarefa.concluida
                                        ? Colors.greenAccent.withOpacity(0.14)
                                        : const Color(0x22F2C94C),
                                    borderRadius: BorderRadius.circular(999),
                                  ),
                                  child: Text(
                                    '${tarefa.duracaoMinutos} min',
                                    style: TextStyle(
                                      color: tarefa.concluida
                                          ? Colors.greenAccent
                                          : const Color(0xFFF2C94C),
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            onPressed: () => _removerTarefa(index),
                            icon: const Icon(
                              Icons.delete_outline_rounded,
                              color: Colors.white38,
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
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

class EstudoTarefa {
  final String titulo;
  final int duracaoMinutos;
  bool concluida;

  EstudoTarefa({
    required this.titulo,
    required this.duracaoMinutos,
    this.concluida = false,
  });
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
      Icons.menu_book_outlined,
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