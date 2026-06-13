import 'package:flutter/material.dart';

class PenelitianScreen extends StatelessWidget {
  const PenelitianScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Penelitian Pendudukan'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              child: Text(
                'Studi Penelitian tentang Pendudukan Lampung',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 10,
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: ListTile(
                    leading: Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: const Color(0xFFB8956A),
                      ),
                      child: const Icon(Icons.search, color: Colors.white),
                    ),
                    title: Text('Penelitian Topik ${index + 1}'),
                    subtitle: const Text('Studi mendalam tentang pendudukan'),
                    trailing: const Icon(Icons.arrow_forward_ios),
                    onTap: () => _showResearchDetail(context, index),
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

  void _showResearchDetail(BuildContext context, int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Penelitian Topik ${index + 1}'),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Judul Penelitian:',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              const Text('Studi Kasus Pendudukan dan Dampak Sosial'),
              const SizedBox(height: 12),
              Text(
                'Abstrak:',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Penelitian ini menganalisis dampak pendudukan terhadap struktur sosial dan ekonomi masyarakat Lampung selama periode kolonial.',
              ),
              const SizedBox(height: 12),
              Text(
                'Metodologi:',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              const Text('Penelitian kualitatif dengan analisis dokumen historis'),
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
