import 'package:flutter/material.dart';
import '../widgets/menu_card.dart';
import 'detail_screens/gambar_koloni_screen.dart';
import 'detail_screens/timeline_detail_screen.dart';
import 'detail_screens/arsip_screen.dart';
import 'detail_screens/galeri_screen.dart';
import 'detail_screens/museum_screen.dart';
import 'detail_screens/kasus_pbl_screen.dart';
import 'detail_screens/tugas_soal_screen.dart';
import 'detail_screens/tentang_kami_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF5D4037),
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFF4E342E),
                  Color(0xFF6D4C41),
                  Color(0xFFD7CCC8),
                ],
              ),
            ),
          ),
          SafeArea(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'HALONI (1921)',
                          style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Sejarah Lampung Pada Era Kolonial',
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 20),
                    height: 180,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      image: const DecorationImage(
                        image: AssetImage('assets/images/Peta Lampung.jpg'),
                        fit: BoxFit.cover,
                        colorFilter: ColorFilter.mode(
                          Colors.black45,
                          BlendMode.darken,
                        ),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.25),
                          blurRadius: 14,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Colors.brown.withValues(alpha: 0.7),
                            Colors.brown.withValues(alpha: 0.35),
                          ],
                        ),
                      ),
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.map,
                              size: 60,
                              color: Colors.white.withValues(alpha: 0.85),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Peta Wilayah Lampung',
                              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: GridView.count(
                      crossAxisCount: 3,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                      children: [
                        MenuCard(
                          title: 'Timeline\n1905-1941',
                          icon: Icons.timeline,
                          color: const Color(0xFFCD9575),
                          imageAsset: 'assets/images/Timeline 1905-1941.jpg',
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => const TimelineDetailScreen()),
                          ),
                        ),
                        MenuCard(
                          title: 'Arsip Sosial\nGeografis',
                          icon: Icons.archive,
                          color: const Color(0xFFD7CCC8),
                          imageAsset: 'assets/images/Arsip Sosial Geografis.jpg',
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => const ArsipScreen()),
                          ),
                        ),
                        MenuCard(
                          title: 'Galeri\nAlat',
                          icon: Icons.collections,
                          color: const Color(0xFFBCAAA4),
                          imageAsset: 'assets/images/Galeri Alat.jpg',
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => const GaleriScreen()),
                          ),
                        ),
                        MenuCard(
                          title: 'Museum\nTransmigrasi',
                          icon: Icons.library_books,
                          color: const Color(0xFF8D6E63),
                          imageAsset: 'assets/images/Katalog Museum.jpg',
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => const MuseumScreen()),
                          ),
                        ),
                        MenuCard(
                          title: 'Kasus &\nDiscovery Learning',
                          icon: Icons.school,
                          color: const Color(0xFF795548),
                          imageAsset: 'assets/images/Kasus dan PBL.jpg',
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => const KasusPblScreen()),
                          ),
                        ),
                        MenuCard(
                          title: 'Tugas\nSoal',
                          icon: Icons.assignment,
                          color: const Color(0xFF6D4C41),
                          imageAsset: 'assets/images/Tugas Soal.jpg',
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => const TugasSoalScreen()),
                          ),
                        ),
                        MenuCard(
                          title: 'Tentang\nKami',
                          icon: Icons.info,
                          color: const Color(0xFF5D4037),
                          imageAsset: 'assets/images/Tentang Kami.jpg',
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => const TentangKamiScreen()),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
