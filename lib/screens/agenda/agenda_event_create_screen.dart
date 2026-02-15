import 'package:flutter/material.dart';
import 'package:syncly_together/models/event.dart';
import 'package:syncly_together/models/memory.dart';
import 'package:syncly_together/services/event_service.dart';
import 'package:syncly_together/models/entry_type.dart';
import 'package:date_picker_timeline/date_picker_timeline.dart';

class AgendaEventCreateScreen extends StatefulWidget {
  static const routeName = '/agenda/event/create';
  const AgendaEventCreateScreen({Key? key}) : super(key: key);

  @override
  State<AgendaEventCreateScreen> createState() => _AgendaEventCreateScreenState();
}

class _AgendaEventCreateScreenState extends State<AgendaEventCreateScreen> {
  late EntryTypeEnum _inputTableType = EntryTypeEnum.event;
  late EventTypeEnum _selectedType = EventTypeEnum.outro;
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  DateTime _selectedValue = DateTime.now();

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.black54),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text('Novo evento', style: TextStyle(color: Colors.black87, fontWeight: FontWeight.w600)),
        centerTitle: true,
        actions: [
          TextButton(
            onPressed: () {},
            child: const Text('Salvar', style: TextStyle(color: Colors.blueAccent, fontSize: 18)),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Seletor Evento / Memória
            Container(
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Expanded(child: _buildToggleItem(EntryTypeEnum.event, _inputTableType == EntryTypeEnum.event)),
                  Expanded(child: _buildToggleItem(EntryTypeEnum.memory, _inputTableType == EntryTypeEnum.memory)),
                ],
              ),
            ),
            const SizedBox(height: 25),

            _buildLabel("Título"),
            _buildTextField("O que está acontecendo?", controller:_titleController),
            const SizedBox(height: 20),

            _buildLabel("Descrição"),
            _buildTextField("Adicione mais detalhes...", maxLines: 4, controller: _descriptionController),
            const SizedBox(height: 20),

            Row(
              children: [
                Expanded(child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildLabel("Data"),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        DatePicker(
                          DateTime.now(),
                          height: 100,
                          initialSelectedDate: DateTime.now(),
                          daysCount: 5,
                          locale: 'pt_BR',
                          selectionColor: Colors.black,
                          selectedTextColor: Colors.white,
                          onDateChange: (date) {
                            // New date selected
                            setState(() {
                              _selectedValue = date;
                            });
                          },
                        ),
                      ],
                  )
                  ],
                )),
                // Expanded(child: Column(
                //   crossAxisAlignment: CrossAxisAlignment.start,
                //   children: [
                //     _buildLabel("Time"),
                //     _buildTextField("10:30 AM"),
                //   ],
                // )),
              ],
            ),
            const SizedBox(height: 20),

            // _buildLabel("Add Photos"),
            // Row(
            //   children: [
            //     _buildAddPhotoButton(),
            //     const SizedBox(width: 10),
            //     _buildPhotoPreview('assets/photo1.png', const Color(0xFFD4B483)), // Cor bege da imagem
            //     const SizedBox(width: 10),
            //     _buildPhotoPreview('assets/photo2.png', const Color(0xFFB8D8D8)), // Cor azulada da imagem
            //   ],
            // ),
            // const SizedBox(height: 25),

            if (_inputTableType == EntryTypeEnum.event) ...[
              _buildLabel("Categoria"),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  _buildCategoryChip(EventTypeEnum.consulta.value),
                  _buildCategoryChip(EventTypeEnum.aniversario.value),
                  _buildCategoryChip(EventTypeEnum.reuniaoEscolar.value),
                  _buildCategoryChip(EventTypeEnum.feriado.value),
                  _buildCategoryChip(EventTypeEnum.outro.value),
                ],
              ),
              const SizedBox(height: 40),
            ],

            // Botão Principal
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: handleCreateEntry,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFADC6FF), // Azul claro da imagem
                  foregroundColor: const Color(0xFF1E3A5F), // Cor do texto
                  elevation: 0,
                  shape: const StadiumBorder(), // Isso cria o formato de pílula perfeitamente
                ),
                child: Text(
                  _inputTableType == EntryTypeEnum.event ? "Criar Evento" : "Criar Memoria",
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- Widgets Auxiliares ---

  Widget _buildToggleItem(EntryTypeEnum label, bool isSelected) {
    return GestureDetector(
      onTap: () => handleTableTypeSelection(label),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        margin: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          boxShadow: isSelected ? [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 4)] : [],
        ),
        child: Center(
          child: Text(label.value, style: TextStyle(color: isSelected ? Colors.black87 : Colors.grey, fontWeight: FontWeight.w500)),
        ),
        
      )
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(text, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.black87)),
    );
  }

  Widget _buildTextField(String hint, {int maxLines = 1, TextEditingController? controller}) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.grey),
        contentPadding: const EdgeInsets.all(15),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide(color: Colors.grey.shade300)),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide(color: Colors.grey.shade300)),
      ),
    );
  }

  Widget _buildAddPhotoButton() {
    return Container(
      width: 80, height: 80,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(15),
        color: Colors.grey.shade50,
      ),
      child: const Icon(Icons.add_photo_alternate_outlined, color: Colors.grey, size: 30),
    );
  }

  Widget _buildPhotoPreview(String path, Color placeholderColor) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: 80, height: 80,
          decoration: BoxDecoration(
            color: placeholderColor,
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        Positioned(
          top: -5, right: -5,
          child: Container(
            padding: const EdgeInsets.all(2),
            decoration: const BoxDecoration(color: Colors.black54, shape: BoxShape.circle),
            child: const Icon(Icons.close, size: 14, color: Colors.white),
          ),
        )
      ],
    );
  }

  Widget _buildCategoryChip(String label) {
    final bool isSelected = label == _selectedType.value;

    return GestureDetector(
      onTap: () => handleEventTypeSelection(label),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFFFE5CC) : Colors.grey[200],
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(label, style: TextStyle(color: isSelected ? Colors.brown : Colors.grey[600], fontWeight: FontWeight.w500)),
      )
    );
  }

  handleTableTypeSelection(EntryTypeEnum type) {
    // Lógica para lidar com a seleção do tipo de tabela
    setState(() {
      if (type == EntryTypeEnum.event) {
        _inputTableType = EntryTypeEnum.event;
      } else {
        _inputTableType = EntryTypeEnum.memory;
      }
    });
  }

  handleEventTypeSelection(String type) {
    // Lógica para lidar com a seleção do tipo de evento
    setState(() {
      _selectedType = EventTypeEnum.values.firstWhere((e) => e.value == type);
    });
  }

  Future<void>handleCreateEntry() async{
    // Lógica para criar o evento ou memória
    EventService eventService = EventService();
    print('Creating entry of type: $_inputTableType');

    if (_inputTableType == EntryTypeEnum.event) {
      // Criar evento
      Evento event = new Evento(
        titulo: _titleController.text,
        data: _selectedValue,
        descricao: _descriptionController.text,
        tipoEvento: _selectedType,
      );

      print(event.toJson());

      await eventService.createEvent(event);
      
      Navigator.pop(context);

      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Evento criado com sucesso!'),
            backgroundColor: Colors.lightBlue,
            duration: const Duration(seconds: 5),
          ),
        );
    } else {
      // Criar memória

      Memory memory = new Memory(
        titulo: _titleController.text,
        data: _selectedValue,
        descricao: _descriptionController.text,
      );
    }
  }
}
