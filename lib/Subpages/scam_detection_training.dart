import 'package:flutter/material.dart';

import '../System/app_colors.dart';

enum _TrainingLanguage { english, malay }

class ScamDetectionTrainingPage extends StatefulWidget {
  const ScamDetectionTrainingPage({super.key});

  @override
  State<ScamDetectionTrainingPage> createState() =>
      _ScamDetectionTrainingPageState();
}

class _ScamDetectionTrainingPageState extends State<ScamDetectionTrainingPage> {
  static const _scenarios = <_TrainingScenario>[
    _TrainingScenario(
      category: 'Phishing',
      categoryMalay: 'Pancingan data',
      message:
          'BANK: Unusual activity detected. Verify your account now at '
          'mybank-secure.example and reply with your one-time code to avoid a '
          'lock.',
      messageMalay:
          'BANK: Aktiviti luar biasa dikesan. Sahkan akaun anda sekarang di '
          'mybank-secure.example dan balas dengan kod sekali guna untuk '
          'mengelakkan akaun dikunci.',
      isSuspicious: true,
      clues: [
        'Urgent threat and an unfamiliar link',
        'A bank should never ask you to send a one-time code in a message',
      ],
      cluesMalay: [
        'Ancaman segera dan pautan yang tidak dikenali',
        'Bank tidak sepatutnya meminta kod sekali guna melalui mesej',
      ],
      nextStep:
          'Do not open the link or share a code. Check your account in the '
          'official banking app or call the number on your card.',
      nextStepMalay:
          'Jangan buka pautan atau kongsi kod. Semak akaun melalui aplikasi '
          'bank rasmi atau hubungi nombor pada kad anda.',
    ),
    _TrainingScenario(
      category: 'Financial / job scam',
      categoryMalay: 'Penipuan kewangan / pekerjaan',
      message:
          'Remote student job: earn RM500 a day with no experience. Pay an '
          'RM80 registration fee by e-wallet today to reserve your place.',
      messageMalay:
          'Kerja pelajar dari rumah: jana RM500 sehari tanpa pengalaman. '
          'Bayar yuran pendaftaran RM80 melalui e-dompet hari ini untuk '
          'menempah tempat anda.',
      isSuspicious: true,
      clues: [
        'Unusually high pay and pressure to act quickly',
        'An upfront fee is requested through an informal payment channel',
      ],
      cluesMalay: [
        'Gaji luar biasa tinggi dan desakan untuk bertindak segera',
        'Bayaran pendahuluan diminta melalui saluran pembayaran tidak rasmi',
      ],
      nextStep:
          'Do not pay. Verify the employer using contact details from its '
          'official website and ask a trusted person before sharing details.',
      nextStepMalay:
          'Jangan bayar. Sahkan majikan melalui maklumat di laman web rasmi '
          'dan minta pandangan orang dipercayai sebelum berkongsi maklumat.',
    ),
    _TrainingScenario(
      category: 'Deepfake / impersonation',
      categoryMalay: 'Deepfake / penyamaran',
      message:
          'A voice note that sounds like your cousin says they are stranded '
          'and asks you to transfer RM900 immediately. They say not to call '
          'because their phone is almost out of battery.',
      messageMalay:
          'Nota suara yang kedengaran seperti sepupu anda mengatakan mereka '
          'terkandas dan meminta anda memindahkan RM900 dengan segera. Mereka '
          'meminta anda jangan menelefon kerana bateri telefon hampir habis.',
      isSuspicious: true,
      clues: [
        'An urgent request for money and pressure to avoid a call',
        'A familiar voice can be cloned; voice alone is not proof of identity',
      ],
      cluesMalay: [
        'Permintaan wang segera dan desakan supaya tidak menelefon',
        'Suara yang dikenali boleh ditiru; suara sahaja bukan bukti identiti',
      ],
      nextStep:
          'Pause the transfer. Contact your cousin or another family member '
          'using a number you already know.',
      nextStepMalay:
          'Tangguhkan pemindahan wang. Hubungi sepupu atau ahli keluarga lain '
          'menggunakan nombor yang anda sudah kenali.',
    ),
    _TrainingScenario(
      category: 'Misinformation',
      categoryMalay: 'Maklumat palsu',
      message:
          'A forwarded screenshot claims every Malaysian can collect RM1,000 '
          'today. It has no date, source, or official link and says: "Share '
          'before midnight!"',
      messageMalay:
          'Tangkapan skrin yang dikongsi semula mendakwa setiap rakyat '
          'Malaysia boleh menerima RM1,000 hari ini. Tiada tarikh, sumber '
          'atau pautan rasmi dan tertulis: "Kongsi sebelum tengah malam!"',
      isSuspicious: true,
      clues: [
        'No source or date is provided',
        'A share-now demand is not evidence that the claim is true',
      ],
      cluesMalay: [
        'Tiada sumber atau tarikh diberikan',
        'Desakan untuk berkongsi bukan bukti bahawa dakwaan itu benar',
      ],
      nextStep:
          'Treat the claim as unverified, not automatically true or false. '
          'Check relevant official sources before sharing it.',
      nextStepMalay:
          'Anggap dakwaan itu belum disahkan, bukan terus benar atau palsu. '
          'Semak sumber rasmi yang berkaitan sebelum berkongsi.',
    ),
    _TrainingScenario(
      category: 'Likely safe',
      categoryMalay: 'Kemungkinan selamat',
      message:
          'Your teacher posts in the class group you already use: "Please '
          'bring a calculator for tomorrow\'s maths lesson." There is no link, '
          'payment request, or request for private information.',
      messageMalay:
          'Guru anda menulis dalam kumpulan kelas yang biasa digunakan: '
          '"Sila bawa kalkulator untuk kelas matematik esok." Tiada pautan, '
          'permintaan bayaran atau permintaan maklumat peribadi.',
      isSuspicious: false,
      clues: [
        'A routine message in a known channel',
        'No pressure, unexpected link, money request, or sensitive-data request',
      ],
      cluesMalay: [
        'Mesej biasa dalam saluran yang dikenali',
        'Tiada desakan, pautan luar jangka, permintaan wang atau data sensitif',
      ],
      nextStep:
          'This looks consistent with a normal class update. If anything '
          'seems unusual, confirm with your teacher through a known channel.',
      nextStepMalay:
          'Mesej ini kelihatan seperti makluman kelas biasa. Jika ada perkara '
          'yang meragukan, sahkan dengan guru melalui saluran yang dikenali.',
    ),
  ];

