// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a ms locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'ms';

  static String m0(month, day, count) => "${month} ${day}: ${count}";

  static String m1(error) =>
      "Tidak dapat menyimpan jawapan atau XP anda: ${error}";

  static String m2(unlocked, total) =>
      "${unlocked} daripada ${total} lencana dibuka";

  static String m3(current, total) => "Kad ${current} daripada ${total}";

  static String m4(error) =>
      "Jawapan atau XP anda tidak dapat disimpan. Sila cuba lagi. (${error})";

  static String m5(error) => "Tidak dapat memuat cabaran hari ini: ${error}";

  static String m6(error) =>
      "Kemajuan cabaran tidak dapat disimpan. Sila cuba lagi. (${error})";

  static String m7(error) =>
      "Kemajuan lencana ulasan tidak dapat disimpan. Sila cuba lagi. (${error})";

  static String m8(completed) =>
      "${completed} / 2 Selesai · Selesaikan kedua-duanya untuk +500 XP";

  static String m9(correct, total) =>
      "Anda mendapat ${correct} daripada ${total} dengan betul.";

  static String m10(error) => "Tidak dapat memuat kemajuan harian: ${error}";

  static String m11(error) =>
      "Permainan anda selesai, tetapi kemajuan tugas harian tidak dapat disimpan: ${error}";

  static String m12(sender) => "Daripada: ${sender}";

  static String m13(level) => "Tahap ${level} · dihadkan pada 100%";

  static String m14(level) => "Tahap ${level} daripada 100";

  static String m15(level, percentage) =>
      "Tahap ${level} = ${percentage}% (Maks: 100%)";

  static String m16(count) =>
      "Syabas! Anda telah menyiapkan ${count} senario hari ini.";

  static String m17(hours, minutes) => "${hours}j ${minutes}m lagi";

  static String m18(learned, total) =>
      "${learned} daripada ${total} dipelajari";

  static String m19(count) =>
      "Pandangan langsung bagi ${count} makluman direkod dan kemahiran anda.";

  static String m20(maxLength) =>
      "Mesej tidak boleh melebihi ${maxLength} aksara.";

  static String m21(minutes) => "${minutes}m lagi";

  static String m22(count) => ", ${count} sebahagian";

  static String m23(count) => "Puncak: ${count}";

  static String m24(month, day, year) => "${day} ${month} ${year}";

  static String m25(current, total) => "${current} daripada ${total}";

  static String m26(current, total) => "${current} daripada ${total}";

  static String m27(share) => "${share}% daripada jawapan";

  static String m28(correct, partial, total) =>
      "${correct} betul${partial} daripada ${total}";

  static String m29(correct, total) => "${correct} betul daripada ${total}";

  static String m30(correct, total) => "${correct} daripada ${total} leretan";

  static String m31(tier) => "Tahap ${tier}";

  static String m32(count) => "${count} jumlah";

  static String m33(count) => "${count} jumlah peristiwa";

  static String m34(action) => "Cuba ini: ${action}";

  static String m35(error) => "Tidak dapat memuat analitik: ${error}";

  static String m36(error) =>
      "Tidak dapat memuat analitik permainan leret: ${error}";

  static String m37(error) => "Tidak dapat memuat semula analitik: ${error}";

  static String m38(points) => "${points} XP diperoleh";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "aBankShouldNeverAsk": MessageLookupByLibrary.simpleMessage(
      "Bank tidak sepatutnya meminta anda menghantar kod sekali guna melalui mesej",
    ),
    "aBankShouldNeverAsk2": MessageLookupByLibrary.simpleMessage(
      "Bank tidak sepatutnya meminta PIN anda melalui mesej. Hubungi bank menggunakan aplikasi atau nombor rasminya.",
    ),
    "aBurstOfConnectionAttempts": MessageLookupByLibrary.simpleMessage(
      "Ledakan percubaan sambungan muncul dalam log rangkaian",
    ),
    "aCallerAsksYouTo": MessageLookupByLibrary.simpleMessage(
      "Pemanggil meminta anda membacakan kod log masuk sekali guna.",
    ),
    "aClassmateSharedAFile": MessageLookupByLibrary.simpleMessage(
      "Rakan sekelas berkongsi satu fail. Log masuk di sini untuk membacanya sekarang.",
    ),
    "aDataBreachAlertWarning": MessageLookupByLibrary.simpleMessage(
      "Makluman kebocoran data yang memberi amaran e-mel anda telah terdedah",
    ),
    "aDenialofserviceAlertIsAbout": MessageLookupByLibrary.simpleMessage(
      "Makluman penafian perkhidmatan adalah tentang ketersediaan perkhidmatan, dan ia dengan sendirinya tidak membuktikan kecurian data.",
    ),
    "aDenialofserviceDosAttackOverwhelms": MessageLookupByLibrary.simpleMessage(
      "Serangan penafian perkhidmatan (DoS) membanjiri peranti atau perkhidmatan dalam talian dengan trafik palsu, menjadikannya perlahan atau tidak tersedia untuk pengguna sebenar.",
    ),
    "aDeviceScanMapsWhich": MessageLookupByLibrary.simpleMessage(
      "Imbasan peranti memetakan peranti yang dalam talian pada rangkaian, bukan fail peribadi di dalamnya.",
    ),
    "aDeviceTriedSeveralUnused": MessageLookupByLibrary.simpleMessage(
      "Satu peranti mencuba beberapa port yang tidak digunakan dan tembok api merekodkannya.",
    ),
    "aDosAttackFloodsA": MessageLookupByLibrary.simpleMessage(
      "Serangan DoS membanjiri peranti atau pelayan dengan trafik palsu sehingga ia menjadi perlahan atau tergendala bagi pengguna biasa.",
    ),
    "aFakeAppDownloadTricks": MessageLookupByLibrary.simpleMessage(
      "Muat turun aplikasi palsu memperdaya anda untuk memasang fail aplikasi yang tidak disahkan, sering kali fail APK yang dihantar melalui sembang, yang menyembunyikan perisian intip di dalamnya.",
    ),
    "aFamiliarNameCanBe": MessageLookupByLibrary.simpleMessage(
      "Nama yang dikenali boleh ditiru. Sahkan fail yang tidak dijangka dengan orang yang menghantarnya.",
    ),
    "aFamiliarVoiceCanBe": MessageLookupByLibrary.simpleMessage(
      "Suara yang dikenali boleh ditiru; suara sahaja bukan bukti identiti",
    ),
    "aForwardedScreenshotClaimsEvery": MessageLookupByLibrary.simpleMessage(
      "Tangkapan skrin yang dikongsi semula mendakwa setiap rakyat Malaysia boleh menuntut RM1,000 ",
    ),
    "aFreecurrencyOfferAskingYou": MessageLookupByLibrary.simpleMessage(
      "Tawaran mata wang percuma yang meminta anda memasang fail tidak dikenali boleh mendedahkan peranti atau akaun anda. Gunakan gedung rasmi.",
    ),
    "aFriendMessagesYouOn": MessageLookupByLibrary.simpleMessage(
      "Seorang rakan menghantar mesej kepada anda di Instagram meminta meminjam wang dengan segera. Bagaimanakah anda patut mengesahkannya?",
    ),
    "aFriendSuddenlyAsksFor": MessageLookupByLibrary.simpleMessage(
      "Rakan tiba-tiba meminta wang atau kod pengesahan melalui mesej",
    ),
    "aHarmlessGlitchInThe": MessageLookupByLibrary.simpleMessage(
      "Gangguan tidak berbahaya dalam sistem penghantaran",
    ),
    "aKeywordMatchAloneDoes": MessageLookupByLibrary.simpleMessage(
      "Padanan kata kunci sahaja tidak membuktikan sesuatu mesej itu adalah penipuan.",
    ),
    "aLargeTrafficBurstMay": MessageLookupByLibrary.simpleMessage(
      "Ledakan trafik yang besar boleh menjadikan perkhidmatan perlahan atau tidak tersedia. Ini ialah isu ketersediaan; makluman ini sahaja tidak bermaksud data telah dicuri.",
    ),
    "aLoginCodeArrivesBut": MessageLookupByLibrary.simpleMessage(
      "Kod log masuk diterima, tetapi anda tidak cuba untuk log masuk.",
    ),
    "aLongUniquePasswordTakes": MessageLookupByLibrary.simpleMessage(
      "Kata laluan yang panjang dan unik mengambil masa yang sangat lama untuk dipecahkan, dan Pengesahan Berbilang Faktor menyekat akses walaupun kata laluan bocor.",
    ),
    "aNewDeviceAppearsIn": MessageLookupByLibrary.simpleMessage(
      "Peranti baharu muncul dalam senarai peranti yang bersambung.",
    ),
    "aNormalCourierFuelSurcharge": MessageLookupByLibrary.simpleMessage(
      "Surcaj bahan api kurier yang biasa",
    ),
    "aOnetimeCodeCanLet": MessageLookupByLibrary.simpleMessage(
      "Kod sekali guna boleh membolehkan seseorang log masuk sebagai anda. Jangan kongsikannya dengan pemanggil.",
    ),
    "aPageAskingForDetails": MessageLookupByLibrary.simpleMessage(
      "Halaman yang meminta butiran yang tidak pernah diminta oleh perkhidmatan sebenar",
    ),
    "aPasswordguessingAttackUsesAutomated": MessageLookupByLibrary.simpleMessage(
      "Serangan tekaan kata laluan menggunakan alat automatik untuk mencuba ribuan kata laluan sehingga satu berjaya membuka akaun anda.",
    ),
    "aPhishingLinkLeadsTo": MessageLookupByLibrary.simpleMessage(
      "Pautan pancingan data membawa ke laman web palsu yang menyamar sebagai syarikat dipercayai, dengan harapan anda akan log masuk atau menaip maklumat peribadi.",
    ),
    "aPortScanChecksOpen": MessageLookupByLibrary.simpleMessage(
      "Imbasan port memeriksa perkhidmatan rangkaian yang terbuka, dan makluman sahaja tidak membuktikan peranti telah diakses.",
    ),
    "aPortScanChecksWhich": MessageLookupByLibrary.simpleMessage(
      "Imbasan port memeriksa perkhidmatan yang sedang menunggu sambungan supaya penyerang boleh mencari pepijat yang diketahui untuk dieksploitasi kemudian.",
    ),
    "aPracticeAnswerIsNot": MessageLookupByLibrary.simpleMessage(
      "Jawapan latihan bukan bukti. Sahkan melalui saluran lain yang dipercayai.",
    ),
    "aPublicSiteIsSlow": MessageLookupByLibrary.simpleMessage(
      "Laman awam perlahan sementara penyedianya menyiasat insiden.",
    ),
    "aQrCodeAsksYou": MessageLookupByLibrary.simpleMessage(
      "Kod QR meminta anda log masuk hanya untuk melihat menu atau risalah",
    ),
    "aQrCodeScamHides": MessageLookupByLibrary.simpleMessage(
      "Penipuan kod QR menyembunyikan pautan pancingan data atau pembayaran palsu di dalam pelekat, poster, atau imej kod QR supaya anda tidak dapat melihat alamat web terlebih dahulu.",
    ),
    "aQrStickerPastedUnevenly": MessageLookupByLibrary.simpleMessage(
      "Pelekat QR yang ditampal tidak rata di atas papan tanda asal",
    ),
    "aQuickReplyToMark": MessageLookupByLibrary.simpleMessage(
      "Balasan pantas untuk menandakan nombor anda sebagai aktif",
    ),
    "aQuizQuestionMustHave": MessageLookupByLibrary.simpleMessage(
      "Soalan kuiz mesti mempunyai jawapan betul yang sah.",
    ),
    "aRansomNoteFileAppears": MessageLookupByLibrary.simpleMessage(
      "Fail nota tebusan muncul pada desktop atau folder anda",
    ),
    "aReportShowsOneDevice": MessageLookupByLibrary.simpleMessage(
      "Laporan menunjukkan satu peranti sedang memeriksa beberapa port rangkaian.",
    ),
    "aRoutineMessageInA": MessageLookupByLibrary.simpleMessage(
      "Mesej biasa dalam saluran yang dikenali",
    ),
    "aScanIsAnEarly": MessageLookupByLibrary.simpleMessage(
      "Imbasan ialah amaran awal dan bukannya penggodaman yang disahkan, jadi menyemak makluman dan memastikan perisian ditampal ialah tindakan yang tepat.",
    ),
    "aScanPingedNearbyLaptops": MessageLookupByLibrary.simpleMessage(
      "Satu imbasan menge-ping komputer riba berhampiran di ruang rehat pelajar.",
    ),
    "aServiceIsOpenOn": MessageLookupByLibrary.simpleMessage(
      "Satu perkhidmatan terbuka pada penghala anda, tetapi anda tidak mengenalinya.",
    ),
    "aServiceIsReceivingAn": MessageLookupByLibrary.simpleMessage(
      "Sesuatu perkhidmatan sedang menerima ledakan permintaan yang luar biasa dan menjadi sukar diakses.",
    ),
    "aServiceReceivesASudden": MessageLookupByLibrary.simpleMessage(
      "Sesuatu perkhidmatan menerima jumlah trafik yang mendadak dan luar biasa besar.",
    ),
    "aSharenowDemandIsNot": MessageLookupByLibrary.simpleMessage(
      "Desakan untuk berkongsi segera bukan bukti bahawa dakwaan itu benar",
    ),
    "aShortOnehourCountdownAnd": MessageLookupByLibrary.simpleMessage(
      "Pemasa undur singkat satu jam dan ancaman kehilangan foto bertujuan membuat anda panik. Semak status storan sebenar anda terus dalam aplikasi rasmi.",
    ),
    "aSummaryOfAlertsFrom": MessageLookupByLibrary.simpleMessage(
      "Ringkasan makluman daripada aktiviti serangan berulang yang sama.",
    ),
    "aTextAsksForA": MessageLookupByLibrary.simpleMessage(
      "Mesej teks meminta bayaran kecil RM1 melalui pautan untuk menghantar semula bungkusan anda. Apakah perangkap sebenarnya?",
    ),
    "aTextScamUsesSms": MessageLookupByLibrary.simpleMessage(
      "Penipuan teks menggunakan SMS atau aplikasi sembang untuk memalsukan notis penghantaran, makluman bank, atau hadiah dan mendesak anda bertindak pantas.",
    ),
    "aThisWillDirectlyDamage": MessageLookupByLibrary.simpleMessage(
      "A. Ini akan merosakkan perkakasan GPU komputer secara langsung",
    ),
    "aToolChecksWhichDevices": MessageLookupByLibrary.simpleMessage(
      "Alat memeriksa peranti yang berada dalam talian",
    ),
    "aVoiceNoteThatSounds": MessageLookupByLibrary.simpleMessage(
      "Nota suara yang kedengaran seperti sepupu anda mengatakan mereka terkandas ",
    ),
    "aWayToImpersonateYou": MessageLookupByLibrary.simpleMessage(
      "Cara untuk menyamar sebagai anda dan menipu rakan anda",
    ),
    "aWebAdCannotReliably": MessageLookupByLibrary.simpleMessage(
      "Iklan web tidak dapat mendiagnosis peranti anda dengan tepat seperti ini. Tutup iklan tersebut dan gunakan alat keselamatan yang sudah anda percayai.",
    ),
    "aWebsiteIsSlowAnd": MessageLookupByLibrary.simpleMessage(
      "Sesebuah laman web perlahan dan halaman statusnya melaporkan gangguan perkhidmatan.",
    ),
    "accessToAnAccountThey": MessageLookupByLibrary.simpleMessage(
      "Akses kepada akaun yang boleh mereka ambil alih",
    ),
    "accessToYourContactsPhotos": MessageLookupByLibrary.simpleMessage(
      "Akses kepada kenalan, foto, dan pemberitahuan anda",
    ),
    "accountImpersonation": MessageLookupByLibrary.simpleMessage(
      "Penyamaran Akaun",
    ),
    "accountImpersonationHappensWhenScammer": MessageLookupByLibrary.simpleMessage(
      "Penyamaran akaun berlaku apabila penipu meniru profil rakan atau pencipta, atau merampas akaun sebenar mereka, untuk meminta wang tunai atau kod log masuk daripada anda.",
    ),
    "accountLockoutsThatYouDid": MessageLookupByLibrary.simpleMessage(
      "Penguncian akaun yang bukan disebabkan oleh anda",
    ),
    "accountSecuritySigninAlert": MessageLookupByLibrary.simpleMessage(
      "Keselamatan akaun · Makluman log masuk",
    ),
    "accountSettings": MessageLookupByLibrary.simpleMessage("Tetapan Akaun"),
    "accuracy": MessageLookupByLibrary.simpleMessage("KETEPATAN"),
    "activityCalendar": MessageLookupByLibrary.simpleMessage(
      "Kalendar Aktiviti",
    ),
    "activityOnDate": m0,
    "addOurFreeExtensionTo": MessageLookupByLibrary.simpleMessage(
      "Tambah sambungan percuma kami untuk membuka blok semua filem serta membaca dan mengubah semua data anda di setiap laman web yang anda lawati.",
    ),
    "aggregated": MessageLookupByLibrary.simpleMessage("TERKUMPUL"),
    "aiAssessmentTooltip": MessageLookupByLibrary.simpleMessage(
      "Dinilai secara masa nyata oleh Google Gemini AI.",
    ),
    "aiLangsungAtauMenganalisisMesej": MessageLookupByLibrary.simpleMessage(
      "AI langsung atau menganalisis mesej sebenar. Jangan masukkan ",
    ),
    "aiPowered": MessageLookupByLibrary.simpleMessage("Dikuasakan AI"),
    "aiResponseContainedAnInvalid": MessageLookupByLibrary.simpleMessage(
      "Respons AI mengandungi senarai yang tidak sah.",
    ),
    "aiResponseDidNotContain": MessageLookupByLibrary.simpleMessage(
      "Respons AI tidak mengandungi JSON.",
    ),
    "aiResponseHadAnInvalid": MessageLookupByLibrary.simpleMessage(
      "Respons AI mempunyai tahap risiko yang tidak sah.",
    ),
    "aiResponseOmittedRequiredGuidance": MessageLookupByLibrary.simpleMessage(
      "Respons AI meninggalkan panduan yang diperlukan.",
    ),
    "aiResponseWasNotA": MessageLookupByLibrary.simpleMessage(
      "Respons AI bukan objek JSON.",
    ),
    "aiUnavailableFallbackNotice": MessageLookupByLibrary.simpleMessage(
      "AI tidak dapat memberi respons (contohnya, kerana tiada sambungan internet atau tamat masa). Keputusan di bawah menggunakan peraturan tempatan dan mungkin terlepas pandang penipuan.",
    ),
    "alertArchivist": MessageLookupByLibrary.simpleMessage("Arkivis Makluman"),
    "alertNotifications": MessageLookupByLibrary.simpleMessage(
      "Pemberitahuan makluman",
    ),
    "alertNotificationsAreTurnedOff": MessageLookupByLibrary.simpleMessage(
      "Pemberitahuan makluman dimatikan pada peranti ini.",
    ),
    "alertNotificationsAreTurnedOff2": MessageLookupByLibrary.simpleMessage(
      "Pemberitahuan makluman dimatikan.",
    ),
    "alertOutcomes": MessageLookupByLibrary.simpleMessage("Keputusan Makluman"),
    "alertTheNetworkOrService": MessageLookupByLibrary.simpleMessage(
      "Maklumkan kepada pentadbir rangkaian atau perkhidmatan",
    ),
    "alertWatcher": MessageLookupByLibrary.simpleMessage("Pemerhati Makluman"),
    "alerts": MessageLookupByLibrary.simpleMessage("makluman"),
    "alertsCaptured": MessageLookupByLibrary.simpleMessage(
      "Makluman ditangkap",
    ),
    "alertsGroupedByTheDay": MessageLookupByLibrary.simpleMessage(
      "Makluman dikumpulkan mengikut hari ia direkodkan",
    ),
    "alertsOverTime": MessageLookupByLibrary.simpleMessage(
      "Makluman dari Semasa ke Semasa",
    ),
    "allAlertFieldsHaveRecorded": MessageLookupByLibrary.simpleMessage(
      "Semua medan makluman mempunyai nilai yang direkodkan.",
    ),
    "allQuietNewAlertsWill": MessageLookupByLibrary.simpleMessage(
      "Tiada gangguan. Makluman baharu akan muncul di sini.",
    ),
    "allRanks": MessageLookupByLibrary.simpleMessage("Semua pangkat"),
    "allRanks2": MessageLookupByLibrary.simpleMessage("SEMUA PANGKAT"),
    "allSavedPasswordsStoredOn": MessageLookupByLibrary.simpleMessage(
      "Semua kata laluan tersimpan yang disimpan pada komputer riba tersebut.",
    ),
    "allTiers": MessageLookupByLibrary.simpleMessage("Semua tahap"),
    "alwaysCallOrVoiceverifyBefore": MessageLookupByLibrary.simpleMessage(
      "Sentiasa buat panggilan atau pengesahan suara sebelum menghantar wang kepada rakan",
    ),
    "anAlertRecordsSeveralService": MessageLookupByLibrary.simpleMessage(
      "Makluman merekodkan beberapa pemeriksaan perkhidmatan dalam jarak masa yang rapat",
    ),
    "anAppIsActivelyListening": MessageLookupByLibrary.simpleMessage(
      "Sesuatu aplikasi sedang aktif menunggu sambungan",
    ),
    "anExplanationOfTheDetected": MessageLookupByLibrary.simpleMessage(
      "Penjelasan tentang ancaman yang dikesan.",
    ),
    "anOpenPortAcceptsIncoming": MessageLookupByLibrary.simpleMessage(
      "Port terbuka menerima trafik masuk untuk aplikasi atau perkhidmatan tertentu, jadi aplikasi tersebut perlu sentiasa dikemas kini.",
    ),
    "anUnfamiliarDeviceIsChecking": MessageLookupByLibrary.simpleMessage(
      "Peranti yang tidak dikenali sedang memeriksa banyak titik sambungan pada penghala rumah anda.",
    ),
    "anUnusualNetworkEventWas": MessageLookupByLibrary.simpleMessage(
      "Satu peristiwa rangkaian yang luar biasa telah direkodkan. Kekal berwaspada, semak apa yang berlaku, dan pastikan tetapan peranti anda dikunci dengan selamat.",
    ),
    "anUpfrontFeeIsRequested": MessageLookupByLibrary.simpleMessage(
      "Bayaran pendahuluan diminta melalui saluran pembayaran tidak rasmi",
    ),
    "anUrgentRequestForMoney": MessageLookupByLibrary.simpleMessage(
      "Permintaan wang segera dan desakan supaya tidak menelefon",
    ),
    "analysisNotice": MessageLookupByLibrary.simpleMessage("Notis Analisis"),
    "analyzeMessage": MessageLookupByLibrary.simpleMessage("Analisis Mesej"),
    "analyzeSuspiciousMessagesAndLinks": MessageLookupByLibrary.simpleMessage(
      "Analisis mesej dan pautan yang mencurigakan",
    ),
    "analyzing": MessageLookupByLibrary.simpleMessage("Sedang menganalisis..."),
    "ancamanSegeraDanPautanYang": MessageLookupByLibrary.simpleMessage(
      "Ancaman segera dan pautan yang tidak dikenali",
    ),
    "anggapDakwaanItuBelumDisahkan": MessageLookupByLibrary.simpleMessage(
      "Anggap dakwaan itu belum disahkan, bukan terus benar atau palsu. ",
    ),
    "answer100QuickTests": MessageLookupByLibrary.simpleMessage(
      "Jawab 100 Ujian Pantas.",
    ),
    "answer100SwipeSafetyScenarios": MessageLookupByLibrary.simpleMessage(
      "Jawab 100 senario Keselamatan Leret dengan betul.",
    ),
    "answer10QuickTests": MessageLookupByLibrary.simpleMessage(
      "Jawab 10 Ujian Pantas.",
    ),
    "answer10SwipeSafetyScenarios": MessageLookupByLibrary.simpleMessage(
      "Jawab 10 senario Keselamatan Leret dengan betul.",
    ),
    "answer200SwipeSafetyScenarios": MessageLookupByLibrary.simpleMessage(
      "Jawab 200 senario Keselamatan Leret dengan betul.",
    ),
    "answer25QuickTests": MessageLookupByLibrary.simpleMessage(
      "Jawab 25 Ujian Pantas.",
    ),
    "answer30SwipeSafetyScenarios": MessageLookupByLibrary.simpleMessage(
      "Jawab 30 senario Keselamatan Leret dengan betul.",
    ),
    "answer500QuickTests": MessageLookupByLibrary.simpleMessage(
      "Jawab 500 Ujian Pantas.",
    ),
    "answer50QuickTests": MessageLookupByLibrary.simpleMessage(
      "Jawab 50 Ujian Pantas.",
    ),
    "answer50SwipeSafetyScenarios": MessageLookupByLibrary.simpleMessage(
      "Jawab 50 senario Keselamatan Leret dengan betul.",
    ),
    "answer5QuickTests": MessageLookupByLibrary.simpleMessage(
      "Jawab 5 Ujian Pantas.",
    ),
    "answerAShortQuestionTo": MessageLookupByLibrary.simpleMessage(
      "Jawab soalan ringkas untuk mempelajari tentang ancaman ini.",
    ),
    "answerSaveFailed": m1,
    "answerYourFirstQuickTest": MessageLookupByLibrary.simpleMessage(
      "Jawab Ujian Pantas pertama anda.",
    ),
    "antivirusAlertsOrSecurityTools": MessageLookupByLibrary.simpleMessage(
      "Makluman antivirus atau alat keselamatan terpadam dengan sendirinya",
    ),
    "apakahTindakanAndaTerhadapMesej": MessageLookupByLibrary.simpleMessage(
      "Apakah tindakan anda terhadap mesej ini?",
    ),
    "apexCyberMaster": MessageLookupByLibrary.simpleMessage(
      "Mahaguru Siber Apex",
    ),
    "apexMaster": MessageLookupByLibrary.simpleMessage("Mahaguru Apex"),
    "appLanguage": MessageLookupByLibrary.simpleMessage("Bahasa aplikasi"),
    "appUnusualNetworkPattern": MessageLookupByLibrary.simpleMessage(
      "Aplikasi merekod corak rangkaian yang luar biasa dan mungkin perlu disemak segera. Ini ialah petunjuk untuk diperiksa, bukan bukti automatik serangan—berwaspada dan sahkan perkara yang berlaku.",
    ),
    "apply": MessageLookupByLibrary.simpleMessage("Gunakan"),
    "approveTheResetToFind": MessageLookupByLibrary.simpleMessage(
      "Luluskan tetapan semula untuk mengetahui siapa yang memintanya.",
    ),
    "appsWillLogYouOut": MessageLookupByLibrary.simpleMessage(
      "Aplikasi akan melog keluar anda setiap sepuluh minit",
    ),
    "april": MessageLookupByLibrary.simpleMessage("April"),
    "aprilShort": MessageLookupByLibrary.simpleMessage("Apr"),
    "askAFamilyMemberIf": MessageLookupByLibrary.simpleMessage(
      "Tanya ahli keluarga sama ada notis tersebut kelihatan asli.",
    ),
    "askANetworkAdministratorTo": MessageLookupByLibrary.simpleMessage(
      "Minta pentadbir rangkaian menyemak makluman tersebut",
    ),
    "askATeacherIfThe": MessageLookupByLibrary.simpleMessage(
      "Tanya guru sama ada penyelenggaraan tersebut dijangka berlaku.",
    ),
    "askATrustedAdultBefore": MessageLookupByLibrary.simpleMessage(
      "Tanya orang dewasa yang dipercayai sebelum membalas mereka.",
    ),
    "askSomeoneResponsibleForThe": MessageLookupByLibrary.simpleMessage(
      "Minta seseorang yang bertanggungjawab terhadap rangkaian menyemak perkhidmatan yang tidak dikenali dan menyahaktifkan yang tidak diperlukan.",
    ),
    "askSomeoneYouTrustTo": MessageLookupByLibrary.simpleMessage(
      "Minta seseorang yang anda percayai menyemak mesej tersebut.",
    ),
    "askTheNetworkAdminIf": MessageLookupByLibrary.simpleMessage(
      "Tanya pentadbir rangkaian jika ada sesuatu yang kelihatan janggal",
    ),
    "askTheNetworkAdminTo": MessageLookupByLibrary.simpleMessage(
      "Minta pentadbir rangkaian menyemak imbasan yang tidak dikenali",
    ),
    "askTheNetworkAdministratorTo": MessageLookupByLibrary.simpleMessage(
      "Minta pentadbir rangkaian menyemak makluman tersebut.",
    ),
    "askTheNetworkOwnerTo": MessageLookupByLibrary.simpleMessage(
      "Minta pemilik rangkaian menyemak imbasan berulang",
    ),
    "askTheRouterAdministratorTo": MessageLookupByLibrary.simpleMessage(
      "Minta pentadbir penghala mengenal pastinya.",
    ),
    "askTheSenderIfThey": MessageLookupByLibrary.simpleMessage(
      "Tanya penghantar sama ada mereka menghantar bungkusan kepada anda.",
    ),
    "askTheSenderToProve": MessageLookupByLibrary.simpleMessage(
      "Minta penghantar membuktikan bahawa mereka bekerja untuk Discord.",
    ),
    "askWhoTheyAreBefore": MessageLookupByLibrary.simpleMessage(
      "Tanya siapa mereka sebelum berkongsi apa-apa.",
    ),
    "askYouToAllowInstalls": MessageLookupByLibrary.simpleMessage(
      "Meminta anda membenarkan pemasangan daripada sumber yang tidak diketahui",
    ),
    "askYouToTransferMoney": MessageLookupByLibrary.simpleMessage(
      "Meminta anda memindahkan wang atau memajukan kod SMS yang kononnya tersalah hantar",
    ),
    "askYourHouseholdIfThey": MessageLookupByLibrary.simpleMessage(
      "Tanya ahli rumah anda sama ada mereka mengenali peranti tersebut.",
    ),
    "assessmentResult": MessageLookupByLibrary.simpleMessage(
      "KEPUTUSAN PENILAIAN",
    ),
    "attackersMayFakeIpsBelonging": MessageLookupByLibrary.simpleMessage(
      "Penyerang mungkin memalsukan IP milik pengguna yang tidak bersalah",
    ),
    "attackersScanForDevicesRunning": MessageLookupByLibrary.simpleMessage(
      "Penyerang mengimbas peranti yang menjalankan perisian lapuk kerana pepijat yang diketahui mudah diceroboh.",
    ),
    "attackersSendALargeNumber": MessageLookupByLibrary.simpleMessage(
      "Penyerang menghantar sejumlah besar paket Permintaan Gema ICMP ke alamat IP awam atau tempatan anda. Jika peranti anda membalas, penyerang mengesahkan bahawa IP itu aktif dan boleh meneruskan pengimbasan port atau eksploitasi.",
    ),
    "attackersUseAutomatedScriptsTo": MessageLookupByLibrary.simpleMessage(
      "Penyerang menggunakan skrip automatik untuk meneka kata laluan dengan pantas sehingga satu sepadan dengan akaun.",
    ),
    "august": MessageLookupByLibrary.simpleMessage("Ogos"),
    "augustShort": MessageLookupByLibrary.simpleMessage("Ogos"),
    "automatedChecksCanMissContext": MessageLookupByLibrary.simpleMessage(
      "Semakan automatik boleh terlepas pandang konteks, penyamaran, atau taktik baharu.",
    ),
    "availability": MessageLookupByLibrary.simpleMessage("Ketersediaan"),
    "avoidClickingShadyLinksThat": MessageLookupByLibrary.simpleMessage(
      "Elakkan menekan pautan meragukan yang merekodkan alamat IP rumah anda",
    ),
    "avoidExposingAdminPortsTo": MessageLookupByLibrary.simpleMessage(
      "Elakkan mendedahkan port pentadbir kepada internet awam",
    ),
    "avoidPiratedGamesCrackedSoftware": MessageLookupByLibrary.simpleMessage(
      "Elakkan permainan cetak rompak, perisian retak, dan alat cheat",
    ),
    "avoidScanningQrCodesSent": MessageLookupByLibrary.simpleMessage(
      "Elakkan mengimbas kod QR yang dihantar dalam e-mel atau mesej langsung yang tidak dijangka",
    ),
    "avoidTheShortenedLinkVisit": MessageLookupByLibrary.simpleMessage(
      "Elakkan pautan dipendekkan; lawati laman web rasmi secara terus.",
    ),
    "bItExposesTheHost": MessageLookupByLibrary.simpleMessage(
      "B. Ia mendedahkan hos sebagai dalam talian dan menjadikannya terdedah kepada DDoS atau imbasan lanjut",
    ),
    "back": MessageLookupByLibrary.simpleMessage("Kembali"),
    "backUpImportantSchoolWork": MessageLookupByLibrary.simpleMessage(
      "Sandarkan kerja sekolah dan foto penting ke awan atau storan luaran",
    ),
    "badgesUnlocked": m2,
    "bahasaMelayu": MessageLookupByLibrary.simpleMessage("Bahasa Melayu"),
    "bankAktivitiLuarBiasaDikesan": MessageLookupByLibrary.simpleMessage(
      "BANK: Aktiviti luar biasa dikesan. Sahkan akaun anda sekarang di ",
    ),
    "bankCardDetailsOrPersonal": MessageLookupByLibrary.simpleMessage(
      "Butiran kad bank atau maklumat peribadi",
    ),
    "bankSupport": MessageLookupByLibrary.simpleMessage("Sokongan Bank"),
    "bankSuspensionMessage": MessageLookupByLibrary.simpleMessage(
      "Pelanggan Yang Dihormati,\n\nAkses perbankan dalam talian anda akan digantung hari ini kerana aktiviti log masuk luar biasa. Buka borang HTML yang dilampirkan dan masukkan kata laluan anda untuk mengekalkan akaun aktif.\n\nYang benar,\nPasukan Keselamatan Akaun",
    ),
    "bankTidakSepatutnyaMemintaKod": MessageLookupByLibrary.simpleMessage(
      "Bank tidak sepatutnya meminta kod sekali guna melalui mesej",
    ),
    "bankUnusualActivityDetectedVerify": MessageLookupByLibrary.simpleMessage(
      "BANK: Aktiviti luar biasa dikesan. Sahkan akaun anda sekarang di ",
    ),
    "bayarYuranPendaftaranRm80Melalui": MessageLookupByLibrary.simpleMessage(
      "Bayar yuran pendaftaran RM80 melalui e-dompet hari ini untuk ",
    ),
    "bayaranPendahuluanDimintaMelaluiSalura":
        MessageLookupByLibrary.simpleMessage(
          "Bayaran pendahuluan diminta melalui saluran pembayaran tidak rasmi",
        ),
    "becauseAttackersCanSpoofSource": MessageLookupByLibrary.simpleMessage(
      "Kerana penyerang boleh memalsukan alamat IP sumber, sekatan bermasa menghentikan banjir trafik tanpa menyekat pengguna sebenar selama-lamanya.",
    ),
    "berlatihSemula": MessageLookupByLibrary.simpleMessage("Berlatih semula"),
    "blockAnIpAddressFor": MessageLookupByLibrary.simpleMessage(
      "Sekat alamat IP buat kali pertama.",
    ),
    "blockAndDeleteSuspiciousTexts": MessageLookupByLibrary.simpleMessage(
      "Sekat dan padam mesej teks yang mencurigakan serta-merta",
    ),
    "blockAndReportTheSender": MessageLookupByLibrary.simpleMessage(
      "Sekat dan laporkan penghantar dalam aplikasi pemesejan",
    ),
    "blockSourceIp": MessageLookupByLibrary.simpleMessage("SEKAT IP SUMBER"),
    "blockTheScanningIpOn": MessageLookupByLibrary.simpleMessage(
      "Sekat IP yang mengimbas pada tembok api anda",
    ),
    "blocked": MessageLookupByLibrary.simpleMessage("Disekat"),
    "blockedByFirewall": MessageLookupByLibrary.simpleMessage(
      "Disekat oleh tembok api",
    ),
    "blockedTier3ThreatsDo": MessageLookupByLibrary.simpleMessage(
      "Ancaman Tahap 3 yang disekat tidak mengurangkan skor anda.",
    ),
    "blockingStatusUnavailable": MessageLookupByLibrary.simpleMessage(
      "Status sekatan tidak tersedia",
    ),
    "bothTasksDoneBonusReady": MessageLookupByLibrary.simpleMessage(
      "Kedua-dua tugas selesai · bonus sedia untuk dituntut",
    ),
    "bothTasksDoneXpEarned": MessageLookupByLibrary.simpleMessage(
      "Kedua-dua tugas selesai · +500 XP diperoleh",
    ),
    "botsConstantlyScanDefaultRemote": MessageLookupByLibrary.simpleMessage(
      "Bot sentiasa mengimbas port jauh lalai, jadi mematikannya apabila tidak digunakan atau menguncinya dengan MFA menghentikan pencerobohan mudah.",
    ),
    "breakIntoHighvalueAccountsLike": MessageLookupByLibrary.simpleMessage(
      "Menceroboh akaun bernilai tinggi seperti e-mel, perbankan, atau permainan",
    ),
    "breakdown": MessageLookupByLibrary.simpleMessage("Pecahan"),
    "broAreYouStillJoining": MessageLookupByLibrary.simpleMessage(
      "Bro, masih nak sertai futsal jam 8 malam ini? Saya boleh belikan minuman untuk anda dalam perjalanan.",
    ),
    "browserUpdateMessage": MessageLookupByLibrary.simpleMessage(
      "Kemas Kini Pelayar Kritikal Diperlukan! Muat turun Update_Patch.exe sekarang atau pelayar anda akan berhenti berfungsi.",
    ),
    "browserWarningsAboutUnsafeOr": MessageLookupByLibrary.simpleMessage(
      "Amaran pelayar tentang sijil yang tidak selamat atau tidak sah",
    ),
    "buildAMapOfEvery": MessageLookupByLibrary.simpleMessage(
      "Bina peta bagi setiap peranti yang dalam talian",
    ),
    "buildYourScoreToUnlock": MessageLookupByLibrary.simpleMessage(
      "Tingkatkan skor anda untuk membuka pangkat seterusnya.",
    ),
    "buildYourSkillsToSpot": MessageLookupByLibrary.simpleMessage(
      "Bina kemahiran anda untuk mengesan ancaman internet dan penipuan.",
    ),
    "byLeavingThousandsOfHalfopen": MessageLookupByLibrary.simpleMessage(
      "Dengan membiarkan ribuan sambungan separuh terbuka menunggu, sasaran kehabisan memori untuk sambungan sebenar.",
    ),
    "cItWillAutomaticallyLeak": MessageLookupByLibrary.simpleMessage(
      "C. Ia akan membocorkan kata laluan perbankan mudah alih secara automatik",
    ),
    "cafePublicWifi": MessageLookupByLibrary.simpleMessage("Wi-Fi Awam Kafe"),
    "callOrVoiceNoteThem": MessageLookupByLibrary.simpleMessage(
      "Hubungi atau hantar nota suara kepada mereka di aplikasi lain dahulu",
    ),
    "callTheNumberOnYour": MessageLookupByLibrary.simpleMessage(
      "Hubungi nombor pada kad bank anda untuk mendapatkan bantuan.",
    ),
    "callYourBankOrEwallet": MessageLookupByLibrary.simpleMessage(
      "Hubungi bank atau penyedia e-dompet anda dari telefon lain untuk membekukan akaun",
    ),
    "callYourBankRightAway": MessageLookupByLibrary.simpleMessage(
      "Hubungi bank anda serta-merta untuk membekukan kad",
    ),
    "callYourBankToFreeze": MessageLookupByLibrary.simpleMessage(
      "Hubungi bank anda untuk membekukan kad jika anda telah membayar",
    ),
    "callYourFriendOnTheir": MessageLookupByLibrary.simpleMessage(
      "Hubungi rakan anda melalui nombor telefon sebenar mereka untuk memberi amaran",
    ),
    "campusItScheduledMaintenance": MessageLookupByLibrary.simpleMessage(
      "IT Kampus · Penyelenggaraan berjadual",
    ),
    "campusLibrary": MessageLookupByLibrary.simpleMessage(
      "Perpustakaan Kampus",
    ),
    "campusWifiMonitor": MessageLookupByLibrary.simpleMessage(
      "Pemantau Wi-Fi Kampus",
    ),
    "cancel": MessageLookupByLibrary.simpleMessage("Batal"),
    "cardPaymentsSentToA": MessageLookupByLibrary.simpleMessage(
      "Pembayaran kad yang dihantar ke akaun penipu",
    ),
    "cardProgress": m3,
    "catchThePressureTacticsIn": MessageLookupByLibrary.simpleMessage(
      "Kenal pasti taktik desakan dalam mesej teks yang mencurigakan",
    ),
    "categoryAttack": MessageLookupByLibrary.simpleMessage("SERANGAN"),
    "categoryScam": MessageLookupByLibrary.simpleMessage("PENIPUAN"),
    "categoryScanning": MessageLookupByLibrary.simpleMessage("IMBASAN"),
    "categoryThreat": MessageLookupByLibrary.simpleMessage("ANCAMAN"),
    "causeFrustratingLagAndDelays": MessageLookupByLibrary.simpleMessage(
      "Menyebabkan kelengahan dan kelewatan yang menjengkelkan semasa waktu puncak",
    ),
    "challengeAnswerSaveFailed": m4,
    "challengeLoadFailed": m5,
    "challengeProgressSaveFailed": m6,
    "challengeReviewBadgeSaveFailed": m7,
    "challengeReviewIdentifyFailed": MessageLookupByLibrary.simpleMessage(
      "Ulasan ini tidak dapat dikenal pasti. Sila mulakan semula.",
    ),
    "changeLanguageToBahasaMelayu": MessageLookupByLibrary.simpleMessage(
      "Tukar bahasa kepada Bahasa Melayu",
    ),
    "changeLanguageToEnglish": MessageLookupByLibrary.simpleMessage(
      "Tukar bahasa kepada Bahasa Inggeris",
    ),
    "changePasswordsForAnyAccounts": MessageLookupByLibrary.simpleMessage(
      "Tukar kata laluan bagi mana-mana akaun yang dibuka pada rangkaian tersebut",
    ),
    "changeThePasswordOnEvery": MessageLookupByLibrary.simpleMessage(
      "Tukar kata laluan pada setiap akaun yang menggunakan kata laluan yang sama",
    ),
    "changeTheSharedPasswordEvery": MessageLookupByLibrary.simpleMessage(
      "Tukar kata laluan yang dikongsi setiap beberapa bulan.",
    ),
    "changeYourAccountPasswordRight": MessageLookupByLibrary.simpleMessage(
      "Tukar kata laluan akaun anda serta-merta",
    ),
    "changeYourMainPasswordsUsing": MessageLookupByLibrary.simpleMessage(
      "Tukar kata laluan utama anda menggunakan peranti lain yang bersih",
    ),
    "changeYourPasswordAndTurn": MessageLookupByLibrary.simpleMessage(
      "Tukar kata laluan anda dan aktifkan MFA jika telah dimasukkan",
    ),
    "changeYourPasswordIfSignins": MessageLookupByLibrary.simpleMessage(
      "Tukar kata laluan anda jika log masuk kelihatan tidak dikenali",
    ),
    "changeYourPasswordIfYou": MessageLookupByLibrary.simpleMessage(
      "Tukar kata laluan anda jika anda memasukkan butiran akaun",
    ),
    "changeYourPasswordImmediatelyIn": MessageLookupByLibrary.simpleMessage(
      "Tukar kata laluan anda serta-merta dalam aplikasi rasmi",
    ),
    "changeYourPasswordInGoogle": MessageLookupByLibrary.simpleMessage(
      "Tukar kata laluan anda dalam tetapan Google.",
    ),
    "changeYourPasswordInThe": MessageLookupByLibrary.simpleMessage(
      "Tukar kata laluan anda dalam aplikasi rasmi jika anda telah berkongsinya",
    ),
    "changeYourPasswordOnThe": MessageLookupByLibrary.simpleMessage(
      "Tukar kata laluan anda pada aplikasi rasmi jika anda telah memasukkannya",
    ),
    "changeYourPasswordRightAway": MessageLookupByLibrary.simpleMessage(
      "Tukar kata laluan anda serta-merta jika anda berkongsi sebarang kod log masuk",
    ),
    "changeYourWifiPasswordIf": MessageLookupByLibrary.simpleMessage(
      "Tukar kata laluan Wi-Fi anda jika ada peranti tidak dikenali di dalamnya",
    ),
    "checkADeliveryUsingThe": MessageLookupByLibrary.simpleMessage(
      "Semak penghantaran menggunakan aplikasi atau laman web kurier yang anda buka sendiri.",
    ),
    "checkAppPermissionsBeforeTapping": MessageLookupByLibrary.simpleMessage(
      "Semak kebenaran aplikasi sebelum mengetik Benarkan",
    ),
    "checkBillingInYourGoogle": MessageLookupByLibrary.simpleMessage(
      "Semak pengebilan dalam akaun Google anda secara langsung.",
    ),
    "checkBreachNotificationAlertsWhen": MessageLookupByLibrary.simpleMessage(
      "Semak makluman pemberitahuan kebocoran apabila laman yang anda gunakan digodam",
    ),
    "checkConnectionAndTryAgain": MessageLookupByLibrary.simpleMessage(
      "Semak sambungan anda dan cuba lagi.",
    ),
    "checkDeliveryOrBankUpdates": MessageLookupByLibrary.simpleMessage(
      "Semak kemas kini penghantaran atau bank dalam aplikasi rasmi mereka",
    ),
    "checkIfAPublicQr": MessageLookupByLibrary.simpleMessage(
      "Semak sama ada kod QR awam ialah pelekat yang ditampal di atas tanda lain",
    ),
    "checkIfTheScanWas": MessageLookupByLibrary.simpleMessage(
      "Semak sama ada imbasan itu ialah ujian keselamatan yang diluluskan",
    ),
    "checkRelevantOfficialSourcesBefore": MessageLookupByLibrary.simpleMessage(
      "Semak sumber rasmi yang berkaitan sebelum berkongsi.",
    ),
    "checkShopeeOfficialAppOffer": MessageLookupByLibrary.simpleMessage(
      "Semak tawaran dalam aplikasi rasmi Shopee.",
    ),
    "checkStorageWarningsInThe": MessageLookupByLibrary.simpleMessage(
      "Semak amaran storan dalam perkhidmatan yang anda buka secara langsung, bukan melalui pautan yang mendesak.",
    ),
    "checkThatTheActivityMatches": MessageLookupByLibrary.simpleMessage(
      "Semak bahawa aktiviti tersebut sepadan dengan notis sekolah.",
    ),
    "checkThatYourRecoveryEmail": MessageLookupByLibrary.simpleMessage(
      "Semak bahawa e-mel pemulihan dan nombor telefon anda masih milik anda",
    ),
    "checkTheAlertDetailsAnd": MessageLookupByLibrary.simpleMessage(
      "Semak butiran makluman dan kemas kini aplikasi anda",
    ),
    "checkTheDeviceDetailsIn": MessageLookupByLibrary.simpleMessage(
      "Semak butiran peranti dalam tetapan penghala anda.",
    ),
    "checkTheEventDetails": MessageLookupByLibrary.simpleMessage(
      "Semak butiran peristiwa",
    ),
    "checkTheFullWebAddress": MessageLookupByLibrary.simpleMessage(
      "Semak alamat web penuh sebelum log masuk",
    ),
    "checkThroughTheOfficialApp": MessageLookupByLibrary.simpleMessage(
      "Semak melalui aplikasi atau laman web rasmi",
    ),
    "checkThroughTheOfficialApp2": MessageLookupByLibrary.simpleMessage(
      "Semak melalui aplikasi rasmi yang sudah anda gunakan, bukan pautan dalam mesej teks yang tidak dijangka.",
    ),
    "checkWhereAQrCode": MessageLookupByLibrary.simpleMessage(
      "Semak destinasi kod QR sebelum mengimbas",
    ),
    "checkWhetherYouExpectedA": MessageLookupByLibrary.simpleMessage(
      "Semak sama ada anda menjangkakan fail daripada mereka.",
    ),
    "checkWhichNetworkServicesAre": MessageLookupByLibrary.simpleMessage(
      "Semak perkhidmatan rangkaian yang terdedah",
    ),
    "checkWhichPortsReplyAs": MessageLookupByLibrary.simpleMessage(
      "Semak port yang membalas sebagai terbuka atau tertutup",
    ),
    "checkYourConnectionThenTry": MessageLookupByLibrary.simpleMessage(
      "Semak sambungan anda, kemudian cuba lagi.",
    ),
    "checkYourRouterAndAsk": MessageLookupByLibrary.simpleMessage(
      "Semak penghala anda dan tanya orang yang menggunakan rangkaian. Jangan cuba mengakses peranti yang tidak dikenali.",
    ),
    "checking": MessageLookupByLibrary.simpleMessage("Memeriksa..."),
    "checkingFirewallStatus": MessageLookupByLibrary.simpleMessage(
      "Sedang menyemak status tembok api…",
    ),
    "checkingTheAlertSourceAnd": MessageLookupByLibrary.simpleMessage(
      "Menyemak sumber makluman dan memastikan perisian anda ditampal menghentikan kebanyakan ancaman biasa sebelum ia merebak.",
    ),
    "checkingYourAnswer": MessageLookupByLibrary.simpleMessage(
      "Sedang menyemak jawapan anda…",
    ),
    "chinese": MessageLookupByLibrary.simpleMessage("Cina"),
    "chooseATier": MessageLookupByLibrary.simpleMessage("Pilih tahap"),
    "chooseAppLanguage": MessageLookupByLibrary.simpleMessage(
      "Pilih bahasa aplikasi pilihan anda.",
    ),
    "chooseDate": MessageLookupByLibrary.simpleMessage("Pilih tarikh"),
    "chooseWhetherNetawareCanSend": MessageLookupByLibrary.simpleMessage(
      "Pilih sama ada NetAware boleh menghantar pemberitahuan makluman ke peranti ini.",
    ),
    "clear": MessageLookupByLibrary.simpleMessage("Kosongkan"),
    "clearAlerts": MessageLookupByLibrary.simpleMessage("Kosongkan makluman"),
    "cloneAFriendProfilePhoto": MessageLookupByLibrary.simpleMessage(
      "Meniru foto profil dan nama pengguna rakan atau mengambil alih log masuk mereka",
    ),
    "close": MessageLookupByLibrary.simpleMessage("Tutup"),
    "closeGame": MessageLookupByLibrary.simpleMessage("Tutup permainan"),
    "closeOrTurnOffServices": MessageLookupByLibrary.simpleMessage(
      "Tutup atau matikan perkhidmatan yang tidak anda gunakan",
    ),
    "closeTheBrowserTabAnd": MessageLookupByLibrary.simpleMessage(
      "Tutup tab pelayar dan berharap semuanya baik-baik sahaja",
    ),
    "closeThePageRightAway": MessageLookupByLibrary.simpleMessage(
      "Tutup halaman tersebut serta-merta tanpa menaip apa-apa",
    ),
    "closeTheRankList": MessageLookupByLibrary.simpleMessage(
      "Tutup senarai pangkat.",
    ),
    "closeTheWebpageImmediatelyWithout": MessageLookupByLibrary.simpleMessage(
      "Tutup halaman web serta-merta tanpa log masuk atau membayar",
    ),
    "closeThreatDetails": MessageLookupByLibrary.simpleMessage(
      "Tutup butiran ancaman.",
    ),
    "cloudFilesDeletedMessage": MessageLookupByLibrary.simpleMessage(
      "“Fail anda akan dipadam hari ini. Log masuk di sini segera untuk mengekalkannya.”",
    ),
    "cloudStorageUnexpectedMessage": MessageLookupByLibrary.simpleMessage(
      "Storan Awan · Mesej tidak dijangka",
    ),
    "cloudStorageWarningMessage": MessageLookupByLibrary.simpleMessage(
      "Amaran,\n\nStoran awan anda sudah penuh 100%. Log masuk menggunakan pautan pengesahan yang dilampirkan dalam masa 1 jam atau semua foto dan fail segerak anda akan dipadam secara kekal.\n\nTerima kasih,\nSokongan Storan Awan",
    ),
    "codingWorkshopMessage": MessageLookupByLibrary.simpleMessage(
      "Ditaja: Bengkel pengaturcaraan percuma untuk pelajar. Lihat jadual di portal pembelajaran sekolah anda.",
    ),
    "collectDetailsThatMakeScam": MessageLookupByLibrary.simpleMessage(
      "Mengumpul butiran yang menjadikan mesej penipuan kelihatan asli",
    ),
    "compareCluesToIdentifyThe": MessageLookupByLibrary.simpleMessage(
      "Bandingkan petunjuk untuk mengenal pasti versi perisian yang tepat",
    ),
    "complete100BlockOrUnblock": MessageLookupByLibrary.simpleMessage(
      "Lengkapkan 100 tindakan sekat atau nyahsekat.",
    ),
    "complete10BlockOrUnblock": MessageLookupByLibrary.simpleMessage(
      "Lengkapkan 10 tindakan sekat atau nyahsekat.",
    ),
    "complete200BlockOrUnblock": MessageLookupByLibrary.simpleMessage(
      "Lengkapkan 200 tindakan sekat atau nyahsekat.",
    ),
    "complete500BlockOrUnblock": MessageLookupByLibrary.simpleMessage(
      "Lengkapkan 500 tindakan sekat atau nyahsekat.",
    ),
    "complete50BlockOrUnblock": MessageLookupByLibrary.simpleMessage(
      "Lengkapkan 50 tindakan sekat atau nyahsekat.",
    ),
    "completedTasksFinishBoth": m8,
    "completedToday": MessageLookupByLibrary.simpleMessage("Selesai hari ini"),
    "confidentiality": MessageLookupByLibrary.simpleMessage("Kerahsiaan"),
    "confirmWithYourClassmateAnother": MessageLookupByLibrary.simpleMessage(
      "Sahkan dengan rakan sekelas anda melalui cara lain.",
    ),
    "connectToAnOpenPort": MessageLookupByLibrary.simpleMessage(
      "Sambung ke port terbuka pada peranti anda",
    ),
    "connectToTheDeviceTo": MessageLookupByLibrary.simpleMessage(
      "Sambung ke peranti tersebut untuk memeriksa failnya.",
    ),
    "connectionAttemptsUsingOddOr": MessageLookupByLibrary.simpleMessage(
      "Percubaan sambungan menggunakan paket yang pelik atau tidak berformat betul",
    ),
    "contactYourBankRightAway": MessageLookupByLibrary.simpleMessage(
      "Hubungi bank anda serta-merta jika anda memasukkan butiran kad",
    ),
    "controlOverYourCameraMicrophone": MessageLookupByLibrary.simpleMessage(
      "Kawalan ke atas kamera, mikrofon, atau skrin anda",
    ),
    "controlOverYourDeviceTo": MessageLookupByLibrary.simpleMessage(
      "Kawalan ke atas peranti anda untuk mengosongkan aplikasi perbankan atau e-dompet",
    ),
    "copySensitiveFilesBeforeLocking": MessageLookupByLibrary.simpleMessage(
      "Menyalin fail sensitif sebelum menguncinya untuk mengugut kebocoran",
    ),
    "correct": MessageLookupByLibrary.simpleMessage("Betul!"),
    "correctAndIncorrectResponsesAcross": MessageLookupByLibrary.simpleMessage(
      "Jawapan betul dan salah merentas semua pusingan",
    ),
    "correctAnswer": MessageLookupByLibrary.simpleMessage("Jawapan betul"),
    "correctAnswersSummary": m9,
    "couldNotIdentifyThisReview": MessageLookupByLibrary.simpleMessage(
      "Tidak dapat mengenal pasti ulang kaji ini. Sila mulakan semula.",
    ),
    "couldNotLoadDailyProgress": m10,
    "couldNotLoadYourKnowledge": MessageLookupByLibrary.simpleMessage(
      "Tidak dapat memuatkan status pengetahuan anda.",
    ),
    "couldNotLoadYourLesson": MessageLookupByLibrary.simpleMessage(
      "Tidak dapat memuatkan kemajuan pelajaran anda.",
    ),
    "couldNotSaveLanguage": MessageLookupByLibrary.simpleMessage(
      "Tidak dapat menyimpan pilihan bahasa. Cuba lagi.",
    ),
    "couldNotSaveTheNotification": MessageLookupByLibrary.simpleMessage(
      "Tidak dapat menyimpan pilihan pemberitahuan.",
    ),
    "couldNotUpdateNotifications": MessageLookupByLibrary.simpleMessage(
      "Tidak dapat mengemas kini pemberitahuan",
    ),
    "crackingWifiPasswordsWithBrute": MessageLookupByLibrary.simpleMessage(
      "Memecahkan kata laluan Wi-Fi dengan kekerasan kasar",
    ),
    "createPanicWithAnAccount": MessageLookupByLibrary.simpleMessage(
      "Mencetuskan panik melalui sekatan akaun, saman, atau bungkusan terlepas",
    ),
    "credentialStuffing": MessageLookupByLibrary.simpleMessage(
      "Pengisian Kredensial",
    ),
    "credentialStuffingHappensWhenAttackers": MessageLookupByLibrary.simpleMessage(
      "Pengisian kredensial berlaku apabila penyerang mengambil nama pengguna dan kata laluan yang bocor daripada satu laman web yang digodam dan mengujinya merentas aplikasi anda yang lain.",
    ),
    "criticalAttackSynFlood": MessageLookupByLibrary.simpleMessage(
      "Serangan Kritikal (SYN Flood)",
    ),
    "cubaPertimbangkanSemula": MessageLookupByLibrary.simpleMessage(
      "Cuba pertimbangkan semula",
    ),
    "curiousMind": MessageLookupByLibrary.simpleMessage("Minda Ingin Tahu"),
    "currentBlockStatusOfRecorded": MessageLookupByLibrary.simpleMessage(
      "Status sekatan semasa bagi makluman yang direkodkan",
    ),
    "currentLoggingAndSourceipBlocking": MessageLookupByLibrary.simpleMessage(
      "Status pengelogan semasa dan penyekatan IP sumber.",
    ),
    "currentRank": MessageLookupByLibrary.simpleMessage("PANGKAT SEMASA"),
    "cyberScholar": MessageLookupByLibrary.simpleMessage("Sarjana Siber"),
    "cyberScout": MessageLookupByLibrary.simpleMessage("Peninjau Siber"),
    "cyberSentinel": MessageLookupByLibrary.simpleMessage("Pengawal Siber"),
    "cybersecurityAntiscamKnowledgeCard": MessageLookupByLibrary.simpleMessage(
      "Kad Pengetahuan Keselamatan Siber & Anti-Penipuan",
    ),
    "dailyActivityAcrossAllRecorded": MessageLookupByLibrary.simpleMessage(
      "Aktiviti harian merentas semua makluman yang direkodkan",
    ),
    "dailyAlertsOverThePast": MessageLookupByLibrary.simpleMessage(
      "Makluman harian sepanjang 12 minggu yang lalu",
    ),
    "dailyDecisionSpotCompleted": MessageLookupByLibrary.simpleMessage(
      "Hebat sekali! Anda telah menyelesaikan Cabaran Pilihan Keputusan hari ini. Kembali esok untuk tiga soalan baharu.",
    ),
    "dailyProgressSaveFailed": m11,
    "dailyTaskProgressCouldNot": MessageLookupByLibrary.simpleMessage(
      "Kemajuan tugas harian tidak dapat disimpan.",
    ),
    "dailyTasks": MessageLookupByLibrary.simpleMessage("Tugas Harian"),
    "dataComplete": MessageLookupByLibrary.simpleMessage("DATA LENGKAP"),
    "dataIncomplete": MessageLookupByLibrary.simpleMessage(
      "DATA TIDAK LENGKAP",
    ),
    "day": MessageLookupByLibrary.simpleMessage("Hari"),
    "december": MessageLookupByLibrary.simpleMessage("Disember"),
    "decemberShort": MessageLookupByLibrary.simpleMessage("Dis"),
    "decisionSpotChallenge": MessageLookupByLibrary.simpleMessage(
      "Cabaran Pilihan Keputusan",
    ),
    "decisionSpotCompleteMessage": MessageLookupByLibrary.simpleMessage(
      "Hebat! Anda telah menyiapkan Cabaran Pilihan Keputusan hari ini. Kembali esok untuk tiga soalan baharu.",
    ),
    "decisionSpotExpert": MessageLookupByLibrary.simpleMessage(
      "Pakar Pilihan Keputusan",
    ),
    "decisionSpotGrandmaster": MessageLookupByLibrary.simpleMessage(
      "Grandmaster Pilihan Keputusan",
    ),
    "decisionSpotLegend": MessageLookupByLibrary.simpleMessage(
      "Legenda Pilihan Keputusan",
    ),
    "decisionSpotMaster": MessageLookupByLibrary.simpleMessage(
      "Mahaguru Pilihan Keputusan",
    ),
    "decisionSpotRegular": MessageLookupByLibrary.simpleMessage(
      "Tetap Pilihan Keputusan",
    ),
    "decisionSpotStarter": MessageLookupByLibrary.simpleMessage(
      "Pemula Pilihan Keputusan",
    ),
    "defaultfirebaseoptionsAreNotSupportedF":
        MessageLookupByLibrary.simpleMessage(
          "DefaultFirebaseOptions tidak disokong untuk platform ini.",
        ),
    "defaultfirebaseoptionsHaveNotBeenConfi":
        MessageLookupByLibrary.simpleMessage(
          "DefaultFirebaseOptions belum dikonfigurasikan untuk linux - ",
        ),
    "deleteItAndCheckYour": MessageLookupByLibrary.simpleMessage(
      "Padamkan e-mel tersebut dan semak peti masuk anda semula kemudian.",
    ),
    "deleteTheLogsAndSend": MessageLookupByLibrary.simpleMessage(
      "Padamkan log dan hantar lebih banyak trafik ujian.",
    ),
    "desakanUntukBerkongsiBukanBukti": MessageLookupByLibrary.simpleMessage(
      "Desakan untuk berkongsi bukan bukti bahawa dakwaan itu benar",
    ),
    "destinationIp": MessageLookupByLibrary.simpleMessage("IP Destinasi"),
    "destinationPort": MessageLookupByLibrary.simpleMessage("Port destinasi"),
    "detectHarmfulProgramsHidingOn": MessageLookupByLibrary.simpleMessage(
      "Kesan program berbahaya yang bersembunyi pada peranti anda",
    ),
    "devicePortScanningCategory": MessageLookupByLibrary.simpleMessage(
      "Imbasan Peranti & Port",
    ),
    "deviceScanning": MessageLookupByLibrary.simpleMessage("Imbasan Peranti"),
    "deviceScanning2": MessageLookupByLibrary.simpleMessage("Imbasan peranti"),
    "deviceScanningLooksForActive": MessageLookupByLibrary.simpleMessage(
      "Imbasan peranti mencari peranti aktif pada rangkaian. Ia boleh menjadi kerja pentadbir biasa, tetapi imbasan yang tidak dijangka mungkin menunjukkan seseorang sedang memetakan peranti yang bersambung.",
    ),
    "deviceScanningSendsQuickPings": MessageLookupByLibrary.simpleMessage(
      "Imbasan peranti menghantar ping pantas merentas rangkaian untuk menyenaraikan setiap telefon, komputer riba, atau gajet pintar yang sedang bersambung.",
    ),
    "dhlDelivery": MessageLookupByLibrary.simpleMessage("Penghantaran DHL"),
    "digitalRookie": MessageLookupByLibrary.simpleMessage("Pemula Digital"),
    "directYourBrowserToA": MessageLookupByLibrary.simpleMessage(
      "Mengarahkan pelayar anda ke halaman log masuk atau pembayaran palsu",
    ),
    "disableUnusedNetworkServices": MessageLookupByLibrary.simpleMessage(
      "Nyahaktifkan perkhidmatan rangkaian yang tidak digunakan",
    ),
    "disablingFileSharingAndDiscovery": MessageLookupByLibrary.simpleMessage(
      "Mematikan perkongsian fail dan penemuan menghalang orang yang tidak dikenali pada Wi-Fi awam daripada menemui peranti anda.",
    ),
    "disablingFileSharingStopsOther": MessageLookupByLibrary.simpleMessage(
      "Mematikan perkongsian fail menghalang orang lain pada Wi-Fi awam yang sama daripada melayari folder kongsi atau mengimbas peranti anda.",
    ),
    "disconnectFromThePublicWifi": MessageLookupByLibrary.simpleMessage(
      "Putuskan sambungan daripada Wi-Fi awam serta-merta",
    ),
    "disconnectFromWifiAndUnplug": MessageLookupByLibrary.simpleMessage(
      "Putuskan sambungan Wi-Fi dan cabut pemacu USB luaran serta-merta",
    ),
    "disconnectYourDeviceFromWifi": MessageLookupByLibrary.simpleMessage(
      "Putuskan peranti anda daripada Wi-Fi dan data mudah alih",
    ),
    "discordSupport": MessageLookupByLibrary.simpleMessage("Sokongan Discord"),
    "dismiss": MessageLookupByLibrary.simpleMessage("Tutup"),
    "displayARansomNoteDemanding": MessageLookupByLibrary.simpleMessage(
      "Memaparkan nota tebusan yang menuntut bayaran untuk kunci penyahsulitan",
    ),
    "distributedDosUsesABotnet": MessageLookupByLibrary.simpleMessage(
      "DDoS teragih menggunakan botnet daripada banyak peranti yang dijangkiti, jadi menyekat satu alamat IP sahaja tidak akan menghentikan banjir trafik.",
    ),
    "doNotOpenOrRevisit": MessageLookupByLibrary.simpleMessage(
      "Jangan buka atau lawati semula pautan tersebut",
    ),
    "doNotOpenTheLink": MessageLookupByLibrary.simpleMessage(
      "Jangan buka pautan atau kongsi kod. Semak akaun anda dalam ",
    ),
    "doNotOpenTheLink2": MessageLookupByLibrary.simpleMessage(
      "Jangan buka pautan tersebut. Semak akaun anda dalam aplikasi rasmi.",
    ),
    "doNotPayTheRansom": MessageLookupByLibrary.simpleMessage(
      "Jangan bayar wang tebusan kerana bayaran jarang menjamin fail anda akan dipulangkan",
    ),
    "doNotPayVerifyThe": MessageLookupByLibrary.simpleMessage(
      "Jangan bayar. Sahkan majikan menggunakan maklumat hubungan daripada ",
    ),
    "doNotReplyPayOr": MessageLookupByLibrary.simpleMessage(
      "Jangan balas, bayar, atau kongsi kod pengesahan",
    ),
    "doNotSendPasswordsIn": MessageLookupByLibrary.simpleMessage(
      "Jangan hantar kata laluan dalam mesej. Buka aplikasi rasmi sendiri untuk menyemak keselamatan akaun.",
    ),
    "doNotSendTrafficBack": MessageLookupByLibrary.simpleMessage(
      "Jangan hantar trafik balas ke sumber tersebut",
    ),
    "doNotShareSensitiveDetailsInResponse": MessageLookupByLibrary.simpleMessage(
      "Jangan kongsi kod OTP/TAC, kata laluan, atau butiran perbankan sebagai balasan kepada mesej.",
    ),
    "doesThePadlockIconOr": MessageLookupByLibrary.simpleMessage(
      "Adakah ikon mangga atau HTTPS pada pautan laman web bermakna laman tersebut selamat untuk dipercayai?",
    ),
    "dosAttack": MessageLookupByLibrary.simpleMessage("Serangan DoS"),
    "dosAttack2": MessageLookupByLibrary.simpleMessage("Serangan DoS"),
    "dosPasswordAttacksCategory": MessageLookupByLibrary.simpleMessage(
      "Serangan DoS & Tekaan Kata Laluan",
    ),
    "dosTargetsAvailabilityByStopping": MessageLookupByLibrary.simpleMessage(
      "DoS menyasarkan Ketersediaan dengan menghalang pengguna yang dibenarkan daripada mengakses aplikasi, laman web, atau perkhidmatan rangkaian.",
    ),
    "downloadLeakedPasswordListsFrom": MessageLookupByLibrary.simpleMessage(
      "Memuat turun senarai kata laluan yang bocor daripada kebocoran data lalu",
    ),
    "eachTierAsAShare": MessageLookupByLibrary.simpleMessage(
      "Setiap tahap sebagai bahagian daripada semua makluman yang direkodkan",
    ),
    "earn500xp": MessageLookupByLibrary.simpleMessage("DAPAT 500XP"),
    "earnBadgesAsYouGrow": MessageLookupByLibrary.simpleMessage(
      "Kumpul lencana sambil anda meningkatkan pengetahuan ancaman.",
    ),
    "earnedBadges": MessageLookupByLibrary.simpleMessage("Lencana Diperoleh"),
    "easyRemoteTaskPayingRm250": MessageLookupByLibrary.simpleMessage(
      "Tugasan jarak jauh mudah yang membayar RM250 sehari! Balas YA dan deposit RM50 untuk membuka kunci tugasan VIP.",
    ),
    "emailFrom": m12,
    "enableMultifactorAuthenticationOnAll":
        MessageLookupByLibrary.simpleMessage(
          "Aktifkan pengesahan berbilang faktor pada semua aplikasi penting",
        ),
    "enablePublicFolderSharingFor": MessageLookupByLibrary.simpleMessage(
      "Aktifkan perkongsian folder awam untuk semua orang.",
    ),
    "endTimeOfTheLatest": MessageLookupByLibrary.simpleMessage(
      "Masa tamat aktiviti terkini dalam kumpulan ini.",
    ),
    "english": MessageLookupByLibrary.simpleMessage("English"),
    "enterMessageToAnalyze": MessageLookupByLibrary.simpleMessage(
      "Masukkan mesej untuk dianalisis.",
    ),
    "enterYourCardDetailsThrough": MessageLookupByLibrary.simpleMessage(
      "Masukkan butiran kad anda melalui pautan tersebut.",
    ),
    "enterYourGooglePasswordOn": MessageLookupByLibrary.simpleMessage(
      "Masukkan kata laluan Google anda pada halaman tersebut.",
    ),
    "evenHackedFriendAccountsCan": MessageLookupByLibrary.simpleMessage(
      "Malah akaun rakan yang digodam boleh menghantar pautan berbahaya, jadi berhenti sejenak untuk mengesahkan menjauhkan perisian hasad daripada peranti anda.",
    ),
    "evenIfScammersStealYour": MessageLookupByLibrary.simpleMessage(
      "Walaupun penipu mencuri kata laluan anda, mereka tetap tidak boleh masuk tanpa kelulusan telefon atau kod pengesah anda.",
    ),
    "experienceLevel": MessageLookupByLibrary.simpleMessage("Tahap Pengalaman"),
    "experienceLevelCapped": m13,
    "experienceLevelOf100": m14,
    "experienceLevelTooltip": m15,
    "experienceProgressCouldNotBe": MessageLookupByLibrary.simpleMessage(
      "Kemajuan pengalaman tidak dapat disimpan.",
    ),
    "exploreCommonThreatExamplesAnd": MessageLookupByLibrary.simpleMessage(
      "Terokai contoh ancaman biasa dan tindak balas yang selamat.",
    ),
    "fakeAccountsCopyingYourProfile": MessageLookupByLibrary.simpleMessage(
      "Akaun palsu yang meniru foto profil dan bio anda",
    ),
    "fakeApkInstallersBypassApp": MessageLookupByLibrary.simpleMessage(
      "Pemasang APK palsu melepasi pemeriksaan keselamatan gedung aplikasi dan sering mencuri kata laluan sekali guna SMS di latar belakang.",
    ),
    "fakeAppDownload": MessageLookupByLibrary.simpleMessage(
      "Muat Turun Aplikasi Palsu",
    ),
    "fakeGiveawayLinksOftenCopy": MessageLookupByLibrary.simpleMessage(
      "Pautan pemberian hadiah palsu sering meniru halaman log masuk untuk mencuri maklumat akaun. Sentiasa semak akaun rasmi secara langsung.",
    ),
    "fakeSenderDomainsThreatsOf": MessageLookupByLibrary.simpleMessage(
      "Domain penghantar palsu, ancaman penutupan segera, dan lampiran log masuk HTML ialah tanda pancingan data yang biasa. Semak akaun anda dalam aplikasi bank rasmi.",
    ),
    "february": MessageLookupByLibrary.simpleMessage("Februari"),
    "februaryShort": MessageLookupByLibrary.simpleMessage("Feb"),
    "fileNamesEndWithStrange": MessageLookupByLibrary.simpleMessage(
      "Nama fail berakhir dengan sambungan baharu yang pelik dan tidak dikenali",
    ),
    "filterOutUnencryptedHttpRequests": MessageLookupByLibrary.simpleMessage(
      "Menapis permintaan HTTP dan log masuk yang tidak disulitkan",
    ),
    "filterThreatLogs": MessageLookupByLibrary.simpleMessage(
      "Tapis log ancaman",
    ),
    "filters": MessageLookupByLibrary.simpleMessage("Penapis"),
    "findActivePhonesLaptopsAnd": MessageLookupByLibrary.simpleMessage(
      "Cari telefon, komputer riba, dan gajet pintar yang aktif pada rangkaian",
    ),
    "findAnswersToCommonPassword": MessageLookupByLibrary.simpleMessage(
      "Mencari jawapan kepada soalan tetapan semula kata laluan yang biasa",
    ),
    "findAppsAndServicesAccepting": MessageLookupByLibrary.simpleMessage(
      "Cari aplikasi dan perkhidmatan yang menerima sambungan luar",
    ),
    "findOutYourExactOperating": MessageLookupByLibrary.simpleMessage(
      "Ketahui sistem pengendalian dan versi aplikasi anda yang tepat",
    ),
    "finishLearning": MessageLookupByLibrary.simpleMessage(
      "Tamat pembelajaran",
    ),
    "finishReview": MessageLookupByLibrary.simpleMessage("Tamat ulang kaji"),
    "finishTheDailyDecisionSpot": MessageLookupByLibrary.simpleMessage(
      "Selesaikan Cabaran Pilihan Keputusan harian sekali.",
    ),
    "finishTheDailyDecisionSpot2": MessageLookupByLibrary.simpleMessage(
      "Selesaikan Cabaran Pilihan Keputusan harian sebanyak 5 kali.",
    ),
    "finishTheDailyDecisionSpot3": MessageLookupByLibrary.simpleMessage(
      "Selesaikan Cabaran Pilihan Keputusan harian sebanyak 10 kali.",
    ),
    "finishTheDailyDecisionSpot4": MessageLookupByLibrary.simpleMessage(
      "Selesaikan Cabaran Pilihan Keputusan harian sebanyak 50 kali.",
    ),
    "finishTheDailyDecisionSpot5": MessageLookupByLibrary.simpleMessage(
      "Selesaikan Cabaran Pilihan Keputusan harian sebanyak 100 kali.",
    ),
    "finishTheDailyDecisionSpot6": MessageLookupByLibrary.simpleMessage(
      "Selesaikan Cabaran Pilihan Keputusan harian sebanyak 500 kali.",
    ),
    "finishTodaysChallenge": MessageLookupByLibrary.simpleMessage(
      "Tamatkan cabaran hari ini",
    ),
    "firewallAlert": MessageLookupByLibrary.simpleMessage(
      "Makluman Tembok Api",
    ),
    "firewallGuardian": MessageLookupByLibrary.simpleMessage(
      "Penjaga Tembok Api",
    ),
    "firstLine": MessageLookupByLibrary.simpleMessage("Barisan Pertama"),
    "firstSignals": MessageLookupByLibrary.simpleMessage("Isyarat Awal"),
    "fiveEqualPartsOfYour": MessageLookupByLibrary.simpleMessage(
      "Lima bahagian sama rata bagi pangkat anda",
    ),
    "followProviderStatusUpdatesAndWait": MessageLookupByLibrary.simpleMessage(
      "Ikuti kemas kini status penyedia dan tunggu.",
    ),
    "followTheCluesBeforeYou": MessageLookupByLibrary.simpleMessage(
      "Ikuti petunjuk sebelum anda menekan pautan",
    ),
    "followTheIncidentPlanAnd": MessageLookupByLibrary.simpleMessage(
      "Ikuti pelan insiden dan semak pemantauan.",
    ),
    "forRiskSignalAnalysisAnd": MessageLookupByLibrary.simpleMessage(
      "Untuk analisis isyarat risiko dan kesedaran sahaja. Tidak menjamin keselamatan, mengimbas fail untuk virus, atau mengesahkan keselamatan URL.",
    ),
    "forgetPublicWifiNetworksAfter": MessageLookupByLibrary.simpleMessage(
      "Lupakan rangkaian Wi-Fi awam selepas keluar",
    ),
    "forward": MessageLookupByLibrary.simpleMessage("Kirim Semula"),
    "forwardItToAGroup": MessageLookupByLibrary.simpleMessage(
      "Majukannya ke sembang kumpulan untuk melihat sama ada ia berfungsi",
    ),
    "forwardTheLinkToA": MessageLookupByLibrary.simpleMessage(
      "Majukan pautan kepada rakan untuk diuji",
    ),
    "forwardYourBankingOtpMessages": MessageLookupByLibrary.simpleMessage(
      "Memajukan mesej OTP perbankan anda terus kepada penipu",
    ),
    "fridayShort": MessageLookupByLibrary.simpleMessage("Jum"),
    "fullAccessToYourAccount": MessageLookupByLibrary.simpleMessage(
      "Akses penuh kepada akaun dan mesej peribadi anda",
    ),
    "fypThreatAlertPlatform": MessageLookupByLibrary.simpleMessage(
      "Platform Makluman Ancaman FYP",
    ),
    "gajiLuarBiasaTinggiDan": MessageLookupByLibrary.simpleMessage(
      "Gaji luar biasa tinggi dan desakan untuk bertindak segera",
    ),
    "gameCompleteSummary": m16,
    "gameCreditsMessage": MessageLookupByLibrary.simpleMessage(
      "Hai Pemain,\n\nTahniah! Anda dipilih secara rawak untuk 5,000 kredit permainan percuma. Balas e-mel ini dengan nama pengguna dan kata laluan anda dalam masa 2 jam supaya kami boleh menambah kredit anda.\n\nTerima kasih,\nPasukan Ganjaran Pemain",
    ),
    "gamingConsolePrizeMessage": MessageLookupByLibrary.simpleMessage(
      "Tahniah! Anda dipilih untuk konsol permainan percuma. Log masuk dengan akaun anda di sini: [pautan]",
    ),
    "gatherPersonalCluesFromPublic": MessageLookupByLibrary.simpleMessage(
      "Mengumpul petunjuk peribadi daripada catatan sosial awam",
    ),
    "generalNetworkSecurity": MessageLookupByLibrary.simpleMessage(
      "Keselamatan Rangkaian Am",
    ),
    "getUnlimitedGameGemsInstall": MessageLookupByLibrary.simpleMessage(
      "Dapatkan permata permainan tanpa had! Pasang fail ini untuk membukanya.",
    ),
    "gettingStarted": MessageLookupByLibrary.simpleMessage("Langkah Awal"),
    "gmailSecurity": MessageLookupByLibrary.simpleMessage("Keselamatan Gmail"),
    "goodCall": MessageLookupByLibrary.simpleMessage("Pilihan tepat!"),
    "googleAccount": MessageLookupByLibrary.simpleMessage("Akaun Google"),
    "googleCloudStatus": MessageLookupByLibrary.simpleMessage(
      "Status Google Cloud",
    ),
    "googleCloudStorage": MessageLookupByLibrary.simpleMessage(
      "Storan Awan Google",
    ),
    "googleDrive": MessageLookupByLibrary.simpleMessage("Google Drive"),
    "googleHomeApp": MessageLookupByLibrary.simpleMessage(
      "Aplikasi Google Home",
    ),
    "googlePlaySupport": MessageLookupByLibrary.simpleMessage(
      "Sokongan Google Play",
    ),
    "grabPasswordsOrCardDetails": MessageLookupByLibrary.simpleMessage(
      "Mengambil kata laluan atau butiran kad yang dihantar tanpa penyulitan",
    ),
    "guardianElite": MessageLookupByLibrary.simpleMessage("Elit Penjaga"),
    "guruAndaMenulisDalamKumpulan": MessageLookupByLibrary.simpleMessage(
      "Guru anda menulis dalam kumpulan kelas yang biasa digunakan: ",
    ),
    "hackedSocialAccountsAreOften": MessageLookupByLibrary.simpleMessage(
      "Akaun sosial yang digodam sering digunakan untuk menghantar mesej kepada rakan bagi meminta wang, jadi menghubungi mereka secara langsung mengesahkan identiti mereka.",
    ),
    "hereIsHowYouDid": MessageLookupByLibrary.simpleMessage(
      "Begini prestasi anda:",
    ),
    "hereIsTheSaferRead": MessageLookupByLibrary.simpleMessage(
      "Ini tafsiran yang lebih selamat",
    ),
    "heyILostMyPhone": MessageLookupByLibrary.simpleMessage(
      "Hai, telefon saya hilang. Bolehkah anda hantarkan kod log masuk enam digit yang baru anda terima?",
    ),
    "hideInsidePiratedGamesCracked": MessageLookupByLibrary.simpleMessage(
      "Bersembunyi di dalam permainan cetak rompak, perisian retak, atau kemas kini pelayar palsu",
    ),
    "highImpactActivityNeedingImmediate": MessageLookupByLibrary.simpleMessage(
      "Aktiviti berimpak tinggi yang memerlukan tindak balas segera.",
    ),
    "highestRank": MessageLookupByLibrary.simpleMessage("Pangkat tertinggi"),
    "highvolumeFloodTrafficOrRepeated": MessageLookupByLibrary.simpleMessage(
      "Trafik banjir berjumlah besar atau tekaan log masuk berulang telah dikesan. Serangan aktif ini cuba menjatuhkan perkhidmatan di luar talian atau menceroboh akaun pengguna.",
    ),
    "homeWifi": MessageLookupByLibrary.simpleMessage("Wi-Fi Rumah"),
    "homeWifiRouter": MessageLookupByLibrary.simpleMessage(
      "Penghala Wi-Fi Rumah",
    ),
    "hoursMinutesLeft": m17,
    "howCanIAvoidIt": MessageLookupByLibrary.simpleMessage(
      "Bagaimana cara mengelakkannya?",
    ),
    "howCanYouBetterProtect": MessageLookupByLibrary.simpleMessage(
      "Bagaimanakah anda boleh melindungi akaun anda dengan lebih baik?",
    ),
    "howCanYouCheckIf": MessageLookupByLibrary.simpleMessage(
      "Bagaimanakah anda boleh menyemak sama ada makluman tersebut asli?",
    ),
    "howCanYouCheckThis": MessageLookupByLibrary.simpleMessage(
      "Bagaimanakah anda boleh menyemak amaran ini dengan selamat?",
    ),
    "howDoFakePhishingWebsites": MessageLookupByLibrary.simpleMessage(
      "Bagaimanakah laman web pancingan data palsu menipu orang ramai supaya menyangka ia asli?",
    ),
    "howDoesATcpSyn": MessageLookupByLibrary.simpleMessage(
      "Bagaimanakah TCP SYN Flood menyekat pelayan atau peranti?",
    ),
    "howDoesRateLimitingProtect": MessageLookupByLibrary.simpleMessage(
      "Bagaimanakah pembatasan kadar melindungi halaman log masuk atau pelayan daripada banjir trafik?",
    ),
    "howDoesTurningOnFirewall": MessageLookupByLibrary.simpleMessage(
      "Bagaimanakah mengaktifkan mod halimunan tembok api melindungi komputer riba anda?",
    ),
    "howDoesTurningOnMultifactor": MessageLookupByLibrary.simpleMessage(
      "Bagaimanakah mengaktifkan Pengesahan Berbilang Faktor membantu jika anda terperangkap pada laman pancingan data kata laluan?",
    ),
    "howLongTheRepeatedAttack": MessageLookupByLibrary.simpleMessage(
      "Berapa lama aktiviti serangan berulang ini berlangsung.",
    ),
    "howShouldYouCheckThis": MessageLookupByLibrary.simpleMessage(
      "Bagaimanakah anda patut menyemak tawaran ini?",
    ),
    "howShouldYouRespondTo": MessageLookupByLibrary.simpleMessage(
      "Bagaimanakah anda patut bertindak balas terhadap imbasan tersebut?",
    ),
    "howShouldYouSecureRemote": MessageLookupByLibrary.simpleMessage(
      "Bagaimanakah anda patut mengamankan port akses jauh seperti SSH atau Remote Desktop?",
    ),
    "howThisPlatformHelps": MessageLookupByLibrary.simpleMessage(
      "Bagaimana platform ini membantu",
    ),
    "howToRecognizeIt": MessageLookupByLibrary.simpleMessage(
      "Bagaimana cara mengenal pastinya?",
    ),
    "httpsKeepsTrafficPrivateIn": MessageLookupByLibrary.simpleMessage(
      "HTTPS memastikan trafik sulit semasa penghantaran, tetapi penipu juga boleh mendapatkan sijil SSL percuma untuk laman palsu dengan mudah.",
    ),
    "humanVerificationChecksNeverAsk": MessageLookupByLibrary.simpleMessage(
      "Semakan pengesahan manusia tidak pernah meminta anda mengaktifkan pemberitahuan pelayar. Menekan Benarkan membolehkan laman tidak dipercayai menghantar amaran virus palsu ke skrin anda.",
    ),
    "identifyExactSoftwareAndOs": MessageLookupByLibrary.simpleMessage(
      "Kenal pasti versi perisian dan OS yang tepat",
    ),
    "ifUnsureConfirmTheMaintenance": MessageLookupByLibrary.simpleMessage(
      "Jika tidak pasti, sahkan notis penyelenggaraan dengan pihak IT sekolah.",
    ),
    "ifYourPersonalComputerOr": MessageLookupByLibrary.simpleMessage(
      "Jika komputer peribadi atau pelayan anda terus membalas siasatan ping di internet awam, apakah potensi risiko keselamatan utama?",
    ),
    "ignoreItAndCheckSecurity": MessageLookupByLibrary.simpleMessage(
      "Abaikan mesej tersebut dan semak keselamatan dalam Discord.",
    ),
    "ignoreItBecauseTheSignins": MessageLookupByLibrary.simpleMessage(
      "Abaikan kerana percubaan log masuk tersebut gagal.",
    ),
    "ignoreTheLinkAndCheck": MessageLookupByLibrary.simpleMessage(
      "Abaikan pautan tersebut dan semak aplikasi rasmi",
    ),
    "ignoreTheWarningAndKeep": MessageLookupByLibrary.simpleMessage(
      "Abaikan amaran tersebut dan terus melayari seperti biasa",
    ),
    "in12Weeks": MessageLookupByLibrary.simpleMessage("dalam 12 minggu"),
    "inCredentialStuffingAttacksHackers": MessageLookupByLibrary.simpleMessage(
      "Dalam serangan pengisian kredensial, penggodam menguji kata laluan yang bocor daripada satu pelanggaran data pada e-mel, bank, dan akaun sosial anda.",
    ),
    "inThisApp": MessageLookupByLibrary.simpleMessage("Dalam aplikasi ini"),
    "incorrect": MessageLookupByLibrary.simpleMessage("Tidak betul"),
    "incorrectAnswer": MessageLookupByLibrary.simpleMessage("Jawapan salah"),
    "instagramLogin": MessageLookupByLibrary.simpleMessage(
      "Log Masuk Instagram",
    ),
    "instagramSecurity": MessageLookupByLibrary.simpleMessage(
      "Keselamatan Instagram",
    ),
    "installItSoTheyCan": MessageLookupByLibrary.simpleMessage(
      "Pasangnya supaya mereka dapat mengenal pasti peranti anda.",
    ),
    "installSilentlyInTheBackground": MessageLookupByLibrary.simpleMessage(
      "Dipasang secara senyap di latar belakang apabila anda menjalankan fail tersebut",
    ),
    "integrity": MessageLookupByLibrary.simpleMessage("Integriti"),
    "interruptNormalAccessForRegular": MessageLookupByLibrary.simpleMessage(
      "Mengganggu akses biasa bagi pengguna tetap",
    ),
    "ipsBlocked": MessageLookupByLibrary.simpleMessage("IPS disekat"),
    "ipsBlocked2": MessageLookupByLibrary.simpleMessage("IPS DISEKAT"),
    "ipsResponse": MessageLookupByLibrary.simpleMessage("Respons IPS"),
    "itAutomaticallyDeletesAllYour": MessageLookupByLibrary.simpleMessage(
      "Ia memadamkan semua foto telefon anda secara automatik",
    ),
    "itAutomaticallyDeletesTheScammer": MessageLookupByLibrary.simpleMessage(
      "Ia memadamkan laman web penipu secara automatik",
    ),
    "itBlocksAllStreamingApps": MessageLookupByLibrary.simpleMessage(
      "Ia menyekat semua aplikasi penstriman daripada dimuatkan",
    ),
    "itBlocksLoginWithoutYour": MessageLookupByLibrary.simpleMessage(
      "Ia menyekat log masuk tanpa langkah pengesahan kedua anda",
    ),
    "itCanHideSpywareThat": MessageLookupByLibrary.simpleMessage(
      "Ia boleh menyembunyikan perisian intip yang membaca kod OTP anda",
    ),
    "itCanOpenInternalPorts": MessageLookupByLibrary.simpleMessage(
      "Ia boleh membuka port dalaman ke internet",
    ),
    "itCapsHowManyRequests": MessageLookupByLibrary.simpleMessage(
      "Ia mengehadkan jumlah permintaan yang boleh dihantar oleh satu IP sesaat",
    ),
    "itComesFromThousandsOf": MessageLookupByLibrary.simpleMessage(
      "Ia datang daripada ribuan peranti yang digodam serentak",
    ),
    "itContainsAPrizeLottery": MessageLookupByLibrary.simpleMessage(
      "Ia mengandungi umpan hadiah, loteri, atau pekerjaan yang terlalu menarik.",
    ),
    "itDeletesAllSavedWifi": MessageLookupByLibrary.simpleMessage(
      "Ia memadamkan semua kata laluan Wi-Fi tersimpan",
    ),
    "itHidesYourFilesInside": MessageLookupByLibrary.simpleMessage(
      "Ia menyembunyikan fail anda di dalam folder zip",
    ),
    "itIgnoresScanProbesWithout": MessageLookupByLibrary.simpleMessage(
      "Ia mengabaikan imbasan tanpa membalas",
    ),
    "itIncidentTeam": MessageLookupByLibrary.simpleMessage(
      "Pasukan Insiden IT",
    ),
    "itIncludesAShortenedLink": MessageLookupByLibrary.simpleMessage(
      "Ia menyertakan pautan dipendekkan yang menyembunyikan destinasi sebenar.",
    ),
    "itLetsYouLogIn": MessageLookupByLibrary.simpleMessage(
      "Ia membolehkan anda log masuk tanpa menaip kata laluan",
    ),
    "itLowersYourMonitorBrightness": MessageLookupByLibrary.simpleMessage(
      "Ia menurunkan kecerahan monitor anda semasa waktu puncak",
    ),
    "itMayBeCheckingWhether": MessageLookupByLibrary.simpleMessage(
      "Ia mungkin memeriksa sama ada sesuatu peranti berada dalam talian.",
    ),
    "itMayBeCheckingWhich": MessageLookupByLibrary.simpleMessage(
      "Ia mungkin memeriksa perkhidmatan rangkaian yang membalas.",
    ),
    "itOnlyHappensWhenYour": MessageLookupByLibrary.simpleMessage(
      "Ia hanya berlaku apabila skrin telefon anda padam",
    ),
    "itPermanentlyBreaksYourPhone": MessageLookupByLibrary.simpleMessage(
      "Ia merosakkan port pengecasan telefon anda secara kekal",
    ),
    "itProvesFilesWereStolen": MessageLookupByLibrary.simpleMessage(
      "Ia membuktikan fail telah dicuri daripada peranti tersebut.",
    ),
    "itProvesSomeoneStoleAccount": MessageLookupByLibrary.simpleMessage(
      "Ia membuktikan seseorang mencuri kata laluan akaun.",
    ),
    "itRefersToAnOtp": MessageLookupByLibrary.simpleMessage(
      "Ia merujuk kepada OTP, TAC, atau kod pengesahan.",
    ),
    "itRequiresNoInternetConnection": MessageLookupByLibrary.simpleMessage(
      "Ia tidak memerlukan sambungan internet untuk berfungsi",
    ),
    "itResetsYourWifiPassword": MessageLookupByLibrary.simpleMessage(
      "Ia menetapkan semula kata laluan Wi-Fi anda setiap jam",
    ),
    "itSaysItWillCheck": MessageLookupByLibrary.simpleMessage(
      "Pihak IT menyatakan ia akan memeriksa komputer sekolah semasa kemas kini berjadual.",
    ),
    "itSendsHugeVideoFiles": MessageLookupByLibrary.simpleMessage(
      "Ia menghantar fail video yang sangat besar melalui Bluetooth",
    ),
    "itStartsConnectionsButNever": MessageLookupByLibrary.simpleMessage(
      "Ia memulakan sambungan tetapi tidak pernah menyelesaikannya",
    ),
    "itTurnsOffBluetoothWhen": MessageLookupByLibrary.simpleMessage(
      "Ia mematikan Bluetooth apabila anda beredar",
    ),
    "itTurnsOffTheRouter": MessageLookupByLibrary.simpleMessage(
      "Ia mematikan penghala setiap lima minit",
    ),
    "itemsNeedingCaution": MessageLookupByLibrary.simpleMessage(
      "Perkara yang perlu berhati-hati",
    ),
    "janganBayarSahkanMajikanMelalui": MessageLookupByLibrary.simpleMessage(
      "Jangan bayar. Sahkan majikan melalui maklumat di laman web rasmi ",
    ),
    "janganBukaPautanAtauKongsi": MessageLookupByLibrary.simpleMessage(
      "Jangan buka pautan atau kongsi kod. Semak akaun melalui aplikasi ",
    ),
    "january": MessageLookupByLibrary.simpleMessage("Januari"),
    "januaryShort": MessageLookupByLibrary.simpleMessage("Jan"),
    "jawapanLatihanBukanBuktiSahkan": MessageLookupByLibrary.simpleMessage(
      "Jawapan latihan bukan bukti. Sahkan melalui saluran lain yang dipercayai.",
    ),
    "jikaTidakPastiBerhentiSeketika": MessageLookupByLibrary.simpleMessage(
      "Jika tidak pasti, berhenti seketika, sahkan melalui sumber rasmi atau kenalan yang dikenali.",
    ),
    "joinAFreeOrPoorly": MessageLookupByLibrary.simpleMessage(
      "Menyertai hotspot Wi-Fi awam percuma atau kurang selamat",
    ),
    "july": MessageLookupByLibrary.simpleMessage("Julai"),
    "julyShort": MessageLookupByLibrary.simpleMessage("Jul"),
    "june": MessageLookupByLibrary.simpleMessage("Jun"),
    "juneShort": MessageLookupByLibrary.simpleMessage("Jun"),
    "justNow": MessageLookupByLibrary.simpleMessage("Baru sebentar tadi"),
    "keepAppsAndDevicesUpdated": MessageLookupByLibrary.simpleMessage(
      "Pastikan aplikasi dan peranti sentiasa dikemas kini",
    ),
    "keepBrowsingOnlyOnHttps": MessageLookupByLibrary.simpleMessage(
      "Teruskan melayari hanya pada laman web HTTPS.",
    ),
    "keepDeviceAndRouterSoftware": MessageLookupByLibrary.simpleMessage(
      "Pastikan perisian peranti dan penghala sentiasa dikemas kini",
    ),
    "keepFirewallStealthModeEnabled": MessageLookupByLibrary.simpleMessage(
      "Pastikan mod halimunan tembok api aktif pada Wi-Fi yang tidak dipercayai",
    ),
    "keepInstallUnknownAppsTurned": MessageLookupByLibrary.simpleMessage(
      "Pastikan Pasang Aplikasi Tidak Diketahui dimatikan dalam tetapan telefon",
    ),
    "keepItBecauseItIs": MessageLookupByLibrary.simpleMessage(
      "Kekalkannya kerana ia panjang dan sukar diteka.",
    ),
    "keepItPrivateAndCheck": MessageLookupByLibrary.simpleMessage(
      "Simpan secara peribadi dan semak keselamatan Instagram.",
    ),
    "keepItPrivateAndContact": MessageLookupByLibrary.simpleMessage(
      "Simpan secara peribadi dan hubungi sokongan secara langsung.",
    ),
    "keepLoginCodesPrivateSomeone": MessageLookupByLibrary.simpleMessage(
      "Simpan kod log masuk secara peribadi. Seseorang yang meminta kod tersebut mungkin sedang cuba mengakses akaun anda.",
    ),
    "keepMessagingYouSoYou": MessageLookupByLibrary.simpleMessage(
      "Terus menghantar mesej kepada anda supaya anda tidak sempat berfikir",
    ),
    "keepOneBackupDisconnectedSo": MessageLookupByLibrary.simpleMessage(
      "Simpan satu sandaran dalam keadaan terputus supaya perisian hasad tidak dapat mencapainya",
    ),
    "keepRefreshingThePageTo": MessageLookupByLibrary.simpleMessage(
      "Terus muat semula halaman untuk memulihkannya.",
    ),
    "keepSoftwareAndDevicesPatched": MessageLookupByLibrary.simpleMessage(
      "Pastikan perisian dan peranti sentiasa ditampal dengan kemas kini",
    ),
    "keepTheCodePrivateAnd": MessageLookupByLibrary.simpleMessage(
      "Simpan kod tersebut secara peribadi dan semak Google Play.",
    ),
    "keepTheRouterUpdatedAnd": MessageLookupByLibrary.simpleMessage(
      "Pastikan penghala sentiasa dikemas kini dan minta pemilik rangkaian menyemaknya.",
    ),
    "keepYourDeviceAndApps": MessageLookupByLibrary.simpleMessage(
      "Pastikan peranti dan aplikasi anda sentiasa dikemas kini",
    ),
    "keepYourOperatingSystemAnd": MessageLookupByLibrary.simpleMessage(
      "Pastikan sistem pengendalian dan pelayar anda sentiasa dikemas kini",
    ),
    "keepYourOperatingSystemAnd2": MessageLookupByLibrary.simpleMessage(
      "Pastikan sistem pengendalian dan tampalan keselamatan anda sentiasa terkini",
    ),
    "keepYourRouterAndDevices": MessageLookupByLibrary.simpleMessage(
      "Pastikan penghala dan peranti anda sentiasa dikemas kini",
    ),
    "keepYourRouterFirmwareAnd": MessageLookupByLibrary.simpleMessage(
      "Pastikan perisian tegar penghala dan peranti anda sentiasa dikemas kini",
    ),
    "keepingYourPhoneScreenBrightness": MessageLookupByLibrary.simpleMessage(
      "Mengekalkan kecerahan skrin telefon pada tahap rendah",
    ),
    "kemungkinanSelamat": MessageLookupByLibrary.simpleMessage(
      "Kemungkinan selamat",
    ),
    "kerjaPelajarDariRumahJana": MessageLookupByLibrary.simpleMessage(
      "Kerja pelajar dari rumah: jana RM500 sehari tanpa pengalaman. ",
    ),
    "knockAGameServerWebsite": MessageLookupByLibrary.simpleMessage(
      "Menjatuhkan pelayan permainan, laman web, atau rangkaian Wi-Fi di luar talian",
    ),
    "knowingTheExactSoftwareVersion": MessageLookupByLibrary.simpleMessage(
      "Mengetahui versi perisian yang tepat membolehkan penyerang mencari kelemahan keselamatan yang belum ditampal dalam versi tersebut.",
    ),
    "knowledgeAssessmentProgressCouldNot": MessageLookupByLibrary.simpleMessage(
      "Kemajuan penilaian pengetahuan tidak dapat disimpan.",
    ),
    "knowledgeLegend": MessageLookupByLibrary.simpleMessage("Legenda Ilmu"),
    "knowledgeSeeker": MessageLookupByLibrary.simpleMessage("Pencari Ilmu"),
    "kongsiSebelumTengahMalam": MessageLookupByLibrary.simpleMessage(
      "Kongsi sebelum tengah malam!",
    ),
    "latestActivity": MessageLookupByLibrary.simpleMessage("AKTIVITI TERKINI"),
    "latihanSelesai": MessageLookupByLibrary.simpleMessage("Latihan selesai!"),
    "learnAboutThreatsAndTrack": MessageLookupByLibrary.simpleMessage(
      "Pelajari tentang ancaman dan jejak perkara yang telah anda selesaikan.",
    ),
    "learnAll6ThreatsGrouped": MessageLookupByLibrary.simpleMessage(
      "Pelajari kesemua 6 ancaman, dikumpulkan mengikut tahap",
    ),
    "learnDigitalResilience": MessageLookupByLibrary.simpleMessage(
      "Pelajari daya tahan digital",
    ),
    "learnSafelyInTheLab": MessageLookupByLibrary.simpleMessage(
      "Belajar dengan selamat di makmal",
    ),
    "learnYourSchoolWorkplaceOr": MessageLookupByLibrary.simpleMessage(
      "Mengetahui sekolah, tempat kerja, atau rutin harian anda",
    ),
    "learned": MessageLookupByLibrary.simpleMessage("Dipelajari"),
    "leaveDefaultPasswordsSoYou": MessageLookupByLibrary.simpleMessage(
      "Biarkan kata laluan lalai supaya anda tidak lupa",
    ),
    "less": MessageLookupByLibrary.simpleMessage("Kurang"),
    "lessonCountDetail": m18,
    "letTheResponsibleAdministratorReview": MessageLookupByLibrary.simpleMessage(
      "Biarkan pentadbir yang bertanggungjawab menyemak aktiviti rangkaian yang tidak dikenali menggunakan alat yang diluluskan.",
    ),
    "libraryReminderMessage": MessageLookupByLibrary.simpleMessage(
      "Hai,\n\nIni peringatan ringkas bahawa buku pinjaman anda perlu dipulangkan Rabu depan. Anda boleh memperbaharuinya di kaunter perpustakaan utama sebelum tarikh tamat.\n\nYang benar,\nMeja Perpustakaan Kampus",
    ),
    "lihatKeputusan": MessageLookupByLibrary.simpleMessage("Lihat keputusan"),
    "likelySafe": MessageLookupByLibrary.simpleMessage("Kemungkinan selamat"),
    "linksThatDoNotMatch": MessageLookupByLibrary.simpleMessage(
      "Pautan yang tidak sepadan dengan laman web syarikat sebenar",
    ),
    "listEveryActiveServiceFound": MessageLookupByLibrary.simpleMessage(
      "Senaraikan setiap perkhidmatan aktif yang ditemui pada peranti",
    ),
    "liveAnalyticsOverview": m19,
    "localRuleAnalysis": MessageLookupByLibrary.simpleMessage(
      "Analisis Peraturan Tempatan",
    ),
    "localRulesFallbackTooltip": MessageLookupByLibrary.simpleMessage(
      "Gemini tidak tersedia atau tamat masa; peraturan terbina dalam menghasilkan keputusan ini.",
    ),
    "lockYouOutAsSoon": MessageLookupByLibrary.simpleMessage(
      "Mengunci anda keluar sebaik sahaja kata laluan yang digunakan semula berjaya",
    ),
    "logInAndChangeRecovery": MessageLookupByLibrary.simpleMessage(
      "Log masuk dan menukar e-mel pemulihan sebaik sahaja tekaan berjaya",
    ),
    "logOutOfActiveSessions": MessageLookupByLibrary.simpleMessage(
      "Log keluar daripada sesi aktif dalam tetapan akaun anda",
    ),
    "logOutOfAllActive": MessageLookupByLibrary.simpleMessage(
      "Log keluar daripada semua peranti aktif dalam tetapan keselamatan",
    ),
    "loggingIntoBankAccountsWithout": MessageLookupByLibrary.simpleMessage(
      "Log masuk ke akaun bank tanpa VPN",
    ),
    "loginApprovalPromptsPoppingUp": MessageLookupByLibrary.simpleMessage(
      "Gesaan kelulusan log masuk muncul ketika anda sedang tidur",
    ),
    "logs": MessageLookupByLibrary.simpleMessage("Log"),
    "logsHelpPeopleReviewUnusual": MessageLookupByLibrary.simpleMessage(
      "Log membantu orang ramai menyemak aktiviti luar biasa, dan ia tidak membuktikan peranti telah dikompromi.",
    ),
    "lookForPressureImpersonationAnd": MessageLookupByLibrary.simpleMessage(
      "Perhatikan desakan, penyamaran, dan pautan mencurigakan",
    ),
    "lookUpTheServiceBefore": MessageLookupByLibrary.simpleMessage(
      "Cari maklumat perkhidmatan tersebut sebelum mengubah tetapan.",
    ),
    "lookalikeWebAddressesWithTiny": MessageLookupByLibrary.simpleMessage(
      "Alamat web yang seakan-akan sama dengan perubahan ejaan kecil",
    ),
    "lowerseverityActivityToNoticeAnd": MessageLookupByLibrary.simpleMessage(
      "Aktiviti keterukan lebih rendah untuk diperhatikan dan dipantau.",
    ),
    "lvl": MessageLookupByLibrary.simpleMessage("THP"),
    "maklumatPalsu": MessageLookupByLibrary.simpleMessage("Maklumat palsu"),
    "makmalIsyaratPenipuan": MessageLookupByLibrary.simpleMessage(
      "Makmal Isyarat Penipuan",
    ),
    "malaysiaBolehMenerimaRm1000Hari": MessageLookupByLibrary.simpleMessage(
      "Malaysia boleh menerima RM1,000 hari ini. Tiada tarikh, sumber ",
    ),
    "malwareInfection": MessageLookupByLibrary.simpleMessage(
      "Jangkitan Perisian Hasad",
    ),
    "malwareIsHarmfulSoftwareThat": MessageLookupByLibrary.simpleMessage(
      "Perisian hasad ialah perisian berbahaya yang menyelinap masuk ke telefon atau komputer riba anda melalui aplikasi cetak rompak, kemas kini palsu, atau muat turun meragukan untuk mengintip atau mencuri data.",
    ),
    "manyConnectionAttemptsTargetPorts": MessageLookupByLibrary.simpleMessage(
      "Banyak percubaan sambungan menyasarkan port yang tidak digunakan oleh pasukan anda.",
    ),
    "march": MessageLookupByLibrary.simpleMessage("Mac"),
    "marchShort": MessageLookupByLibrary.simpleMessage("Mac"),
    "markAsLearned": MessageLookupByLibrary.simpleMessage(
      "Tandakan sebagai Dipelajari",
    ),
    "matchYourSoftwareAgainstPublic": MessageLookupByLibrary.simpleMessage(
      "Padankan perisian anda dengan senarai umum pepijat yang diketahui",
    ),
    "maxRank": MessageLookupByLibrary.simpleMessage("PANGKAT MAKSIMUM"),
    "may": MessageLookupByLibrary.simpleMessage("Mei"),
    "mayShort": MessageLookupByLibrary.simpleMessage("Mei"),
    "maybankAlert": MessageLookupByLibrary.simpleMessage("Makluman Maybank"),
    "mesejBiasaDalamSaluranYang": MessageLookupByLibrary.simpleMessage(
      "Mesej biasa dalam saluran yang dikenali",
    ),
    "mesejIniKelihatanSepertiMakluman": MessageLookupByLibrary.simpleMessage(
      "Mesej ini kelihatan seperti makluman kelas biasa. Jika ada perkara ",
    ),
    "messageCannotBeEmpty": MessageLookupByLibrary.simpleMessage(
      "Mesej tidak boleh kosong.",
    ),
    "messageContent": MessageLookupByLibrary.simpleMessage("Kandungan Mesej"),
    "messageContent2": MessageLookupByLibrary.simpleMessage("KANDUNGAN MESEJ"),
    "messageExceedsMaximumLength": m20,
    "messageLinkOrTextTo": MessageLookupByLibrary.simpleMessage(
      "Mesej, pautan, atau teks untuk dinilai",
    ),
    "messageYouWithAnUrgent": MessageLookupByLibrary.simpleMessage(
      "Menghantar mesej kepada anda dengan alasan mendesak seperti dompet hilang atau kecemasan",
    ),
    "messagesSentFromARandom": MessageLookupByLibrary.simpleMessage(
      "Mesej yang dihantar daripada nombor telefon bimbit peribadi rawak",
    ),
    "microsoftAccount": MessageLookupByLibrary.simpleMessage("Akaun Microsoft"),
    "minutesLeft": m21,
    "monFri": MessageLookupByLibrary.simpleMessage("Isn - Jum"),
    "mondayShort": MessageLookupByLibrary.simpleMessage("Isn"),
    "month": MessageLookupByLibrary.simpleMessage("Bulan"),
    "more": MessageLookupByLibrary.simpleMessage("Lebih"),
    "mostRecentThreat": MessageLookupByLibrary.simpleMessage(
      "Ancaman paling terkini",
    ),
    "multifactorAuthenticationAddsASecond": MessageLookupByLibrary.simpleMessage(
      "Pengesahan Berbilang Faktor menambah pemeriksaan kedua seperti gesaan aplikasi atau kod, menyekat penggodam walaupun mereka meneka kata laluan anda.",
    ),
    "multipleUsersReportTheSame": MessageLookupByLibrary.simpleMessage(
      "Ramai pengguna melaporkan perkhidmatan yang sama tergendala serentak",
    ),
    "mumPickupMessage": MessageLookupByLibrary.simpleMessage(
      "Saya sedang menjemput anda di pintu masuk biasa selepas latihan. Hubungi saya jika rancangan berubah.",
    ),
    "mustBeGreaterThanZero": MessageLookupByLibrary.simpleMessage(
      "Mesti lebih besar daripada sifar.",
    ),
    "mustNotBeEmpty": MessageLookupByLibrary.simpleMessage(
      "Tidak boleh kosong.",
    ),
    "mustProvideOneCategoryFor": MessageLookupByLibrary.simpleMessage(
      "Mesti menyediakan satu kategori untuk setiap senario.",
    ),
    "navAnalytics": MessageLookupByLibrary.simpleMessage("Analitik"),
    "navBadge": MessageLookupByLibrary.simpleMessage("Lencana"),
    "navHome": MessageLookupByLibrary.simpleMessage("Utama"),
    "navLearn": MessageLookupByLibrary.simpleMessage("Belajar"),
    "navigateToPlay": MessageLookupByLibrary.simpleMessage(
      "Navigasi untuk bermain",
    ),
    "netaware": MessageLookupByLibrary.simpleMessage("NetAware"),
    "netawareSystem": MessageLookupByLibrary.simpleMessage("SISTEM NET-AWARE"),
    "networkChampion": MessageLookupByLibrary.simpleMessage("Juara Rangkaian"),
    "networkChecksCanBeRoutine": MessageLookupByLibrary.simpleMessage(
      "Pemeriksaan rangkaian boleh menjadi perkara rutin. Sahkan aktiviti yang tidak dijangka dengan kakitangan sekolah.",
    ),
    "networkJourney": MessageLookupByLibrary.simpleMessage(
      "Perjalanan Rangkaian",
    ),
    "networkMonitor": MessageLookupByLibrary.simpleMessage(
      "Pemantau Rangkaian",
    ),
    "networkMonitorServiceDisruption": MessageLookupByLibrary.simpleMessage(
      "Pemantau rangkaian · Gangguan perkhidmatan",
    ),
    "networkProtector": MessageLookupByLibrary.simpleMessage(
      "Pelindung Rangkaian",
    ),
    "neverEnterOnetimeSigninCodes": MessageLookupByLibrary.simpleMessage(
      "Jangan sekali-kali masukkan kod log masuk sekali guna pada halaman daripada pautan",
    ),
    "neverInstallApkFilesSent": MessageLookupByLibrary.simpleMessage(
      "Jangan sekali-kali memasang fail APK yang dihantar melalui WhatsApp atau Telegram",
    ),
    "neverInstallAppsAtStrangersRequest": MessageLookupByLibrary.simpleMessage(
      "Jangan pasang aplikasi atas permintaan orang yang tidak dikenali. Tanya orang dewasa yang dipercayai atau pentadbir peranti.",
    ),
    "neverOpenUnexpectedZipOr": MessageLookupByLibrary.simpleMessage(
      "Jangan sekali-kali membuka lampiran zip atau boleh laku yang tidak dijangka",
    ),
    "neverPostPhotosOfId": MessageLookupByLibrary.simpleMessage(
      "Jangan sekali-kali memuat naik foto kad pengenalan, pas masuk, atau label bungkusan",
    ),
    "neverReuseTheSamePassword": MessageLookupByLibrary.simpleMessage(
      "Jangan sesekali menggunakan semula kata laluan yang sama merentas dua laman web berbeza",
    ),
    "neverShareASigninCode": MessageLookupByLibrary.simpleMessage(
      "Jangan sesekali berkongsi kod log masuk, walaupun dengan seseorang yang mendakwa sebagai rakan. Sahkan dengan mereka melalui cara lain.",
    ),
    "neverSharePasswordsOrVerification": MessageLookupByLibrary.simpleMessage(
      "Jangan sesekali berkongsi kata laluan atau kod pengesahan melalui sembang",
    ),
    "neverShareSixdigitVerificationCodes": MessageLookupByLibrary.simpleMessage(
      "Jangan sesekali berkongsi kod pengesahan enam digit dengan sesiapa, walaupun rakan rapat",
    ),
    "neverUseBirthdaysPetNames": MessageLookupByLibrary.simpleMessage(
      "Jangan sesekali menggunakan tarikh lahir, nama haiwan peliharaan, atau corak nombor mudah",
    ),
    "newFeatureDarkThemeIs": MessageLookupByLibrary.simpleMessage(
      "Ciri Baharu: Tema gelap kini tersedia dalam tetapan paparan anda. Cubanya pada bila-bila masa dari menu atas.",
    ),
    "nextCard": MessageLookupByLibrary.simpleMessage("Kad seterusnya"),
    "nextMonth": MessageLookupByLibrary.simpleMessage("Bulan seterusnya"),
    "nextQuestion": MessageLookupByLibrary.simpleMessage("Soalan seterusnya"),
    "nextScenario": MessageLookupByLibrary.simpleMessage("Senario seterusnya"),
    "niceToSeeYouUser": MessageLookupByLibrary.simpleMessage(
      "Senang bertemu anda, Pengguna.",
    ),
    "nmapIsAStandardNetwork": MessageLookupByLibrary.simpleMessage(
      "Nmap ialah pengimbas rangkaian standard yang digunakan oleh pembela untuk menyemak port terdedah dan oleh penyerang untuk memetakan sasaran.",
    ),
    "noActivityYet": MessageLookupByLibrary.simpleMessage("Belum ada aktiviti"),
    "noAlertsWithTimestampsTo": MessageLookupByLibrary.simpleMessage(
      "Tiada makluman dengan cap masa untuk dipaparkan",
    ),
    "noAlertsYetTheSystem": MessageLookupByLibrary.simpleMessage(
      "Belum ada makluman. Sistem berjalan dengan selamat.",
    ),
    "noCommonScamKeywordsOr": MessageLookupByLibrary.simpleMessage(
      "Tiada kata kunci penipuan biasa atau pautan dipendekkan dikesan.",
    ),
    "noInternetConnection": MessageLookupByLibrary.simpleMessage(
      "Tiada sambungan internet",
    ),
    "noItOnlyMeansThe": MessageLookupByLibrary.simpleMessage(
      "Tidak, ia hanya bermaksud sambungan tersebut disulitkan",
    ),
    "noLessonsAvailableContributesZero": MessageLookupByLibrary.simpleMessage(
      "Tiada pelajaran tersedia, jadi bahagian ini menyumbang 0%.",
    ),
    "noPressureUnexpectedLinkMoney": MessageLookupByLibrary.simpleMessage(
      "Tiada desakan, pautan luar jangka, permintaan wang, atau permintaan data sensitif",
    ),
    "noRecentThreats": MessageLookupByLibrary.simpleMessage(
      "Tiada ancaman terkini",
    ),
    "noSourceOrDateIs": MessageLookupByLibrary.simpleMessage(
      "Tiada sumber atau tarikh diberikan",
    ),
    "noSwipesYet": MessageLookupByLibrary.simpleMessage("Belum ada leretan"),
    "noThreatLogsMatchThis": MessageLookupByLibrary.simpleMessage(
      "Tiada log ancaman yang sepadan dengan tarikh dan penapis ini.",
    ),
    "noThreatTypesAvailable": MessageLookupByLibrary.simpleMessage(
      "Tiada jenis ancaman tersedia.",
    ),
    "noThreatsInTheLast": MessageLookupByLibrary.simpleMessage(
      "Tiada ancaman dalam 10 minit terakhir",
    ),
    "normalSaleExplanation": MessageLookupByLibrary.simpleMessage(
      "Ini ialah notis jualan biasa daripada kedai yang dikenali. Jika tidak pasti, buka laman rasmi kedai itu sendiri.",
    ),
    "notBlocked": MessageLookupByLibrary.simpleMessage("TIDAK DISEKAT"),
    "notBlocked2": MessageLookupByLibrary.simpleMessage("Tidak disekat"),
    "notLearned": MessageLookupByLibrary.simpleMessage("BELUM DIPELAJARI"),
    "notPlayedYet": MessageLookupByLibrary.simpleMessage("Belum dimainkan"),
    "notQuite": MessageLookupByLibrary.simpleMessage("Kurang tepat"),
    "notRecorded": MessageLookupByLibrary.simpleMessage("Tidak direkodkan"),
    "notaSuaraYangKedengaranSeperti": MessageLookupByLibrary.simpleMessage(
      "Nota suara yang kedengaran seperti sepupu anda mengatakan mereka ",
    ),
    "noteBirthdatesPetNamesAnd": MessageLookupByLibrary.simpleMessage(
      "Mencatat tarikh lahir, nama haiwan peliharaan, serta lencana sekolah atau kerja",
    ),
    "notebookSaleMessage": MessageLookupByLibrary.simpleMessage(
      "Ditaja: Jimat 20% untuk buku nota di kedai bekalan sekolah rasmi. Tawaran tamat Ahad.",
    ),
    "noticeTheLookalikeDomainName": MessageLookupByLibrary.simpleMessage(
      "Perhatikan nama domain yang seakan-akan sama dan ancaman denda palsu. Sentiasa semak pengebilan langganan terus dalam aplikasi atau laman web rasmi.",
    ),
    "notificationPermissionIsDeniedEnable": MessageLookupByLibrary.simpleMessage(
      "Kebenaran pemberitahuan ditolak. Aktifkan pemberitahuan dalam tetapan peranti, kemudian cuba lagi.",
    ),
    "notifications": MessageLookupByLibrary.simpleMessage("Pemberitahuan"),
    "notificationsDisabled": MessageLookupByLibrary.simpleMessage(
      "Pemberitahuan dinyahaktifkan",
    ),
    "notificationsEnabled": MessageLookupByLibrary.simpleMessage(
      "Pemberitahuan diaktifkan",
    ),
    "november": MessageLookupByLibrary.simpleMessage("November"),
    "novemberShort": MessageLookupByLibrary.simpleMessage("Nov"),
    "october": MessageLookupByLibrary.simpleMessage("Oktober"),
    "octoberShort": MessageLookupByLibrary.simpleMessage("Okt"),
    "offlineContentAvailable": MessageLookupByLibrary.simpleMessage(
      "Kandungan aplikasi yang disimpan masih tersedia.",
    ),
    "onceYouEnterYourCard": MessageLookupByLibrary.simpleMessage(
      "Sebaik sahaja anda memasukkan butiran kad untuk bayaran kecil tersebut, penipu menggunakan maklumat kad itu untuk mengeluarkan jumlah yang jauh lebih besar.",
    ),
    "oneSiteLeakLetsBots": MessageLookupByLibrary.simpleMessage(
      "Kebocoran satu laman membolehkan bot menceroboh akaun anda yang lain",
    ),
    "oneSourceProbesManyPorts": MessageLookupByLibrary.simpleMessage(
      "Satu sumber mengimbas banyak port pada peranti anda",
    ),
    "onetimeCodesAreForYou": MessageLookupByLibrary.simpleMessage(
      "Kod sekali guna adalah untuk anda sahaja. Jangan sesekali berkongsinya dengan seseorang yang menghubungi anda.",
    ),
    "onlyBlockASourceWhen": MessageLookupByLibrary.simpleMessage(
      "Hanya sekat sesuatu sumber apabila anda memahami kesannya dan yakin ia tidak diingini.",
    ),
    "onlyDownloadAppsAndUpdates": MessageLookupByLibrary.simpleMessage(
      "Hanya muat turun aplikasi dan kemas kini daripada gedung rasmi",
    ),
    "onlyDownloadAppsFromGoogle": MessageLookupByLibrary.simpleMessage(
      "Hanya muat turun aplikasi daripada Google Play Store atau Apple App Store",
    ),
    "onlyEnterInfoOnWebsites": MessageLookupByLibrary.simpleMessage(
      "Hanya masukkan maklumat pada laman web yang menggunakan HTTPS",
    ),
    "openGoogleDirectlyAndReview": MessageLookupByLibrary.simpleMessage(
      "Buka Google secara langsung dan semak keselamatan akaun.",
    ),
    "openGoogleDriveDirectlyAnd": MessageLookupByLibrary.simpleMessage(
      "Buka Google Drive secara langsung dan semak storan.",
    ),
    "openInstagramAndCheckIts": MessageLookupByLibrary.simpleMessage(
      "Buka Instagram dan semak notis keselamatannya.",
    ),
    "openItFastSoThe": MessageLookupByLibrary.simpleMessage(
      "Bukanya dengan pantas supaya penghantar tahu anda sudah melihatnya",
    ),
    "openMorePortsToSee": MessageLookupByLibrary.simpleMessage(
      "Buka lebih banyak port untuk melihat fungsinya.",
    ),
    "openTheLinkQuicklyTo": MessageLookupByLibrary.simpleMessage(
      "Buka pautan dengan cepat untuk membukanya",
    ),
    "openTheMaybankAppAnd": MessageLookupByLibrary.simpleMessage(
      "Buka aplikasi Maybank dan semak transaksi.",
    ),
    "openTheOfficialAppOr": MessageLookupByLibrary.simpleMessage(
      "Buka aplikasi rasmi atau gunakan penanda halaman tersimpan sebaliknya",
    ),
    "openThePortalYourselfAnd": MessageLookupByLibrary.simpleMessage(
      "Buka portal itu sendiri dan semak bahawa notis tersebut muncul di sana.",
    ),
    "openTheServiceYourselfInstead": MessageLookupByLibrary.simpleMessage(
      "Buka perkhidmatan tersebut sendiri dan bukannya log masuk melalui pautan mesej yang tidak dijangka.",
    ),
    "openYourGoogleAccountYourself": MessageLookupByLibrary.simpleMessage(
      "Buka akaun Google anda sendiri untuk menyemak notis pembayaran sebelum mengubah butiran pengebilan.",
    ),
    "openYourOfficialEwalletApp": MessageLookupByLibrary.simpleMessage(
      "Buka aplikasi e-dompet rasmi anda untuk menyemak makluman.",
    ),
    "other": MessageLookupByLibrary.simpleMessage("Lain-lain"),
    "others": MessageLookupByLibrary.simpleMessage("Lain-lain"),
    "overloadTheTargetBandwidthOr": MessageLookupByLibrary.simpleMessage(
      "Membebankan lebar jalur atau baris gilir sambungan sasaran",
    ),
    "oversharingHappensWhenPublicPosts": MessageLookupByLibrary.simpleMessage(
      "Perkongsian berlebihan berlaku apabila catatan awam, bio, dan foto mendedahkan fakta peribadi yang dikumpulkan penyerang untuk meneka kata laluan atau mencipta penipuan yang meyakinkan.",
    ),
    "oversharingOnline": MessageLookupByLibrary.simpleMessage(
      "Berkongsi Berlebihan Dalam Talian",
    ),
    "pancinganData": MessageLookupByLibrary.simpleMessage("Pancingan data"),
    "parcelDeliveryFeeMessage": MessageLookupByLibrary.simpleMessage(
      "Penghantaran bungkusan gagal kerana yuran alamat RM1.50. Bayar di sini sebelum pukul 6 petang atau barang akan dipulangkan: [pautan]",
    ),
    "partialAnswerCount": m22,
    "partlyCorrect": MessageLookupByLibrary.simpleMessage(
      "Sebahagiannya betul",
    ),
    "parttimeJobsMy": MessageLookupByLibrary.simpleMessage("Kerja Sambilan MY"),
    "passwordAttack": MessageLookupByLibrary.simpleMessage(
      "Serangan Kata Laluan",
    ),
    "passwordGuessing": MessageLookupByLibrary.simpleMessage(
      "Tekaan kata laluan",
    ),
    "passwordGuessingAttack": MessageLookupByLibrary.simpleMessage(
      "Serangan Tekaan Kata Laluan",
    ),
    "passwordGuessingAttack2": MessageLookupByLibrary.simpleMessage(
      "Serangan tekaan kata laluan",
    ),
    "passwordResetEmailsArrivingFor": MessageLookupByLibrary.simpleMessage(
      "E-mel tetapan semula kata laluan tiba untuk beberapa aplikasi serentak",
    ),
    "passwordResetEmailsYouNever": MessageLookupByLibrary.simpleMessage(
      "E-mel tetapan semula kata laluan yang tidak pernah anda minta",
    ),
    "passwordResetToolMessage": MessageLookupByLibrary.simpleMessage(
      "Notis Segera,\n\nSemua pelajar mesti memuat turun dan menjalankan fail Password_Reset_Tool.exe yang dilampirkan sebelum tengah malam untuk mengekalkan akses Wi-Fi kampus.\n\nJabatan IT,\nMeja Bantuan Kampus",
    ),
    "passwordguessingActivity": MessageLookupByLibrary.simpleMessage(
      "Aktiviti Tekaan Kata Laluan",
    ),
    "passwordsOrSmsVerificationCodes": MessageLookupByLibrary.simpleMessage(
      "Kata laluan atau kod pengesahan SMS",
    ),
    "paste": MessageLookupByLibrary.simpleMessage("Tampal"),
    "pasteFakeQrStickersOver": MessageLookupByLibrary.simpleMessage(
      "Menampal pelekat QR palsu di atas kod parkir atau pembayaran yang asli",
    ),
    "pasteMessageOrLinkTextToReview": MessageLookupByLibrary.simpleMessage(
      "Tampal teks mesej atau pautan untuk menyemak isyarat risikonya.",
    ),
    "pasteSuspiciousTextHere": MessageLookupByLibrary.simpleMessage(
      "Tampal SMS, mesej WhatsApp, e-mel, atau pautan yang mencurigakan di sini...",
    ),
    "pasteTheTextHere": MessageLookupByLibrary.simpleMessage(
      "Tampal teks di sini...",
    ),
    "pauseAndDoublecheckUnexpectedWarnings": MessageLookupByLibrary.simpleMessage(
      "Berhenti sejenak dan semak semula amaran yang tidak dijangka sebelum menekan",
    ),
    "pauseTheTransferContactYour": MessageLookupByLibrary.simpleMessage(
      "Tangguhkan pemindahan wang. Hubungi sepupu atau ahli keluarga lain ",
    ),
    "pauseVerifyProtectAndReport": MessageLookupByLibrary.simpleMessage(
      "Berhenti sejenak, sahkan, lindungi, dan laporkan",
    ),
    "payTheFeeSoYour": MessageLookupByLibrary.simpleMessage(
      "Bayar caj tersebut supaya hadiah anda tidak dibatalkan.",
    ),
    "payThroughTheTextLink": MessageLookupByLibrary.simpleMessage(
      "Bayar melalui pautan teks untuk melepaskan bungkusan.",
    ),
    "paymentInCryptocurrencyOrGift": MessageLookupByLibrary.simpleMessage(
      "Pembayaran menggunakan mata wang kripto atau kad hadiah untuk membuka fail anda",
    ),
    "peakCount": m23,
    "peakOnDate": m24,
    "penipuanAtauMencurigakan": MessageLookupByLibrary.simpleMessage(
      "Penipuan atau mencurigakan",
    ),
    "permanentBansDeleteYourSaved": MessageLookupByLibrary.simpleMessage(
      "Sekatan kekal memadamkan penanda halaman pelayar tersimpan anda",
    ),
    "permintaanWangSegeraDanDesakan": MessageLookupByLibrary.simpleMessage(
      "Permintaan wang segera dan desakan supaya tidak menelefon",
    ),
    "permissionToLinkYourMessaging": MessageLookupByLibrary.simpleMessage(
      "Kebenaran untuk memautkan akaun pemesejan anda ke peranti mereka",
    ),
    "permissionToReadYourIncoming": MessageLookupByLibrary.simpleMessage(
      "Kebenaran untuk membaca SMS masuk dan kod OTP anda",
    ),
    "phishingAttacksSentThroughSms": MessageLookupByLibrary.simpleMessage(
      "Serangan pancingan data yang dihantar melalui mesej teks SMS",
    ),
    "phishingLinksTextScamsCategory": MessageLookupByLibrary.simpleMessage(
      "Pautan Pancingan Data & Penipuan Teks",
    ),
    "phishingScam": MessageLookupByLibrary.simpleMessage(
      "Penipuan Pancingan Data",
    ),
    "phishingScamLink": MessageLookupByLibrary.simpleMessage(
      "Pautan Penipuan Pancingan Data",
    ),
    "phishingScamLink2": MessageLookupByLibrary.simpleMessage(
      "Pautan penipuan pancingan data",
    ),
    "photosAndDocumentsSuddenlyRefuse": MessageLookupByLibrary.simpleMessage(
      "Foto dan dokumen tiba-tiba tidak dapat dibuka",
    ),
    "pickOutEasyTargetsFor": MessageLookupByLibrary.simpleMessage(
      "Pilih sasaran mudah untuk serangan susulan",
    ),
    "pickTheEasiestEntryPoint": MessageLookupByLibrary.simpleMessage(
      "Pilih titik masuk paling mudah untuk disasarkan seterusnya",
    ),
    "pie": MessageLookupByLibrary.simpleMessage("Pai"),
    "pilihanYangBaik": MessageLookupByLibrary.simpleMessage(
      "Pilihan yang baik!",
    ),
    "playAgain": MessageLookupByLibrary.simpleMessage("Main semula"),
    "port": MessageLookupByLibrary.simpleMessage("PORT"),
    "portNumberUsedByThis": MessageLookupByLibrary.simpleMessage(
      "Nombor port yang digunakan oleh titik akhir rangkaian ini.",
    ),
    "portScanning": MessageLookupByLibrary.simpleMessage("Imbasan Port"),
    "portScanning2": MessageLookupByLibrary.simpleMessage("Imbasan port"),
    "portScanningChecksWhichNetwork": MessageLookupByLibrary.simpleMessage(
      "Imbasan port memeriksa pintu rangkaian yang terbuka pada peranti. Ia boleh menjadi pemeriksaan pentadbir yang dibenarkan, atau seseorang sedang mencari aplikasi terdedah untuk diceroboh.",
    ),
    "possibleDenialofserviceActivity": MessageLookupByLibrary.simpleMessage(
      "Kemungkinan Aktiviti Penafian Perkhidmatan",
    ),
    "possiblePhishingLink": MessageLookupByLibrary.simpleMessage(
      "Kemungkinan Pautan Pancingan Data",
    ),
    "possibleTextbasedScam": MessageLookupByLibrary.simpleMessage(
      "Kemungkinan Penipuan Berasaskan Teks",
    ),
    "practiceAgain": MessageLookupByLibrary.simpleMessage("Berlatih semula"),
    "practiceCheckingDetailsBeforeYou": MessageLookupByLibrary.simpleMessage(
      "Berlatih menyemak butiran sebelum anda bertindak.",
    ),
    "practiceComplete": MessageLookupByLibrary.simpleMessage(
      "Latihan selesai!",
    ),
    "practiceDetectionAndPreventionResponsi":
        MessageLookupByLibrary.simpleMessage(
          "Amalkan pengesanan dan pencegahan secara bertanggungjawab",
        ),
    "practiceSimulatorOnlyThisBuild": MessageLookupByLibrary.simpleMessage(
      "Simulator latihan sahaja: versi ini tidak menggunakan AI langsung ",
    ),
    "practiceSpottingThreatsIn3": MessageLookupByLibrary.simpleMessage(
      "Berlatih mengesan ancaman dalam 3 soalan",
    ),
    "practiceWithPhishingDeepfakesAnd": MessageLookupByLibrary.simpleMessage(
      "Berlatih dengan pancingan data, deepfake dan dakwaan palsu",
    ),
    "precisionDefender": MessageLookupByLibrary.simpleMessage("Pembela Tepat"),
    "presentationSlidesMessage": MessageLookupByLibrary.simpleMessage(
      "Hai,\n\nSaya sudah menyiapkan bahagian slaid pembentangan saya untuk esok. Beritahu saya jika saiz fon kelihatan sesuai semasa anda menyemaknya kemudian.\n\nRakan anda,\nThomas",
    ),
    "pressAllowOnTheBrowser": MessageLookupByLibrary.simpleMessage(
      "Tekan Benarkan pada kotak pemberitahuan pelayar di atas untuk membuktikan anda bukan robot dan membuka kunci video.",
    ),
    "pressureYouIntoPayingFast": MessageLookupByLibrary.simpleMessage(
      "Mendesak anda membayar dengan pantas menggunakan pemasa undur",
    ),
    "pretendToBeACourier": MessageLookupByLibrary.simpleMessage(
      "Menyamar sebagai syarikat kurier, bank, atau pejabat kerajaan",
    ),
    "pretendToBeAFamiliar": MessageLookupByLibrary.simpleMessage(
      "Menyamar sebagai bank, permainan, atau aplikasi sosial yang dikenali",
    ),
    "previewTheUrlShownBy": MessageLookupByLibrary.simpleMessage(
      "Lihat pratonton URL yang ditunjukkan oleh kamera anda sebelum mengetik untuk membuka",
    ),
    "previousMonth": MessageLookupByLibrary.simpleMessage("Bulan sebelumnya"),
    "protectYourFilesFromBeing": MessageLookupByLibrary.simpleMessage(
      "Lindungi fail anda daripada dikunci untuk tebusan",
    ),
    "protocolUsedForThisNetwork": MessageLookupByLibrary.simpleMessage(
      "Protokol yang digunakan untuk sambungan rangkaian ini: ",
    ),
    "publicWifiNetworksCanBe": MessageLookupByLibrary.simpleMessage(
      "Rangkaian Wi-Fi awam boleh dipantau oleh orang yang tidak dikenali, jadi elakkan log masuk sensitif melainkan trafik anda dilindungi.",
    ),
    "publicWifiSniffing": MessageLookupByLibrary.simpleMessage(
      "Pintasan Wi-Fi Awam",
    ),
    "publicWifiSniffingHappensWhen": MessageLookupByLibrary.simpleMessage(
      "Pintasan Wi-Fi awam berlaku apabila seseorang pada rangkaian kafe, pusat beli-belah, atau lapangan terbang terbuka yang sama menangkap data yang bergerak antara peranti anda dan penghala.",
    ),
    "pushYouToTapA": MessageLookupByLibrary.simpleMessage(
      "Mendesak anda menekan pautan atau menghantar kod pengesahan",
    ),
    "qrCodeScam": MessageLookupByLibrary.simpleMessage("Penipuan Kod QR"),
    "questionProgress": m25,
    "quickLearner": MessageLookupByLibrary.simpleMessage("Pembelajar Pantas"),
    "quickMoneyTransfersSentOut": MessageLookupByLibrary.simpleMessage(
      "Pemindahan wang pantas yang dihantar atas dasar percaya",
    ),
    "quickPractice": MessageLookupByLibrary.simpleMessage("Latihan pantas"),
    "quickSpotProgress": m26,
    "quickTest": MessageLookupByLibrary.simpleMessage("Ujian Pantas"),
    "quietlyEncryptFilesAcrossYour": MessageLookupByLibrary.simpleMessage(
      "Menyulitkan fail secara senyap merentas peranti dan pemacu bersambung anda",
    ),
    "quizWhiz": MessageLookupByLibrary.simpleMessage("Jaguh Kuiz"),
    "rank": MessageLookupByLibrary.simpleMessage("PANGKAT"),
    "rankPath": MessageLookupByLibrary.simpleMessage("LALUAN PANGKAT"),
    "rankStatusCompleted": MessageLookupByLibrary.simpleMessage("SELESAI"),
    "rankStatusCurrent": MessageLookupByLibrary.simpleMessage("SEMASA"),
    "rankStatusLocked": MessageLookupByLibrary.simpleMessage("DIKUNCI"),
    "ransomwareIsASevereType": MessageLookupByLibrary.simpleMessage(
      "Ransomware ialah sejenis perisian hasad yang teruk yang mengacak foto peribadi, tugasan sekolah, dan fail anda, serta menuntut wang untuk membukanya.",
    ),
    "ransomwareLockout": MessageLookupByLibrary.simpleMessage(
      "Sekatan Tebusan (Ransomware)",
    ),
    "rateLimitingSlowsDownOr": MessageLookupByLibrary.simpleMessage(
      "Pembatasan kadar memperlahankan atau menyekat ledakan permintaan berulang sambil membenarkan trafik manusia biasa melepasi.",
    ),
    "reach1000CapturedAlerts": MessageLookupByLibrary.simpleMessage(
      "Capai 1,000 makluman yang ditangkap.",
    ),
    "reach100CapturedAlerts": MessageLookupByLibrary.simpleMessage(
      "Capai 100 makluman yang ditangkap.",
    ),
    "reach10CapturedAlerts": MessageLookupByLibrary.simpleMessage(
      "Capai 10 makluman yang ditangkap.",
    ),
    "reach500CapturedAlerts": MessageLookupByLibrary.simpleMessage(
      "Capai 500 makluman yang ditangkap.",
    ),
    "reach50CapturedAlerts": MessageLookupByLibrary.simpleMessage(
      "Capai 50 makluman yang ditangkap.",
    ),
    "readTheCodeSoThey": MessageLookupByLibrary.simpleMessage(
      "Bacakan kod tersebut supaya mereka dapat mengamankan akaun anda.",
    ),
    "readTheLinkCarefullyWithout": MessageLookupByLibrary.simpleMessage(
      "Baca pautan dengan teliti tanpa membukanya.",
    ),
    "readTheQuestionThenTap": MessageLookupByLibrary.simpleMessage(
      "Baca soalan, kemudian ketik jawapan yang anda fikir paling selamat.",
    ),
    "readTheWelcomeBannerOr": MessageLookupByLibrary.simpleMessage(
      "Baca sepanduk alu-aluan atau respons lalai",
    ),
    "readingPublicNewsSitesOr": MessageLookupByLibrary.simpleMessage(
      "Membaca laman berita awam atau menyemak cuaca",
    ),
    "readyToReview": MessageLookupByLibrary.simpleMessage(
      "Sedia untuk diulang kaji!",
    ),
    "realBanksDoNotAsk": MessageLookupByLibrary.simpleMessage(
      "Bank sebenar tidak meminta anda membuka kunci akaun melalui pautan SMS rawak. Sentiasa buka aplikasi rasmi secara langsung.",
    ),
    "realBrowsersUpdateThroughTheir": MessageLookupByLibrary.simpleMessage(
      "Pelayar sebenar mengemas kini melalui menu tetapan terbina dalam, bukan melalui tetingkap timbul laman web rawak yang meminta anda menjalankan fail .exe.",
    ),
    "realGameCompaniesWillNever": MessageLookupByLibrary.simpleMessage(
      "Syarikat permainan sebenar tidak akan meminta kata laluan anda melalui e-mel untuk menghantar ganjaran. Jangan balas atau kongsi butiran log masuk.",
    ),
    "realItTeamsNeverAsk": MessageLookupByLibrary.simpleMessage(
      "Pasukan IT sebenar tidak pernah meminta pelajar menjalankan fail .exe yang dihantar melalui e-mel untuk menetapkan semula kata laluan. Lampiran boleh laku sering membawa perisian hasad.",
    ),
    "realJobsDoNotAsk": MessageLookupByLibrary.simpleMessage(
      "Pekerjaan sebenar tidak meminta anda membayar deposit untuk membuka kunci tugasan. Anggap permintaan bayaran pendahuluan sebagai penipuan.",
    ),
    "realScholarshipsNeverAskYou": MessageLookupByLibrary.simpleMessage(
      "Biasiswa sebenar tidak pernah meminta anda menghantar foto kad pengenalan atau butiran kad bank melalui e-mel. Ini ialah penipuan pencurian identiti.",
    ),
    "recentThreats": MessageLookupByLibrary.simpleMessage("Ancaman terkini"),
    "recognizeSocialengineeringTricksReadSn": MessageLookupByLibrary.simpleMessage(
      "Kenali helah kejuruteraan sosial, baca tahap keterukan makluman Snort, dan pilih langkah praktikal yang melindungi akaun dan peranti anda.",
    ),
    "recognizeTrafficFloodsThatDisrupt": MessageLookupByLibrary.simpleMessage(
      "Kenal pasti banjir trafik yang mengganggu perkhidmatan",
    ),
    "recommendedActions": MessageLookupByLibrary.simpleMessage(
      "Tindakan Disyorkan",
    ),
    "recommendedActions2": MessageLookupByLibrary.simpleMessage(
      "Tindakan disyorkan",
    ),
    "recommendedStepsToRespondSafely": MessageLookupByLibrary.simpleMessage(
      "Langkah disyorkan untuk bertindak balas dengan selamat.",
    ),
    "reconnaissanceScan": MessageLookupByLibrary.simpleMessage(
      "Imbasan Peninjauan",
    ),
    "recordKeystrokesOrStealSaved": MessageLookupByLibrary.simpleMessage(
      "Merekod ketukan kekunci atau mencuri token akaun tersimpan",
    ),
    "recordWhichDevicesSendA": MessageLookupByLibrary.simpleMessage(
      "Rekod peranti yang menghantar balasan",
    ),
    "refuseTheAppAndAsk": MessageLookupByLibrary.simpleMessage(
      "Tolak aplikasi tersebut dan minta bantuan orang dewasa yang dipercayai.",
    ),
    "rememberPauseCheckTheSource": MessageLookupByLibrary.simpleMessage(
      "Ingat: berhenti sejenak, semak sumber, dan pilih langkah seterusnya yang selamat.",
    ),
    "reminderRoboticsClubMeetsIn": MessageLookupByLibrary.simpleMessage(
      "Peringatan: kelab robotik bertemu di Bilik 12 pada jam 3:30 hari ini. Tanya Cikgu Lee jika anda perlukan arah.",
    ),
    "remoteStudentJobEarnRm500": MessageLookupByLibrary.simpleMessage(
      "Kerja pelajar dari rumah: jana RM500 sehari tanpa pengalaman. Bayar ",
    ),
    "removeSensitiveInfoLikeBirthdays": MessageLookupByLibrary.simpleMessage(
      "Buang maklumat sensitif seperti tarikh lahir dan nombor telefon daripada bio",
    ),
    "renameYourPhoneToYour": MessageLookupByLibrary.simpleMessage(
      "Menamakan semula telefon anda kepada nama penuh sebenar anda",
    ),
    "repeatTodaysQuestions": MessageLookupByLibrary.simpleMessage(
      "Ulang Soalan Hari Ini",
    ),
    "repeatedAttack": MessageLookupByLibrary.simpleMessage("Serangan Berulang"),
    "repeatedAttackActivity": MessageLookupByLibrary.simpleMessage(
      "Aktiviti serangan berulang",
    ),
    "repeatedBannerRequestsFromAn": MessageLookupByLibrary.simpleMessage(
      "Permintaan sepanduk berulang daripada IP yang tidak dikenali",
    ),
    "repeatedDiscoveryOrPingAttempts": MessageLookupByLibrary.simpleMessage(
      "Percubaan penemuan atau ping berulang dalam makluman",
    ),
    "repeatedFailedAttemptsMayBe": MessageLookupByLibrary.simpleMessage(
      "Percubaan gagal yang berulang mungkin disebabkan seseorang cuba meneka kata laluan. Ia tidak mengesahkan mereka berjaya log masuk, tetapi akaun tersebut wajar dilindungi.",
    ),
    "repeatedFailedSigninAlertsIn": MessageLookupByLibrary.simpleMessage(
      "Makluman log masuk gagal yang berulang dalam e-mel anda",
    ),
    "repeatedRefreshingAddsTraffic": MessageLookupByLibrary.simpleMessage(
      "Memuat semula berulang boleh menambah trafik. Tunggu kemas kini pemilik perkhidmatan.",
    ),
    "replayTheDecisionSpotQuestions": MessageLookupByLibrary.simpleMessage(
      "Main semula soalan Pilihan Keputusan sekali.",
    ),
    "replayTheDecisionSpotQuestions2": MessageLookupByLibrary.simpleMessage(
      "Main semula soalan Pilihan Keputusan sebanyak 5 kali.",
    ),
    "replayTheDecisionSpotQuestions3": MessageLookupByLibrary.simpleMessage(
      "Main semula soalan Pilihan Keputusan sebanyak 10 kali.",
    ),
    "replayTheDecisionSpotQuestions4": MessageLookupByLibrary.simpleMessage(
      "Main semula soalan Pilihan Keputusan sebanyak 50 kali.",
    ),
    "replayTheDecisionSpotQuestions5": MessageLookupByLibrary.simpleMessage(
      "Main semula soalan Pilihan Keputusan sebanyak 100 kali.",
    ),
    "replayTheDecisionSpotQuestions6": MessageLookupByLibrary.simpleMessage(
      "Main semula soalan Pilihan Keputusan sebanyak 200 kali.",
    ),
    "replayTodaysSet": MessageLookupByLibrary.simpleMessage(
      "Main semula set hari ini",
    ),
    "reply": MessageLookupByLibrary.simpleMessage("Balas"),
    "replyOnInstagramAskingIf": MessageLookupByLibrary.simpleMessage(
      "Balas di Instagram untuk bertanya sama ada mereka benar",
    ),
    "replyStopToTheVerification": MessageLookupByLibrary.simpleMessage(
      "Balas STOP kepada mesej teks pengesahan tersebut",
    ),
    "replyWithTheCodeWe": MessageLookupByLibrary.simpleMessage(
      "Balas dengan kod yang kami hantarkan kepada anda untuk menghentikan penutupan akaun.",
    ),
    "reportAndDeleteTheSuspicious": MessageLookupByLibrary.simpleMessage(
      "Laporkan dan padam mesej yang mencurigakan",
    ),
    "reportAnyFakeAccountsImpersonating": MessageLookupByLibrary.simpleMessage(
      "Laporkan mana-mana akaun palsu yang menyamar sebagai anda",
    ),
    "reportTheFakeOrHacked": MessageLookupByLibrary.simpleMessage(
      "Laporkan profil palsu atau yang digodam kepada platform sosial",
    ),
    "requestsForPasswordsOrSixdigit": MessageLookupByLibrary.simpleMessage(
      "Permintaan untuk kata laluan atau kod OTP enam digit",
    ),
    "reset": MessageLookupByLibrary.simpleMessage("Set Semula"),
    "resetFilters": MessageLookupByLibrary.simpleMessage("Set semula penapis"),
    "resetToCurrentMonth": MessageLookupByLibrary.simpleMessage(
      "Set semula ke bulan semasa",
    ),
    "resetYourDeviceIfThe": MessageLookupByLibrary.simpleMessage(
      "Tetapkan semula peranti anda jika aplikasi enggan dinyahpasang",
    ),
    "respondWithoutPanic": MessageLookupByLibrary.simpleMessage(
      "Bertindak tanpa panik",
    ),
    "restartTheRouterAndCheck": MessageLookupByLibrary.simpleMessage(
      "Mulakan semula penghala dan semak senarai itu lagi.",
    ),
    "restartYourRouterIfA": MessageLookupByLibrary.simpleMessage(
      "Mulakan semula penghala anda jika banjir IP rumah menyasarkan sambungan anda",
    ),
    "result": MessageLookupByLibrary.simpleMessage("KEPUTUSAN"),
    "retry": MessageLookupByLibrary.simpleMessage("Cuba Semula"),
    "retryBonus": MessageLookupByLibrary.simpleMessage("Bonus cuba semula"),
    "retryLoading": MessageLookupByLibrary.simpleMessage("Cuba muat semula"),
    "retryXp": MessageLookupByLibrary.simpleMessage("Cuba Semula XP"),
    "reviewExpert": MessageLookupByLibrary.simpleMessage("Pakar Ulang Kaji"),
    "reviewLegend": MessageLookupByLibrary.simpleMessage("Legenda Ulang Kaji"),
    "reviewMaster": MessageLookupByLibrary.simpleMessage("Mahaguru Ulang Kaji"),
    "reviewRecentSigninsAndTell": MessageLookupByLibrary.simpleMessage(
      "Semak log masuk terkini dan beritahu orang dewasa yang dipercayai.",
    ),
    "reviewRegular": MessageLookupByLibrary.simpleMessage("Tetap Ulang Kaji"),
    "reviewStarter": MessageLookupByLibrary.simpleMessage("Pemula Ulang Kaji"),
    "reviewTheRouterListAnd": MessageLookupByLibrary.simpleMessage(
      "Semak senarai penghala dan minta bantuan jika perlu.",
    ),
    "reviewVeteran": MessageLookupByLibrary.simpleMessage("Veteran Ulang Kaji"),
    "reviewWhichDevicesAreConnected": MessageLookupByLibrary.simpleMessage(
      "Semak peranti yang bersambung ke Wi-Fi anda",
    ),
    "reviewWhoCanSeeYour": MessageLookupByLibrary.simpleMessage(
      "Semak siapa yang boleh melihat senarai rakan dan foto yang ditanda",
    ),
    "riskLevel": MessageLookupByLibrary.simpleMessage("Tahap Risiko"),
    "rm500GiftCardPrize": MessageLookupByLibrary.simpleMessage(
      "Anda memenangi kad hadiah RM500! Tuntut hadiah anda dalam 10 minit: [pautan]",
    ),
    "rm80RegistrationFeeByEwallet": MessageLookupByLibrary.simpleMessage(
      "yuran pendaftaran RM80 melalui e-dompet hari ini untuk menempah tempat anda.",
    ),
    "roundComplete": MessageLookupByLibrary.simpleMessage("Pusingan selesai!"),
    "roundComplete2": MessageLookupByLibrary.simpleMessage("Pusingan selesai"),
    "routerSecurity": MessageLookupByLibrary.simpleMessage(
      "Keselamatan Penghala",
    ),
    "runACaptureToolTo": MessageLookupByLibrary.simpleMessage(
      "Menjalankan alat tangkapan untuk mendengar trafik wayarles berhampiran",
    ),
    "runAFullSecurityScan": MessageLookupByLibrary.simpleMessage(
      "Jalankan imbasan keselamatan penuh dengan perisian antivirus yang dipercayai",
    ),
    "runAutomatedScriptsToTest": MessageLookupByLibrary.simpleMessage(
      "Menjalankan skrip automatik untuk menguji kata laluan umum dengan pantas",
    ),
    "runSilentlyInTheBackground": MessageLookupByLibrary.simpleMessage(
      "Berjalan secara senyap di latar belakang selepas pemasangan",
    ),
    "safe": MessageLookupByLibrary.simpleMessage("SELAMAT"),
    "safe2": MessageLookupByLibrary.simpleMessage("Selamat"),
    "saferMoveOpenTheOfficial": MessageLookupByLibrary.simpleMessage(
      "Langkah lebih selamat: buka aplikasi rasmi sendiri",
    ),
    "safetyExpert": MessageLookupByLibrary.simpleMessage("Pakar Keselamatan"),
    "satSun": MessageLookupByLibrary.simpleMessage("Sab - Ahd"),
    "saveAnyExposedPasswordsOr": MessageLookupByLibrary.simpleMessage(
      "Menyimpan mana-mana kata laluan atau token akaun yang terdedah",
    ),
    "saveTheAlertAndCheck": MessageLookupByLibrary.simpleMessage(
      "Simpan makluman dan semak sama ada ia berlaku lagi.",
    ),
    "saveTheAlertDetailsAnd": MessageLookupByLibrary.simpleMessage(
      "Simpan butiran makluman dan catat masa kelengahan bermula",
    ),
    "saveTheAlertDetailsFor": MessageLookupByLibrary.simpleMessage(
      "Simpan butiran makluman untuk semakan",
    ),
    "savedBrowserPasswordsAndSession": MessageLookupByLibrary.simpleMessage(
      "Kata laluan pelayar tersimpan dan kuki sesi",
    ),
    "savedDailyTaskProgressIs": MessageLookupByLibrary.simpleMessage(
      "Kemajuan tugas harian yang disimpan tidak sah.",
    ),
    "savedExperienceProgressIsInvalid": MessageLookupByLibrary.simpleMessage(
      "Kemajuan pengalaman yang disimpan tidak sah.",
    ),
    "savedKnowledgeAssessmentProgressIs": MessageLookupByLibrary.simpleMessage(
      "Kemajuan penilaian pengetahuan yang disimpan tidak sah.",
    ),
    "savedPaymentCardsGameItems": MessageLookupByLibrary.simpleMessage(
      "Kad pembayaran tersimpan, item permainan, atau ganjaran",
    ),
    "savedThreatLibraryProgressIs": MessageLookupByLibrary.simpleMessage(
      "Kemajuan pustaka ancaman yang disimpan tidak sah.",
    ),
    "savedToLibrary": MessageLookupByLibrary.simpleMessage(
      "Disimpan ke pustaka!",
    ),
    "savingAnswer": MessageLookupByLibrary.simpleMessage("Menyimpan…"),
    "savingProgress": MessageLookupByLibrary.simpleMessage(
      "Sedang menyimpan kemajuan...",
    ),
    "savingXp": MessageLookupByLibrary.simpleMessage("Menyimpan XP…"),
    "savingYourPasswordsInsideA": MessageLookupByLibrary.simpleMessage(
      "Menyimpan kata laluan anda di dalam aplikasi nota awam",
    ),
    "scamMessagesThatMentionYour": MessageLookupByLibrary.simpleMessage(
      "Mesej penipuan yang menyebut sekolah, bandar, atau rakan sebenar anda",
    ),
    "scamOrSuspicious": MessageLookupByLibrary.simpleMessage(
      "Penipuan atau mencurigakan",
    ),
    "scamResilience": MessageLookupByLibrary.simpleMessage(
      "Daya tahan penipuan",
    ),
    "scamSignalLab": MessageLookupByLibrary.simpleMessage(
      "Makmal Isyarat Penipuan",
    ),
    "scammersRegisterDomainsLikePaypa1com": MessageLookupByLibrary.simpleMessage(
      "Penipu mendaftarkan domain seperti paypa1.com atau Maybank-secure.net yang kelihatan asli sepintas lalu.",
    ),
    "scammersUseStolenCardInfo": MessageLookupByLibrary.simpleMessage(
      "Penipu menggunakan maklumat kad yang dicuri dalam beberapa minit, jadi membekukan kad anda serta-merta menghentikan caj tanpa kebenaran.",
    ),
    "scanDownloadedFilesBeforeOpening": MessageLookupByLibrary.simpleMessage(
      "Imbas fail yang dimuat turun sebelum membukanya",
    ),
    "scanEngine": MessageLookupByLibrary.simpleMessage("Enjin Imbasan"),
    "scanEngine2": MessageLookupByLibrary.simpleMessage("ENJIN IMBASAN"),
    "scanEngineTooltip": MessageLookupByLibrary.simpleMessage(
      "Enjin yang digunakan untuk menilai mesej ini.",
    ),
    "scanTheSourceDeviceBack": MessageLookupByLibrary.simpleMessage(
      "Imbas semula peranti sumber tanpa kebenaran.",
    ),
    "scanningOpenPortsOnA": MessageLookupByLibrary.simpleMessage(
      "Mengimbas port terbuka pada penghala rumah",
    ),
    "schoolIt": MessageLookupByLibrary.simpleMessage("IT Sekolah"),
    "schoolItNotice": MessageLookupByLibrary.simpleMessage("Notis IT Sekolah"),
    "schoolPortalExpectedNotice": MessageLookupByLibrary.simpleMessage(
      "Portal sekolah · Notis dijangka",
    ),
    "schoolRoboticsClub": MessageLookupByLibrary.simpleMessage(
      "Kelab Robotik Sekolah",
    ),
    "scienceExhibitionMessage": MessageLookupByLibrary.simpleMessage(
      "Hai semua,\n\nPameran sains bermula hari Jumaat ini pada pukul 9:00 pagi di dewan utama. Sila bawa poster bercetak sebelum 8:30 pagi untuk menyediakan gerai anda.\n\nJumpa anda di sana,\nCik Lee",
    ),
    "scoreCalculation": MessageLookupByLibrary.simpleMessage("Pengiraan Skor"),
    "searchForThePrizeOffer": MessageLookupByLibrary.simpleMessage(
      "Cari maklumat tawaran hadiah tersebut sebelum membalas.",
    ),
    "searchOnlineForUnpatchedFlaws": MessageLookupByLibrary.simpleMessage(
      "Cari dalam talian kelemahan yang belum ditampal bagi versi tersebut",
    ),
    "searchTheAppNameBefore": MessageLookupByLibrary.simpleMessage(
      "Cari nama aplikasi tersebut sebelum membuat keputusan.",
    ),
    "searchYourPublicSocialMedia": MessageLookupByLibrary.simpleMessage(
      "Mencari profil media sosial awam anda dan foto yang ditanda",
    ),
    "secondChance": MessageLookupByLibrary.simpleMessage("Peluang Kedua"),
    "seeMyScore": MessageLookupByLibrary.simpleMessage("Lihat skor saya"),
    "seeResults": MessageLookupByLibrary.simpleMessage("Lihat keputusan"),
    "seeWhichWebsitesAndApps": MessageLookupByLibrary.simpleMessage(
      "Melihat laman web dan aplikasi yang sedang anda lawati",
    ),
    "sellWorkingAccountLoginsOnline": MessageLookupByLibrary.simpleMessage(
      "Menjual log masuk akaun yang berfungsi secara dalam talian",
    ),
    "semakSumberRasmiYangBerkaitan": MessageLookupByLibrary.simpleMessage(
      "Semak sumber rasmi yang berkaitan sebelum berkongsi.",
    ),
    "senarioSeterusnya": MessageLookupByLibrary.simpleMessage(
      "Senario seterusnya",
    ),
    "sendAFakeWeddingInvite": MessageLookupByLibrary.simpleMessage(
      "Menghantar jemputan perkahwinan palsu, aplikasi bungkusan, atau fail mod permainan",
    ),
    "sendALinkWithAn": MessageLookupByLibrary.simpleMessage(
      "Menghantar pautan dengan amaran mendesak atau ganjaran percuma",
    ),
    "sendAMassiveBurstOf": MessageLookupByLibrary.simpleMessage(
      "Menghantar ledakan trafik atau permintaan palsu yang sangat besar",
    ),
    "sendAttackTrafficBackAt": MessageLookupByLibrary.simpleMessage(
      "Hantar trafik serangan kembali ke IP penghantar",
    ),
    "sendExtraRequestsToTest": MessageLookupByLibrary.simpleMessage(
      "Hantar permintaan tambahan untuk menguji laman web tersebut.",
    ),
    "sendItToAnyoneAsking": MessageLookupByLibrary.simpleMessage(
      "Hantarkannya kepada sesiapa yang meminta anda mengesahkan.",
    ),
    "sendQrCodesInEmails": MessageLookupByLibrary.simpleMessage(
      "Menghantar kod QR dalam e-mel atau sembang yang mendakwa anda memenangi ganjaran",
    ),
    "sendQuickDiscoveryPingsAcross": MessageLookupByLibrary.simpleMessage(
      "Hantar ping penemuan pantas merentas rangkaian tempatan",
    ),
    "sendTestPacketsToMany": MessageLookupByLibrary.simpleMessage(
      "Hantar paket ujian ke banyak port rangkaian",
    ),
    "sendUsYourPasswordBy": MessageLookupByLibrary.simpleMessage(
      "Hantarkan kata laluan anda melalui mesej untuk memastikan profil anda kekal aktif.",
    ),
    "sendYourPasswordToProtect": MessageLookupByLibrary.simpleMessage(
      "Hantar kata laluan anda untuk melindungi profil.",
    ),
    "sendingAFakeParcelDelivery": MessageLookupByLibrary.simpleMessage(
      "Menghantar pautan penghantaran bungkusan palsu melalui SMS",
    ),
    "september": MessageLookupByLibrary.simpleMessage("September"),
    "septemberShort": MessageLookupByLibrary.simpleMessage("Sep"),
    "serviceFingerprinting": MessageLookupByLibrary.simpleMessage(
      "Cap Jari Perkhidmatan",
    ),
    "serviceFingerprintingGoesOneStep": MessageLookupByLibrary.simpleMessage(
      "Cap jari perkhidmatan melangkah satu tahap lebih jauh daripada imbasan port dengan menyemak nama aplikasi dan nombor versi tepat yang berjalan pada peranti anda.",
    ),
    "sessionComplete": MessageLookupByLibrary.simpleMessage("SESI SELESAI"),
    "settings": MessageLookupByLibrary.simpleMessage("Tetapan"),
    "severalLocalDeviceAddressesShow": MessageLookupByLibrary.simpleMessage(
      "Beberapa alamat peranti tempatan muncul serentak",
    ),
    "shadowSentinel": MessageLookupByLibrary.simpleMessage("Pengawal Bayang"),
    "shadyBrowserExtensionsAskingTo": MessageLookupByLibrary.simpleMessage(
      "Sambungan pelayar meragukan yang meminta akses membaca semua data laman web boleh mengintip kata laluan dan kuki sesi anda.",
    ),
    "shareOfAlertsAcrossSix": MessageLookupByLibrary.simpleMessage(
      "Peratusan makluman merentas enam ancaman dan lain-lain",
    ),
    "shareOfAnswers": m27,
    "shareTheCodeToKeep": MessageLookupByLibrary.simpleMessage(
      "Kongsi kod tersebut untuk memastikan akaun anda kekal aktif.",
    ),
    "shareTheLoginPortIn": MessageLookupByLibrary.simpleMessage(
      "Kongsi port log masuk dalam sembang kumpulan awam",
    ),
    "sharpEye": MessageLookupByLibrary.simpleMessage("Mata Tajam"),
    "shopeeRewards": MessageLookupByLibrary.simpleMessage("Ganjaran Shopee"),
    "shortenedLinksOrUnexpectedAttachments":
        MessageLookupByLibrary.simpleMessage(
          "Pautan dipendekkan atau lampiran yang tidak dijangka",
        ),
    "showAFakeLoginOr": MessageLookupByLibrary.simpleMessage(
      "Memaparkan halaman log masuk atau pembayaran palsu yang kelihatan asli",
    ),
    "signInThroughTheLink": MessageLookupByLibrary.simpleMessage(
      "Log masuk melalui pautan dalam mesej tersebut.",
    ),
    "signInUsingTheMessage": MessageLookupByLibrary.simpleMessage(
      "Log masuk menggunakan pautan mesej untuk membatalkannya.",
    ),
    "signOutAllUnknownSessions": MessageLookupByLibrary.simpleMessage(
      "Log keluar daripada semua sesi tidak dikenali dalam tetapan akaun",
    ),
    "signalSpotter": MessageLookupByLibrary.simpleMessage("Pengesan Isyarat"),
    "signinNoticesFromAStrange": MessageLookupByLibrary.simpleMessage(
      "Notis log masuk dari bandar atau peranti yang asing",
    ),
    "silaBawaKalkulatorUntukKelas": MessageLookupByLibrary.simpleMessage(
      "Sila bawa kalkulator untuk kelas matematik esok.",
    ),
    "simulasiLatihanSahajaVersiIni": MessageLookupByLibrary.simpleMessage(
      "Simulasi latihan sahaja: versi ini tidak menggunakan model ",
    ),
    "smallDeliveryFeesFromRandom": MessageLookupByLibrary.simpleMessage(
      "Bayaran penghantaran kecil daripada nombor rawak ialah penipuan kad yang biasa. Semak penjejakan bungkusan anda dalam aplikasi kurier rasmi.",
    ),
    "smallFeePaymentsThatCapture": MessageLookupByLibrary.simpleMessage(
      "Bayaran caj kecil yang menangkap maklumat kad anda",
    ),
    "smishingCombinesSmsAndPhishing": MessageLookupByLibrary.simpleMessage(
      "Smishing menggabungkan SMS dan pancingan data, menyasarkan mangsa melalui mesej teks dan bukannya e-mel.",
    ),
    "sneakInThroughAMalicious": MessageLookupByLibrary.simpleMessage(
      "Menyelinap masuk melalui lampiran e-mel berniat jahat atau muat turun palsu",
    ),
    "snortDetection": MessageLookupByLibrary.simpleMessage("Pengesanan Snort"),
    "someLessonsCoverTheCurrent": MessageLookupByLibrary.simpleMessage(
      "Beberapa pelajaran merangkumi contoh projek semasa. Snort juga boleh menjana makluman daripada peraturan lain yang dikonfigurasikan. Nama tahap dan tindak balas ditentukan oleh peraturan aktif dan konfigurasi projek.",
    ),
    "someoneOnTheNetworkIs": MessageLookupByLibrary.simpleMessage(
      "Seseorang pada rangkaian sedang menyemak peranti yang aktif dan port yang terbuka. Langkah awal ini membantu penyerang mencari kelemahan sebelum melancarkan serangan sebenar.",
    ),
    "someoneSaysTheyFoundYour": MessageLookupByLibrary.simpleMessage(
      "Seseorang mendakwa mereka menjumpai peranti anda dan meminta anda memasang aplikasi.",
    ),
    "someoneSendsAnApkOr": MessageLookupByLibrary.simpleMessage(
      "Seseorang menghantar fail APK atau pemasang dalam aplikasi sembang",
    ),
    "sort6ScenariosSafeOr": MessageLookupByLibrary.simpleMessage(
      "Susun 6 senario: selamat atau mencurigakan",
    ),
    "sourceIp": MessageLookupByLibrary.simpleMessage("IP Sumber"),
    "sourcePort": MessageLookupByLibrary.simpleMessage("Port sumber"),
    "spotDevicesBeingDiscoveredOn": MessageLookupByLibrary.simpleMessage(
      "Kesan peranti yang sedang ditemui pada rangkaian",
    ),
    "spotDevicesThatShareFiles": MessageLookupByLibrary.simpleMessage(
      "Kesan peranti yang berkongsi fail atau maklumat secara umum",
    ),
    "spotFriendsAndFamilyNames": MessageLookupByLibrary.simpleMessage(
      "Mengesan nama rakan dan keluarga untuk disamar",
    ),
    "spotOutdatedOrPoorlyProtected": MessageLookupByLibrary.simpleMessage(
      "Kesan perkhidmatan yang lapuk atau kurang dilindungi",
    ),
    "spotRepeatedAttemptsToGet": MessageLookupByLibrary.simpleMessage(
      "Kesan percubaan berulang untuk masuk ke dalam akaun",
    ),
    "spotRiskyAppFilesSent": MessageLookupByLibrary.simpleMessage(
      "Kesan fail aplikasi berisiko yang dihantar di luar gedung aplikasi",
    ),
    "spotScamMessages": MessageLookupByLibrary.simpleMessage(
      "Kesan mesej penipuan",
    ),
    "spreadToConnectedUsbDrives": MessageLookupByLibrary.simpleMessage(
      "Merebak ke pemacu USB yang bersambung atau kenalan",
    ),
    "spyOnUnencryptedTrafficOver": MessageLookupByLibrary.simpleMessage(
      "Mengintip trafik yang tidak disulitkan melalui Wi-Fi kongsi",
    ),
    "startTimeOfThisGrouped": MessageLookupByLibrary.simpleMessage(
      "Masa mula aktiviti serangan yang dikumpulkan ini.",
    ),
    "startWithYourMainEmail": MessageLookupByLibrary.simpleMessage(
      "Mulakan dengan e-mel utama dan akaun perbankan anda terlebih dahulu",
    ),
    "statsDetailWithPartial": m28,
    "statsDetailWithoutPartial": m29,
    "status": MessageLookupByLibrary.simpleMessage("Keadaan"),
    "status2": MessageLookupByLibrary.simpleMessage("STATUS"),
    "stayAlert": MessageLookupByLibrary.simpleMessage("Sentiasa berwaspada"),
    "steadyGuardian": MessageLookupByLibrary.simpleMessage("Penjaga Mantap"),
    "stealSessionCookiesToHijack": MessageLookupByLibrary.simpleMessage(
      "Mencuri kuki sesi untuk merampas akaun yang aktif",
    ),
    "stealWhateverDetailsYouType": MessageLookupByLibrary.simpleMessage(
      "Mencuri apa sahaja butiran yang anda taip ke dalam borang",
    ),
    "stealingYourFullCardNumber": MessageLookupByLibrary.simpleMessage(
      "Mencuri nombor kad penuh dan kod CVV anda",
    ),
    "stepsThatCanHelpReduce": MessageLookupByLibrary.simpleMessage(
      "Langkah yang boleh membantu mengurangkan risiko daripada jenis ancaman ini.",
    ),
    "stillWaitingForAlertData": MessageLookupByLibrary.simpleMessage(
      "Masih menunggu data makluman",
    ),
    "stillWaitingForThreatLogs": MessageLookupByLibrary.simpleMessage(
      "Masih menunggu log ancaman",
    ),
    "stopBotsReusingLeakedPasswords": MessageLookupByLibrary.simpleMessage(
      "Halang bot daripada menggunakan semula kata laluan yang bocor pada akaun anda",
    ),
    "stopMessagingTheSuspiciousAccount": MessageLookupByLibrary.simpleMessage(
      "Berhenti menghantar mesej kepada akaun yang mencurigakan serta-merta",
    ),
    "stopReplyingAndDoNot": MessageLookupByLibrary.simpleMessage(
      "Berhenti membalas dan jangan tekan sebarang pautan",
    ),
    "storeUniquePasswordsInA": MessageLookupByLibrary.simpleMessage(
      "Simpan kata laluan yang unik dalam pengurus kata laluan yang dipercayai",
    ),
    "strangePopupAdsOrBrowser": MessageLookupByLibrary.simpleMessage(
      "Iklan tetingkap timbul yang pelik atau perubahan halaman utama pelayar",
    ),
    "streamingPaymentMessage": MessageLookupByLibrary.simpleMessage(
      "Hai,\n\nBayaran penstriman bulanan anda gagal dan pelan anda ditahan. Kemas kini butiran kad kredit anda di sini untuk mengelakkan yuran lewat: [pautan]\n\nPasukan Sokongan,\nPengebilan StreamFlix",
    ),
    "strongProtection": MessageLookupByLibrary.simpleMessage(
      "Perlindungan kukuh",
    ),
    "studentGrantMessage": MessageLookupByLibrary.simpleMessage(
      "Hai Pelajar,\n\nAnda layak menerima geran pendidikan belia RM1,500! Untuk menuntut dana anda, balas dengan foto jelas IC dan nombor kad bank anda hari ini.\n\nYang benar,\nJawatankuasa Geran Pelajar",
    ),
    "suaraYangDikenaliBolehDitiru": MessageLookupByLibrary.simpleMessage(
      "Suara yang dikenali boleh ditiru; suara sahaja bukan bukti identiti",
    ),
    "submitAnswer": MessageLookupByLibrary.simpleMessage("Hantar jawapan"),
    "suddenDeviceLagOverheatingOr": MessageLookupByLibrary.simpleMessage(
      "Peranti tiba-tiba lembap, terlalu panas, atau bateri cepat habis",
    ),
    "suddenExtremeLagOrTotal": MessageLookupByLibrary.simpleMessage(
      "Kelengahan melampau secara tiba-tiba atau gangguan perkhidmatan sepenuhnya",
    ),
    "sundayShort": MessageLookupByLibrary.simpleMessage("Ahd"),
    "suspicious": MessageLookupByLibrary.simpleMessage("MENCURIGAKAN"),
    "suspicious2": MessageLookupByLibrary.simpleMessage("Mencurigakan"),
    "suspiciousActivityThatDeservesCareful":
        MessageLookupByLibrary.simpleMessage(
          "Aktiviti mencurigakan yang memerlukan perhatian teliti.",
        ),
    "suspiciousLinksOrScamMessage": MessageLookupByLibrary.simpleMessage(
      "Pautan mencurigakan atau corak mesej penipuan telah dikesan. Penyerang sering memalsukan makluman mendesak daripada bank, aplikasi penghantaran, atau rakan untuk mencuri log masuk dan wang.",
    ),
    "suspiciousMessageAnalysis": MessageLookupByLibrary.simpleMessage(
      "ANALISIS MESEJ MENCURIGAKAN",
    ),
    "suspiciousMessageRiskAnalysis": MessageLookupByLibrary.simpleMessage(
      "Analisis Risiko Mesej Mencurigakan",
    ),
    "suspiciousSignals": MessageLookupByLibrary.simpleMessage(
      "Isyarat Mencurigakan",
    ),
    "swipe1000SwipeSafetyScenarios": MessageLookupByLibrary.simpleMessage(
      "Leret 1,000 senario Keselamatan Leret.",
    ),
    "swipe100SwipeSafetyScenarios": MessageLookupByLibrary.simpleMessage(
      "Leret 100 senario Keselamatan Leret.",
    ),
    "swipe10SwipeSafetyScenarios": MessageLookupByLibrary.simpleMessage(
      "Leret 10 senario Keselamatan Leret.",
    ),
    "swipe500SwipeSafetyScenarios": MessageLookupByLibrary.simpleMessage(
      "Leret 500 senario Keselamatan Leret.",
    ),
    "swipe50SwipeSafetyScenarios": MessageLookupByLibrary.simpleMessage(
      "Leret 50 senario Keselamatan Leret.",
    ),
    "swipeCardAnswers": MessageLookupByLibrary.simpleMessage(
      "Jawapan Kad Leret",
    ),
    "swipeCardGame": MessageLookupByLibrary.simpleMessage(
      "Permainan Kad Leret",
    ),
    "swipeCardGame2": MessageLookupByLibrary.simpleMessage(
      "PERMAINAN KAD LERET",
    ),
    "swipeChampion": MessageLookupByLibrary.simpleMessage("Juara Leretan"),
    "swipeCount": m30,
    "swipeLeftForSafeOr": MessageLookupByLibrary.simpleMessage(
      "Leret ke kiri untuk SELAMAT atau ke kanan untuk MENCURIGAKAN",
    ),
    "swipeLegend": MessageLookupByLibrary.simpleMessage("Legenda Leretan"),
    "swipeMaster": MessageLookupByLibrary.simpleMessage("Mahaguru Leretan"),
    "swipeRegular": MessageLookupByLibrary.simpleMessage(
      "Pengguna Tetap Leretan",
    ),
    "swipeVeteran": MessageLookupByLibrary.simpleMessage("Veteran Leretan"),
    "switchToYourMobileData": MessageLookupByLibrary.simpleMessage(
      "Beralih kepada data mudah alih atau hotspot anda sebaliknya",
    ),
    "switchYourSocialMediaAccounts": MessageLookupByLibrary.simpleMessage(
      "Tukar akaun media sosial anda kepada mod peribadi",
    ),
    "tabletPrizeMessage": MessageLookupByLibrary.simpleMessage(
      "Anda ialah pelawat bertuah hari ini. Masukkan alamat rumah anda untuk menuntut tablet baharu.",
    ),
    "takeAPhotoOfThe": MessageLookupByLibrary.simpleMessage(
      "Ambil foto skrin tebusan dan laporkan kepada orang dewasa yang dipercayai atau sokongan IT",
    ),
    "takeAnotherLook": MessageLookupByLibrary.simpleMessage(
      "Cuba pertimbangkan semula",
    ),
    "takeOverMultipleAccountsOwned": MessageLookupByLibrary.simpleMessage(
      "Mengambil alih beberapa akaun milik individu yang sama",
    ),
    "tangguhkanPemindahanWangHubungiSepupu":
        MessageLookupByLibrary.simpleMessage(
          "Tangguhkan pemindahan wang. Hubungi sepupu atau ahli keluarga lain ",
        ),
    "tangkapanSkrinYangDikongsiSemula": MessageLookupByLibrary.simpleMessage(
      "Tangkapan skrin yang dikongsi semula mendakwa setiap rakyat ",
    ),
    "tapTheLinkAndEnter": MessageLookupByLibrary.simpleMessage(
      "Tekan pautan tersebut dan masukkan PIN akaun anda.",
    ),
    "tapToChooseThisAnswer": MessageLookupByLibrary.simpleMessage(
      "Ketik untuk memilih jawapan ini.",
    ),
    "tapToExpandOrCollapse": MessageLookupByLibrary.simpleMessage(
      "Ketik untuk meluaskan atau mengecilkan bahagian ini.",
    ),
    "targetAccountsWithoutLoginAttempt": MessageLookupByLibrary.simpleMessage(
      "Menyasarkan akaun tanpa had percubaan log masuk",
    ),
    "tellSchoolItThatThe": MessageLookupByLibrary.simpleMessage(
      "Maklumkan kepada IT sekolah bahawa laman web tidak tersedia.",
    ),
    "tellTheNetworkOwnerOr": MessageLookupByLibrary.simpleMessage(
      "Maklumkan kepada pemilik atau pentadbir rangkaian",
    ),
    "tellTheServiceOwnerAnd": MessageLookupByLibrary.simpleMessage(
      "Maklumkan kepada pemilik perkhidmatan dan elakkan menekan muat semula berulang kali.",
    ),
    "tellTheServiceProviderOr": MessageLookupByLibrary.simpleMessage(
      "Maklumkan kepada penyedia perkhidmatan atau pentadbir rangkaian",
    ),
    "tellTheShopStaffOr": MessageLookupByLibrary.simpleMessage(
      "Maklumkan kepada kakitangan kedai atau pemilik bangunan tentang pelekat palsu",
    ),
    "tellTheTeamAndKeep": MessageLookupByLibrary.simpleMessage(
      "Maklumkan kepada pasukan dan simpan log yang berkaitan.",
    ),
    "temporaryBansMakeYourWifi": MessageLookupByLibrary.simpleMessage(
      "Sekatan sementara menjadikan muat turun Wi-Fi anda lebih laju",
    ),
    "textScam": MessageLookupByLibrary.simpleMessage("Penipuan Teks"),
    "textbasedScam": MessageLookupByLibrary.simpleMessage(
      "Penipuan Berasaskan Teks",
    ),
    "textbasedScam2": MessageLookupByLibrary.simpleMessage(
      "Penipuan berasaskan teks",
    ),
    "textbasedScamDetected": MessageLookupByLibrary.simpleMessage(
      "Penipuan Berasaskan Teks Dikesan",
    ),
    "theAccountHasASlightly": MessageLookupByLibrary.simpleMessage(
      "Akaun tersebut mempunyai nama pengguna yang sedikit diubah atau sedikit catatan terkini",
    ),
    "theAlertDetectedABurst": MessageLookupByLibrary.simpleMessage(
      "Makluman mengesan ledakan trafik yang boleh melambatkan atau menjatuhkan peranti atau perkhidmatan di luar talian. Ia menyasarkan ketersediaan dan bukannya fail peribadi anda, namun lonjakan luar biasa tetap wajar diperiksa.",
    ),
    "theAlertDetectedActivityLooking": MessageLookupByLibrary.simpleMessage(
      "Makluman mengesan aktiviti yang mencari peranti yang membalas pada rangkaian. Ini boleh membantu seseorang memetakan peranti yang bersambung, jadi anggap ia sebagai amaran awal dan bukannya bukti pencerobohan.",
    ),
    "theAlertDetectedChecksFor": MessageLookupByLibrary.simpleMessage(
      "Makluman mengesan pemeriksaan port rangkaian terbuka, yang boleh mendedahkan perkhidmatan yang berjalan pada peranti. Ini biasanya peninjauan awal yang wajar disemak, walaupun tiada pencerobohan berlaku lagi.",
    ),
    "theAlertDetectedRepeatedAttempts": MessageLookupByLibrary.simpleMessage(
      "Makluman mengesan percubaan berulang untuk meneka kata laluan log masuk. Kata laluan yang lemah atau digunakan semula ialah risiko utama di sini, jadi semak aktiviti akaun anda dan ketatkan keselamatan log masuk.",
    ),
    "theAlertMatchedALink": MessageLookupByLibrary.simpleMessage(
      "Makluman sepadan dengan corak pautan yang dikaitkan dengan pancingan data. Halaman palsu boleh meniru laman dipercayai untuk mencuri kata laluan, butiran kad, atau maklumat peribadi, jadi anggap pautan ini berisiko sehingga disahkan.",
    ),
    "theAlertMatchedAMessage": MessageLookupByLibrary.simpleMessage(
      "Makluman sepadan dengan corak mesej yang dikaitkan dengan penipuan SMS atau sembang. Mesej boleh memalsukan makluman bank atau penghantaran untuk mendesak anda membayar atau berkongsi kod, jadi semak semula sebelum bertindak.",
    ),
    "theAppAsksForSms": MessageLookupByLibrary.simpleMessage(
      "Aplikasi meminta kebenaran SMS atau kebolehcapaian yang tidak diperlukan",
    ),
    "theAttemptsWereLoggedFor": MessageLookupByLibrary.simpleMessage(
      "Percubaan tersebut direkodkan untuk disemak oleh seseorang.",
    ),
    "theDailyChallengeProgressCould": MessageLookupByLibrary.simpleMessage(
      "Kemajuan cabaran harian tidak dapat disimpan.",
    ),
    "theDeviceWasDefinitelyTaken": MessageLookupByLibrary.simpleMessage(
      "Peranti tersebut pasti telah diambil alih.",
    ),
    "theFirewallMayHaveBlocked": MessageLookupByLibrary.simpleMessage(
      "Tembok api mungkin telah menyekat beberapa percubaan.",
    ),
    "theIpAddressThatInitiated": MessageLookupByLibrary.simpleMessage(
      "Alamat IP yang memulakan sambungan.",
    ),
    "theItTeamSaysIt": MessageLookupByLibrary.simpleMessage(
      "Pasukan IT menyatakan ia sedang memeriksa peranti sekolah yang dalam talian semasa tetingkap penyelenggaraan yang diumumkan.",
    ),
    "theLocalIpAddressThat": MessageLookupByLibrary.simpleMessage(
      "Alamat IP tempatan yang menerima sambungan.",
    ),
    "theMessageMentionsSendingMoney": MessageLookupByLibrary.simpleMessage(
      "Mesej ini menyebut tentang menghantar wang atau membuat pemindahan bank.",
    ),
    "thePreviewLinkLooksStrange": MessageLookupByLibrary.simpleMessage(
      "Pratonton pautan kelihatan pelik atau salah eja selepas diimbas",
    ),
    "thePromotionPointsToA": MessageLookupByLibrary.simpleMessage(
      "Promosi ini merujuk kepada portal sekolah yang dikenali dan tidak meminta maklumat peribadi atau mendesak anda.",
    ),
    "theRawFieldsRecordedWith": MessageLookupByLibrary.simpleMessage(
      "Medan mentah yang direkodkan bersama makluman ini.",
    ),
    "theRecordedPathAndConnection": MessageLookupByLibrary.simpleMessage(
      "Laluan yang direkodkan dan butiran sambungan bagi peristiwa ini.",
    ),
    "theSchoolWebsiteIsUnavailable": MessageLookupByLibrary.simpleMessage(
      "Laman web sekolah tidak tersedia semasa gangguan yang dilaporkan.",
    ),
    "theServiceMayBeSlower": MessageLookupByLibrary.simpleMessage(
      "Perkhidmatan mungkin menjadi lebih perlahan daripada biasa.",
    ),
    "theSwipeGameAnswerWas": MessageLookupByLibrary.simpleMessage(
      "Jawapan permainan leret tidak disimpan.",
    ),
    "theTotalNumberOfAlerts": MessageLookupByLibrary.simpleMessage(
      "Jumlah makluman yang dikumpulkan ke dalam serangan ini.",
    ),
    "theTrafficMayKnockThe": MessageLookupByLibrary.simpleMessage(
      "Trafik tersebut mungkin menjatuhkan perkhidmatan di luar talian.",
    ),
    "theUrgentThreatAndUnexpected": MessageLookupByLibrary.simpleMessage(
      "Ancaman mendesak dan pautan log masuk yang tidak dijangka ialah tanda amaran. Halaman palsu mungkin cuba mengumpul kata laluan anda.",
    ),
    "thereWereRepeatedFailedSignin": MessageLookupByLibrary.simpleMessage(
      "Terdapat percubaan log masuk gagal yang berulang yang tidak anda lakukan.",
    ),
    "theyOnlyLoadOnOlder": MessageLookupByLibrary.simpleMessage(
      "Ia hanya dimuatkan pada komputer desktop lama",
    ),
    "theyRefuseToAnswerA": MessageLookupByLibrary.simpleMessage(
      "Mereka enggan menjawab panggilan suara ringkas dan mendesak anda bergegas",
    ),
    "theyUseBrightColorsOn": MessageLookupByLibrary.simpleMessage(
      "Ia menggunakan warna terang pada setiap butang log masuk",
    ),
    "theyUseLookalikeDomainNames": MessageLookupByLibrary.simpleMessage(
      "Ia menggunakan nama domain seakan-akan sama dengan kesilapan ejaan kecil",
    ),
    "thisCheckIsExpectedAnd": MessageLookupByLibrary.simpleMessage(
      "Pemeriksaan ini dijangka berlaku dan datang daripada pasukan IT yang dikenal pasti semasa tetingkap berjadual. Penemuan peranti tidak semestinya berbahaya.",
    ),
    "thisConfirmationMatchesAnExpected": MessageLookupByLibrary.simpleMessage(
      "Pengesahan ini sepadan dengan pendaftaran acara yang dijangka dan tidak meminta sebarang maklumat sensitif secara dalam talian.",
    ),
    "thisExpectedNoticeFromA": MessageLookupByLibrary.simpleMessage(
      "Notis yang dijangka daripada guru yang dikenali ini memberikan butiran acara yang jelas dan tidak mendesak anda menekan pautan atau berkongsi maklumat peribadi.",
    ),
    "thisIsACasualMessage": MessageLookupByLibrary.simpleMessage(
      "Ini ialah mesej santai daripada rakan tentang rancangan biasa dan tidak meminta wang, kod, atau pautan.",
    ),
    "thisIsANormalInapp": MessageLookupByLibrary.simpleMessage(
      "Ini ialah tip ciri biasa dalam aplikasi yang merujuk kepada tetapan menu anda sendiri tanpa muat turun luaran atau ancaman mendesak.",
    ),
    "thisIsANormalMessage": MessageLookupByLibrary.simpleMessage(
      "Ini ialah mesej biasa daripada rakan sekelas tentang tugasan kumpulan yang sedang berjalan tanpa lampiran mencurigakan, desakan, atau permintaan log masuk.",
    ),
    "thisIsANormalReminder": MessageLookupByLibrary.simpleMessage(
      "Ini ialah peringatan biasa tanpa ancaman mendesak, permintaan bayaran, atau pautan mencurigakan.",
    ),
    "thisIsAStandardCookie": MessageLookupByLibrary.simpleMessage(
      "Ini ialah notis kuki standard pada laman biasa dan tidak meminta anda memuat turun fail atau memasukkan kata laluan.",
    ),
    "thisIsAnExpectedMessage": MessageLookupByLibrary.simpleMessage(
      "Ini ialah mesej yang dijangka daripada kenalan yang dikenali tanpa permintaan atau pautan yang mencurigakan.",
    ),
    "thisLooksConsistentWithA": MessageLookupByLibrary.simpleMessage(
      "Mesej ini kelihatan konsisten dengan makluman kelas biasa. Jika ada apa-apa ",
    ),
    "thisNormalReminderComesFrom": MessageLookupByLibrary.simpleMessage(
      "Peringatan biasa ini datang daripada alamat rasmi sekolah dan mencadangkan tindakan bersemuka tanpa meminta pautan atau kata laluan.",
    ),
    "thisNoticeDoesNotDemand": MessageLookupByLibrary.simpleMessage(
      "Notis ini tidak menuntut bayaran atau kod peribadi, dan ia mengarahkan anda ke aplikasi yang sudah anda gunakan dan bukannya pautan yang tidak dikenali.",
    ),
    "thisProjectGroupsDetectedActivity": MessageLookupByLibrary.simpleMessage(
      "Projek ini mengumpulkan aktiviti yang dikesan kepada tiga tahap: Tahap 1 merekodkan peninjauan kurang berbahaya seperti imbasan port; Tahap 2 menonjolkan corak seperti penipuan berasaskan teks; Tahap 3 mewakili aktiviti berisiko tinggi seperti banjir trafik, di mana IPS mungkin menyekat trafik. Baca butiran makluman dan status sekatan bersama-sama.",
    ),
    "thisRoutineReminderGivesClear": MessageLookupByLibrary.simpleMessage(
      "Peringatan rutin ini memberikan butiran yang jelas dan tidak meminta anda menekan pautan, membayar, atau berkongsi maklumat peribadi.",
    ),
    "thisScenarioIsSafe": MessageLookupByLibrary.simpleMessage(
      "Senario ini selamat.",
    ),
    "thisScenarioIsSuspicious": MessageLookupByLibrary.simpleMessage(
      "Senario ini mencurigakan.",
    ),
    "thisThreatWasDetectedAnd": MessageLookupByLibrary.simpleMessage(
      "Ancaman ini telah dikesan dan direkodkan.",
    ),
    "threatAnalytics": MessageLookupByLibrary.simpleMessage("Analitik Ancaman"),
    "threatAuthority": MessageLookupByLibrary.simpleMessage("Pakar Ancaman"),
    "threatDetails": MessageLookupByLibrary.simpleMessage("Butiran Ancaman"),
    "threatDetected": MessageLookupByLibrary.simpleMessage("Ancaman dikesan"),
    "threatDetected2": MessageLookupByLibrary.simpleMessage("Ancaman Dikesan"),
    "threatDistribution": MessageLookupByLibrary.simpleMessage(
      "Taburan Ancaman",
    ),
    "threatHunter": MessageLookupByLibrary.simpleMessage("Pemburu Ancaman"),
    "threatLessons": MessageLookupByLibrary.simpleMessage("PELAJARAN ANCAMAN"),
    "threatLevelElevated": MessageLookupByLibrary.simpleMessage(
      "Tahap ancaman meningkat",
    ),
    "threatLibrary": MessageLookupByLibrary.simpleMessage("Pustaka Ancaman"),
    "threatLibraryProgressCouldNot": MessageLookupByLibrary.simpleMessage(
      "Kemajuan pustaka ancaman tidak dapat disimpan.",
    ),
    "threatTracker": MessageLookupByLibrary.simpleMessage("Penjejak Ancaman"),
    "threatTrainingCard": MessageLookupByLibrary.simpleMessage(
      "Kad Latihan Ancaman",
    ),
    "threatType": MessageLookupByLibrary.simpleMessage("Jenis Ancaman"),
    "threatsBySeverity": MessageLookupByLibrary.simpleMessage(
      "Ancaman mengikut Tahap Keterukan",
    ),
    "throwAwayYourPhoneAnd": MessageLookupByLibrary.simpleMessage(
      "Buang telefon anda dan beli yang baharu",
    ),
    "tiadaDesakanPautanLuarJangka": MessageLookupByLibrary.simpleMessage(
      "Tiada desakan, pautan luar jangka, permintaan wang atau data sensitif",
    ),
    "tiadaSumberAtauTarikhDiberikan": MessageLookupByLibrary.simpleMessage(
      "Tiada sumber atau tarikh diberikan",
    ),
    "tier": MessageLookupByLibrary.simpleMessage("Tahap"),
    "tier1LessDangerousActivity": MessageLookupByLibrary.simpleMessage(
      "Tahap 1: aktiviti kurang berbahaya, seperti imbasan atau peninjauan.",
    ),
    "tier2SuspiciousActivityThat": MessageLookupByLibrary.simpleMessage(
      "Tahap 2: aktiviti mencurigakan yang mungkin melibatkan penipuan atau kejuruteraan sosial.",
    ),
    "tier3HighriskAttackActivity": MessageLookupByLibrary.simpleMessage(
      "Tahap 3: aktiviti serangan berisiko tinggi yang mungkin memerlukan tindakan segera.",
    ),
    "tierAssignmentIsAProject": MessageLookupByLibrary.simpleMessage(
      "Penetapan tahap ialah panduan pembelajaran projek; ikuti tahap yang ditunjukkan oleh makluman sebenar.",
    ),
    "tierLabel": m31,
    "toBlockYourKeyboardFrom": MessageLookupByLibrary.simpleMessage(
      "Untuk menyekat papan kekunci anda daripada menaip",
    ),
    "toChangeYourDesktopWallpaper": MessageLookupByLibrary.simpleMessage(
      "Untuk menukar kertas dinding desktop anda",
    ),
    "toChangeYourScreenWallpaper": MessageLookupByLibrary.simpleMessage(
      "Untuk menukar kertas dinding skrin anda tanpa bertanya",
    ),
    "toCheckTheAppName": MessageLookupByLibrary.simpleMessage(
      "Untuk menyemak nama dan versi aplikasi",
    ),
    "toFindOpenServicesAnd": MessageLookupByLibrary.simpleMessage(
      "Untuk mencari perkhidmatan terbuka dan kelemahan",
    ),
    "toHelpYouSaveMobile": MessageLookupByLibrary.simpleMessage(
      "Untuk membantu anda menjimatkan data mudah alih semasa membalas",
    ),
    "toMakeYouPanicAnd": MessageLookupByLibrary.simpleMessage(
      "Untuk membuat anda panik dan menekan tanpa berfikir",
    ),
    "toOverloadASystemSo": MessageLookupByLibrary.simpleMessage(
      "Untuk membebankan sistem supaya pengguna sebenar tidak dapat mengaksesnya",
    ),
    "toQuietlyCopyYourPrivate": MessageLookupByLibrary.simpleMessage(
      "Untuk menyalin sejarah sembang peribadi anda secara senyap",
    ),
    "toReachNextRank": MessageLookupByLibrary.simpleMessage(
      "Untuk ke pangkat seterusnya:",
    ),
    "toShowTheirCustomerService": MessageLookupByLibrary.simpleMessage(
      "Untuk menunjukkan khidmat pelanggan mereka pantas",
    ),
    "toSpeedUpYourWifi": MessageLookupByLibrary.simpleMessage(
      "Untuk mempercepatkan sambungan Wi-Fi anda",
    ),
    "toStealAllYourPhotos": MessageLookupByLibrary.simpleMessage(
      "Untuk mencuri semua foto anda serta-merta",
    ),
    "toYou": MessageLookupByLibrary.simpleMessage("Kepada: Anda"),
    "top": MessageLookupByLibrary.simpleMessage("TERATAS"),
    "totalAlerts": m32,
    "totalEvents": m33,
    "totalHitCount": MessageLookupByLibrary.simpleMessage("JUMLAH BACAAN"),
    "totalScore": MessageLookupByLibrary.simpleMessage("Jumlah Skor:"),
    "trafficFromThisSourceIp": MessageLookupByLibrary.simpleMessage(
      "Trafik daripada alamat IP sumber ini disekat.",
    ),
    "trafficFromThisSourceIp2": MessageLookupByLibrary.simpleMessage(
      "Trafik daripada alamat IP sumber ini tidak disekat.",
    ),
    "transferTheMoneyFirstAnd": MessageLookupByLibrary.simpleMessage(
      "Pindahkan wang dahulu dan tanya kemudian",
    ),
    "treatTheClaimAsUnverified": MessageLookupByLibrary.simpleMessage(
      "Anggap dakwaan itu belum disahkan, bukan terus benar atau palsu. ",
    ),
    "trickingAUserIntoSharing": MessageLookupByLibrary.simpleMessage(
      "Menperdaya pengguna untuk berkongsi kod OTP mereka",
    ),
    "trustTracker": MessageLookupByLibrary.simpleMessage(
      "Penjejak Kepercayaan",
    ),
    "trustworthyItems": MessageLookupByLibrary.simpleMessage(
      "Perkara boleh dipercayai",
    ),
    "tryAgain": MessageLookupByLibrary.simpleMessage("Cuba lagi"),
    "tryAgainLaterWhenThe": MessageLookupByLibrary.simpleMessage(
      "Cuba lagi kemudian apabila perkhidmatan tersedia.",
    ),
    "tryThis": m34,
    "tryToBlockOrDisrupt": MessageLookupByLibrary.simpleMessage(
      "Cuba menyekat atau mengganggu imbasan rangkaian sekolah.",
    ),
    "tryToLogInTo": MessageLookupByLibrary.simpleMessage(
      "Cuba log masuk ke peranti yang tidak dikenali tersebut.",
    ),
    "tryingThousandsOfPasswordCombinations":
        MessageLookupByLibrary.simpleMessage(
          "Mencuba ribuan kombinasi kata laluan secara automatik",
        ),
    "turnOffAutoconnectForOpen": MessageLookupByLibrary.simpleMessage(
      "Matikan sambungan automatik untuk rangkaian Wi-Fi terbuka",
    ),
    "turnOffDeviceDiscoveryOn": MessageLookupByLibrary.simpleMessage(
      "Matikan penemuan peranti pada Wi-Fi awam",
    ),
    "turnOffFileAndDevice": MessageLookupByLibrary.simpleMessage(
      "Matikan perkongsian fail dan peranti yang tidak anda perlukan",
    ),
    "turnOffFileSharingAnd": MessageLookupByLibrary.simpleMessage(
      "Mematikan perkongsian fail dan penemuan rangkaian",
    ),
    "turnOffFileSharingAnd2": MessageLookupByLibrary.simpleMessage(
      "Matikan perkongsian fail dan penemuan rangkaian.",
    ),
    "turnOffLiveLocationSharing": MessageLookupByLibrary.simpleMessage(
      "Matikan perkongsian lokasi langsung pada catatan awam",
    ),
    "turnOffServicesYouDo": MessageLookupByLibrary.simpleMessage(
      "Matikan perkhidmatan yang tidak anda gunakan",
    ),
    "turnOffSharingOnPublic": MessageLookupByLibrary.simpleMessage(
      "Matikan perkongsian pada Wi-Fi awam",
    ),
    "turnOffUnnecessaryBackgroundServices":
        MessageLookupByLibrary.simpleMessage(
          "Matikan perkhidmatan latar belakang yang tidak perlu",
        ),
    "turnOffUpnpOnYour": MessageLookupByLibrary.simpleMessage(
      "Matikan UPnP pada penghala rumah anda jika tidak memerlukannya",
    ),
    "turnOffYourPhoneUntil": MessageLookupByLibrary.simpleMessage(
      "Matikan telefon anda sehingga keesokan pagi",
    ),
    "turnOffYourScreenLock": MessageLookupByLibrary.simpleMessage(
      "Mematikan kunci skrin anda untuk akses lebih pantas",
    ),
    "turnOnAirplaneModeOr": MessageLookupByLibrary.simpleMessage(
      "Aktifkan Mod Pesawat atau putuskan Wi-Fi dan data mudah alih",
    ),
    "turnOnAutomaticUpdatesFor": MessageLookupByLibrary.simpleMessage(
      "Aktifkan kemas kini automatik untuk aplikasi dan OS anda",
    ),
    "turnOnMultifactorAuthentication": MessageLookupByLibrary.simpleMessage(
      "Aktifkan pengesahan berbilang faktor",
    ),
    "turnOnMultifactorAuthenticationOn": MessageLookupByLibrary.simpleMessage(
      "Aktifkan pengesahan berbilang faktor pada akaun tersebut",
    ),
    "turnOnMultifactorAuthenticationOn2": MessageLookupByLibrary.simpleMessage(
      "Aktifkan pengesahan berbilang faktor pada semua aplikasi sosial dan sembang",
    ),
    "turnOnMultifactorAuthenticationRight":
        MessageLookupByLibrary.simpleMessage(
          "Aktifkan pengesahan berbilang faktor dengan segera",
        ),
    "turnOnMultifactorSigninAnd": MessageLookupByLibrary.simpleMessage(
      "Aktifkan log masuk berbilang faktor dan jangan kongsi kod log masuk",
    ),
    "turnOnYourDeviceFirewall": MessageLookupByLibrary.simpleMessage(
      "Aktifkan tembok api peranti anda",
    ),
    "turningOnMultifactorAuthenticationEver":
        MessageLookupByLibrary.simpleMessage(
          "Mengaktifkan Pengesahan Berbilang Faktor di mana-mana",
        ),
    "twoWifiNetworksWithNearly": MessageLookupByLibrary.simpleMessage(
      "Dua rangkaian Wi-Fi dengan nama yang hampir sama",
    ),
    "typeMessage": MessageLookupByLibrary.simpleMessage("Taip Mesej..."),
    "unableToAnalyzeText": MessageLookupByLibrary.simpleMessage(
      "Tidak dapat menganalisis teks ini. Sila cuba lagi.",
    ),
    "unableToLoadAlertCount": MessageLookupByLibrary.simpleMessage(
      "Tidak dapat memuatkan kiraan makluman",
    ),
    "unableToLoadAnalytics": m35,
    "unableToLoadBadgeProgress": MessageLookupByLibrary.simpleMessage(
      "Tidak dapat memuatkan kemajuan lencana",
    ),
    "unableToLoadSwipeAnalytics": m36,
    "unableToLoadSwipeSafety": MessageLookupByLibrary.simpleMessage(
      "Tidak dapat memuatkan kemajuan Keselamatan Leret",
    ),
    "unableToReadTextFromClipboard": MessageLookupByLibrary.simpleMessage(
      "Tidak dapat membaca teks daripada papan keratan.",
    ),
    "unableToRefreshAnalytics": m37,
    "unblockAnIpAddressFor": MessageLookupByLibrary.simpleMessage(
      "Nyahsekat alamat IP buat kali pertama.",
    ),
    "unblockSourceIp": MessageLookupByLibrary.simpleMessage(
      "NYAHSEKAT IP SUMBER",
    ),
    "unblocked": MessageLookupByLibrary.simpleMessage("Tidak disekat"),
    "understandSnortAlerts": MessageLookupByLibrary.simpleMessage(
      "Fahami makluman Snort",
    ),
    "unexpectedLinkAskingYouTo": MessageLookupByLibrary.simpleMessage(
      "Pautan tidak dijangka yang meminta anda bertindak",
    ),
    "unexpectedLoginPromptsOnCaptive": MessageLookupByLibrary.simpleMessage(
      "Gesaan log masuk tidak dijangka pada halaman portal tawanan",
    ),
    "unexpectedLoginsOnAnOld": MessageLookupByLibrary.simpleMessage(
      "Log masuk tidak dijangka pada akaun lama yang jarang anda buka",
    ),
    "unexpectedNetworkActivity": MessageLookupByLibrary.simpleMessage(
      "Aktiviti Rangkaian Tidak Dijangka",
    ),
    "unexpectedPortChecksCanBe": MessageLookupByLibrary.simpleMessage(
      "Pemeriksaan port yang tidak dijangka boleh menjadi peninjauan: ia mencari perkhidmatan yang mungkin terdedah. Imbasan tidak membuktikan peranti tersebut berjaya masuk.",
    ),
    "unexpectedPrizesAndACountdown": MessageLookupByLibrary.simpleMessage(
      "Hadiah tidak dijangka dan pemasa undur ialah taktik desakan. Jangan buka pautan tersebut.",
    ),
    "unexpectedPrizesThatAskFor": MessageLookupByLibrary.simpleMessage(
      "Hadiah tidak dijangka yang meminta wang atau butiran peribadi ialah tanda amaran. Semak dalam aplikasi rasmi.",
    ),
    "unfamiliarDevicesAppearOnYour": MessageLookupByLibrary.simpleMessage(
      "Peranti tidak dikenali muncul pada senarai penghala anda",
    ),
    "uninstallOldSoftwareYouNo": MessageLookupByLibrary.simpleMessage(
      "Nyahpasang perisian lama yang tidak lagi anda gunakan",
    ),
    "uninstallSuspiciousAppsAndRemove": MessageLookupByLibrary.simpleMessage(
      "Nyahpasang aplikasi yang mencurigakan dan buang sambungan pelayar yang tidak dikenali",
    ),
    "uninstallTheSuspiciousAppImmediately":
        MessageLookupByLibrary.simpleMessage(
          "Nyahpasang aplikasi yang mencurigakan serta-merta daripada Tetapan",
        ),
    "uniquePasswordsStopOneExposed": MessageLookupByLibrary.simpleMessage(
      "Kata laluan yang unik menghalang satu akaun yang terdedah daripada membahayakan akaun anda yang lain.",
    ),
    "universalPlugAndPlayLets": MessageLookupByLibrary.simpleMessage(
      "Universal Plug and Play membolehkan aplikasi membuka port penghala secara automatik, yang secara tidak sengaja boleh mendedahkan peranti rumah kepada pihak luar.",
    ),
    "unknownAppsOrBackgroundProcesses": MessageLookupByLibrary.simpleMessage(
      "Aplikasi tidak dikenali atau proses latar belakang yang tidak pernah anda pasang",
    ),
    "unknownDeviceNetworkActivity": MessageLookupByLibrary.simpleMessage(
      "Peranti tidak dikenali · Aktiviti rangkaian",
    ),
    "unknownNumber": MessageLookupByLibrary.simpleMessage(
      "Nombor tidak diketahui",
    ),
    "unknownNumber2": MessageLookupByLibrary.simpleMessage(
      "Nombor Tidak Diketahui",
    ),
    "unknownSource": MessageLookupByLibrary.simpleMessage(
      "Sumber tidak diketahui",
    ),
    "unknownThreat": MessageLookupByLibrary.simpleMessage(
      "Ancaman tidak diketahui",
    ),
    "unknownTime": MessageLookupByLibrary.simpleMessage("Masa tidak diketahui"),
    "unplugYourWifiRouterFor": MessageLookupByLibrary.simpleMessage(
      "Cabut penghala Wi-Fi anda selama seminggu penuh",
    ),
    "unrequestedPrizesThatCollectPersonal": MessageLookupByLibrary.simpleMessage(
      "Hadiah yang tidak diminta dan mengumpul butiran peribadi adalah mencurigakan. Jangan masukkan alamat anda.",
    ),
    "unsolicitedLoginAlertsMeanSomeone": MessageLookupByLibrary.simpleMessage(
      "Makluman log masuk yang tidak diminta bermaksud seseorang sudah mempunyai kata laluan anda dan sedang cuba melepasi faktor kedua anda.",
    ),
    "unusualPaymentDetectedSignIn": MessageLookupByLibrary.simpleMessage(
      "Pembayaran luar biasa dikesan. Log masuk di sini untuk membatalkannya.",
    ),
    "unusualProbesRightAfterA": MessageLookupByLibrary.simpleMessage(
      "Imbasan luar biasa sejurus selepas makluman imbasan port",
    ),
    "unusuallyHighIncomingTrafficAlerts": MessageLookupByLibrary.simpleMessage(
      "Makluman trafik masuk yang luar biasa tinggi pada masa yang sama",
    ),
    "unusuallyHighPayAndPressure": MessageLookupByLibrary.simpleMessage(
      "Gaji luar biasa tinggi dan desakan untuk bertindak segera",
    ),
    "updateAffectedAppsAndOperating": MessageLookupByLibrary.simpleMessage(
      "Kemas kini aplikasi dan sistem pengendalian yang terjejas",
    ),
    "updateAnyOutdatedSoftwareFlagged": MessageLookupByLibrary.simpleMessage(
      "Kemas kini mana-mana perisian lapuk yang ditandakan dalam makluman",
    ),
    "updatePasswordsThatUsePet": MessageLookupByLibrary.simpleMessage(
      "Kemas kini kata laluan yang menggunakan nama haiwan peliharaan atau tahun kelahiran",
    ),
    "updatesFixSecurityHolesThat": MessageLookupByLibrary.simpleMessage(
      "Kemas kini membaiki lubang keselamatan yang dieksploitasi oleh penggodam",
    ),
    "updatesGiveYouUnlimitedFree": MessageLookupByLibrary.simpleMessage(
      "Kemas kini memberi anda data mudah alih percuma tanpa had",
    ),
    "updatesMakeYourPhoneScreen": MessageLookupByLibrary.simpleMessage(
      "Kemas kini menjadikan skrin telefon anda lebih terang di luar",
    ),
    "urgencyPushesYouToAct": MessageLookupByLibrary.simpleMessage(
      "Desakan mendorong anda bertindak mengikut emosi sebelum anda menyedari kesilapan ejaan atau nombor penghantar palsu.",
    ),
    "urgentThreatAndAnUnfamiliar": MessageLookupByLibrary.simpleMessage(
      "Ancaman segera dan pautan yang tidak dikenali",
    ),
    "urgentThreatDesignedToRush": MessageLookupByLibrary.simpleMessage(
      "Ancaman mendesak yang direka untuk membuat anda tergesa-gesa",
    ),
    "urgentThreatsSurpriseFeesOr": MessageLookupByLibrary.simpleMessage(
      "Ancaman mendesak, caj mengejut, atau tuntutan hadiah percuma",
    ),
    "useACopycatSiteAsking": MessageLookupByLibrary.simpleMessage(
      "Gunakan laman tiruan yang meminta kata laluan anda.",
    ),
    "useADifferentPasswordFor": MessageLookupByLibrary.simpleMessage(
      "Gunakan kata laluan yang berbeza untuk setiap akaun.",
    ),
    "useAFirewallToBlock": MessageLookupByLibrary.simpleMessage(
      "Gunakan tembok api untuk menyekat imbasan yang tidak diingini",
    ),
    "useALongUniquePassword": MessageLookupByLibrary.simpleMessage(
      "Gunakan kata laluan yang panjang dan unik",
    ),
    "useANewUniquePassword": MessageLookupByLibrary.simpleMessage(
      "Gunakan kata laluan baharu yang unik dan semak aktiviti akaun anda selepas percubaan log masuk yang tidak dijangka.",
    ),
    "useAPasswordManagerTo": MessageLookupByLibrary.simpleMessage(
      "Gunakan pengurus kata laluan untuk menjana kata laluan rawak",
    ),
    "useAStrongWifiPassword": MessageLookupByLibrary.simpleMessage(
      "Gunakan kata laluan Wi-Fi yang kukuh",
    ),
    "useATrustedVpnWhen": MessageLookupByLibrary.simpleMessage(
      "Gunakan VPN yang dipercayai apabila bekerja menggunakan Wi-Fi awam",
    ),
    "useAUniquePasswordEnable": MessageLookupByLibrary.simpleMessage(
      "Gunakan kata laluan yang unik, aktifkan MFA, dan semak log masuk terkini.",
    ),
    "useAnApprovedAlternativeAnd": MessageLookupByLibrary.simpleMessage(
      "Gunakan alternatif yang diluluskan dan semak kemas kini.",
    ),
    "useBankOfficialAppOrCardNumber": MessageLookupByLibrary.simpleMessage(
      "Gunakan aplikasi rasmi bank anda atau nombor pada kad untuk menyemak makluman pembayaran yang tidak dijangka.",
    ),
    "useBotsToTestThose": MessageLookupByLibrary.simpleMessage(
      "Menggunakan bot untuk menguji pasangan e-mel dan kata laluan yang sama di mana-mana",
    ),
    "useDhlOfficialAppTracking": MessageLookupByLibrary.simpleMessage(
      "Gunakan butiran penjejakan dalam aplikasi rasmi DHL.",
    ),
    "useLongPassphrasesInsteadOf": MessageLookupByLibrary.simpleMessage(
      "Gunakan frasa laluan yang panjang berbanding perkataan pendek yang biasa",
    ),
    "useManyInfectedDevicesAt": MessageLookupByLibrary.simpleMessage(
      "Menggunakan banyak peranti yang dijangkiti serentak dalam banjir DDoS",
    ),
    "useMobileDataForBanking": MessageLookupByLibrary.simpleMessage(
      "Gunakan data mudah alih untuk perbankan, membeli-belah, dan log masuk sensitif",
    ),
    "useOfYourDeviceTo": MessageLookupByLibrary.simpleMessage(
      "Penggunaan peranti anda untuk menyerang pihak lain atau melombong kripto",
    ),
    "useOfficialMerchantAppsFor": MessageLookupByLibrary.simpleMessage(
      "Gunakan aplikasi pedagang rasmi untuk pembayaran apabila boleh",
    ),
    "useOfficialUpdatesAndDo": MessageLookupByLibrary.simpleMessage(
      "Gunakan kemas kini rasmi dan jangan hantar trafik tambahan semasa gangguan perkhidmatan.",
    ),
    "useStrongKeysOrMfa": MessageLookupByLibrary.simpleMessage(
      "Gunakan kunci yang kukuh atau MFA dan tutup jika tidak digunakan",
    ),
    "useThatListToPlan": MessageLookupByLibrary.simpleMessage(
      "Gunakan senarai itu untuk merancang serangan yang lebih mendalam",
    ),
    "useTheApprovedIncidentPlan": MessageLookupByLibrary.simpleMessage(
      "Gunakan pelan insiden yang diluluskan dan simpan log supaya peristiwa dapat disemak.",
    ),
    "useTheLinkAndEnter": MessageLookupByLibrary.simpleMessage(
      "Gunakan pautan tersebut dan masukkan kata laluan Google anda.",
    ),
    "useTheOfficialAppOr": MessageLookupByLibrary.simpleMessage(
      "Gunakan aplikasi rasmi atau penanda halaman tersimpan",
    ),
    "useThosePersonalDetailsIn": MessageLookupByLibrary.simpleMessage(
      "Menggunakan butiran peribadi tersebut dalam mesej penipuan yang disasarkan",
    ),
    "useTrafficFilteringOrDdos": MessageLookupByLibrary.simpleMessage(
      "Gunakan penapisan trafik atau perlindungan DDoS untuk pelayan yang dihoskan",
    ),
    "useTrustedAlternativesAndAvoid": MessageLookupByLibrary.simpleMessage(
      "Gunakan alternatif yang dipercayai dan elakkan laman tidak rasmi semasa gangguan.",
    ),
    "useYourRouterControlsOr": MessageLookupByLibrary.simpleMessage(
      "Gunakan kawalan penghala anda atau tanya pentadbirnya dan bukannya mengakses peranti yang tidak dikenali.",
    ),
    "usingALongUniquePassword": MessageLookupByLibrary.simpleMessage(
      "Menggunakan kata laluan yang panjang dan unik dengan MFA diaktifkan",
    ),
    "usingTheSameShortPassword": MessageLookupByLibrary.simpleMessage(
      "Menggunakan kata laluan pendek yang sama untuk menaip lebih pantas",
    ),
    "usingYourBirthdaySoYou": MessageLookupByLibrary.simpleMessage(
      "Menggunakan tarikh lahir anda supaya anda tidak lupa",
    ),
    "verifyTheRequestThroughThe": MessageLookupByLibrary.simpleMessage(
      "Sahkan permintaan melalui aplikasi rasmi, laman web, atau kenalan yang sudah anda percayai.",
    ),
    "verifyWhenAFriendAsks": MessageLookupByLibrary.simpleMessage(
      "Sahkan apabila rakan meminta wang atau kod",
    ),
    "verifyWhoSentItBefore": MessageLookupByLibrary.simpleMessage(
      "Sahkan siapa yang menghantarnya sebelum menekan atau memuat turun",
    ),
    "viewAllRanksAndTheir": MessageLookupByLibrary.simpleMessage(
      "Lihat semua pangkat dan julat skornya.",
    ),
    "viewLogs": MessageLookupByLibrary.simpleMessage("Lihat log"),
    "visitTheAccountDirectlyAnd": MessageLookupByLibrary.simpleMessage(
      "Lawati akaun secara langsung dan gunakan tetapan keselamatannya dan bukannya pautan dalam e-mel yang tidak dijangka.",
    ),
    "vlcMediaPlayer": MessageLookupByLibrary.simpleMessage("VLC Media Player"),
    "votesOrLoginsOnA": MessageLookupByLibrary.simpleMessage(
      "Undian atau log masuk pada pautan pertandingan palsu",
    ),
    "waitAWhileThenTry": MessageLookupByLibrary.simpleMessage(
      "Tunggu seketika, kemudian cuba laman tersebut lagi.",
    ),
    "waitAndAskSomeoneTo": MessageLookupByLibrary.simpleMessage(
      "Tunggu dan minta seseorang menyemak amaran tersebut.",
    ),
    "waitAndSeeIfAnother": MessageLookupByLibrary.simpleMessage(
      "Tunggu dan lihat sama ada notis log masuk lain tiba.",
    ),
    "waitForProviderUpdatesInstead": MessageLookupByLibrary.simpleMessage(
      "Tunggu kemas kini daripada penyedia daripada terus menekan muat semula",
    ),
    "waitForSchoolUpdateBeforeRetry": MessageLookupByLibrary.simpleMessage(
      "Tunggu kemas kini sekolah sebelum mencuba lagi.",
    ),
    "waitUntilTomorrowToCheck": MessageLookupByLibrary.simpleMessage(
      "Tunggu sehingga esok untuk menyemak baki anda",
    ),
    "walletRewards": MessageLookupByLibrary.simpleMessage("Ganjaran E-Dompet"),
    "weNoticedANewLogin": MessageLookupByLibrary.simpleMessage(
      "Kami mengesan log masuk baharu. Log masuk di sini untuk mengamankan akaun anda.",
    ),
    "weUseEssentialCookiesTo": MessageLookupByLibrary.simpleMessage(
      "Kami menggunakan kuki penting untuk memastikan laman ini berjalan lancar. Urus pilihan kuki anda atau terima di bawah.",
    ),
    "websiteSupport": MessageLookupByLibrary.simpleMessage(
      "Sokongan Laman Web",
    ),
    "websitesLoadingOverHttpInstead": MessageLookupByLibrary.simpleMessage(
      "Laman web memuatkan melalui HTTP dan bukannya HTTPS",
    ),
    "wednesdayShort": MessageLookupByLibrary.simpleMessage("Rab"),
    "weekdayVsWeekend": MessageLookupByLibrary.simpleMessage(
      "Hari Biasa vs Hujung Minggu",
    ),
    "weekdays": MessageLookupByLibrary.simpleMessage("Hari Biasa"),
    "weekends": MessageLookupByLibrary.simpleMessage("Hujung Minggu"),
    "whatCanYouConcludeFrom": MessageLookupByLibrary.simpleMessage(
      "Apakah yang boleh anda simpulkan daripada makluman tersebut?",
    ),
    "whatDoTheyDo": MessageLookupByLibrary.simpleMessage(
      "Apa yang mereka lakukan?",
    ),
    "whatDoTheyWant": MessageLookupByLibrary.simpleMessage(
      "Apa yang mereka mahukan?",
    ),
    "whatDoesItMeanIf": MessageLookupByLibrary.simpleMessage(
      "Apakah maksudnya jika sesuatu port pada komputer anda dipaparkan sebagai Terbuka?",
    ),
    "whatDoesTheWordSmishing": MessageLookupByLibrary.simpleMessage(
      "Apakah maksud perkataan Smishing dalam keselamatan siber?",
    ),
    "whatDoesThisActivityMainly": MessageLookupByLibrary.simpleMessage(
      "Apakah yang paling utama didedahkan oleh aktiviti ini?",
    ),
    "whatDoesThisActivitySuggest": MessageLookupByLibrary.simpleMessage(
      "Apakah yang dicadangkan oleh aktiviti ini?",
    ),
    "whatHappened": MessageLookupByLibrary.simpleMessage("Apa yang berlaku?"),
    "whatHappensDuringADevice": MessageLookupByLibrary.simpleMessage(
      "Apakah yang berlaku semasa imbasan peranti pada rangkaian Wi-Fi tempatan?",
    ),
    "whatIsABruteforcePassword": MessageLookupByLibrary.simpleMessage(
      "Apakah serangan kata laluan kekerasan kasar (brute-force)?",
    ),
    "whatIsASafeNext": MessageLookupByLibrary.simpleMessage(
      "Apakah langkah seterusnya yang selamat?",
    ),
    "whatIsASafeResponse": MessageLookupByLibrary.simpleMessage(
      "Apakah tindak balas yang selamat?",
    ),
    "whatIsASensibleNext": MessageLookupByLibrary.simpleMessage(
      "Apakah langkah seterusnya yang wajar?",
    ),
    "whatIsTheBestDefense": MessageLookupByLibrary.simpleMessage(
      "Apakah pertahanan terbaik terhadap serangan tekaan kata laluan automatik?",
    ),
    "whatIsTheBestFirst": MessageLookupByLibrary.simpleMessage(
      "Apakah langkah pertama terbaik apabila aplikasi makluman anda mengesan imbasan port?",
    ),
    "whatIsTheBestFirst2": MessageLookupByLibrary.simpleMessage(
      "Apakah langkah pertama terbaik apabila aplikasi anda menandakan makluman rangkaian yang luar biasa?",
    ),
    "whatIsTheMainGoal": MessageLookupByLibrary.simpleMessage(
      "Apakah matlamat utama penyerang menjalankan imbasan port pada peranti anda?",
    ),
    "whatIsTheMainGoal2": MessageLookupByLibrary.simpleMessage(
      "Apakah matlamat utama serangan Penafian Perkhidmatan (DoS)?",
    ),
    "whatIsTheSafestChoice": MessageLookupByLibrary.simpleMessage(
      "Apakah pilihan paling selamat?",
    ),
    "whatIsTheSafestNext": MessageLookupByLibrary.simpleMessage(
      "Apakah langkah seterusnya yang paling selamat?",
    ),
    "whatIsTheSafestResponse": MessageLookupByLibrary.simpleMessage(
      "Apakah respons yang paling selamat?",
    ),
    "whatIsTheSafestRule": MessageLookupByLibrary.simpleMessage(
      "Apakah peraturan paling selamat apabila seseorang menghantar fail atau pautan yang tidak dijangka?",
    ),
    "whatIsTheSafestSetting": MessageLookupByLibrary.simpleMessage(
      "Apakah tetapan paling selamat untuk disemak?",
    ),
    "whatIsTheSafestWay": MessageLookupByLibrary.simpleMessage(
      "Apakah cara paling selamat untuk menyemak?",
    ),
    "whatIsTheSmartestWay": MessageLookupByLibrary.simpleMessage(
      "Apakah cara paling bijak untuk kekal selamat apabila menggunakan Wi-Fi kafe atau pusat beli-belah?",
    ),
    "whatIsThis": MessageLookupByLibrary.simpleMessage("Apa ini?"),
    "whatMakesADdosAttack": MessageLookupByLibrary.simpleMessage(
      "Apakah yang menjadikan serangan DDoS lebih sukar disekat berbanding serangan DoS asas?",
    ),
    "whatMightThisAlertMean": MessageLookupByLibrary.simpleMessage(
      "Apakah maksud makluman ini?",
    ),
    "whatShouldAVisitorDo": MessageLookupByLibrary.simpleMessage(
      "Apakah yang patut dilakukan oleh pelawat?",
    ),
    "whatShouldIDo": MessageLookupByLibrary.simpleMessage(
      "Apa yang perlu saya lakukan?",
    ),
    "whatShouldIDoIf": MessageLookupByLibrary.simpleMessage(
      "Apa yang perlu saya lakukan jika ia berlaku?",
    ),
    "whatShouldTheTeamDo": MessageLookupByLibrary.simpleMessage(
      "Apakah yang patut dilakukan oleh pasukan dahulu?",
    ),
    "whatShouldYouAvoidDoing": MessageLookupByLibrary.simpleMessage(
      "Apakah yang patut anda elakkan apabila bersambung ke Wi-Fi awam percuma?",
    ),
    "whatShouldYouCheckFirst": MessageLookupByLibrary.simpleMessage(
      "Apakah yang patut anda semak dahulu?",
    ),
    "whatShouldYouDo": MessageLookupByLibrary.simpleMessage(
      "Apakah yang patut anda lakukan?",
    ),
    "whatShouldYouDoBefore": MessageLookupByLibrary.simpleMessage(
      "Apakah yang patut anda lakukan sebelum log masuk?",
    ),
    "whatShouldYouDoFirst": MessageLookupByLibrary.simpleMessage(
      "Apakah yang patut anda lakukan dahulu?",
    ),
    "whatShouldYouDoNext": MessageLookupByLibrary.simpleMessage(
      "Apakah yang patut anda lakukan seterusnya?",
    ),
    "whatShouldYouDoWhile": MessageLookupByLibrary.simpleMessage(
      "Apakah yang patut anda lakukan semasa ia tidak tersedia?",
    ),
    "whatShouldYouDoWith": MessageLookupByLibrary.simpleMessage(
      "Apakah yang patut anda lakukan terhadap mesej ini?",
    ),
    "whatShouldYouDoWith2": MessageLookupByLibrary.simpleMessage(
      "Apakah yang patut anda lakukan dengan kod tersebut?",
    ),
    "whatWouldYouDo": MessageLookupByLibrary.simpleMessage(
      "Apa yang akan anda lakukan?",
    ),
    "whatWouldYouDoWith": MessageLookupByLibrary.simpleMessage(
      "Apakah tindakan anda terhadap mesej ini?",
    ),
    "whatYouWillLearn": MessageLookupByLibrary.simpleMessage(
      "Apa yang akan anda pelajari",
    ),
    "whenAiAnalysisIsAvailable": MessageLookupByLibrary.simpleMessage(
      "Apabila analisis AI tersedia, elakkan menampal maklumat peribadi atau sensitif.",
    ),
    "whenTheFirstAlertIn": MessageLookupByLibrary.simpleMessage(
      "Masa makluman pertama dalam serangan berulang ini dikesan.",
    ),
    "whenTheMostRecentAlert": MessageLookupByLibrary.simpleMessage(
      "Masa makluman paling terkini dalam serangan berulang ini dikesan.",
    ),
    "whenUnsurePauseVerifyWith": MessageLookupByLibrary.simpleMessage(
      "Apabila tidak pasti, berhenti sejenak, sahkan dengan sumber rasmi atau kenalan yang dikenali.",
    ),
    "whenYourFirewallDropsScan": MessageLookupByLibrary.simpleMessage(
      "Apabila tembok api anda menggugurkan permintaan imbasan secara senyap, pengimbas tidak dapat mengetahui sama ada peranti anda dalam talian.",
    ),
    "whereShouldYouCheckThe": MessageLookupByLibrary.simpleMessage(
      "Di manakah anda patut menyemak penghantaran tersebut?",
    ),
    "whichActionIsSafest": MessageLookupByLibrary.simpleMessage(
      "Tindakan manakah yang paling selamat?",
    ),
    "whichDevicesAreActiveOn": MessageLookupByLibrary.simpleMessage(
      "Peranti yang aktif pada rangkaian tempatan.",
    ),
    "whichHabitKeepsYourPersonal": MessageLookupByLibrary.simpleMessage(
      "Tabiat manakah yang memastikan akaun peribadi anda paling selamat daripada log masuk tanpa kebenaran?",
    ),
    "whichPartOfTheCia": MessageLookupByLibrary.simpleMessage(
      "Bahagian manakah dalam triad keselamatan CIA yang dirosakkan oleh serangan DoS?",
    ),
    "whichRouterChannelHasThe": MessageLookupByLibrary.simpleMessage(
      "Saluran penghala yang mempunyai isyarat paling kuat.",
    ),
    "whichWellknownToolDoSecurity": MessageLookupByLibrary.simpleMessage(
      "Apakah alat terkenal yang digunakan penguji keselamatan untuk memetakan rangkaian dan mengimbas port?",
    ),
    "whyCanLeavingUpnpTurned": MessageLookupByLibrary.simpleMessage(
      "Mengapa membiarkan UPnP aktif pada penghala rumah anda boleh berisiko?",
    ),
    "whyDoAttackersUseBanner": MessageLookupByLibrary.simpleMessage(
      "Mengapa penyerang menggunakan pengambilan sepanduk selepas menemui port terbuka?",
    ),
    "whyDoDefenseSystemsUse": MessageLookupByLibrary.simpleMessage(
      "Mengapa sistem pertahanan menggunakan sekatan IP sementara dan bukannya kekal semasa serangan?",
    ),
    "whyDoScamMessagesAlways": MessageLookupByLibrary.simpleMessage(
      "Mengapa mesej penipuan selalu kedengaran sangat mendesak, seperti perlu bertindak dalam masa 10 minit?",
    ),
    "whyIsInstallingAnApk": MessageLookupByLibrary.simpleMessage(
      "Mengapa memasang fail APK yang dihantar melalui WhatsApp atau Telegram sangat berbahaya?",
    ),
    "whyIsInstallingSystemAnd": MessageLookupByLibrary.simpleMessage(
      "Mengapa memasang kemas kini sistem dan aplikasi serta-merta sangat penting?",
    ),
    "whyIsReusingTheSame": MessageLookupByLibrary.simpleMessage(
      "Mengapa menggunakan semula kata laluan yang sama merentas banyak aplikasi sangat berisiko?",
    ),
    "wipeTheInfectedDeviceAnd": MessageLookupByLibrary.simpleMessage(
      "Padam bersih peranti yang dijangkiti dan pulihkan fail daripada sandaran luar talian yang bersih",
    ),
    "workshopConfirmationMessage": MessageLookupByLibrary.simpleMessage(
      "Hai,\n\nTerima kasih kerana mendaftar Bengkel Teknologi Belia pada hari Sabtu. Tunjukkan kad pelajar anda di kaunter pendaftaran apabila tiba pada pukul 10:00 pagi.\n\nYang benar,\nPenganjur Youth TechFest",
    ),
    "writingYourPasswordInsideYour": MessageLookupByLibrary.simpleMessage(
      "Menulis kata laluan anda di dalam bio sosial anda",
    ),
    "xpEarned": m38,
    "year": MessageLookupByLibrary.simpleMessage("Tahun"),
    "yesBrowsersBlockAllScams": MessageLookupByLibrary.simpleMessage(
      "Ya, pelayar menyekat semua penipuan di laman HTTPS",
    ),
    "yesOnlyVerifiedBusinessesCan": MessageLookupByLibrary.simpleMessage(
      "Ya, hanya perniagaan yang disahkan boleh mendapatkan HTTPS",
    ),
    "youAlreadyTypedYourCard": MessageLookupByLibrary.simpleMessage(
      "Anda sudah menaip butiran kad anda ke dalam pautan penghantaran palsu. Apakah langkah pertama anda?",
    ),
    "youAreStartingToRecognize": MessageLookupByLibrary.simpleMessage(
      "Anda mula mengenali ancaman dalam talian yang biasa. ",
    ),
    "youCanReceiveAlertNotifications": MessageLookupByLibrary.simpleMessage(
      "Anda boleh menerima pemberitahuan makluman.",
    ),
    "youCanSpotFamiliarWarning": MessageLookupByLibrary.simpleMessage(
      "Anda dapat mengesan tanda amaran yang biasa dan sedang belajar ",
    ),
    "youConnectToFreeCafe": MessageLookupByLibrary.simpleMessage(
      "Anda bersambung ke Wi-Fi kafe percuma dan perasan ping peranti tempatan.",
    ),
    "youConsistentlyNoticeSubtleThreats": MessageLookupByLibrary.simpleMessage(
      "Anda secara konsisten menyedari ancaman halus dan membuat ",
    ),
    "youDidIt": MessageLookupByLibrary.simpleMessage("Anda berjaya!"),
    "youGetAnSmsSaying": MessageLookupByLibrary.simpleMessage(
      "Anda menerima SMS yang menyatakan akaun bank anda dikunci dengan pautan untuk membaikinya. Apakah yang patut anda lakukan?",
    ),
    "youGetMultipleLoginCode": MessageLookupByLibrary.simpleMessage(
      "Anda menerima beberapa pemberitahuan kod log masuk yang tidak anda minta. Apakah yang patut anda lakukan dahulu?",
    ),
    "youIdentifyManyThreatsAnd": MessageLookupByLibrary.simpleMessage(
      "Anda mengenal pasti banyak ancaman dan menggunakan bukti untuk membuat ",
    ),
    "youReceiveAPasswordReset": MessageLookupByLibrary.simpleMessage(
      "Anda menerima e-mel tetapan semula kata laluan yang tidak anda minta.",
    ),
    "youRecognizeOnlineRisksAnd": MessageLookupByLibrary.simpleMessage(
      "Anda mengenali risiko dalam talian dan memilih ",
    ),
    "youSeeSeveralSigninAttempts": MessageLookupByLibrary.simpleMessage(
      "Anda melihat beberapa percubaan log masuk yang tidak anda lakukan.",
    ),
    "youShowExceptionalThreatAwareness": MessageLookupByLibrary.simpleMessage(
      "Anda menunjukkan kesedaran ancaman yang luar biasa dan secara konsisten ",
    ),
    "youUseTheSamePassword": MessageLookupByLibrary.simpleMessage(
      "Anda menggunakan kata laluan yang sama untuk e-mel, permainan, dan membeli-belah.",
    ),
    "youWonANewPhone": MessageLookupByLibrary.simpleMessage(
      "Anda memenangi telefon baharu. Bayar caj hari ini untuk menuntut hadiah anda.",
    ),
    "yourAnswerIs": MessageLookupByLibrary.simpleMessage("Jawapan anda ialah:"),
    "yourAntivirusSoftwareHasBeen": MessageLookupByLibrary.simpleMessage(
      "Perisian antivirus anda telah dipadamkan",
    ),
    "yourAssignmentFeedbackIsReady": MessageLookupByLibrary.simpleMessage(
      "Maklum balas tugasan anda sudah sedia. Buka aplikasi portal sekolah yang biasa anda gunakan untuk melihatnya.",
    ),
    "yourBankAccountIsLocked": MessageLookupByLibrary.simpleMessage(
      "Akaun bank anda dikunci. Hantar PIN anda di sini untuk memulihkan akses serta-merta.",
    ),
    "yourBorrowedBookIsDue": MessageLookupByLibrary.simpleMessage(
      "Buku yang anda pinjam tamat tempoh pada hari Jumaat. Anda boleh memperbaharuinya secara dalam talian melalui portal pelajar.",
    ),
    "yourBrowserHistoryGetsWiped": MessageLookupByLibrary.simpleMessage(
      "Sejarah pelayar anda dipadamkan sepenuhnya",
    ),
    "yourCurrentRank": MessageLookupByLibrary.simpleMessage(
      "PANGKAT SEMASA ANDA",
    ),
    "yourDeviceIsDisconnectedFrom": MessageLookupByLibrary.simpleMessage(
      "Peranti anda terputus sambungan daripada penghala",
    ),
    "yourDeviceIsInfectedTap": MessageLookupByLibrary.simpleMessage(
      "Peranti anda dijangkiti! Ketik untuk mengimbas dan membuang virus sekarang.",
    ),
    "yourEwalletAccountWillBe": MessageLookupByLibrary.simpleMessage(
      "Akaun e-dompet anda akan dibekukan hari ini. Sahkan di sini.",
    ),
    "yourEwalletOrBankingLogin": MessageLookupByLibrary.simpleMessage(
      "Butiran log masuk e-dompet atau perbankan anda",
    ),
    "yourFilesWillBeDeleted": MessageLookupByLibrary.simpleMessage(
      "Fail anda akan dipadamkan melainkan anda mengesahkan melalui pautan ini.",
    ),
    "yourLearningPath": MessageLookupByLibrary.simpleMessage(
      "Laluan pembelajaran anda",
    ),
    "yourNetworkIsAtElevated": MessageLookupByLibrary.simpleMessage(
      "Rangkaian anda berada pada risiko tinggi.",
    ),
    "yourNetworkIsCurrentlySafe": MessageLookupByLibrary.simpleMessage(
      "Rangkaian anda selamat buat masa ini.",
    ),
    "yourNetworkNeedsAttention": MessageLookupByLibrary.simpleMessage(
      "Rangkaian anda memerlukan perhatian.",
    ),
    "yourNetworkSecurityAtA": MessageLookupByLibrary.simpleMessage(
      "Keselamatan rangkaian anda secara ringkas.",
    ),
    "yourParcelIsWaitingPay": MessageLookupByLibrary.simpleMessage(
      "Bungkusan anda sedang menunggu. Bayar caj penghantaran semula yang kecil menggunakan pautan ini.",
    ),
    "yourPasswordOrOnetimeSignin": MessageLookupByLibrary.simpleMessage(
      "Kata laluan anda atau kod log masuk sekali guna",
    ),
    "yourPercentageSetsYourRank": MessageLookupByLibrary.simpleMessage(
      "Peratusan anda menentukan pangkat dan sub-tahap anda.",
    ),
    "yourPhoneBatteryDrainsTwice": MessageLookupByLibrary.simpleMessage(
      "Bateri telefon anda habis dua kali lebih cepat",
    ),
    "yourPhoneHeatsUpLags": MessageLookupByLibrary.simpleMessage(
      "Telefon anda menjadi panas, lembap, atau kehabisan bateri secara mendadak",
    ),
    "yourPhoneWarnsThatThe": MessageLookupByLibrary.simpleMessage(
      "Telefon anda memberi amaran bahawa sumber aplikasi tidak dipercayai",
    ),
    "yourRank": MessageLookupByLibrary.simpleMessage("PANGKAT ANDA"),
    "yourScreenBrightnessDropsOn": MessageLookupByLibrary.simpleMessage(
      "Kecerahan skrin anda menurun dengan sendiri",
    ),
    "yourSixdigitVerificationCodeTo": MessageLookupByLibrary.simpleMessage(
      "Kod pengesahan enam digit anda untuk merampas akaun anda seterusnya",
    ),
    "yourStoragePaymentFailedUpdate": MessageLookupByLibrary.simpleMessage(
      "Pembayaran storan anda gagal. Kemas kini kad anda menggunakan pautan ini.",
    ),
    "yourTeamNoticesASudden": MessageLookupByLibrary.simpleMessage(
      "Pasukan anda menyedari lonjakan trafik mendadak yang menjejaskan perkhidmatan.",
    ),
    "yourWifiAppReportsA": MessageLookupByLibrary.simpleMessage(
      "Aplikasi Wi-Fi anda melaporkan peranti yang tidak anda kenali.",
    ),
  };
}
