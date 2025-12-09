import 'package:flutter/material.dart';
import '../models/information_model.dart';
import '../services/information_service.dart';
import 'edit_info_page.dart';

class DetailInfoPage extends StatefulWidget {
  final InformationModel info;
  final String currentUserId;

  const DetailInfoPage({
    super.key,
    required this.info,
    required this.currentUserId,
  });

  @override
  State<DetailInfoPage> createState() => _DetailInfoPageState();
}

class _DetailInfoPageState extends State<DetailInfoPage> {
  final InformationService _service = InformationService();
  bool isDeleting = false;

  Future<void> deleteInfo() async {
    final confirm = await showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Hapus Acara"),
        content: const Text("Apakah Anda yakin ingin menghapus acara ini?"),
        actions: [
          TextButton(
            child: const Text("Batal"),
            onPressed: () => Navigator.pop(context, false),
          ),
          TextButton(
            child: const Text("Hapus", style: TextStyle(color: Colors.red)),
            onPressed: () => Navigator.pop(context, true),
          ),
        ],
      ),
    );

    if (confirm != true) return;

    setState(() => isDeleting = true);

    await _service.deleteInfo(widget.info.id);

    if (mounted) {
      Navigator.pop(context, true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final info = widget.info;

    /// PENTING: semua ID harus String
    final bool isOwner = info.creatorId.toString() == widget.currentUserId.toString();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Detail Acara",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.blueAccent,
        iconTheme: const IconThemeData(color: Colors.white),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // GAMBAR POSTER
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: info.imageUrl.isEmpty
                  ? Container(
                      height: 220,
                      color: Colors.blueAccent.withOpacity(0.1),
                      child: const Center(
                        child: Icon(Icons.image, size: 80, color: Colors.blueAccent),
                      ),
                    )
                  : Image.network(
                      info.imageUrl,
                      height: 220,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
            ),

            const SizedBox(height: 20),

            // JUDUL ACARA
            Text(
              info.title,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            // TANGGAL
            Row(
              children: [
                const Icon(Icons.event, color: Colors.blueAccent),
                const SizedBox(width: 8),
                Text(
                  info.event_date,
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.blueAccent,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // DESKRIPSI ACARA
            Text(
              info.content,
              style: const TextStyle(fontSize: 16, height: 1.4),
            ),

            const SizedBox(height: 30),

            // BUTTON EDIT / DELETE (HANYA PEMBUAT)
            if (isOwner)
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.edit, color: Colors.white),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                      onPressed: () async {
                        final refresh = await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => EditInfoPage(info: info),
                          ),
                        );

                        if (refresh == true && mounted) {
                          Navigator.pop(context, true);
                        }
                      },
                      label: const Text("Edit", style: TextStyle(color: Colors.white)),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.delete, color: Colors.white),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                      onPressed: isDeleting ? null : deleteInfo,
                      label: isDeleting
                          ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(color: Colors.white),
                            )
                          : const Text("Hapus", style: TextStyle(color: Colors.white)),
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
