import 'package:flutter/material.dart';

class ArsipScreen extends StatelessWidget {
  const ArsipScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Arsip Sosial Geografis'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              child: Text(
                'Data Sosial dan Geografis Lampung Masa Kolonial',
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
                final categories = [
                  'Demografi Penduduk',
                  'Kondisi Geografis',
                  'Sistem Pemerintahan',
                  'Struktur Sosial',
                  'Aktivitas Ekonomi',
                  'Pendidikan & Budaya',
                  'Agama & Kepercayaan',
                  'Infrastruktur'
                ];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: ListTile(
                    leading: Icon(Icons.archive, color: const Color(0xFFB8956A)),
                    title: Text(categories[index]),
                    subtitle: const Text('Tekan untuk melihat detail data'),
                    trailing: const Icon(Icons.arrow_forward_ios),
                    onTap: () => _showArsipDetail(context, categories[index]),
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

  void _showArsipDetail(BuildContext context, String category) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(category),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Data & Informasi',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Deskripsi detail tentang data sosial geografis kategori ini. Informasi mencakup statistik, analisis, dan konteks historis yang relevan dengan topik yang dipilih.',
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFB8956A).withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text(
                  'Data tersimpan dalam format arsip historis yang telah diverifikasi oleh ahli sejarah Lampung.',
                ),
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
