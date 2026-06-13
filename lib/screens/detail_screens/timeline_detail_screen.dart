import 'package:flutter/material.dart';

class TimelineDetailScreen extends StatefulWidget {
  const TimelineDetailScreen({super.key});

  @override
  State<TimelineDetailScreen> createState() => _TimelineDetailScreenState();
}

class _TimelineDetailScreenState extends State<TimelineDetailScreen> {
  final List<TimelinePhase> phases = [
    TimelinePhase(
      id: 'A',
      title: 'Kolonisasi Awal\n(Masa Percobaan)',
      period: '1905–1911',
      subtitle: 'Subsidi Penuh Negara',
      icon: Icons.grain,
      imageAsset: 'assets/images/kolonisasi_awal.jpg',
      details:
          'Pada tahap rintisan yang diinisiasi oleh H.G. Heyting, lembaga keuangan khusus belum dibentuk. Seluruh pendanaan bersumber langsung dari kas negara (Gouvernements-subsidie).',
      points: [
        'Mekanisme Pembiayaan: Pemerintah kolonial menanggung penuh biaya transportasi kereta dan kapal, memberikan uang saku, alat pertanian, serta jatah pangan (ransum) gratis bagi 155 keluarga (755 jiwa) asal Bagelen, Purworejo di Gedong Tataan.',
        'Evaluasi: Model ini dinilai gagal secara finansial oleh Batavia karena menghabiskan anggaran negara yang terlalu besar tanpa adanya skema pengembalian modal (imbal balik) yang jelas dari para kolonis.',
      ],
    ),
    TimelinePhase(
      id: 'B',
      title: 'Periode Lampongsche\nVolksbank',
      period: '1911–1927',
      subtitle: 'Sistem Utang Bank Rakyat',
      icon: Icons.account_balance,
      imageAsset: 'assets/images/periode_lampongsche_volksbank.jpg',
      details:
          'Guna mengatasi beban anggaran negara, pemerintah kolonial mengalihkan sistem pendanaan ke lembaga perbankan formal dengan mendirikan Lampongsche Volksbank (Bank Rakyat Lampung) di Gedong Tataan pada 13 Maret 1911.',
      points: [
        'Mekanisme Kredit Terikat: Pemerintah tidak lagi memberikan dana cuma-cuma. Setiap kepala keluarga yang tiba di Lampung diwajibkan membuka rekening di Lampongsche Volksbank dan menerima modal awal berupa pinjaman (kredit).',
        'Alokasi Dana Hutang: Kredit dari Volksbank tersebut digunakan secara mengikat untuk membiayai pembuatan rumah, pembelian bibit, alat pertanian, serta biaya hidup menjelang panen komoditas (padi, lada, atau karet).',
        'Skema Pengembalian: Para kolonis diwajibkan mencicil utang pokok beserta bunganya kepada Lampongsche Volksbank setelah lahan pertanian mereka mulai menghasilkan (produktif).',
        'Dampak Finansial: Periode ini menjadi sangat tidak populer dan memicu stagnasi. Banyak kolonis terjebak dalam lingkaran utang (schuldenlast) berkepanjangan karena hasil panen tidak menentu, sementara beban bunga bank terus berjalan.',
      ],
    ),
    TimelinePhase(
      id: 'C',
      title: 'Periode Sistem Bawon',
      period: '1932–1941',
      subtitle: 'Sistem Padat Karya Mandiri',
      icon: Icons.agriculture,
      imageAsset: 'assets/images/periode_sistem_bawon.jpg',
      details:
          'Setelah program kolonisasi sempat terhenti total akibat Depresi Besar Dunia (Malaise) 1929, program kolonisasi diadakan kembali dengan memangkas total ketergantungan pada kredit bank.',
      points: [
        'Mekanisme Non-Fiskal (Sistem Bawon): Peran pendanaan modal dari Lampongsche Volksbank dihapuskan untuk menghemat kas. Kolonis baru didatangkan tanpa bekal kredit utang, melainkan langsung diterjunkan ke sawah kolonis lama yang sedang panen raya.',
        'Sistem Substitusi: Kerja fisik memanen padi (bawon) menggantikan fungsi uang saku dan pinjaman bank. Kolonis baru mendapatkan upah berupa bagi hasil pangan dan pemukiman sementara dari kolonis senior.',
        'Fasilitasi Pemerintah: Pemerintah hanya memfasilitasi pembukaan lahan hutan secara komunal setelah musim panen usai.',
      ],
    ),
  ];

