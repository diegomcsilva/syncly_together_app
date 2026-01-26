import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:syncly_together/providers/event_provider.dart';
import 'package:syncly_together/screens/agenda/agenda_components.dart';

class AgendaBody extends StatefulWidget {
  const AgendaBody({super.key});

  @override
  State<AgendaBody> createState() => _AgendaBodyState();
}

class _AgendaBodyState extends State<AgendaBody> {
  @override
  void initState() {
    super.initState();
    // DISPARA O CARREGAMENTO INICIAL
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final now = DateTime.now();
      context.read<EventProvider>().loadEvents(now.month, now.year);
    });
  }

  void _handleDateSelection(DateTime newDate) {
    final provider = context.read<EventProvider>();
    if (newDate.month != provider.focusedDate.month || newDate.year != provider.focusedDate.year) {
      provider.loadEvents(newDate.month, newDate.year);
    }
    provider.setFocusedDate(newDate);
  }

  @override
  Widget build(BuildContext context) {
    final eventProvider = context.watch<EventProvider>();
    final focusedDate = eventProvider.focusedDate;

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const SizedBox(height: 20),
          AgendaCalendarView(
            selectedDate: focusedDate,
            onDaySelected: _handleDateSelection,
          ),
          const SizedBox(height: 30),
          _buildEventList(eventProvider),
        ],
      ),
    );
  }

  Widget _buildEventList(EventProvider eventProvider) {
    final filteredEvents = eventProvider.eventsOfSelectedDay;
    final selectedDate = eventProvider.focusedDate;

    if (eventProvider.isLoading) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(20.0),
          child: CircularProgressIndicator(),
        ),
      );
    }

    if (filteredEvents.isEmpty) {
      final formattedDate = '${selectedDate.day}/${selectedDate.month}';
      return Center(
        child: Padding(
          padding: const EdgeInsets.only(top: 20.0),
          child: Text('Nenhum evento para o dia $formattedDate'),
        ),
      );
    }

    return AgendaEventList(eventos: filteredEvents);
  }
}