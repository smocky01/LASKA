import 'package:flutter/material.dart';

class TentangKamiScreen extends StatelessWidget {
  const TentangKamiScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tentang Kami'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    const Color(0xFFB8956A),
                    const Color(0xFFB8956A).withValues(alpha: 0.7),
                  ],
                ),
              ),
              child: Column(
                children: [
                  const Icon(Icons.info, size: 60, color: Colors.white),
                  const SizedBox(height: 12),
                  Text(
                    'Tentang LASKA',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Lampung Masa Koloni',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Misi Kami',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Memberikan akses pendidikan tentang sejarah Lampung pada era kolonial kepada semua kalangan, terutama generasi muda, melalui platform digital yang interaktif dan komprehensif.',
                    style: TextStyle(height: 1.6),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Visi Kami',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Menjadi platform pembelajaran sejarah terdepan yang memperkuat pemahaman dan apresiasi terhadap warisan budaya Lampung.',
                    style: TextStyle(height: 1.6),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Tim Pengembang',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _TeamMember('Ketua Proyek', 'Koordinator Umum'),
                  const SizedBox(height: 12),
                  _TeamMember('Ahli Sejarah', 'Content Developer'),
                  const SizedBox(height: 12),
                  _TeamMember('Pengembang Aplikasi', 'Flutter Developer'),
                  const SizedBox(height: 12),
                  _TeamMember('Desainer UI/UX', 'Interface Design'),
                  const SizedBox(height: 24),
                  Text(
                    'Kontak & Sosial Media',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ListTile(
                    leading: const Icon(Icons.email, color: Color(0xFFB8956A)),
                    title: const Text('Email'),
                    subtitle: const Text('info@laska.edu'),
                    onTap: () {},
                  ),
                  ListTile(
                    leading: const Icon(Icons.language, color: Color(0xFFB8956A)),
                    title: const Text('Website'),
                    subtitle: const Text('www.laska.edu'),
                    onTap: () {},
                  ),
                  ListTile(
                    leading: const Icon(Icons.public, color: Color(0xFFB8956A)),
                    title: const Text('Media Sosial'),
                    subtitle: const Text('@LaskaLampung'),
                    onTap: () {},
                  ),
                  const SizedBox(height: 24),
                  Center(
                    child: Text(
                      '© 2024 LASKA - Lampung Masa Koloni\n'
                      'Semua Hak Dilindungi Undang-Undang',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Colors.grey[600],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TeamMember extends StatelessWidget {
  final String name;
  final String role;

  const _TeamMember(this.name, this.role);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFB8956A).withValues(alpha: 0.3)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFFB8956A).withValues(alpha: 0.2),
            ),
            child: const Icon(Icons.person, color: Color(0xFFB8956A)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  role,
                  style: TextStyle(color: Colors.grey[600], fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