  int? selectedPhaseIndex;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Timeline Kolonisasi'),
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    const Color(0xFFB8956A).withValues(alpha: 0.15),
                    Colors.transparent,
                  ],
                ),
              ),
              child: Column(
                children: [
                  Text(
                    'Timeline Kolonisasi Lampung',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Alur Pelaksanaan Proses Kolonisasi (3 Tahapan)',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.grey[700],
                        ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: phases.length,
                itemBuilder: (context, index) {
                  return _TimelineCard(
                    phase: phases[index],
                    isSelected: selectedPhaseIndex == index,
                    onTap: () {
                      setState(() {
                        selectedPhaseIndex = selectedPhaseIndex == index ? null : index;
                      });
                      if (selectedPhaseIndex == index) {
                        _showPhaseDetails(context, phases[index]);
                      }
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showPhaseDetails(BuildContext context, TimelinePhase phase) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.8,
        minChildSize: 0.5,
        maxChildSize: 0.95,
        builder: (context, scrollController) => Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
          ),
          child: SingleChildScrollView(
            controller: scrollController,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFB8956A),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              'FASE ${phase.id}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            phase.period,
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: Colors.grey[600],
                                ),
                          ),
                          const SizedBox(height: 12),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.asset(
                              phase.imageAsset,
                              width: double.infinity,
                              height: 180,
                              fit: BoxFit.contain, // Diganti agar gambar tampil utuh dan tidak terpotong
                              errorBuilder: (context, error, stackTrace) =>
                                  Container(
                                width: double.infinity,
                                height: 180,
                                color: Colors.grey[200],
                                alignment: Alignment.center,
                                child: const Icon(Icons.broken_image),
                              ),
                            ),
                          ),
                        ],
                      ),
                      IconButton(
                        onPressed: Navigator.of(context).pop,
                        icon: const Icon(Icons.close),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    phase.title.replaceAll('\n', ' '),
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFB8956A).withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.info_outline,
                          color: const Color(0xFFB8956A),
                          size: 20,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'INFORMASI PERISTIWA',
                            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                                  color: const Color(0xFFB8956A),
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    phase.details,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 20),
                  ...phase.points
                      .map(
                        (point) => Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 8,
                                height: 8,
                                margin: const EdgeInsets.only(top: 6, right: 12),
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Color(0xFFB8956A),
                                ),
                              ),
                              Expanded(
                                child: Text(
                                  point,
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                      .toList(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class TimelinePhase {
  final String id;
  final String title;
  final String period;
  final String subtitle;
  final IconData icon;
  final String imageAsset;
  final String details;
  final List<String> points;

  TimelinePhase({
    required this.id,
    required this.title,
    required this.period,
    required this.subtitle,
    required this.icon,
    required this.imageAsset,
    required this.details,
    required this.points,
  });
}

class _TimelineCard extends StatelessWidget {
  final TimelinePhase phase;
  final bool isSelected;
  final VoidCallback onTap;

  const _TimelineCard({
    required this.phase,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: GestureDetector(
        onTap: onTap,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              margin: const EdgeInsets.only(top: 20, left: 0),
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected ? const Color(0xFFB8956A) : Colors.white,
                border: Border.all(
                  color: const Color(0xFFB8956A),
                  width: 3,
                ),
                boxShadow: isSelected
                    ? [
                        BoxShadow(
                          color: const Color(0xFFB8956A).withValues(alpha: 0.4),
                          blurRadius: 12,
                        )
                      ]
                    : [],
              ),
            ),
            const SizedBox(width: 36), // pengganti jarak left=60
            Expanded(
              child: Card(
                elevation: isSelected ? 8 : 2,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isSelected
                          ? const Color(0xFFB8956A)
                          : Colors.grey[300]!,
                      width: isSelected ? 2 : 1,
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              phase.icon,
                              color: const Color(0xFFB8956A),
                              size: 24,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    phase.title,
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleMedium
                                        ?.copyWith(
                                          fontWeight: FontWeight.bold,
                                          color: isSelected
                                              ? const Color(0xFFB8956A)
                                              : Colors.black87,
                                        ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    phase.subtitle,
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelSmall
                                        ?.copyWith(
                                          color: Colors.grey[600],
                                        ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          phase.period,
                          style: Theme.of(context).textTheme.labelMedium?.copyWith(
                                color: const Color(0xFFB8956A),
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                        if (isSelected)
                          Padding(
                            padding: const EdgeInsets.only(top: 12),
                            child: Text(
                              'Tap untuk melihat detail lengkap',
                              style: Theme.of(context)
                                  .textTheme
                                  .labelSmall
                                  ?.copyWith(
                                    color: const Color(0xFFB8956A),
                                    fontStyle: FontStyle.italic,
                                  ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
