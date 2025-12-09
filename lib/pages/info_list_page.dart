import 'package:flutter/material.dart';
import '../models/information_model.dart';
import '../services/information_service.dart';
import 'add_info_page.dart';
import 'detail_info_page.dart';

class InfoListPage extends StatefulWidget {
  final String currentUserId; // <-- ID user login dikirim dari HomePage

  const InfoListPage({
    super.key,
    required this.currentUserId,
  });

  @override
  State<InfoListPage> createState() => _InfoListPageState();
}

class _InfoListPageState extends State<InfoListPage> {
  final InformationService _service = InformationService();

  List<InformationModel> infoList = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  // Ambil semua data acara
  Future<void> fetchData() async {
    setState(() => isLoading = true);
    final data = await _service.fetchInfo();
    setState(() {
      infoList = data;
      isLoading = false;
    });
  }

  Widget buildImage(String url) {
    if (url.isEmpty) {
      return Container(
        color: Colors.blueAccent.withOpacity(0.1),
        child: const Icon(Icons.image, color: Colors.blueAccent, size: 40),
      );
    }
    return Image.network(
      url,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) =>
          const Icon(Icons.broken_image, size: 40, color: Colors.grey),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Daftar Acara Kampus",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
        backgroundColor: Colors.blueAccent,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),

      // FAB tambah acara
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blueAccent,
        child: const Icon(Icons.add, color: Colors.white),
        onPressed: () async {
          final refresh = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => AddInfoPage(
                currentUserId: widget.currentUserId, 
              ),
            ),
          );
          if (refresh == true) fetchData();
        },
      ),

      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : infoList.isEmpty
              ? Center(
                  child: Text(
                    "Belum ada acara.",
                    style: TextStyle(fontSize: 16, color: Colors.grey[700]),
                  ),
                )
              : Padding(
                  padding: const EdgeInsets.all(12),
                  child: GridView.builder(
                    itemCount: infoList.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 4,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 0.70,
                    ),
                    itemBuilder: (context, index) {
                      final info = infoList[index];

                      return GestureDetector(
                        onTap: () async {
                          final refresh = await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => DetailInfoPage(
                                info: info,
                                currentUserId: widget.currentUserId, // FIXED
                              ),
                            ),
                          );

                          if (refresh == true) fetchData();
                        },
                        child: Card(
                          elevation: 3,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Expanded(
                                child: ClipRRect(
                                  borderRadius: const BorderRadius.vertical(
                                    top: Radius.circular(12),
                                  ),
                                  child: buildImage(info.imageUrl),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      info.title,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Row(
                                      children: [
                                        const Icon(Icons.event,
                                            size: 14,
                                            color: Colors.blueAccent),
                                        const SizedBox(width: 4),
                                        Text(
                                          info.event_date,
                                          style: const TextStyle(
                                            fontSize: 12,
                                            color: Colors.blueAccent,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
    );
  }
}
