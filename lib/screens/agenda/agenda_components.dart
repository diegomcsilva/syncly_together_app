import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // Importante adicionar
import '../../models/event.dart';
import '../../providers/event_provider.dart'; // Importe seu provider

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
    final newDate = DateTime(_focusedMonth.year, _focusedMonth.month - 1, 1);
    setState(() {
      _focusedMonth = newDate;
    });
    // 1. Atualiza a data focada para o novo mês
    context.read<EventProvider>().setFocusedDate(newDate);
    // 2. Carrega os eventos se necessário
    context.read<EventProvider>().loadEvents(newDate.month, newDate.year);
  }

  void _goToNextMonth() {
    final newDate = DateTime(_focusedMonth.year, _focusedMonth.month + 1, 1);
    setState(() {
      _focusedMonth = newDate;
    });
    context.read<EventProvider>().setFocusedDate(newDate);
    context.read<EventProvider>().loadEvents(newDate.month, newDate.year);
  }

  @override
  Widget build(BuildContext context) {
    final eventProvider = context.watch<EventProvider>();
    // A CHAVE DEVE SER IDÊNTICA À USADA NO PROVIDER: "ano-mês"
    final String monthKey = "${_focusedMonth.year}-${_focusedMonth.month}";
    // BUSCA DIRETO NO MAPA DO PROVIDER PELO MÊS VISÍVEL
    final List<Evento> eventsOfVisibleMonth = eventProvider.eventsByMonth[monthKey] ?? [];
    // CRIA O SET APENAS COM OS DIAS DESTE MÊS ESPECÍFICO

    final Set<int> daysWithEvents = eventsOfVisibleMonth.map((e) => e.date.day).toSet();

    const List<String> diasSemana = ['D', 'S', 'T', 'Q', 'Q', 'S', 'S'];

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
        // Cabeçalho do Mês
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            IconButton(icon: const Icon(Icons.arrow_back_ios, size: 18), onPressed: _goToPreviousMonth),
            Text(
              '${_focusedMonth.month.toString().padLeft(2, '0')}/${_focusedMonth.year}',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            IconButton(icon: const Icon(Icons.arrow_forward_ios, size: 18), onPressed: _goToNextMonth),
          ],
        ),
        // Grade do Calendário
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
              return Center(child: Text(diasSemana[index], style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)));
            }
            final dia = diasDoMes[index - 7];
            if (dia == null) return Container();

            final isSelectedDay = widget.selectedDate.day == dia &&
              widget.selectedDate.month == _focusedMonth.month &&
              widget.selectedDate.year == _focusedMonth.year;

            // A verificação 'hasEvent' agora será segura pois 'daysWithEvents' 
            // só contém dias do mês que você está visualizando no momento.
            final hasEvent = daysWithEvents.contains(dia);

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
                  // Indicador de evento (Bolinha rosa)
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
  final List<Evento> eventos; // Removido o nulo para facilitar

  const AgendaEventList({super.key, required this.eventos});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const Text(
          'Próximos compromissos',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 15),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: eventos.length,
          itemBuilder: (context, index) {
            final evento = eventos[index];
            // Alterna cores entre verde claro e amarelo claro
            final Color cardColor = index % 2 == 0 ? const Color(0xFFE8F5E9) : const Color(0xFFFFFBE0);
            return _buildEventCard(evento, cardColor);
          },
        ),
      ],
    );
  }
  
  // Card individual do Evento
  Widget _buildEventCard(Evento evento, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Container(
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(15.0),
        ),
        child: Row(
          children: [
            // Círculo de cor lateral
            Container(
              width: 4,
              height: 40,
              decoration: BoxDecoration(
                color: color == const Color(0xFFE8F5E9) ? Colors.green : Colors.orange,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    evento.titulo, // Verifique se no seu model é titulo ou title
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "${evento.date.hour}:${evento.date.minute.toString().padLeft(2, '0')}",
                    style: TextStyle(color: Colors.grey[700]),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}