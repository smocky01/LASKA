
import 'package:flutter/material.dart';

class TugasSoalScreen extends StatefulWidget {
  const TugasSoalScreen({super.key});

  @override
  State<TugasSoalScreen> createState() => _TugasSoalScreenState();
}

class _TugasSoalScreenState extends State<TugasSoalScreen> {
  int _currentIndex = 0;
  int _score = 0;
  bool _isQuizStarted = false;
  bool _isQuizFinished = false;

  final List<Question> _questions = [
    Question(
      text: 'Perhatikan faktor-faktor berikut!\n1. Ledakan penduduk di Jawa.\n2. Kebutuhan tenaga kerja perkebunan.\n3. Keinginan memperluas wilayah Kesultanan Lampung.\n4. Pelaksanaan Politik Etis.\n\nFaktor yang menjadi dasar munculnya program kolonisasi di Lampung ditunjukkan oleh nomor....',
      options: [
        'A. 1, 2, dan 3',
        'B. 1, 2, dan 4',
        'C. 1, 3, dan 4',
        'D. 2, 3, dan 4',
        'E. 1, 2, 3, dan 4'
      ],
      correctAnswerIndex: 1, // B
    ),
    Question(
      text: 'Lampung dipilih sebagai tujuan kolonisasi karena memiliki lahan yang luas dan subur serta letaknya dekat dengan Pulau Jawa. Jika salah satu faktor tersebut tidak dimiliki Lampung, dampak yang paling mungkin terjadi adalah....',
      options: [
        'A. meningkatnya jumlah kolonis yang datang',
        'B. biaya pemindahan penduduk menjadi lebih besar',
        'C. kebutuhan tenaga kerja perkebunan berkurang',
        'D. jumlah penduduk Jawa menurun',
        'E. Politik Etis tidak dijalankan'
      ],
      correctAnswerIndex: 1, // B
    ),
    Question(
      text: 'Kolonisasi merupakan pelaksanaan salah satu program Politik Etis, yaitu emigrasi. Berdasarkan tujuan tersebut, keberhasilan kolonisasi dapat diukur melalui....',
      options: [
        'A. meningkatnya ekspor perkebunan Belanda',
        'B. berkurangnya jumlah masyarakat adat Lampung',
        'C. berpindahnya penduduk dari daerah padat ke daerah yang jarang penduduknya',
        'D. bertambahnya jumlah bank di Lampung',
        'E. meningkatnya pajak perkebunan'
      ],
      correctAnswerIndex: 2, // C
    ),
    Question(
      text: 'Pada masa kolonisasi awal (1905–1911), pemerintah menanggung seluruh biaya perpindahan dan kebutuhan kolonis. Sistem ini kemudian dianggap kurang efektif karena....',
      options: [
        'A. jumlah lahan pertanian terlalu sedikit',
        'B. masyarakat Lampung menolak kedatangan kolonis',
        'C. tidak terdapat hasil ekonomi yang sebanding dengan biaya yang dikeluarkan',
        'D. harga lada meningkat tajam',
        'E. kolonis menolak bantuan pemerintah'
      ],
      correctAnswerIndex: 2, // C
    ),
    Question(
      text: 'Pemerintah kolonial kemudian menerapkan sistem kredit melalui Lampongsche Volksbank. Kebijakan ini menunjukkan bahwa pemerintah berusaha....',
      options: [
        'A. meningkatkan kemandirian pembiayaan kolonisasi',
        'B. menghapus program kolonisasi',
        'C. mengurangi jumlah kolonis',
        'D. melindungi tanah adat Lampung',
        'E. mengurangi produksi pertanian'
      ],
      correctAnswerIndex: 0, // A
    ),
    Question(
      text: 'Banyak kolonis mengalami kesulitan membayar utang kepada Lampongsche Volksbank. Kondisi tersebut menunjukkan bahwa....',
      options: [
        'A. seluruh kolonis gagal bertani',
        'B. sistem kredit tidak mempertimbangkan risiko hasil panen',
        'C. masyarakat adat menolak keberadaan bank',
        'D. harga tanah di Lampung terlalu tinggi',
        'E. pemerintah menghentikan kolonisasi'
      ],
      correctAnswerIndex: 1, // B
    ),
    Question(
      text: 'Apabila Anda menjadi penasihat pemerintah kolonial pada masa Volksbank, kebijakan yang paling tepat untuk mengurangi beban kolonis adalah....',
      options: [
        'A. menaikkan bunga pinjaman',
        'B. mengurangi luas lahan pertanian',
        'C. memberikan skema pembayaran yang disesuaikan dengan hasil panen',
        'D. menghentikan produksi padi',
        'E. menambah jumlah utang kolonis'
      ],
      correctAnswerIndex: 2, // C
    ),
    Question(
      text: 'Sistem Bawon diterapkan setelah krisis ekonomi dunia tahun 1929. Berdasarkan kondisi tersebut, alasan utama munculnya sistem Bawon adalah....',
      options: [
        'A. mempercepat urbanisasi',
        'B. mengurangi ketergantungan pada pendanaan bank',
        'C. meningkatkan bunga pinjaman',
        'D. mengganti pertanian dengan industri',
        'E. mengurangi jumlah penduduk Lampung'
      ],
      correctAnswerIndex: 1, // B
    ),
    Question(
      text: 'Desa-desa kolonisasi seperti Bagelen, Purworejo, dan Pekalongan memiliki nama yang sama dengan daerah di Jawa. Fenomena tersebut menunjukkan adanya....',
      options: [
        'A. eksploitasi ekonomi',
        'B. akulturasi budaya',
        'C. pelestarian identitas asal para kolonis',
        'D. konflik antarsuku',
        'E. modernisasi pertanian'
      ],
      correctAnswerIndex: 2, // C
    ),
    Question(
      text: 'Keberadaan komunitas Jawa yang tetap mempertahankan bahasa dan tradisinya di Lampung menunjukkan bahwa kolonisasi tidak hanya berdampak pada aspek....',
      options: [
        'A. politik',
        'B. ekonomi',
        'C. geografis',
        'D. sosial budaya',
        'E. militer'
      ],
      correctAnswerIndex: 3, // D
    ),
    Question(
      text: 'Pembangunan irigasi dan persawahan di Lampung berhasil meningkatkan produksi pangan. Namun, keberhasilan tersebut juga mengakibatkan....',
      options: [
        'A. menurunnya jumlah penduduk',
        'B. berkurangnya hasil pertanian',
        'C. pergeseran sistem ekonomi masyarakat lokal',
        'D. berhentinya migrasi dari Jawa',
        'E. hilangnya seluruh budaya Lampung'
      ],
      correctAnswerIndex: 2, // C
    ),
    Question(
      text: 'Sebelum kolonisasi, masyarakat Lampung banyak mengandalkan perkebunan lada. Setelah kolonisasi berkembang, fokus ekonomi bergeser ke pertanian padi. Perubahan ini menunjukkan bahwa kolonisasi....',
      options: [
        'A. mengubah struktur ekonomi wilayah',
        'B. mengurangi kebutuhan lahan',
        'C. meningkatkan perdagangan internasional',
        'D. menghapus perkebunan di Lampung',
        'E. menghilangkan kegiatan pertanian'
      ],
      correctAnswerIndex: 0, // A
    ),
    Question(
      text: 'Kebijakan Domein Verklaring menyebabkan munculnya konflik agraria. Hal tersebut terjadi karena....',
      options: [
        'A. pemerintah memberikan tanah kepada seluruh masyarakat adat',
        'B. tanah ulayat diakui sebagai milik masyarakat adat',
        'C. tanah yang tidak memiliki bukti tertulis dianggap milik negara',
        'D. masyarakat adat menolak bertani',
        'E. harga tanah meningkat'
      ],
      correctAnswerIndex: 2, // C
    ),
    Question(
      text: 'Jika pemerintah kolonial melibatkan pemimpin adat dalam penentuan wilayah kolonisasi, dampak yang paling mungkin terjadi adalah....',
      options: [
        'A. meningkatnya konflik agraria',
        'B. berkurangnya produksi pertanian',
        'C. hubungan antara kolonis dan masyarakat adat menjadi lebih harmonis',
        'D. kolonisasi gagal dilaksanakan',
        'E. jumlah kolonis menurun'
      ],
      correctAnswerIndex: 2, // C
    ),
    Question(
      text: 'Seorang sejarawan menyatakan bahwa kolonisasi di Lampung berhasil karena meningkatkan produksi pangan dan jumlah penduduk. Sejarawan lain menyatakan kolonisasi gagal karena menimbulkan konflik agraria dan marginalisasi masyarakat adat. Berdasarkan kedua pendapat tersebut, kesimpulan yang paling tepat adalah....',
      options: [
        'A. kolonisasi sepenuhnya berhasil',
        'B. kolonisasi sepenuhnya gagal',
        'C. keberhasilan kolonisasi hanya dirasakan pemerintah kolonial',
        'D. dampak kolonisasi perlu dinilai dari berbagai perspektif',
        'E. konflik agraria tidak berkaitan dengan kolonisasi'
      ],
      correctAnswerIndex: 3, // D
    ),
  ];

