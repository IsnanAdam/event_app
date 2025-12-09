import 'package:flutter/material.dart';
import '../models/information_model.dart';
import '../services/information_service.dart';

class EditInfoPage extends StatefulWidget {
  final InformationModel info;

  const EditInfoPage({super.key, required this.info});

  @override
  State<EditInfoPage> createState() => _EditInfoPageState();
}

class _EditInfoPageState extends State<EditInfoPage> {
  final _formKey = GlobalKey<FormState>();
  final InformationService _service = InformationService();

  late TextEditingController _titleController;
  late TextEditingController _contentController;
  late TextEditingController _imageUrlController;
  late TextEditingController _eventDateController;
  late TextEditingController _registrationController;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.info.title);
    _contentController = TextEditingController(text: widget.info.content);
    _imageUrlController = TextEditingController(text: widget.info.imageUrl);
    _eventDateController = TextEditingController(text: widget.info.event_date);
    _registrationController =
        TextEditingController(text: widget.info.registration);
  }

  // ============================
  // PICK DATE (bisa besok+)
  // ============================
  Future<void> pickDate() async {
    final today = DateTime.now();
    final tomorrow = today.add(const Duration(days: 1));

    final selected = await showDatePicker(
      context: context,
      initialDate: DateTime.tryParse(_eventDateController.text) ?? tomorrow,
      firstDate: tomorrow,
      lastDate: DateTime(2100),
    );

    if (selected != null) {
      _eventDateController.text =
          "${selected.year}-${selected.month}-${selected.day}";
    }
  }

  // ============================
  // SIMPAN UPDATE
  // ============================
  Future<void> updateInfo() async {
    if (!_formKey.currentState!.validate()) return;

    final updatedInfo = InformationModel(
      id: widget.info.id,
      title: _titleController.text,
      content: _contentController.text,
      event_date: _eventDateController.text,
      imageUrl: _imageUrlController.text,
      registration: _registrationController.text,
      creatorId: widget.info.creatorId, // PENTING!
    );

    await _service.updateInfo(widget.info.id, updatedInfo);
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Edit Acara",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.blueAccent,
        iconTheme: const IconThemeData(color: Colors.white),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              // TITLE
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: "Judul Acara",
                  border: OutlineInputBorder(),
                ),
                validator: (v) =>
                    v == null || v.isEmpty ? "Judul wajib diisi" : null,
              ),
              const SizedBox(height: 16),

              // CONTENT
              TextFormField(
                controller: _contentController,
                maxLines: 4,
                decoration: const InputDecoration(
                  labelText: "Deskripsi",
                  border: OutlineInputBorder(),
                ),
                validator: (v) =>
                    v == null || v.isEmpty ? "Deskripsi wajib diisi" : null,
              ),
              const SizedBox(height: 16),

              // IMAGE URL
              TextFormField(
                controller: _imageUrlController,
                decoration: const InputDecoration(
                  labelText: "Link Gambar (imageUrl)",
                  border: OutlineInputBorder(),
                ),
                validator: (v) =>
                    v == null || v.isEmpty ? "Link gambar wajib diisi" : null,
              ),
              const SizedBox(height: 16),

              // EVENT DATE
              TextFormField(
                controller: _eventDateController,
                readOnly: true,
                decoration: const InputDecoration(
                  labelText: "Tanggal Acara",
                  border: OutlineInputBorder(),
                  suffixIcon: Icon(Icons.calendar_month),
                ),
                onTap: pickDate,
              ),
              const SizedBox(height: 16),

              // REGISTRATION LINK
              TextFormField(
                controller: _registrationController,
                decoration: const InputDecoration(
                  labelText: "Link Pendaftaran",
                  border: OutlineInputBorder(),
                ),
                validator: (v) {
                  if (v == null || v.isEmpty) return "Link wajib diisi";
                  if (!v.startsWith("http")) return "Masukkan link valid";
                  return null;
                },
              ),

              const SizedBox(height: 26),

              // BUTTON UPDATE
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  textStyle: const TextStyle(fontSize: 16),
                ),
                onPressed: updateInfo,
                child: const Text("Simpan Perubahan"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