  _TrainingLanguage _language = _TrainingLanguage.english;
  int _questionIndex = 0;
  int _score = 0;
  bool? _selectedSuspicious;

  bool get _isMalay => _language == _TrainingLanguage.malay;

  String _text(String english, String malay) => _isMalay ? malay : english;

  void _answer(bool suspicious) {
    if (_selectedSuspicious != null) return;
    setState(() {
      _selectedSuspicious = suspicious;
      if (suspicious == _scenarios[_questionIndex].isSuspicious) {
        _score++;
      }
    });
  }

  void _continue() {
    setState(() {
      _questionIndex++;
      _selectedSuspicious = null;
    });
  }

  void _restart() {
    setState(() {
      _questionIndex = 0;
      _score = 0;
      _selectedSuspicious = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.colorFF0E0E16,
      appBar: AppBar(
        backgroundColor: AppColors.colorFF0E0E16,
        title: Text(
          _text('Scam Signal Lab', 'Makmal Isyarat Penipuan'),
          style: const TextStyle(fontWeight: FontWeight.w800),
        ),
        actions: [
          Tooltip(
            message: _text(
              'Change language to Bahasa Melayu',
              'Change language to English',
            ),
            child: TextButton(
              onPressed: () {
                setState(() {
                  _language = _isMalay
                      ? _TrainingLanguage.english
                      : _TrainingLanguage.malay;
                });
              },
              child: Text(_isMalay ? 'EN' : 'BM'),
            ),
          ),
        ],
      ),
      body: SafeArea(
        top: false,
        child: _questionIndex >= _scenarios.length
            ? _buildResults()
            : _buildQuestion(),
      ),
    );
  }

  Widget _buildQuestion() {
    final scenario = _scenarios[_questionIndex];
    final selectedSuspicious = _selectedSuspicious;
    final isCorrect = selectedSuspicious == scenario.isSuspicious;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(18, 8, 18, 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.colorFF1F1E31,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: AppColors.colorFF8AA6FF.withValues(alpha: 0.3),
              ),
            ),
            child: Text(
              _text(
                'Practice simulator only: this build does not use a live AI '
                    'model or analyze real messages. Do not enter private '
                    'messages or personal information.',
                'Simulasi latihan sahaja: versi ini tidak menggunakan model '
                    'AI langsung atau menganalisis mesej sebenar. Jangan masukkan '
                    'mesej peribadi atau maklumat diri.',
              ),
              style: const TextStyle(color: Colors.white70, height: 1.45),
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: Text(
                  _text(
                    'Scenario ${_questionIndex + 1} of ${_scenarios.length}',
                    'Senario ${_questionIndex + 1} daripada ${_scenarios.length}',
                  ),
                  style: const TextStyle(
                    color: AppColors.colorFF8AA6FF,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              Text(
                _text('Score: $_score', 'Skor: $_score'),
                style: const TextStyle(
                  color: AppColors.colorFF78D9C0,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 9),
          Semantics(
            label: _text(
              'Scenario ${_questionIndex + 1} of ${_scenarios.length}',
              'Senario ${_questionIndex + 1} daripada ${_scenarios.length}',
            ),
            child: LinearProgressIndicator(
              value: (_questionIndex + 1) / _scenarios.length,
              minHeight: 7,
              borderRadius: BorderRadius.circular(8),
              backgroundColor: Colors.white12,
              color: AppColors.colorFF8AA6FF,
            ),
          ),
          const SizedBox(height: 18),
          Text(
            _isMalay ? scenario.categoryMalay : scenario.category,
            style: const TextStyle(color: Colors.white60, fontSize: 13),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: AppColors.colorFF1F1E31,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
            ),
            child: Text(
              _isMalay ? scenario.messageMalay : scenario.message,
              style: const TextStyle(fontSize: 17, height: 1.55),
            ),
          ),
          const SizedBox(height: 18),
          Text(
            _text(
              'What would you do with this message?',
              'Apakah tindakan anda terhadap mesej ini?',
            ),
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          FilledButton.icon(
            key: const ValueKey('training-suspicious-answer'),
            onPressed: selectedSuspicious == null ? () => _answer(true) : null,
            icon: const Icon(Icons.warning_amber_rounded),
            label: Text(
              _text('Scam or suspicious', 'Penipuan atau mencurigakan'),
            ),
            style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(50),
              backgroundColor: AppColors.colorFF662424,
              foregroundColor: Colors.white,
            ),
          ),
          const SizedBox(height: 9),
          OutlinedButton.icon(
            key: const ValueKey('training-safe-answer'),
            onPressed: selectedSuspicious == null ? () => _answer(false) : null,
            icon: const Icon(Icons.verified_user_outlined),
            label: Text(_text('Likely safe', 'Kemungkinan selamat')),
            style: OutlinedButton.styleFrom(
              minimumSize: const Size.fromHeight(50),
              foregroundColor: AppColors.colorFF78D9C0,
              side: BorderSide(
                color: AppColors.colorFF78D9C0.withValues(alpha: 0.6),
              ),
            ),
          ),
          if (selectedSuspicious != null) ...[
            const SizedBox(height: 16),
            _buildFeedback(scenario, isCorrect),
            const SizedBox(height: 14),
            FilledButton(
              onPressed: _continue,
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(50),
                backgroundColor: AppColors.colorFF526DDA,
              ),
              child: Text(
                _questionIndex == _scenarios.length - 1
                    ? _text('See results', 'Lihat keputusan')
                    : _text('Next scenario', 'Senario seterusnya'),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildFeedback(_TrainingScenario scenario, bool isCorrect) {
    final clues = _isMalay ? scenario.cluesMalay : scenario.clues;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: (isCorrect ? AppColors.colorFF153D2C : AppColors.colorFF521D21)
            .withValues(alpha: 0.75),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: (isCorrect ? AppColors.colorFF78D9C0 : AppColors.colorFFFF7185)
              .withValues(alpha: 0.35),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            _text(
              isCorrect ? 'Good call!' : 'Take another look',
              isCorrect ? 'Pilihan yang baik!' : 'Cuba pertimbangkan semula',
            ),
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          for (final clue in clues)
            Padding(
              padding: const EdgeInsets.only(bottom: 5),
              child: Text('• $clue', style: const TextStyle(height: 1.4)),
            ),
          const SizedBox(height: 6),
          Text(
            _isMalay ? scenario.nextStepMalay : scenario.nextStep,
            style: const TextStyle(color: Colors.white70, height: 1.45),
          ),
          const SizedBox(height: 8),
          Text(
            _text(
              'A practice answer is not proof. Verify through a trusted, '
                  'independent channel.',
              'Jawapan latihan bukan bukti. Sahkan melalui saluran lain yang '
                  'dipercayai.',
            ),
            style: const TextStyle(
              color: Colors.white60,
              fontSize: 12,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResults() {
    final percentage = (_score / _scenarios.length * 100).round();
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.shield_moon_rounded,
              color: AppColors.colorFF78D9C0,
              size: 64,
            ),
            const SizedBox(height: 16),
            Text(
              _text('Practice complete!', 'Latihan selesai!'),
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 8),
            Text(
              _text(
                'You identified $_score of ${_scenarios.length} scenarios ($percentage%).',
                'Anda mengenal pasti $_score daripada ${_scenarios.length} senario ($percentage%).',
              ),
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white70, height: 1.5),
            ),
            const SizedBox(height: 12),
            Text(
              _text(
                'When unsure, pause, verify with an official source or known '
                    'contact, and do not share codes or rush payments.',
                'Jika tidak pasti, berhenti seketika, sahkan melalui sumber '
                    'rasmi atau kenalan yang diketahui, dan jangan kongsi kod '
                    'atau terburu-buru membuat bayaran.',
              ),
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white60, height: 1.5),
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: _restart,
              icon: const Icon(Icons.replay_rounded),
              label: Text(_text('Practice again', 'Berlatih semula')),
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(50),
                backgroundColor: AppColors.colorFF526DDA,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TrainingScenario {
  const _TrainingScenario({
    required this.category,
    required this.categoryMalay,
    required this.message,
    required this.messageMalay,
    required this.isSuspicious,
    required this.clues,
    required this.cluesMalay,
    required this.nextStep,
    required this.nextStepMalay,
  });

  final String category;
  final String categoryMalay;
  final String message;
  final String messageMalay;
  final bool isSuspicious;
  final List<String> clues;
  final List<String> cluesMalay;
  final String nextStep;
  final String nextStepMalay;
}
