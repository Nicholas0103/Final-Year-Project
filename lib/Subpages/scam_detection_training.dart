/*import 'package:net_aware/generated/l10n.dart';
import 'package:flutter/material.dart';

import '../System/app_colors.dart';

enum _TrainingLanguage { english, malay }

class ScamDetectionTrainingPage extends StatefulWidget {
  ScamDetectionTrainingPage({super.key});

  @override
  State<ScamDetectionTrainingPage> createState() =>
      _ScamDetectionTrainingPageState();
}

class _ScamDetectionTrainingPageState extends State<ScamDetectionTrainingPage> {
  static dynamic get _scenarios => <_TrainingScenario>[
    _TrainingScenario(
      category: 'Phishing',
      categoryMalay: S.current.pancinganData,
      message:
          '${S.current.bankUnusualActivityDetectedVerify} mybank-secure.example and reply with your one-time code to avoid a  lock.',
      messageMalay:
          '${S.current.bankAktivitiLuarBiasaDikesan} mybank-secure.example dan balas dengan kod sekali guna untuk  mengelakkan akaun dikunci.',
      isSuspicious: true,
      clues: [
        S.current.urgentThreatAndAnUnfamiliar,
        S.current.aBankShouldNeverAsk,
      ],
      cluesMalay: [
        S.current.ancamanSegeraDanPautanYang,
        S.current.bankTidakSepatutnyaMemintaKod,
      ],
      nextStep:
          '${S.current.doNotOpenTheLink} official banking app or call the number on your card.',
      nextStepMalay:
          '${S.current.janganBukaPautanAtauKongsi} bank rasmi atau hubungi nombor pada kad anda.',
    ),
    _TrainingScenario(
      category: 'Financial / job scam',
      categoryMalay: 'Penipuan kewangan / pekerjaan',
      message:
          '${S.current.remoteStudentJobEarnRm500} ${S.current.rm80RegistrationFeeByEwallet}',
      messageMalay:
          '${S.current.kerjaPelajarDariRumahJana} ${S.current.bayarYuranPendaftaranRm80Melalui} menempah tempat anda.',
      isSuspicious: true,
      clues: [
        S.current.unusuallyHighPayAndPressure,
        S.current.anUpfrontFeeIsRequested,
      ],
      cluesMalay: [
        S.current.gajiLuarBiasaTinggiDan,
        S.current.bayaranPendahuluanDimintaMelaluiSalura,
      ],
      nextStep:
          '${S.current.doNotPayVerifyThe} official website and ask a trusted person before sharing details.',
      nextStepMalay:
          '${S.current.janganBayarSahkanMajikanMelalui} dan minta pandangan orang dipercayai sebelum berkongsi maklumat.',
    ),
    _TrainingScenario(
      category: 'Deepfake / impersonation',
      categoryMalay: 'Deepfake / penyamaran',
      message:
          '${S.current.aVoiceNoteThatSounds} and asks you to transfer RM900 immediately. They say not to call  because their phone is almost out of battery.',
      messageMalay:
          '${S.current.notaSuaraYangKedengaranSeperti} terkandas dan meminta anda memindahkan RM900 dengan segera. Mereka  meminta anda jangan menelefon kerana bateri telefon hampir habis.',
      isSuspicious: true,
      clues: [
        S.current.anUrgentRequestForMoney,
        S.current.aFamiliarVoiceCanBe,
      ],
      cluesMalay: [
        S.current.permintaanWangSegeraDanDesakan,
        S.current.suaraYangDikenaliBolehDitiru,
      ],
      nextStep:
          '${S.current.pauseTheTransferContactYour} using a number you already know.',
      nextStepMalay:
          '${S.current.tangguhkanPemindahanWangHubungiSepupu} menggunakan nombor yang anda sudah kenali.',
    ),
    _TrainingScenario(
      category: 'Misinformation',
      categoryMalay: S.current.maklumatPalsu,
      message:
          '${S.current.aForwardedScreenshotClaimsEvery} today. It has no date, source, or official link and says: "Share  before midnight!"',
      messageMalay:
          '${S.current.tangkapanSkrinYangDikongsiSemula} ${S.current.malaysiaBolehMenerimaRm1000Hari} atau pautan rasmi dan tertulis: S.of(context).kongsiSebelumTengahMalam',
      isSuspicious: true,
      clues: [
        S.current.noSourceOrDateIs,
        S.current.aSharenowDemandIsNot,
      ],
      cluesMalay: [
        S.current.tiadaSumberAtauTarikhDiberikan,
        S.current.desakanUntukBerkongsiBukanBukti,
      ],
      nextStep:
          '${S.current.treatTheClaimAsUnverified} ${S.current.checkRelevantOfficialSourcesBefore}',
      nextStepMalay:
          '${S.current.anggapDakwaanItuBelumDisahkan} ${S.current.semakSumberRasmiYangBerkaitan}',
    ),
    _TrainingScenario(
      category: S.current.likelySafe,
      categoryMalay: S.current.kemungkinanSelamat,
      message:
          'Your teacher posts in the class group you already use: "Please '
          'bring a calculator for tomorrow\'s maths lesson." There is no link, '
          'payment request, or request for private information.',
      messageMalay:
          '${S.current.guruAndaMenulisDalamKumpulan} ${S.current.silaBawaKalkulatorUntukKelas} Tiada pautan,  permintaan bayaran atau permintaan maklumat peribadi.',
      isSuspicious: false,
      clues: [
        S.current.aRoutineMessageInA,
        S.current.noPressureUnexpectedLinkMoney,
      ],
      cluesMalay: [
        S.current.mesejBiasaDalamSaluranYang,
        S.current.tiadaDesakanPautanLuarJangka,
      ],
      nextStep:
          '${S.current.thisLooksConsistentWithA} seems unusual, confirm with your teacher through a known channel.',
      nextStepMalay:
          '${S.current.mesejIniKelihatanSepertiMakluman} yang meragukan, sahkan dengan guru melalui saluran yang dikenali.',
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
          _text(S.of(context).scamSignalLab, S.of(context).makmalIsyaratPenipuan),
          style: const TextStyle(fontWeight: FontWeight.w800),
        ),
        actions: [
          Tooltip(
            message: _text(
              S.of(context).changeLanguageToBahasaMelayu,
              S.of(context).changeLanguageToEnglish,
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
                '${S.of(context).practiceSimulatorOnlyThisBuild} model or analyze real messages. Do not enter private  messages or personal information.',
                '${S.of(context).simulasiLatihanSahajaVersiIni} ${S.of(context).aiLangsungAtauMenganalisisMesej} mesej peribadi atau maklumat diri.',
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
              S.of(context).whatWouldYouDoWith,
              S.of(context).apakahTindakanAndaTerhadapMesej,
            ),
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          FilledButton.icon(
            key: const ValueKey('training-suspicious-answer'),
            onPressed: selectedSuspicious == null ? () => _answer(true) : null,
            icon: const Icon(Icons.warning_amber_rounded),
            label: Text(
              _text(S.of(context).scamOrSuspicious, S.of(context).penipuanAtauMencurigakan),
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
            label: Text(_text(S.of(context).likelySafe, S.of(context).kemungkinanSelamat)),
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
                    ? _text(S.of(context).seeResults, S.of(context).lihatKeputusan)
                    : _text(S.of(context).nextScenario, S.of(context).senarioSeterusnya),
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
              isCorrect ? S.of(context).goodCall : S.of(context).takeAnotherLook,
              isCorrect ? S.of(context).pilihanYangBaik : S.of(context).cubaPertimbangkanSemula,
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
              '${S.of(context).aPracticeAnswerIsNot} independent channel.',
              '${S.of(context).jawapanLatihanBukanBuktiSahkan} dipercayai.',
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
              _text(S.of(context).practiceComplete, S.of(context).latihanSelesai),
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
                '${S.of(context).whenUnsurePauseVerifyWith} contact, and do not share codes or rush payments.',
                '${S.of(context).jikaTidakPastiBerhentiSeketika} rasmi atau kenalan yang diketahui, dan jangan kongsi kod  atau terburu-buru membuat bayaran.',
              ),
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white60, height: 1.5),
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: _restart,
              icon: const Icon(Icons.replay_rounded),
              label: Text(_text(S.of(context).practiceAgain, S.of(context).berlatihSemula)),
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
*/