  void _answerQuestion(int selectedIndex) {
    bool isCorrect = selectedIndex == _questions[_currentIndex].correctAnswerIndex;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            Icon(
              isCorrect ? Icons.check_circle : Icons.cancel,
              color: isCorrect ? Colors.green : Colors.red,
            ),
            const SizedBox(width: 8),
            Text(isCorrect ? 'Jawaban Benar!' : 'Jawaban Salah!'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Jawaban yang tepat:\n${_questions[_currentIndex].options[_questions[_currentIndex].correctAnswerIndex]}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                if (isCorrect) _score++;
                if (_currentIndex < _questions.length - 1) {
                  _currentIndex++;
                } else {
                  _isQuizFinished = true;
                }
              });
            },
            child: Text(_currentIndex < _questions.length - 1 ? 'Lanjut' : 'Selesai'),
          ),
        ],
      ),
    );
  }

  void _resetQuiz() {
    setState(() {
      _currentIndex = 0;
      _score = 0;
      _isQuizStarted = false;
      _isQuizFinished = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tugas Soal'),
        centerTitle: true,
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (!_isQuizStarted) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFFB8956A).withValues(alpha: 0.2),
                ),
                child: const Icon(Icons.assignment, size: 50, color: Color(0xFFB8956A)),
              ),
              const SizedBox(height: 24),
              Text(
                'Evaluasi Pembelajaran',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Uji pemahamanmu tentang sejarah kolonisasi Lampung.\nTerdapat 15 soal pilihan ganda.',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    _isQuizStarted = true;
                  });
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFB8956A),
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                ),
                child: const Text('Mulai Quiz', style: TextStyle(color: Colors.white, fontSize: 16)),
              ),
            ],
          ),
        ),
      );
    }

    if (_isQuizFinished) {
      // Logic perhitungan nilai (format yang diminta): JUMLAH BENAR : 15X2=30:2= 10
      double nilai = (_score * 2) / 3;
      String formattedNilai = nilai.toStringAsFixed(1).replaceAll(RegExp(r'\.0$'), '');

      return Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.emoji_events, size: 100, color: Colors.amber),
              const SizedBox(height: 24),
              Text(
                'Quiz Selesai!',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 24),
              Card(
                elevation: 4,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: [
                      Text(
                        'JUMLAH BENAR : $_score',
                        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      const SizedBox(height: 8),
                      Text(
                        '15X2=30:2=10',
                        style: const TextStyle(fontSize: 16, color: Colors.grey),
                      ),
                      const Divider(height: 40),
                      const Text(
                        'NILAI AKHIR',
                        style: TextStyle(fontSize: 14, letterSpacing: 2),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        formattedNilai,
                        style: const TextStyle(
                          fontSize: 64,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFFB8956A),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 32),
              ElevatedButton.icon(
                onPressed: _resetQuiz,
                icon: const Icon(Icons.refresh, color: Colors.white),
                label: const Text('Ulangi Quiz', style: TextStyle(color: Colors.white)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFB8956A),
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                ),
              ),
            ],
          ),
        ),
      );
    }

    final currentQuestion = _questions[_currentIndex];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Soal ${_currentIndex + 1} / ${_questions.length}',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFFB8956A),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xFFB8956A).withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'Benar: $_score',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFB8956A),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          LinearProgressIndicator(
            value: (_currentIndex + 1) / _questions.length,
            backgroundColor: Colors.grey[200],
            valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFFB8956A)),
          ),
          const SizedBox(height: 30),
          Card(
            elevation: 4,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Text(
                currentQuestion.text,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  height: 1.5,
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          ...List.generate(currentQuestion.options.length, (index) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: ElevatedButton(
                onPressed: () => _answerQuestion(index),
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.black87,
                  backgroundColor: Colors.white,
                  padding: const EdgeInsets.all(16),
                  alignment: Alignment.centerLeft,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                    side: BorderSide(color: Colors.grey[300]!),
                  ),
                ),
                child: Text(
                  currentQuestion.options[index],
                  style: const TextStyle(fontSize: 16),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}

class Question {
  final String text;
  final List<String> options;
  final int correctAnswerIndex;

  Question({
    required this.text,
    required this.options,
    required this.correctAnswerIndex,
  });
}
