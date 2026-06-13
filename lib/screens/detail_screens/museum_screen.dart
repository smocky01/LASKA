import 'package:flutter/material.dart';

class MuseumScreen extends StatelessWidget {
  const MuseumScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Katalog Museum'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              child: Text(
                'Koleksi Katalog Museum Lampung',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 8,
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: ListTile(
                    leading: Container(
                      width: 70,
                      height: 70,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: const Color(0xFFB8956A).withValues(alpha: 0.2),
                      ),
                      child: const Icon(Icons.collections, color: Color(0xFFB8956A)),
                    ),
                    title: Text('Koleksi Museum ${index + 1}'),
                    subtitle: const Text('Benda Cagar Budaya'),
                    trailing: const Icon(Icons.arrow_forward_ios),
                    onTap: () => _showMuseumDetail(context, index),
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

  void _showMuseumDetail(BuildContext context, int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Koleksi Museum ${index + 1}'),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 200,
                height: 150,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: const Color(0xFFB8956A).withValues(alpha: 0.1),
                ),
                child: const Icon(Icons.collections, size: 60),
              ),
              const SizedBox(height: 16),
              Text(
                'Nama Benda: Koleksi Sejarah ${index + 1}',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Deskripsi: Benda cagar budaya yang memiliki nilai historis tinggi dan merepresentasikan kehidupan masyarakat Lampung pada era kolonial.\n\n'
                'Kondisi: Baik\n'
                'Tahun Akuisisi: 2015\n'
                'Lokasi: Ruang Pameran Utama',
              ),
            ],
          ),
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
