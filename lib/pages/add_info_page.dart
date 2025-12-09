import 'package:flutter/material.dart';
import '../models/information_model.dart';
import '../services/information_service.dart';

class AddInfoPage extends StatefulWidget {
  final String currentUserId; // ← user login yang dikirim dari InfoListPage

  const AddInfoPage({
    super.key,
    required this.currentUserId,
  });

  @override
  State<AddInfoPage> createState() => _AddInfoPageState();
}

class _AddInfoPageState extends State<AddInfoPage> {
  final _formKey = GlobalKey<FormState>();
  final InformationService _service = InformationService();

  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _contentController = TextEditingController();
  final TextEditingController _imageUrlController = TextEditingController();
  final TextEditingController _eventDateController = TextEditingController();
  final TextEditingController _registrationController = TextEditingController();

  // ===========================
  // DATE PICKER (BESOK+)
  // ===========================
  Future<void> pickDate(TextEditingController controller) async {
    final today = DateTime.now();
    final tomorrow = today.add(const Duration(days: 1));

    final selected = await showDatePicker(
      context: context,
      initialDate: tomorrow,
      firstDate: tomorrow,
      lastDate: DateTime(2100),
    );

    if (selected != null) {
      controller.text = "${selected.year}-${selected.month}-${selected.day}";
    }
  }

  // ===========================
  // SIMPAN DATA
  // ===========================
  Future<void> saveInfo() async {
    if (!_formKey.currentState!.validate()) return;

    final newInfo = InformationModel(
      id: "",
      title: _titleController.text,
      content: _contentController.text,
      imageUrl: _imageUrlController.text,
      event_date: _eventDateController.text,
      registration: _registrationController.text,
      creatorId: widget.currentUserId, // ← dipakai langsung, benar!
    );

    await _service.addInfo(newInfo);
    Navigator.pop(context, true); // refresh list
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Buat Acara",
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
                    v == null || v.isEmpty ? "Konten wajib diisi" : null,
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
                onTap: () => pickDate(_eventDateController),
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
                  if (v == null || v.isEmpty) return "Link pendaftaran wajib diisi";
                  if (!v.startsWith("http")) return "Masukkan link yang valid";
                  return null;
                },
              ),

              const SizedBox(height: 26),

              // BUTTON SAVE
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  textStyle: const TextStyle(fontSize: 16),
                ),
                onPressed: saveInfo,
                child: const Text("Buat Acara"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
