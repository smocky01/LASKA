import 'package:flutter/material.dart';

class GaleriScreen extends StatelessWidget {
  const GaleriScreen({super.key});

  static const _gold = Color(0xFFB8956A);

  @override
  Widget build(BuildContext context) {
    final items = _galeriItems();

    return Scaffold(
      appBar: AppBar(
        title: const Text('GALERI ALAT & PERALATAN'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              alignment: Alignment.center,
              child: Text(
                'Koleksi Benda Bersejarah Era Kolonisasi Belanda\ndi Wilayah Lampung, Indonesia',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  mainAxisExtent: 190,
                ),
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: items.length,
                itemBuilder: (context, index) {
                  final item = items[index];
                  return InkWell(
                    borderRadius: BorderRadius.circular(14),
                    onTap: () => _showAlatDetail(context, item),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        gradient: LinearGradient(
                          colors: [
                            _gold,
                            _gold.withValues(alpha: 0.6),
                          ],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.12),
                            blurRadius: 10,
                            offset: const Offset(0, 6),
                          )
                        ],
                      ),
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Container(
                              height: 92,
                              width: double.infinity,
                              color: Colors.white.withValues(alpha: 0.15),
                              child: Image.asset(
                                item.imagePath,
                                fit: BoxFit.contain,
                                errorBuilder: (context, error, stackTrace) {
                                  return const Icon(Icons.broken_image,
                                      color: Colors.white);
                                },
                              ),
                            ),
                          ),
                          const Spacer(),
                          Text(
                            item.title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  void _showAlatDetail(BuildContext context, _GaleriItem item) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        title: Text(item.title),
        content: SizedBox(
          width: 380,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    width: double.infinity,
                    height: 220,
                    color: _gold.withValues(alpha: 0.08),
                    child: Image.asset(
                      item.imagePath,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) {
                        return const SizedBox(
                          height: 220,
                          child: Center(
                            child: Icon(Icons.broken_image, size: 48, color: Colors.grey),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  item.description,
                  style: const TextStyle(fontSize: 14, height: 1.5),
                ),
              ],
            ),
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

  static List<_GaleriItem> _galeriItems() {
    return [
      _GaleriItem(
        title: 'SEPEDA ONTEL',
        imagePath: 'assets/images/Ontel.png',
        description: '''Sepeda Ontel — Alat transportasi utama era kolonial Belanda di Lampung

Sejarah dan Asal-Usul
Sepeda ontel (disebut juga sepeda onthel atau fiets dalam bahasa Belanda) masuk ke Nusantara sekitar akhir abad ke-19, dibawa oleh para pejabat dan pegawai pemerintah kolonial Belanda. Kata 'ontel' sendiri berasal dari bahasa Jawa yang berarti mengayuh atau memutar pedal. Sepeda jenis ini menggunakan mekanisme rantai langsung yang menghubungkan pedal dengan roda belakang, tanpa sistem gigi kompleks.

Peran dalam Konteks Kolonisasi Lampung
Dalam program kolonisasi Belanda di Lampung, sepeda ontel memegang peran penting sebagai sarana transportasi yang efisien di wilayah yang belum memiliki jaringan jalan yang memadai. Para ambtenaar (pegawai pemerintah kolonial) menggunakan sepeda ontel untuk mengawasi aktivitas para kolonis dan memantau hasil panen di perkebunan-perkebunan yang dikelola oleh pemerintah Hindia Belanda.
Para kolonis dari Jawa yang dipindahkan ke daerah seperti Gedong Tataan, Metro, dan Pringsewu (yang kini menjadi kota-kota di Lampung) juga mengenal dan kemudian mengadopsi sepeda ontel sebagai alat transportasi sehari-hari. Dengan medan Lampung yang berbukit-bukit dan jauh dari pusat kota, sepeda ontel menjadi solusi praktis untuk mobilitas jarak menengah.
Sepeda ontel juga digunakan oleh para mandor perkebunan untuk melakukan pengawasan terhadap buruh yang bekerja di ladang-ladang karet, kopi, dan lada — komoditas utama yang dieksploitasi oleh kolonial Belanda dari tanah Lampung. Kepemilikan sepeda ontel pada masa itu merupakan simbol status sosial yang membedakan golongan menengah pribumi dari rakyat biasa.

Karakteristik Fisik
Sepeda ontel era kolonial umumnya terbuat dari rangka besi atau baja yang kokoh, dengan roda berdiameter besar (sekitar 28 inci), sadel dari kulit asli, dan setang berbentuk melengkung ke bawah (drop bar) atau lurus. Beberapa varian memiliki rem torpedo yang terintegrasi pada hub roda belakang, serta pelindung rantai dari logam.''',
      ),
      _GaleriItem(
        title: 'GEROBAK SAPI',
        imagePath: 'assets/images/Gerobaksapi.png',
        description: '''Gerobak sapi merupakan tulang punggung sistem distribusi hasil pertanian.

Sejarah dan Asal-Usul
Gerobak sapi (pedati/cikar) adalah alat transportasi tertua di Nusantara. Jauh sebelum masa kolonial, gerobak beroda dua ditarik sapi atau kerbau untuk mengangkut barang berat.

Peran dalam Kolonisasi Lampung
Di Lampung, gerobak sapi digunakan untuk mengangkut hasil panen (padi, singkong, rempah) ke gudang pengumpulan. Para kolonis diwajibkan menyerahkan sebagian hasil panen sebagai pajak, dan gerobak sapi menjadi alat wajib pengangkutan.
Jalan kolonial didesain agar gerobak bisa berpapasan. Sepanjang jalur pertanian–kota (Telukbetung/Bandar Lampung hingga Kotabumi), gerobak-gerobak mengangkut lada hitam ke pelabuhan untuk dikirim ke Batavia lalu ke Eropa.

Karakteristik Fisik
Bak kayu jati disangga dua roda besar berdiameter sekitar 1–1,2 meter dengan velg besi, serta kapasitas angkut sekitar 500–800 kilogram.''',
      ),
      _GaleriItem(
        title: 'CEREK (TEKO AIR)',
        imagePath: 'assets/images/Cerek.png',
        description: '''Cerek adalah wadah air berbentuk teko (tembaga/kuningan/tanah liat) untuk merebus dan menyimpan air minum.

Konteks Kolonial
Suplai air bersih merupakan persoalan krusial. Karena itu, perebusan air dalam cerek menjadi praktik kesehatan yang vital bagi para kolonis di masa awal pembukaan lahan.''',
      ),
      _GaleriItem(
        title: 'DANDANG',
        imagePath: 'assets/images/Dandang.png',
        description: '''Dandang adalah panci besar berbentuk silinder untuk menanak nasi dalam jumlah besar dengan metode kukus bertingkat.

Fungsi Sosial
Dalam komunitas kolonis, dandang menjadi pusat kegiatan komunal: banyak keluarga berkumpul di dapur bersama.''',
      ),
      _GaleriItem(
        title: 'KENDIL',
        imagePath: 'assets/images/Kendil.png',
        description: '''Kendil adalah periuk/kendi tanah liat bakar (gerabah) untuk memasak lauk, menyimpan bahan makanan, atau fermentasi.

Keunggulan di Iklim Tropis
Tanah liat membantu mempertahankan suhu makanan, memberi cita rasa khas, dan tahan pada kelembapan.''',
      ),
      _GaleriItem(
        title: 'CANGKUL',
        imagePath: 'assets/images/Cangkul.png',
        description: '''Cangkul (pacul) adalah peralatan pertanian paling fundamental.

Fungsi
Mencangkul tanah, membuat bedengan, membersihkan gulma, dan membuat saluran irigasi sederhana.

Konteks Pembukaan Lahan
Di Lampung yang tanahnya kering keras pada musim kemarau, cangkul sering rusak dan butuh perbaikan dari pandai besi lokal.''',
      ),
      _GaleriItem(
        title: 'BAJAK (LUKU)',
        imagePath: 'assets/images/bajak.png',
        description: '''Bajak/luku digunakan untuk membalik dan menggemburkan tanah sawah, umumnya ditarik sapi atau kerbau.

Struktur
Rangka kayu (jati/nangka) dengan mata bajak dari besi.

Dukungan Kolonial
Belanda mendukung penggunaan bajak karena memungkinkan pengolahan lahan lebih luas dan cepat dibanding cangkul.''',
      ),
      _GaleriItem(
        title: 'SABIT',
        imagePath: 'assets/images/sabit.png',
        description: '''Sabit adalah pisau melengkung bergagang kayu untuk memanen padi, memotong rumput, dan membersihkan semak.

Dalam perspektif kolonial, sabit mendorong produktivitas karena pemanenan bisa lebih cepat.''',
      ),
      _GaleriItem(
        title: 'ANI-ANI (KETAM PADI)',
        imagePath: 'assets/images/aniani.png',
        description: '''Ani-ani (ketam padi) adalah alat pemanen padi tradisional bergigi, dipakai dengan memotong tangkai padi satu per satu.

Makna Budaya
Berkaitan dengan penghormatan terhadap Dewi Sri.

Resistensi Budaya
Ani-ani dianggap kurang efisien untuk sistem produktivitas massal, namun tetap dipertahankan sebagai identitas budaya.''',
      ),
      _GaleriItem(
        title: 'PERALATAN PERTANIAN KOLONIAL',
        imagePath: 'assets/images/Periode Sistem Bawon.jpg',
        description: '''Pertanian adalah jantung program kolonisasi Belanda di Lampung.

Konteks
Hindia Belanda mengirim kolonis ke Gedong Tataan sejak 1905 untuk membuka lahan pertanian penghasil komoditas ekspor.

Sistem Kerja & Irigasi
Selain alat individual, kolonial memperkenalkan irigasi teknis yang membutuhkan peralatan seperti sekop besi, linggis, dan gerobak tanah untuk membangun bendungan kecil serta saluran irigasi (dengan tenaga kolonis dalam sistem kerja menyerupai kerja paksa).

Makna Historis
Peralatan pertanian tidak bisa dilepaskan dari konteks sosial-politik kolonialisme.''',
      ),
    ];
  }
}

class _GaleriItem {
  final String title;
  final String imagePath;
  final String description;

  const _GaleriItem({
    required this.title,
    required this.imagePath,
    required this.description,
  });
}

