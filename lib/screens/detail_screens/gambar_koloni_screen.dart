import 'package:flutter/material.dart';

class GambarKoloniScreen extends StatelessWidget {
  const GambarKoloniScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gambar Koloni'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              child: Text(
                'Koleksi Gambar Sejarah Era Kolonial Lampung',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 6,
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: ListTile(
                    leading: Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        gradient: LinearGradient(
                          colors: [
                            const Color(0xFFB8956A),
                            const Color(0xFFB8956A).withValues(alpha: 0.5),
                          ],
                        ),
                      ),
                      child: const Icon(Icons.image, color: Colors.white),
                    ),
                    title: Text('Gambar Koloni ${index + 1}'),
                    subtitle: Text('Deskripsi gambar sejarah no ${index + 1}'),
                    trailing: const Icon(Icons.arrow_forward_ios),
                    onTap: () => _showImageDetail(context, index),
                  ),
                );
              },
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  void _showImageDetail(BuildContext context, int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Gambar Koloni ${index + 1}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                gradient: LinearGradient(
                  colors: [
                    const Color(0xFFB8956A),
                    const Color(0xFFB8956A).withValues(alpha: 0.5),
                  ],
                ),
              ),
              child: const Icon(Icons.image, size: 80, color: Colors.white),
            ),
            const SizedBox(height: 16),
            const Text(
              'Deskripsi detail tentang gambar sejarah ini menjelaskan konteks historis, tanggal pengambilan, dan tokoh-tokoh penting yang ada di dalamnya.',
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Tutup'),
          ),
        ],
      ),
    );
  }
}
