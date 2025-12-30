import 'package:flutter/material.dart';
import '../../models/event.dart';
import 'data.dart'; // Importa o modelo de dados (Evento)

// --- A. Segmented Control ---
class AgendaSegmentedControl extends StatelessWidget {
  final bool isCalendarSelected;
  final ValueChanged<bool> onSelectionChanged;

  const AgendaSegmentedControl({
    super.key,
    required this.isCalendarSelected,
    required this.onSelectionChanged,
  });

  @override
  Widget build(BuildContext context) {
    // Definindo a cor principal
    const Color primaryColor = Color(0xFF6495ED);

    Widget buildSegment(String text, bool isSelected, bool isCalendar) {
      return Expanded(
        child: GestureDetector(
          onTap: () => onSelectionChanged(isCalendar),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            decoration: BoxDecoration(
              color: isSelected ? primaryColor : Colors.transparent,
              borderRadius: BorderRadius.circular(30),
            ),
            child: Center(
              child: Text(
                text,
                style: TextStyle(
                  color: isSelected ? Colors.white : Colors.black87,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(5.0),
      decoration: BoxDecoration(
        color: const Color(0xFFF0F0F0),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          buildSegment('Calendário', isCalendarSelected, true),
          buildSegment('Lista', !isCalendarSelected, false),
        ],
      ),
    );
  }
}

// --- B. Calendário (Grade) ---
class AgendaCalendarView extends StatefulWidget {
  const AgendaCalendarView({
    super.key,
    required this.selectedDate,
    required this.onDaySelected,
  });

  final DateTime selectedDate;
  final ValueChanged<DateTime> onDaySelected;

  @override
  State<AgendaCalendarView> createState() => _AgendaCalendarViewState();
}

class _AgendaCalendarViewState extends State<AgendaCalendarView> {
  late DateTime _focusedMonth;

  @override
  void initState() {
    super.initState();
    _focusedMonth = DateTime(widget.selectedDate.year, widget.selectedDate.month);
  }

  void _goToPreviousMonth() {
    setState(() {
      _focusedMonth = DateTime(_focusedMonth.year, _focusedMonth.month - 1);
    });
  }

  void _goToNextMonth() {
    setState(() {
      _focusedMonth = DateTime(_focusedMonth.year, _focusedMonth.month + 1);
    });
  }

  @override
  Widget build(BuildContext context) {
    const List<String> diasSemana = ['D', 'S', 'T', 'Q', 'Q', 'S', 'S'];
    // TODO: I need route with events by month on backend
    const Map<int, bool> eventos = {9: true, 12: true, 23: true};
    final firstDayOfMonth = DateTime(_focusedMonth.year, _focusedMonth.month, 1);
    final lastDayOfMonth = DateTime(_focusedMonth.year, _focusedMonth.month + 1, 0);
    final int daysInMonth = lastDayOfMonth.day;
    final int firstWeekday = firstDayOfMonth.weekday % 7; // 0=Domingo
    final List<int?> diasDoMes = [
      ...List<int?>.filled(firstWeekday, null),
      ...List<int>.generate(daysInMonth, (i) => i + 1),
    ];

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            IconButton(
              icon: const Icon(Icons.arrow_back_ios, size: 18),
              onPressed: _goToPreviousMonth,
            ),
            Text(
              '${_focusedMonth.month.toString().padLeft(2, '0')}/${_focusedMonth.year}',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            IconButton(
              icon: const Icon(Icons.arrow_forward_ios, size: 18),
              onPressed: _goToNextMonth,
            ),
          ],
        ),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 7,
            mainAxisSpacing: 10,
            crossAxisSpacing: 5,
            childAspectRatio: 1.0,
          ),
          itemCount: 7 + diasDoMes.length,
          itemBuilder: (context, index) {
            if (index < 7) {
              return Center(
                child: Text(
                  diasSemana[index],
                  style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.grey),
                ),
              );
            }
            final dia = diasDoMes[index - 7];
            if (dia == null) return Container();
            final isSelectedDay = _focusedMonth.year == widget.selectedDate.year &&
                _focusedMonth.month == widget.selectedDate.month &&
                dia == widget.selectedDate.day;
            final hasEvent = eventos.containsKey(dia);
            return GestureDetector(
              onTap: () {
                final newDate = DateTime(_focusedMonth.year, _focusedMonth.month, dia);
                widget.onDaySelected(newDate);
              },
              child: Column(
                children: [
                  Container(
                    width: 35,
                    height: 35,
                    decoration: BoxDecoration(
                      color: isSelectedDay ? const Color(0xFFF9A825) : Colors.transparent,
                      borderRadius: BorderRadius.circular(17.5),
                    ),
                    child: Center(
                      child: Text(
                        '$dia',
                        style: TextStyle(
                          color: isSelectedDay ? Colors.white : Colors.black87,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                  if (hasEvent && !isSelectedDay)
                    Padding(
                      padding: const EdgeInsets.only(top: 2.0),
                      child: Container(
                        width: 5,
                        height: 5,
                        decoration: BoxDecoration(
                          color: Colors.pink,
                          borderRadius: BorderRadius.circular(2.5),
                        ),
                      ),
                    ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}

// --- C. Lista de Eventos ---
class AgendaEventList extends StatelessWidget {
  final List<Evento> eventos;

  const AgendaEventList({super.key, required this.eventos});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const Text(
          'Eventos',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 15),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: eventos.length,
          itemBuilder: (context, index) {
            final evento = eventos[index];
            final Color cardColor = index % 2 == 0 ? const Color(0xFFE8F5E9) : const Color(0xFFFFFBE0);

            return _buildEventCard(evento, cardColor);
          },
        ),
      ],
    );
  }
  
  // Card individual do Evento
  Widget _buildEventCard(Evento evento, Color color) {
    // ... Implementação do Event Card
    return Padding(
      padding: const EdgeInsets.only(bottom: 15.0),
      child: Container(
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(15.0),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            // Ícone
            Container(
              padding: const EdgeInsets.all(8.0),
              decoration: BoxDecoration(
                color: color == const Color(0xFFE8F5E9) ? Colors.lightGreen.withOpacity(0.5) : Colors.amber.withOpacity(0.5),
                borderRadius: BorderRadius.circular(10.0),
              ),
              child: Icon(
                color == const Color(0xFFE8F5E9) ? Icons.school_outlined : Icons.star_border,
                color: Colors.black54,
              ),
            ),
            const SizedBox(width: 15),
            // Detalhes do Evento
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    evento.titulo,
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  // Text(
                  //   evento.dataHora,
                  //   style: const TextStyle(color: Colors.black87),
                  // ),
                  // Text(
                  //   evento.local,
                  //   style: const TextStyle(color: Colors.grey),
                  // ),
                ],
              ),
            ),
            // Fotos dos Participantes
            // Row(
            //   children: evento.fotosParticipantes.map((_) {
            //     return Padding(
            //       padding: const EdgeInsets.only(left: 4.0),
            //       child: Container(
            //         width: 20,
            //         height: 20,
            //         decoration: BoxDecoration(
            //           color: Colors.grey,
            //           borderRadius: BorderRadius.circular(10),
            //           border: Border.all(color: Colors.white, width: 1.5),
            //         ),
            //       ),
            //     );
            //   }).toList(),
            // ),
          ],
        ),
      ),
    );
  }
}