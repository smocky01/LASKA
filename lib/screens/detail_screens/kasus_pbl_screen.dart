import 'package:flutter/material.dart';

class KasusPblScreen extends StatelessWidget {
  const KasusPblScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kasus & Discovery Learning'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 24),
        child: Column(
          children: [
            _buildHeader(context),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 5,
              itemBuilder: (context, index) {
                final displayNumber = index + 1;

                final title = switch (index) {
                  0 => 'Bagian 01: DEMOGRAFI',
                  1 => 'Bagian 02: EKONOMI',
                  2 => 'Bagian 03: GEOGRAFI BUDAYA',
                  3 => 'Bagian 04: INTEGRASI SOSIAL',
                  _ => 'Bagian 05: KEBERAGAMAN',
                };

                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: ListTile(
                    leading: Container(
                      width: 50,
                      height: 50,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFFB8956A),
                      ),
                      child: Center(
                        child: Text(
                          '$displayNumber',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                      ),
                    ),
                    title: Text(title),
                    subtitle: const Text('Tekan untuk membuka studi kasus'),
                    trailing: const Icon(Icons.arrow_forward_ios),
                    onTap: () => _showCaseDetail(context, index),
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

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'LKPD DISCOVERY LEARNING',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            'Sejarah Kolonisasi Lampung 1905–1941',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.grey[700],
                ),
          ),
          const SizedBox(height: 16),
          Text(
            'TUJUAN PEMBELAJARAN',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            '1. Peserta didik mampu menganalisis latar belakang pelaksanaan Program Kolonisasi di Lampung pada masa Hindia Belanda, termasuk kaitannya dengan Politik Etis dan kepadatan penduduk di Jawa.\n'
            '2. Peserta didik mampu menganalisis proses pelaksanaan Program Kolonisasi di Lampung melalui berbagai sistem yang diterapkan, yaitu sistem subsidi pemerintah, Lampongsche Volksbank, dan Sistem Bawon.\n'
            '3. Peserta didik mampu mengevaluasi dampak Program Kolonisasi di Lampung terhadap kehidupan masyarakat, meliputi perubahan demografi, ekonomi, dan sosial-budaya.',
          ),
          const SizedBox(height: 16),
          Text(
            'PETUNJUK LKPD',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            '1. Bacalah sekilas orientasi masalah dengan saksama sesuai nomor kelompok.\n'
            '2. Diskusikan pertanyaan-pertanyaan yang tersedia bersama teman satu kelompokmu.\n'
            '3. Gunakan buku cetak, gawai (internet), atau rangkuman materi mengenai Kolonisasi di Lampung 1905–1941 sebagai sumber referensi.\n'
            '4. Presentasikan hasil penyelesaian masalah.',
          ),
        ],
      ),
    );
  }

  void _showCaseDetail(BuildContext context, int index) {
    final CaseDetail detail = switch (index) {
      0 => const CaseDetail(
          header: 'BAGIAN 01: DEMOGRAFI\nMengatasi Kepadatan Penduduk Jawa',
          background:
              'Latar Belakang\n\nPada awal abad ke-20, Pulau Jawa mengalami ledakan populasi yang berujung pada penyempitan lahan pertanian ekstrem serta kemiskinan masif. Sebagai bagian dari Politik Etis, pemerintah kolonial Hindia Belanda merancang program kolonisasi (transmigrasi awal) untuk memindahkan penduduk Jawa ke wilayah baru di Sumatra.',
          questions: [
            '01. Faktor Pendorong\nMengapa pemerintah kolonial Hindia Belanda memilih program kolonisasi sebagai solusi utama atas masalah krisis demografi di Pulau Jawa?',
            '02. Pemilihan Lokasi\nMengapa wilayah Karesidenan Lampung (Gedong Tataan) dipilih menjadi target dan daerah tujuan pertama pelaksanaan proyek kolonisasi?',
            '03. Analisis Kritis\nMenurut kelompokmu, apakah kolonisasi merupakan solusi yang tepat bagi masyarakat Jawa saat itu? Jelaskan argumentasi logisnya.',
          ],
        ),
      1 => const CaseDetail(
          header: 'BAGIAN 02: EKONOMI\nKegagalan Sistem Kredit Volksbank',
          background:
              'Dinamika Ekonomi\n\nPada periode 1911–1927, pemerintah mewajibkan kolonis menerima pinjaman dari Lampongsche Volksbank untuk modal dasar membangun rumah dan mengolah lahan pertanian. Namun, akibat ketergantungan iklim, kegagalan panen, serta bunga utang yang menjerat, banyak kolonis terjebak dalam krisis finansial yang berkepanjangan.',
          questions: [
            '01. Dampak Finansial\nApa saja keuntungan jangka pendek serta kerugian jangka panjang dari penerapan sistem kredit Volksbank bagi para kolonis Jawa?',
            '02. Akar Kegagalan\nMengapa mayoritas kolonis mengalami kesulitan ekstrem untuk membayar kembali cicilan utang mereka kepada Lampongsche Volksbank?',
            '03. Rekomendasi Kebijakan\nJika kelompokmu menjadi penasihat pemerintah saat itu, sistem bantuan atau pembiayaan seperti apa yang akan diusulkan agar kolonis tidak terjebak utang?',
          ],
        ),
      2 => const CaseDetail(
          header: 'BAGIAN 03: GEOGRAFI BUDAYA\nNama Desa Jawa di Tanah Lampung',
          background:
              'Toponimi Lokal\n\nKetika permukiman baru dibuka di Lampung, para kolonis menamai desa-desa mereka sama persis dengan daerah asal di Jawa, seperti Bagelen, Purworejo, dan Pekalongan. Penamaan historis ini bertahan lestari selama lebih dari satu abad hingga dapat kita jumpai dengan mudah hari ini.',
          questions: [
            '01. Analisis Sosiologis\nMengapa para kolonis memilih memberikan nama yang identik dengan daerah asal mereka di Jawa pada wilayah baru di Lampung?',
            '02. Aspek Adaptasi\nApa manfaat psikologis dan sosial dari penggunaan nama-nama daerah asal tersebut bagi para kolonis yang sedang beradaptasi di lingkungan baru?',
            '03. Eksistensi Budaya\nBagaimana pengaruh pemberian nama-nama bernuansa Jawa tersebut terhadap konstruksi identitas budaya masyarakat Lampung pada era modern saat ini?',
          ],
        ),
      3 => const CaseDetail(
          header: 'BAGIAN 04: INTEGRASI SOSIAL\nHubungan Kolonis dengan Suku Asli',
          background:
              'Asimilasi dan Interaksi\n\nKedatangan kolonis Jawa melahirkan interaksi langsung dengan masyarakat adat asli Lampung. Proses awal adaptasi sosial ini menghadapi tantangan akibat perbedaan bahasa, adat istiadat, metode pertanian (sawah basah vs. ladang berpindah), serta pola interaksi kehidupan sehari-hari.',
          questions: [
            '01. Tantangan Kultural\nTantangan sosial-budaya apa saja yang dihadapi oleh para kolonis dan masyarakat asli Lampung saat berinteraksi tatap muka untuk pertama kalinya?',
            '02. Evolusi Budaya\nApakah kebudayaan kolonis mengalami hibridasi atau perkembangan seiring perkembangan zaman di Lampung? Berikan contoh fenomena nyatanya.',
            '03. Dampak Kontemporer\nMenurut kelompokmu, bagaimana pengaruh jangka panjang dari interaksi kultural Jawa-Lampung terhadap struktur sosial masyarakat Lampung masa kini?',
          ],
        ),
      _ => const CaseDetail(
          header: 'BAGIAN 05: KEBERAGAMAN\nLampung sebagai Pusat Migrasi',
          background:
              'Keberagaman Daerah\n\nKeberhasilan kolonisasi masa kolonial meletakkan batu pertama bagi Lampung sebagai destinasi transmigrasi nasional pasca-kemerdekaan. Fenomena ini memicu lonjakan jumlah penduduk yang pesat sekaligus mentransformasi Lampung menjadi provinsi multietnis yang sangat majemuk.',
          questions: [
            '01. Daya Tarik Wilayah\nMengapa Provinsi Lampung secara konsisten terus menjadi magnet dan tujuan utama gelombang migrasi penduduk dari Pulau Jawa?',
            '02. Konsekuensi Demografis\nUraikan apa saja keuntungan pembangunan serta tantangan sosiologis dari meledaknya pertumbuhan populasi heterogen di Lampung.',
            '03. Harmoni Sosial\nBagaimana rumusan strategi sosial yang tepat guna memelihara kehidupan yang rukun, inklusif, dan harmonis di tengah kemajemukan Lampung?',
          ],
        ),
    };

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(detail.header),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Orientasi Masalah',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 8),
              Text(
                detail.background,
                style: const TextStyle(height: 1.35),
              ),
              const SizedBox(height: 16),
              Text(
                'Pertanyaan Diskusi',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: detail.questions
                    .map(
                      (q) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Text(
                          q,
                          style: const TextStyle(height: 1.35),
                        ),
                      ),
                    )
                    .toList(),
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

class CaseDetail {
  final String header;
  final String background;
  final List<String> questions;

  const CaseDetail({
    required this.header,
    required this.background,
    required this.questions,
  });
}
