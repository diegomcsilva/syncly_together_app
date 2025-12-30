import 'package:flutter/material.dart';
import '../../models/event.dart';
import 'data.dart';
import 'agenda_components.dart';

// --- Tela Principal (StatefulWidget para gerenciar a Bottom Bar) ---
class AgendaFamiliar extends StatefulWidget {
  static const String routeName = '/agenda_familiar_old';
  const AgendaFamiliar({super.key});

  @override
  State<AgendaFamiliar> createState() => _AgendaFamiliarState();
}

class _AgendaFamiliarState extends State<AgendaFamiliar> {
  int _selectedIndex = 0; // Índice da Bottom Navigation Bar
  bool isCalendarSelected = true; // Para o Segmented Control (Calendário/Lista)
  DateTime _selectedDate = DateTime.now();
  late DateTime _focusedMonth;
  int? _selectedDay;

  @override
  void initState() {
    super.initState();
    _focusedMonth = DateTime.now();
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const SizedBox(height: 10),
            _buildSegmentedControl(),
            const SizedBox(height: 20),
            if (isCalendarSelected)
              _buildCalendarView(context),
                // Se quiser manter a lista, pode adicionar else para exibir a lista
            const SizedBox(height: 30),
            _buildEventList(),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNavigationBar(),
      floatingActionButton: _buildFloatingActionButton(),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }

  // --- 1. AppBar (Barra Superior) ---
  AppBar _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      // leading: IconButton(
      //   icon: const Icon(Icons.menu, color: Colors.grey),
      //   onPressed: () {},
      // ),
      title: const Text(
        'Agenda Familiar',
        style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
      ),
      centerTitle: true,
      actions: <Widget>[
        IconButton(
          icon: const Icon(Icons.filter_list, color: Colors.grey),
          onPressed: () {},
        ),
      ],
    );
  }

  // --- 2. Segmented Control (Calendário/Lista) ---
  Widget _buildSegmentedControl() {
    return Container(
      padding: const EdgeInsets.all(5.0),
      decoration: BoxDecoration(
        color: const Color(0xFFF0F0F0),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Expanded(
            child: GestureDetector(
              onTap: () => setState(() => isCalendarSelected = true),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                decoration: BoxDecoration(
                  color: isCalendarSelected ? const Color(0xFF6495ED) : Colors.transparent,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Center(
                  child: Text(
                    'Calendário',
                    style: TextStyle(
                      color: isCalendarSelected ? Colors.white : Colors.black87,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: GestureDetector(
              onTap: () => setState(() => isCalendarSelected = false),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                decoration: BoxDecoration(
                  color: !isCalendarSelected ? const Color(0xFF6495ED) : Colors.transparent,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Center(
                  child: Text(
                    'Lista',
                    style: TextStyle(
                      color: !isCalendarSelected ? Colors.white : Colors.black87,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --- 3. Corpo do Calendário (Simulação de Grade) ---
  Widget _buildCalendarView(BuildContext context) {
    // Dias da semana
    const List<String> diasSemana = ['D', 'S', 'T', 'Q', 'Q', 'S', 'S'];
    // Exemplo de eventos
    const Map<int, bool> eventos = {9: true, 12: true, 23: true};
    final firstDayOfMonth = DateTime(_selectedDate.year, _selectedDate.month, 1);
    final lastDayOfMonth = DateTime(_selectedDate.year, _selectedDate.month + 1, 0);
    final int daysInMonth = lastDayOfMonth.day;
    final int firstWeekday = firstDayOfMonth.weekday % 7; // 0=Domingo
    final List<int?> diasDoMes = List<int?>.filled(firstWeekday, null)
      ..addAll(List<int>.generate(daysInMonth, (i) => i + 1));

    return Column(
      children: [
        // Navegação Mês
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            IconButton(
              icon: const Icon(Icons.arrow_back_ios, size: 18),
              onPressed: () {
                setState(() {
                  _focusedMonth = DateTime(_focusedMonth.year, _focusedMonth.month - 1);
                  _selectedDay = null;
                });
              },
            ),
            Text(
              '${_focusedMonth.month.toString().padLeft(2, '0')}/${_focusedMonth.year}',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            IconButton(
              icon: const Icon(Icons.arrow_forward_ios, size: 18),
              onPressed: () {
                setState(() {
                  _focusedMonth = DateTime(_focusedMonth.year, _focusedMonth.month + 1);
                  _selectedDay = null;
                });
              },
            ),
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
            childAspectRatio: 1.0, // Para que as células sejam quadradas
          ),
          itemCount: 7 + diasDoMes.length, // 7 dias da semana + dias do mês
          itemBuilder: (context, index) {
            if (index < 7) {
              // Cabeçalho dos Dias da Semana
              return Center(
                child: Text(
                  diasSemana[index],
                  style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.grey),
                ),
              );
            }

            final dia = diasDoMes[index - 7];
            if (dia == null) {
              return Container(); // Célula vazia para preenchimento
            }

            // Células dos Dias
            final isSelectedDay = _selectedDay == dia;
            final hasEvent = eventos.containsKey(dia);
            return GestureDetector(
              onTap: () => setState(() => _selectedDay = dia),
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

  // --- 4. Lista de Próximos Eventos ---
  Widget _buildEventList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const Text(
          'Próximos Eventos',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 15),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: eventosMock.length,
          itemBuilder: (context, index) {
            final evento = eventosMock[index];
            final Color cardColor = index % 2 == 0 ? const Color(0xFFE8F5E9) : const Color(0xFFFFFBE0); // Cores de fundo diferentes

            return _buildEventCard(evento, cardColor);
          },
        ),
      ],
    );
  }

  Widget _buildEventCard(Evento evento, Color color) {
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
            // Ícone de Capelo/Estrela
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
            // Fotos dos Participantes (Simulação com Placeholders)
            // Row(
            //   children: evento.fotosParticipantes.map((_) {
            //     return Padding(
            //       padding: const EdgeInsets.only(left: 4.0),
            //       child: Container(
            //         width: 20,
            //         height: 20,
            //         decoration: BoxDecoration(
            //           color: Colors.grey, // Cor de fundo para o placeholder
            //           borderRadius: BorderRadius.circular(10),
            //           border: Border.all(color: Colors.white, width: 1.5),
            //         ),
            //         // Você colocaria Image.asset ou CircleAvatar aqui
            //       ),
            //     );
            //   }).toList(),
            // ),
          ],
        ),
      ),
    );
  }

  // --- Bottom Navigation Bar ---
  Widget _buildBottomNavigationBar() {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed, // Necessário para 4 ou mais itens
      backgroundColor: Colors.white,
      selectedItemColor: Colors.blue,
      unselectedItemColor: Colors.grey,
      showUnselectedLabels: true,
      currentIndex: _selectedIndex,
      onTap: _onItemTapped,
      items: const <BottomNavigationBarItem>[
        BottomNavigationBarItem(
          icon: Icon(Icons.calendar_today_outlined),
          label: 'Agenda',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.book_outlined),
          label: 'Diário',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.people_alt_outlined),
          label: 'Família',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person_outline),
          label: 'Perfil',
        ),
      ],
    );
  }

  // --- Floating Action Button (Botão +) ---
  Widget _buildFloatingActionButton() {
    return FloatingActionButton(
      onPressed: () {},
      backgroundColor: Colors.orange.shade600, // Cor laranja
      child: const Icon(Icons.add, color: Colors.white, size: 30),
    );
  }
}