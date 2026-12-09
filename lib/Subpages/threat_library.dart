import 'package:fyp_testing/generated/l10n.dart';
import 'package:flutter/material.dart';

import '../System/app_colors.dart';
import '../System/knowledge_progress.dart';

class ThreatLesson {
  const ThreatLesson({
    required this.id,
    required this.title,
    required this.icon,
    required this.summary,
    required this.whatIsThis,
    required this.whatTheyWant,
    required this.whatTheyDo,
    required this.howToRecognize,
    required this.howToSolve,
    required this.howToAvoid,
  });

  final String id;
  final String title;
  final IconData icon;
  final String summary;
  final String whatIsThis;
  final List<String> whatTheyWant;
  final List<String> whatTheyDo;
  final List<String> howToRecognize;
  final List<String> howToSolve;
  final List<String> howToAvoid;
}

Map<int, List<ThreatLesson>> get threatLessonsByTier => <int, List<ThreatLesson>>{
  1: [
    ThreatLesson(
      id: 'device-scanning',
      title: S.current.deviceScanning,
      icon: Icons.devices_rounded,
      summary: 'Spot devices being discovered on a network',
      whatIsThis:
          'Device scanning looks for active devices on a network. It can be normal admin work, but an unexpected scan may be someone mapping who is connected.',
      whatTheyWant: [
        'Find active phones, laptops, and smart gadgets on the network',
        'Spot devices that share files or info publicly',
        'Pick out easy targets for a follow-up attack',
      ],
      whatTheyDo: [
        'Send quick discovery pings across the local network',
        'Record which devices send a reply',
        'Build a map of every online device',
      ],
      howToRecognize: [
        'Repeated discovery or ping attempts in alerts',
        'Several local device addresses show up at once',
        'Unfamiliar devices appear on your router list',
      ],
      howToSolve: [
        'Tell the network owner or administrator',
        'Review which devices are connected to your Wi-Fi',
        'Turn off file and device sharing you do not need',
        'Change your Wi-Fi password if an unknown device is on it',
      ],
      howToAvoid: [
        'Keep your router and devices updated',
        'Turn on your device firewall',
        'Turn off device discovery on public Wi-Fi',
        'Use a strong Wi-Fi password',
      ],
    ),
    ThreatLesson(
      id: 'port-scanning',
      title: S.current.portScanning,
      icon: Icons.settings_ethernet_rounded,
      summary: 'Check which network services are exposed',
      whatIsThis:
          'Port scanning checks which network doors are open on a device. It can be an authorized admin check, or someone hunting for exposed apps to break into.',
      whatTheyWant: [
        'Find apps and services accepting outside connections',
        'Spot outdated or poorly protected services',
        'Pick the easiest entry point to target next',
      ],
      whatTheyDo: [
        'Send test packets to many network ports',
        'Check which ports reply as open or closed',
        'List every active service found on the device',
        'Use that list to plan a deeper attack',
      ],
      howToRecognize: [
        'One source probes many ports on your device',
        'A burst of connection attempts appears in network logs',
        'An alert records several service checks close together',
      ],
      howToSolve: [
        'Ask a network administrator to review the alert',
        'Close or turn off services you do not use',
        'Update affected apps and operating systems',
        'Check if the scan was an approved security test',
      ],
      howToAvoid: [
        'Disable unused network services',
        'Keep software and devices patched',
        'Use a firewall to block unwanted probes',
        'Avoid exposing admin ports to the public internet',
        'Turn off UPnP on your home router if you do not need it',
      ],
    ),
    ThreatLesson(
      id: 'service-fingerprinting',
      title: S.current.serviceFingerprinting,
      icon: Icons.fingerprint_rounded,
      summary: 'Identify exact software and OS versions',
      whatIsThis:
          'Service fingerprinting goes one step past port scanning by checking the exact app names and version numbers running on your device.',
      whatTheyWant: [
        'Find out your exact operating system and app versions',
        'Match your software against public lists of known bugs',
      ],
      whatTheyDo: [
        'Connect to an open port on your device',
        'Read the welcome banner or default response',
        'Compare clues to identify the exact software version',
        'Search online for unpatched flaws in that version',
      ],
      howToRecognize: [
        'Unusual probes right after a port scan alert',
        'Repeated banner requests from an unknown IP',
        'Connection attempts using odd or malformed packets',
      ],
      howToSolve: [
        'Update any outdated software flagged in alerts',
        'Turn off unnecessary background services',
        'Block the scanning IP on your firewall',
      ],
      howToAvoid: [
        'Turn on automatic updates for your apps and OS',
        'Uninstall old software you no longer use',
        'Keep firewall stealth mode enabled on untrusted Wi-Fi',
      ],
    ),
    ThreatLesson(
      id: 'public-wi-fi-sniffing',
      title: S.current.publicWifiSniffing,
      icon: Icons.wifi_tethering_error_rounded,
      summary: 'Spy on unencrypted traffic over shared Wi-Fi',
      whatIsThis:
          'Public Wi-Fi sniffing happens when someone on the same open cafe, mall, or airport network captures data flying between your device and the router.',
      whatTheyWant: [
        'See which websites and apps you are visiting',
        'Grab passwords or card details sent without encryption',
        'Steal session cookies to hijack active accounts',
      ],
      whatTheyDo: [
        'Join a free or poorly secured public Wi-Fi hotspot',
        'Run a capture tool to listen to nearby wireless traffic',
        'Filter out unencrypted HTTP requests and logins',
        'Save any exposed passwords or account tokens',
      ],
      howToRecognize: [
        'Browser warnings about unsafe or invalid certificates',
        'Websites loading over HTTP instead of HTTPS',
        'Two Wi-Fi networks with nearly identical names',
        'Unexpected login prompts on captive portal pages',
      ],
      howToSolve: [
        'Disconnect from the public Wi-Fi immediately',
        'Switch to your mobile data hotspot instead',
        'Change passwords for any accounts opened on that network',
        'Log out of active sessions from your account settings',
      ],
      howToAvoid: [
        'Use mobile data for banking, shopping, and sensitive logins',
        'Turn off auto-connect for open Wi-Fi networks',
        'Only enter info on websites using HTTPS',
        'Use a trusted VPN when working on public Wi-Fi',
        'Forget public Wi-Fi networks after leaving',
      ],
    ),
    ThreatLesson(
      id: 'oversharing-online',
      title: S.current.oversharingOnline,
      icon: Icons.person_search_rounded,
      summary: 'Gather personal clues from public social posts',
      whatIsThis:
          'Oversharing happens when public posts, bios, and photos reveal personal facts that attackers collect to guess passwords or craft believable scams.',
      whatTheyWant: [
        'Find answers to common password reset questions',
        'Learn your school, workplace, or daily routine',
        'Spot friends and family names to impersonate',
        'Collect details that make scam messages look real',
      ],
      whatTheyDo: [
        'Search your public social media profiles and tagged photos',
        'Note birthdates, pet names, and school or work badges',
        'Use those personal details in targeted scam messages',
      ],
      howToRecognize: [
        'Scam messages that mention your real school, city, or friends',
        'Password reset emails you never requested',
        'Fake accounts copying your profile photo and bio',
      ],
      howToSolve: [
        'Switch your social media accounts to private',
        'Remove sensitive info like birthdays and phone numbers from bios',
        'Update passwords that use pet names or birth years',
        'Report any fake accounts impersonating you',
      ],
      howToAvoid: [
        'Never post photos of ID cards, boarding passes, or parcel labels',
        'Turn off live location sharing on public posts',
        'Review who can see your friends list and tagged photos',
      ],
    ),
  ],
  2: [
    ThreatLesson(
      id: 'phishing-scam-link',
      title: S.current.phishingScamLink,
      icon: Icons.link_rounded,
      summary: 'Follow the clues before you tap a link',
      whatIsThis:
          'A phishing link leads to a fake website pretending to be a trusted company, hoping you will sign in or type private information.',
      whatTheyWant: [
        'Your password or one-time sign-in code',
        'Bank card details or personal info',
        'Access to an account they can take over',
      ],
      whatTheyDo: [
        'Pretend to be a familiar bank, game, or social app',
        'Send a link with an urgent warning or free reward',
        'Show a fake login or payment page that looks real',
        'Steal whatever details you type into the form',
      ],
      howToRecognize: [
        'Look-alike web addresses with tiny spelling changes',
        'Shortened links or unexpected attachments',
        'A page asking for details the real service never requests',
      ],
      howToSolve: [
        'Close the page right away without typing anything',
        'Change your password on the official app if you entered it',
        'Turn on multi-factor authentication on that account',
        'Contact your bank right away if you entered card details',
      ],
      howToAvoid: [
        'Open the official app or use a saved bookmark instead',
        'Check the full web address before logging in',
        'Never enter one-time sign-in codes on a linked page',
        'Pause and double-check unexpected warnings before clicking',
      ],
    ),
    ThreatLesson(
      id: 'text-based-scam',
      title: S.current.textbasedScam,
      icon: Icons.sms_rounded,
      summary: 'Catch the pressure tactics in suspicious texts',
      whatIsThis:
          'A text scam uses SMS or chat apps to fake a delivery notice, bank alert, or prize and pressure you into acting fast.',
      whatTheyWant: [
        'Passwords or SMS verification codes',
        'Small fee payments that capture your card info',
        'A quick reply to mark your number as active',
      ],
      whatTheyDo: [
        'Pretend to be a courier, bank, or government office',
        'Create panic with an account lock, fine, or missed parcel',
        'Push you to tap a link or send a verification code',
        'Keep messaging you so you do not stop to think',
      ],
      howToRecognize: [
        'Urgent threats, surprise fees, or free prize claims',
        'Messages sent from a random personal mobile number',
        'Requests for passwords or six-digit OTP codes',
        'Links that do not match the real company website',
      ],
      howToSolve: [
        'Stop replying and do not tap any links',
        'Change your password in the official app if you shared it',
        'Call your bank to freeze your card if you paid',
        'Block and report the sender inside the messaging app',
      ],
      howToAvoid: [
        'Check delivery or bank updates inside their official apps',
        'Never share passwords or verification codes over chat',
        'Block and delete suspicious texts right away',
      ],
    ),
    ThreatLesson(
      id: 'fake-app-download',
      title: S.current.fakeAppDownload,
      icon: Icons.install_mobile_rounded,
      summary: 'Spot risky app files sent outside app stores',
      whatIsThis:
          'A fake app download tricks you into installing an unverified app file, often an APK sent over chat, that hides spyware inside.',
      whatTheyWant: [
        'Permission to read your incoming SMS and OTP codes',
        'Access to your contacts, photos, and notifications',
        'Control over your device to drain banking or e-wallet apps',
      ],
      whatTheyDo: [
        'Send a fake wedding invite, parcel app, or game mod file',
        'Ask you to allow installs from unknown sources',
        'Run silently in the background after installation',
        'Forward your banking OTP messages straight to scammers',
      ],
      howToRecognize: [
        'Someone sends an APK or installer file in a chat app',
        'Your phone warns that the app source is untrusted',
        'The app asks for SMS or accessibility permissions it does not need',
        'Your phone heats up, lags, or drains battery suddenly',
      ],
      howToSolve: [
        'Turn on Airplane Mode or disconnect Wi-Fi and mobile data',
        'Uninstall the suspicious app immediately from Settings',
        'Call your bank or e-wallet provider from another phone to freeze accounts',
        'Reset your device if the app refuses to uninstall',
      ],
      howToAvoid: [
        'Only download apps from Google Play Store or Apple App Store',
        'Never install APK files sent through WhatsApp or Telegram',
        'Keep Install Unknown Apps turned off in phone settings',
        'Check app permissions before tapping Allow',
      ],
    ),
    ThreatLesson(
      id: 'qr-code-scam',
      title: S.current.qrCodeScam,
      icon: Icons.qr_code_scanner_rounded,
      summary: 'Check where a QR code leads before scanning',
      whatIsThis:
          'A QR code scam hides a phishing or fake payment link inside a QR code sticker, poster, or image so you cannot see the web address first.',
      whatTheyWant: [
        'Your e-wallet or banking login details',
        'Card payments sent to a scammer account',
        'Permission to link your messaging account to their device',
      ],
      whatTheyDo: [
        'Paste fake QR stickers over real parking or payment codes',
        'Send QR codes in emails or chats claiming you won a reward',
        'Direct your browser to a fake login or checkout page',
      ],
      howToRecognize: [
        'A QR sticker pasted unevenly on top of an original sign',
        'The preview link looks strange or misspelled after scanning',
        'A QR code asks you to log in just to view a menu or flyer',
      ],
      howToSolve: [
        'Close the webpage immediately without logging in or paying',
        'Change your password if you entered account details',
        'Tell the shop staff or building owner about fake stickers',
      ],
      howToAvoid: [
        'Preview the URL shown by your camera before tapping to open',
        'Check if a public QR code is a sticker placed over another sign',
        'Avoid scanning QR codes sent in unexpected emails or DMs',
        'Use official merchant apps for payments whenever possible',
      ],
    ),
    ThreatLesson(
      id: 'account-impersonation',
      title: S.current.accountImpersonation,
      icon: Icons.switch_account_rounded,
      summary: 'Verify when a friend asks for money or codes',
      whatIsThis:
          'Account impersonation happens when scammers copy a friend or creator profile, or hijack their real account, to ask you for cash or login codes.',
      whatTheyWant: [
        'Quick money transfers sent out of trust',
        'Your six-digit verification code to hijack your account next',
        'Votes or logins on a fake contest link',
      ],
      whatTheyDo: [
        'Clone a friend profile photo and username or take over their login',
        'Message you with an urgent excuse like a lost wallet or emergency',
        'Ask you to transfer money or forward an SMS code they sent by mistake',
      ],
      howToRecognize: [
        'A friend suddenly asks for money or a verification code over text',
        'The account has a slightly altered username or few recent posts',
        'They refuse to answer a quick voice call and push you to hurry',
      ],
      howToSolve: [
        'Stop messaging the suspicious account immediately',
        'Call your friend on their real phone number to warn them',
        'Report the fake or hacked profile to the social platform',
        'Change your password right away if you shared any login code',
      ],
      howToAvoid: [
        'Always call or voice-verify before sending money to a friend',
        'Never share six-digit verification codes with anyone, even close friends',
        'Turn on multi-factor authentication on all social and chat apps',
      ],
    ),
  ],
  3: [
    ThreatLesson(
      id: 'dos-attack',
      title: S.current.dosAttack,
      icon: Icons.speed_rounded,
      summary: 'Recognize traffic floods that disrupt a service',
      whatIsThis:
          'A denial-of-service (DoS) attack overwhelms a device or online service with fake traffic, making it slow or unavailable for real users.',
      whatTheyWant: [
        'Knock a game server, website, or Wi-Fi network offline',
        'Interrupt normal access for regular users',
        'Cause frustrating lag and delays during peak use',
      ],
      whatTheyDo: [
        'Send a massive burst of fake traffic or requests',
        'Overload the target bandwidth or connection queue',
        'Use many infected devices at once in a DDoS flood',
      ],
      howToRecognize: [
        'Sudden extreme lag or total service outage',
        'Unusually high incoming traffic alerts at the same time',
        'Multiple users report the same service crashing together',
      ],
      howToSolve: [
        'Tell the service provider or network administrator',
        'Save the alert details and note when the slowdown started',
        'Restart your router if a home IP flood is targeting your connection',
        'Wait for provider updates instead of spamming refresh',
      ],
      howToAvoid: [
        'Keep your router firmware and devices updated',
        'Avoid clicking shady links that log your home IP address',
        'Use traffic filtering or DDoS protection for hosted servers',
      ],
    ),
    ThreatLesson(
      id: 'password-guessing-attack',
      title: S.current.passwordGuessingAttack,
      icon: Icons.password_rounded,
      summary: 'Spot repeated attempts to get into an account',
      whatIsThis:
          'A password-guessing attack uses automated tools to try thousands of passwords until one unlocks your account.',
      whatTheyWant: [
        'Full access to your account and private messages',
        'Saved payment cards, game items, or rewards',
        'A way to impersonate you and scam your friends',
      ],
      whatTheyDo: [
        'Run automated scripts to test common passwords rapidly',
        'Target accounts without login attempt limits',
        'Log in and change recovery emails once a guess works',
      ],
      howToRecognize: [
        'Repeated failed sign-in alerts in your email',
        'Account lockouts that you did not cause',
        'Login approval prompts popping up while you are asleep',
        'Sign-in notices from a strange city or device',
      ],
      howToSolve: [
        'Change your password immediately in the official app',
        'Log out of all active devices from security settings',
        'Turn on multi-factor authentication right away',
        'Check that your recovery email and phone number are still yours',
      ],
      howToAvoid: [
        'Use long passphrases instead of short common words',
        'Never use birthdays, pet names, or simple number patterns',
        'Turn on multi-factor sign-in and never share login codes',
        'Store unique passwords in a trusted password manager',
      ],
    ),
    ThreatLesson(
      id: 'credential-stuffing',
      title: S.current.credentialStuffing,
      icon: Icons.vpn_key_off_rounded,
      summary: 'Stop bots reusing leaked passwords on your accounts',
      whatIsThis:
          'Credential stuffing happens when attackers take usernames and passwords leaked from one hacked website and test them across your other apps.',
      whatTheyWant: [
        'Break into high-value accounts like email, banking, or gaming',
        'Take over multiple accounts owned by the same person',
        'Sell working account logins online',
      ],
      whatTheyDo: [
        'Download leaked password lists from past data breaches',
        'Use bots to test those exact email and password pairs everywhere',
        'Lock you out as soon as a reused password works',
      ],
      howToRecognize: [
        'A data breach alert warning your email was exposed',
        'Unexpected logins on an old account you rarely open',
        'Password reset emails arriving for several apps at once',
      ],
      howToSolve: [
        'Change the password on every account that used that same password',
        'Start with your main email and banking accounts first',
        'Enable multi-factor authentication on all important apps',
        'Sign out all unknown sessions in account settings',
      ],
      howToAvoid: [
        'Never reuse the same password across two different websites',
        'Use a password manager to generate random passwords',
        'Check breach notification alerts when a site you use gets hacked',
      ],
    ),
    ThreatLesson(
      id: 'malware-infection',
      title: S.current.malwareInfection,
      icon: Icons.bug_report_rounded,
      summary: 'Detect harmful programs hiding on your device',
      whatIsThis:
          'Malware is harmful software that sneaks onto your phone or laptop through cracked apps, fake updates, or shady downloads to spy or steal data.',
      whatTheyWant: [
        'Saved browser passwords and session cookies',
        'Control over your camera, microphone, or screen',
        'Use of your device to attack others or mine crypto',
      ],
      whatTheyDo: [
        'Hide inside pirated games, cracked software, or fake browser updates',
        'Install silently in the background when you run the file',
        'Record keystrokes or steal saved account tokens',
        'Spread to connected USB drives or contacts',
      ],
      howToRecognize: [
        'Sudden device lag, overheating, or fast battery drain',
        'Strange pop-up ads or browser homepage changes',
        'Unknown apps or background processes you never installed',
        'Antivirus alerts or security tools turning off by themselves',
      ],
      howToSolve: [
        'Disconnect your device from Wi-Fi and mobile data',
        'Run a full security scan with trusted antivirus software',
        'Uninstall suspicious apps and remove unknown browser extensions',
        'Change your main passwords using a separate clean device',
      ],
      howToAvoid: [
        'Avoid pirated games, cracked software, and cheat tools',
        'Only download apps and updates from official stores',
        'Keep your operating system and browser updated',
        'Scan downloaded files before opening them',
      ],
    ),
    ThreatLesson(
      id: 'ransomware-lockout',
      title: S.current.ransomwareLockout,
      icon: Icons.lock_clock_rounded,
      summary: 'Protect your files from being locked for ransom',
      whatIsThis:
          'Ransomware is a severe type of malware that scrambles your personal photos, school assignments, and files, demanding money to unlock them.',
      whatTheyWant: [
        'Payment in cryptocurrency or gift cards to unlock your files',
        'Pressure you into paying fast with a countdown timer',
        'Copy sensitive files before locking them to threaten leaks',
      ],
      whatTheyDo: [
        'Sneak in through a malicious email attachment or fake download',
        'Quietly encrypt files across your device and connected drives',
        'Display a ransom note demanding payment for the decryption key',
      ],
      howToRecognize: [
        'Photos and documents suddenly refuse to open',
        'File names end with strange new extensions you do not recognize',
        'A ransom note file appears on your desktop or folders',
      ],
      howToSolve: [
        'Disconnect from Wi-Fi and unplug external USB drives right away',
        'Do not pay the ransom since payment rarely guarantees your files back',
        'Take a photo of the ransom screen and report it to a trusted adult or IT support',
        'Wipe the infected device and restore files from a clean offline backup',
      ],
      howToAvoid: [
        'Back up important school work and photos to cloud or external storage',
        'Keep one backup disconnected so malware cannot reach it',
        'Never open unexpected zip or executable attachments',
        'Keep your operating system and security patches up to date',
      ],
    ),
  ],
};

Set<String> get threatLessonIds => threatLessonsByTier.values
    .expand((lessons) => lessons)
    .map((lesson) => lesson.id)
    .toSet();

int get threatLessonCount => threatLessonsByTier.values.fold(
  0,
  (total, lessons) => total + lessons.length,
);

class ThreatLearningLibrary extends StatefulWidget {
  const ThreatLearningLibrary({super.key});

  @override
  State<ThreatLearningLibrary> createState() => _ThreatLearningLibraryState();
}

class _ThreatLearningLibraryState extends State<ThreatLearningLibrary> {
  int? _selectedTier;
  ThreatLesson? _selectedLesson;
  final Set<String> _learnedLessonIds = {};
  bool _isLoadingLearnedLessons = true;
  bool _isSavingLearnedLesson = false;
  Object? _loadError;
  Object? _saveError;

  @override
  void initState() {
    super.initState();
    _restoreLearnedLessons();
  }

  Future<void> _restoreLearnedLessons() async {
    try {
      final learnedIds = await KnowledgeProgress.loadLearnedLessonIds();
      final knownIds = threatLessonsByTier.values
          .expand((lessons) => lessons)
          .map((lesson) => lesson.id)
          .toSet();
      learnedIds.removeWhere((id) => !knownIds.contains(id));

      if (!mounted) return;
      setState(() {
        _learnedLessonIds
          ..clear()
          ..addAll(learnedIds);
        _isLoadingLearnedLessons = false;
        _loadError = null;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _isLoadingLearnedLessons = false;
        _loadError = error;
      });
    }
  }

  Future<void> _retryLoadLearnedLessons() async {
    setState(() {
      _isLoadingLearnedLessons = true;
      _loadError = null;
    });
    await _restoreLearnedLessons();
  }

  Future<void> _setLessonLearned(
    ThreatLesson lesson, {
    required bool isLearned,
  }) async {
    if (_isSavingLearnedLesson) return;
    final updatedIds = {..._learnedLessonIds};
    if (isLearned) {
      updatedIds.add(lesson.id);
    } else {
      updatedIds.remove(lesson.id);
    }
    setState(() {
      _isSavingLearnedLesson = true;
      _saveError = null;
    });

    try {
      await KnowledgeProgress.saveLearnedLessonIds(updatedIds);
      if (!mounted) return;
      setState(() {
        _learnedLessonIds
          ..clear()
          ..addAll(updatedIds);
        if (isLearned) _selectedLesson = null;
        _isSavingLearnedLesson = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _isSavingLearnedLesson = false;
        _saveError = error;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final tier = _selectedTier;
    final lesson = _selectedLesson;

    return SafeArea(
      top: false,
      child: FractionallySizedBox(
        heightFactor: 0.9,
        child: Container(
          decoration: const BoxDecoration(
            color: AppColors.colorFF1F1E31,
            borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
          ),
          child: Column(
            children: [
              const SizedBox(height: 10),
              Container(
                width: 38,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.white24,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 12, 12),
                child: Row(
                  children: [
                    if (tier != null)
                      IconButton(
                        tooltip: lesson == null ? 'All tiers' : 'Threats',
                        onPressed: () => setState(() {
                          if (lesson != null) {
                            _selectedLesson = null;
                          } else {
                            _selectedTier = null;
                          }
                          _saveError = null;
                        }),
                        icon: const Icon(Icons.chevron_left_rounded, size: 25),
                      ),
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: AppColors.colorFFB9A2FF.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(13),
                      ),
                      child: const Icon(
                        Icons.menu_book_rounded,
                        color: AppColors.colorFFB9A2FF,
                        size: 22,
                      ),
                    ),
                    const SizedBox(width: 11),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            S.of(context).threatLessons,
                            style: const TextStyle(
                              color: AppColors.colorFFB9A2FF,
                              fontSize: 9,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.8,
                            ),
                          ),
                          Text(
                            S.of(context).threatLibrary,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          /*Text(
                            subtitle,
                            style: const TextStyle(
                              color: Colors.white54,
                              fontSize: 11,
                            ),
                          ),*/
                        ],
                      ),
                    ),
                    IconButton(
                      tooltip: S.of(context).close,
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close_rounded),
                    ),
                  ],
                ),
              ),
              const Divider(height: 1, color: Colors.white12),
              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 220),
                  child: _buildLibraryContent(tier, lesson),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLibraryContent(int? tier, ThreatLesson? lesson) {
    if (_isLoadingLearnedLessons) {
      return const Center(
        key: ValueKey('threat-lessons-loading'),
        child: CircularProgressIndicator(color: AppColors.colorFFB9C3FF),
      );
    }
    if (_loadError != null) {
      return Center(
        key: const ValueKey('threat-lessons-load-error'),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.error_outline_rounded,
                color: AppColors.colorFFFFB547,
                size: 30,
              ),
              const SizedBox(height: 10),
              Text(
                S.of(context).couldNotLoadYourLesson,
                textAlign: TextAlign.center,
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 6),
              Text(
                '$_loadError',
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white54, fontSize: 11),
              ),
              const SizedBox(height: 12),
              OutlinedButton(
                onPressed: _retryLoadLearnedLessons,
                child: Text(S.of(context).tryAgain),
              ),
            ],
          ),
        ),
      );
    }

    if (lesson != null) {
      return _buildLessonDetail(lesson, AppColors.tierColors[tier! - 1]);
    }
    if (tier != null) {
      return _buildTierLessons(tier, AppColors.tierColors[tier - 1]);
    }
    return _buildTierList();
  }

  Widget _buildTierList() => ListView(
    key: const ValueKey('tier-list'),
    padding: const EdgeInsets.all(16),
    children: [
      Text(
        S.of(context).chooseATier,
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
      ),
      const SizedBox(height: 4),
      Text(
        S.of(context).learnAboutThreatsAndTrack,
        style: TextStyle(color: Colors.white60, fontSize: 12),
      ),
      const SizedBox(height: 14),
      for (var tier = 1; tier <= 3; tier++) _buildTierCard(tier),
      const SizedBox(height: 4),
      Container(
        padding: const EdgeInsets.all(13),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.045),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: Colors.white.withValues(alpha: 0.07)),
        ),
        child: const Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.info_outline_rounded, color: Colors.white54, size: 18),
            SizedBox(width: 9),
            Expanded(
              child: Text(
                'Some lessons cover the current project examples. Snort can also generate alerts from other configured rules. Tier names and responses are determined by the active rules and project configuration.',
                textAlign: TextAlign.justify,
                style: TextStyle(
                  color: Colors.white60,
                  fontSize: 11,
                  height: 1.45,
                ),
              ),
            ),
          ],
        ),
      ),
      const SizedBox(height: 10),
    ],
  );

  Widget _buildTierCard(int tier) {
    final lessons = threatLessonsByTier[tier]!;
    final completedCount = lessons
        .where((lesson) => _learnedLessonIds.contains(lesson.id))
        .length;
    return _TierLearningCard(
      key: ValueKey('threat-tier-$tier'),
      tier: tier,
      lessons: lessons,
      completedCount: completedCount,
      onTap: () => setState(() => _selectedTier = tier),
    );
  }

  Widget _buildTierLessons(int tier, Color color) {
    final lessons = threatLessonsByTier[tier]!;
    final learnedCount = lessons
        .where((lesson) => _learnedLessonIds.contains(lesson.id))
        .length;
    final progress = learnedCount / lessons.length;
    return ListView(
      key: ValueKey('tier-$tier'),
      padding: const EdgeInsets.all(16),
      children: [
        /*Text(
          _tierDescription(tier),
          style: const TextStyle(color: Colors.white60, height: 1.4),
        ),*/
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                color.withValues(alpha: 0.24),
                color.withValues(alpha: 0.06),
              ],
            ),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: color.withValues(alpha: 0.4)),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '$learnedCount of ${lessons.length} lessons learned',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 15),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: LinearProgressIndicator(
                        value: progress,
                        minHeight: 6,
                        backgroundColor: Colors.white12,
                        valueColor: AlwaysStoppedAnimation<Color>(color),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              _LessonProgressPill(
                text: '${(progress * 100).round()}%',
                color: color,
              ),
            ],
          ),
        ),
        const SizedBox(height: 17),
        Divider(height: 1, color: Colors.white24),
        const SizedBox(height: 17),
        for (final lesson in lessons)
          _ThreatLessonCard(
            color: color,
            key: ValueKey('threat-lesson-${lesson.id}'),
            lesson: lesson,
            isLearned: _learnedLessonIds.contains(lesson.id),
            onTap: () => setState(() {
              _selectedLesson = lesson;
              _saveError = null;
            }),
          ),
        const SizedBox(height: 5),
        /*Text(
          'Tier assignment is a project learning guide; follow the tier shown by the actual alert.',
          style: TextStyle(
            color: color.withValues(alpha: 0.9),
            fontSize: 11,
            height: 1.4,
          ),
        ),*/
      ],
    );
  }

  Widget _buildLessonDetail(ThreatLesson lesson, Color color) {
    final isLearned = _learnedLessonIds.contains(lesson.id);
    final definitionColor = AppColors.colorFFB8B8C2;
    final attackerColor = AppColors.colorFFFF7185;
    final recognitionColor = AppColors.colorFF8AEFFF;
    //final safetyColor = AppColors.colorFF35C98A;
    return ListView(
      key: ValueKey('lesson-${lesson.id}'),
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                color.withValues(alpha: 0.24),
                color.withValues(alpha: 0.06),
              ],
            ),
            borderRadius: BorderRadius.circular(25),
            border: Border.all(color: color.withValues(alpha: 0.5)),
            boxShadow: [
              BoxShadow(
                color: color.withValues(alpha: 0.02),
                blurRadius: 10,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.3),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Icon(lesson.icon, color: color, size: 20),
                  ),
                  const SizedBox(width: 9),
                  Expanded(
                    child: Text(
                      'TIER ${_selectedTier ?? ''}',
                      style: TextStyle(
                        color: color,
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.7,
                      ),
                    ),
                  ),
                  _ThreatLibraryPill(
                    label: _threatCategory(lesson),
                    color: _threatCategoryColor(),
                    icon: _threatCategoryIcon(lesson),
                  ),
                ],
              ),
              const SizedBox(height: 40),
              Text(
                lesson.title,
                style: const TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                lesson.summary,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 14,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 2),
            ],
          ),
        ),
        const SizedBox(height: 15),
        _buildLessonStatusBanner(isLearned, color),
        const SizedBox(height: 9),
        Divider(
          color: Colors.white.withValues(alpha: 0.2),
          thickness: 1.5,
          height: 30,
        ),
        const SizedBox(height: 9),
        _ThreatLessonSection(
          title: S.of(context).whatIsThis,
          icon: Icons.help_outline_rounded,
          color: definitionColor,
          child: Text(
            lesson.whatIsThis,
            textAlign: TextAlign.justify,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 13,
              height: 1.5,
            ),
          ),
        ),
        _ThreatLessonSection(
          title: S.of(context).whatDoTheyWant,
          icon: Icons.flag_outlined,
          color: attackerColor,
          child: _ThreatPointList(
            points: lesson.whatTheyWant,
            color: attackerColor,
            style: _ThreatPointStyle.bullets,
          ),
        ),
        _ThreatLessonSection(
          title: S.of(context).whatDoTheyDo,
          icon: Icons.route_rounded,
          color: attackerColor,
          child: _ThreatPointList(
            points: lesson.whatTheyDo,
            color: attackerColor,
            style: _ThreatPointStyle.steps,
          ),
        ),
        _ThreatLessonSection(
          title: S.of(context).howToRecognizeIt,
          icon: Icons.visibility_rounded,
          color: definitionColor,
          child: _ThreatPointList(
            points: lesson.howToRecognize,
            color: definitionColor,
            style: _ThreatPointStyle.bullets,
          ),
        ),
        _ThreatLessonSection(
          title: S.of(context).whatShouldIDoIf,
          icon: Icons.checklist_rounded,
          color: definitionColor,
          child: _ThreatPointList(
            points: lesson.howToSolve,
            color: definitionColor,
            style: _ThreatPointStyle.steps,
          ),
        ),
        _ThreatLessonSection(
          title: S.of(context).howCanIAvoidIt,
          icon: Icons.shield_outlined,
          color: recognitionColor,
          child: _ThreatPointList(
            points: lesson.howToAvoid,
            color: recognitionColor,
            style: _ThreatPointStyle.avoidance,
          ),
        ),
        /*_ThreatLessonSection(
          title: S.of(context).inThisApp,
          icon: Icons.radar_rounded,
          color: color,
          child: _ThreatPointList(
            points: lesson.platformNote,
            color: color,
            style: _ThreatPointStyle.bullets,
          ),
        ),*/
        if (_saveError != null) ...[
          const SizedBox(height: 4),
          Text(
            'Could not save progress: $_saveError',
            style: const TextStyle(
              color: AppColors.colorFFFFB547,
              fontSize: 12,
            ),
          ),
        ],
        const SizedBox(height: 8),
        _ThreatLibraryActionButton(
          key: ValueKey('learned-button-${lesson.id}'),
          label: _isSavingLearnedLesson
              ? 'Saving progress...'
              : isLearned
              ? 'Learned'
              : 'Mark as Learned',
          icon: isLearned
              ? Icons.check_circle_rounded
              : Icons.library_books_rounded,
          isLearned: isLearned,
          onPressed: _isSavingLearnedLesson
              ? null
              : () => _setLessonLearned(lesson, isLearned: !isLearned),
          isLoading: _isSavingLearnedLesson,
        ),

        const SizedBox(height: 12),
      ],
    );
  }

  Widget _buildLessonStatusBanner(bool isLearned, Color color) {
    final statusColor = isLearned ? color : AppColors.colorFFB8B8C2;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            statusColor.withValues(alpha: 0.1),
            statusColor.withValues(alpha: 0.05),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: statusColor.withValues(alpha: 0.5), width: 1),
        boxShadow: [
          BoxShadow(
            color: statusColor.withValues(alpha: 0.02),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          // Left Icon Badge
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: statusColor.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(11),
              border: Border.all(
                color: statusColor.withValues(alpha: 0.0),
                width: 1,
              ),
            ),
            child: Icon(
              isLearned ? Icons.verified_rounded : Icons.auto_stories_outlined,
              size: 18,
              color: statusColor,
            ),
          ),
          const SizedBox(width: 12),

          // Title + Contextual Subtext
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  S.of(context).status2,
                  style: TextStyle(
                    color: Colors.white60,
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.8,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  isLearned ? 'Saved to library!' : 'Ready to review!',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),

          // Right Status Pill
          _ThreatLibraryPill(
            label: isLearned ? 'LEARNED' : 'NOT LEARNED',
            color: statusColor,
            icon: isLearned ? Icons.school_rounded : Icons.schedule_rounded,
          ),
        ],
      ),
    );
  }

  String _threatCategory(ThreatLesson lesson) {
    final title = lesson.title.toLowerCase();
    if (title.contains('scan')) return 'SCANNING';
    if (title.contains('phishing') || title.contains('scam')) return 'SCAM';
    if (title.contains('password')) return 'ATTACK';
    if (title.contains('dos')) return 'ATTACK';
    return 'THREAT';
  }

  Color _threatCategoryColor() => switch (_selectedTier) {
    1 => AppColors.tierColors[0],
    2 => AppColors.tierColors[1],
    _ => AppColors.tierColors[2],
  };

  IconData _threatCategoryIcon(ThreatLesson lesson) {
    final title = lesson.title.toLowerCase();
    if (title.contains('scan')) return Icons.radar_rounded;
    if (title.contains('phishing') || title.contains('scam')) {
      return Icons.phishing_rounded;
    }
    if (title.contains('password')) return Icons.warning_amber_rounded;
    if (title.contains('dos')) return Icons.warning_amber_rounded;
    return Icons.category_rounded;
  }
}

class _TierLearningCard extends StatelessWidget {
  const _TierLearningCard({
    super.key,
    required this.tier,
    required this.lessons,
    required this.completedCount,
    required this.onTap,
  });

  final int tier;
  final List<ThreatLesson> lessons;
  final int completedCount;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = AppColors.tierColors[tier - 1];
    final icon = switch (tier) {
      1 => Icons.radar_rounded,
      2 => Icons.phishing_rounded,
      _ => Icons.warning_amber_rounded,
    };
    final progress = lessons.isEmpty ? 0.0 : completedCount / lessons.length;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(19),
        child: InkWell(
          key: key,
          onTap: onTap,
          borderRadius: BorderRadius.circular(19),
          child: Ink(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color.lerp(AppColors.colorFF202033, color, 0.24)!,
                  AppColors.colorFF202033,
                ],
              ),
              borderRadius: BorderRadius.circular(25),
              border: Border.all(color: color.withValues(alpha: 0.85)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: color.withValues(alpha: 0.18),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(icon, color: color, size: 21),
                    ),
                    const Spacer(),
                    _LessonProgressPill(
                      text: '${(progress * 100).round()}%',
                      color: color,
                    ),
                  ],
                ),
                const SizedBox(height: 30),
                Text(
                  'TIER $tier',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 3),

                Row(
                  children: [
                    Expanded(
                      child: Text(
                        _tierDescription(tier),
                        maxLines:
                            1, // Always 1 line — every card stays the exact same height!
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white60,
                          fontSize: 11,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),

                    //const SizedBox(height: 9),
                    /*Text(
                      '$completedCount of ${lessons.length} lessons learned',
                      style: TextStyle(
                        color: color,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),*/
                    Icon(
                      Icons.arrow_forward_ios_rounded,
                      color: color,
                      size: 14,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ThreatLessonCard extends StatelessWidget {
  const _ThreatLessonCard({
    super.key,
    required this.lesson,
    required this.isLearned,
    required this.onTap,
    required this.color,
  });

  final ThreatLesson lesson;
  final bool isLearned;
  final VoidCallback onTap;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final statusColor = isLearned
        ? color.withValues(alpha: 0.7)
        : Colors.white54;
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          key: key,
          onTap: onTap,
          borderRadius: BorderRadius.circular(20),
          child: Container(
            height: 90,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 15),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: isLearned
                    ? color.withValues(alpha: 0.5)
                    : Colors.white.withValues(alpha: 0.2),
                width: 1,
              ),
              gradient: isLearned
                  ? LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        color.withValues(alpha: 0.3),
                        color.withValues(alpha: 0.1),
                      ],
                    )
                  : LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Colors.white.withValues(alpha: 0.2),
                        Colors.white.withValues(alpha: 0.05),
                      ],
                    ),
            ),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: statusColor.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    lesson.icon,
                    color: isLearned ? color : Colors.white54,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 11),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        lesson.title,
                        style: TextStyle(
                          color: isLearned ? Colors.white : Colors.white70,
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 5),
                      SizedBox(
                        child: Text(
                          lesson.summary,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white54,
                            fontSize: 12,
                            height: 1.3,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 7),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      isLearned
                          ? Icons.check_circle_rounded
                          : Icons.chevron_right_rounded,
                      color: isLearned ? statusColor : Colors.white54,
                      size: 21,
                    ),
                    if (isLearned) ...[
                      const SizedBox(height: 2),
                      Text(
                        S.of(context).learned,
                        style: TextStyle(
                          color: statusColor,
                          fontSize: 9,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(width: 6),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _LessonProgressPill extends StatelessWidget {
  const _LessonProgressPill({required this.text, required this.color});

  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
    decoration: BoxDecoration(
      color: color.withValues(alpha: 0.12),
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: color),
    ),
    child: Text(
      text,
      style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.w800),
    ),
  );
}

class _ThreatLibraryPill extends StatelessWidget {
  const _ThreatLibraryPill({
    required this.label,
    required this.color,
    required this.icon,
  });

  final String label;
  final Color color;
  final IconData icon;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
    decoration: BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [color.withValues(alpha: 0.2), color.withValues(alpha: 0.2)],
      ),
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: color.withValues(alpha: 0.55), width: 1),
      /*boxShadow: [
        BoxShadow(
          color: color.withValues(alpha: 0.12),
          blurRadius: 8,
          offset: const Offset(0, 2),
        ),
      ],*/
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 13, color: color),
        const SizedBox(width: 5),
        Text(
          label,
          style: TextStyle(
            color: color,
            fontSize: 10,
            fontWeight: FontWeight.w900,
            letterSpacing: 0.5,
          ),
        ),
      ],
    ),
  );
}

class _ThreatLibraryActionButton extends StatelessWidget {
  const _ThreatLibraryActionButton({
    super.key,
    required this.label,
    required this.icon,
    required this.onPressed,
    this.isLearned = false,
    this.isLoading = false,
  });

  final String label;
  final IconData icon;
  final VoidCallback? onPressed;
  final bool isLearned;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    // Purple action color when unlearned; mint green to match your status pill when learned
    final color = isLearned ? AppColors.colorFF78D9A8 : AppColors.colorFFB9A2FF;
    final foregroundColor = isLearned ? AppColors.colorFF78D9A8 : Colors.white;

    return Opacity(
      opacity: onPressed == null ? 0.55 : 1,
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(14),
        child: Ink(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: isLearned
                  ? [
                      // Subtle, settled transparency when already learned
                      color.withValues(alpha: 0.16),
                      color.withValues(alpha: 0.06),
                    ]
                  : [
                      // Richer, punchier gradient when ready to mark as learned
                      color.withValues(alpha: 0.48),
                      color.withValues(alpha: 0.22),
                    ],
            ),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: color.withValues(alpha: isLearned ? 0.45 : 0.65),
              width: isLearned ? 1 : 1.2,
            ),
            boxShadow: isLearned
                ? null
                : [
                    BoxShadow(
                      color: color.withValues(alpha: 0.18),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
          ),
          child: InkWell(
            onTap: onPressed,
            borderRadius: BorderRadius.circular(14),
            splashColor: color.withValues(alpha: 0.15),
            highlightColor: color.withValues(alpha: 0.08),
            child: SizedBox(
              width: double.infinity,
              height: 48,
              child: Center(
                child: isLoading
                    ? SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: foregroundColor,
                        ),
                      )
                    : Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(icon, size: 18, color: foregroundColor),
                          const SizedBox(width: 8),
                          Text(
                            label,
                            style: TextStyle(
                              color: foregroundColor,
                              fontSize: 13,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.2,
                            ),
                          ),
                        ],
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

String _romanNumeral(int number) => switch (number) {
  1 => 'I',
  2 => 'II',
  3 => 'III',
  4 => 'IV',
  5 => 'V',
  6 => 'VI',
  7 => 'VII',
  8 => 'VIII',
  9 => 'IX',
  10 => 'X',
  _ => number.toString(),
};

String _tierDescription(int tier) => switch (tier) {
  1 => 'Lower-severity activity to notice and monitor.',
  2 => 'Suspicious activity that deserves careful attention.',
  3 => 'High impact activity needing immediate response.',
  _ => 'Explore common threat examples and safe responses.',
};

enum _ThreatPointStyle { bullets, steps, avoidance }

class _ThreatLessonSection extends StatefulWidget {
  const _ThreatLessonSection({
    required this.title,
    required this.icon,
    required this.color,
    required this.child,
  });

  final String title;
  final IconData icon;
  final Color color;
  final Widget child;

  @override
  State<_ThreatLessonSection> createState() => _ThreatLessonSectionState();
}

class _ThreatLessonSectionState extends State<_ThreatLessonSection> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 10),
    decoration: BoxDecoration(
      gradient: LinearGradient(
        colors: [
          Color.lerp(AppColors.colorFF242338, widget.color, 0.14)!,
          AppColors.colorFF242338,
        ],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: widget.color, width: 0.7),
    ),
    child: Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(20),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: () => setState(() => _isExpanded = !_isExpanded),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              child: Row(
                children: [
                  Container(
                    width: 25,
                    height: 25,
                    decoration: BoxDecoration(
                      color: widget.color.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(widget.icon, size: 15, color: widget.color),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      widget.title,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.9),
                        fontSize: 15.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  AnimatedRotation(
                    turns: _isExpanded ? 0 : 0.25,
                    duration: const Duration(milliseconds: 180),
                    child: Icon(
                      Icons.expand_more_rounded,
                      color: AppColors.colorFFB8B8C2,
                      size: 22,
                    ),
                  ),
                ],
              ),
            ),
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeInOut,
            alignment: Alignment.topCenter,
            child: _isExpanded
                ? Padding(
                    padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        /*gradient: LinearGradient(
                          colors: [
                            widget.color.withValues(alpha: 0.2),
                            AppColors.colorFF1F1E31,
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        gradient: LinearGradient(
                          colors: [
                            Color.lerp(
                              AppColors.colorFF1F1E31,
                              widget.color,
                              0.14,
                            )!,
                            AppColors.colorFF1F1E31,
                          ] */
                        color: Color.lerp(
                          AppColors.colorFF1F1E31.withValues(alpha: 0.6),
                          // widget.color.withValues(alpha: 0.01),
                          AppColors.colorFF1F1E31.withValues(alpha: 0.8),
                          0.06,
                        ),

                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: widget.color.withValues(alpha: 0.3),
                        ),
                      ),
                      child: widget.child,
                    ),
                  )
                : const SizedBox(width: double.infinity),
          ),
        ],
      ),
    ),
  );
}

class _ThreatPointList extends StatelessWidget {
  const _ThreatPointList({
    required this.points,
    required this.color,
    required this.style,
  });

  final List<String> points;
  final Color color;
  final _ThreatPointStyle style;

  @override
  Widget build(BuildContext context) => switch (style) {
    _ThreatPointStyle.bullets => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var index = 0; index < points.length; index++)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 5),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 22,
                  height: 22,
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.12),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    const [
                      Icons.bolt_rounded,
                      Icons.search_rounded,
                      Icons.shield_outlined,
                      Icons.info_outline_rounded,
                    ][index % 4],
                    size: 14,
                    color: color,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(minHeight: 22),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        points[index],
                        textAlign: TextAlign.justify,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 13,
                          height: 1.35,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
      ],
    ),

    _ThreatPointStyle.steps => Builder(
      builder: (context) {
        const double stepGap = 16;

        return Column(
          children: [
            for (var index = 0; index < points.length; index++)
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(
                      width: 22,
                      child: Column(
                        children: [
                          Container(
                            width: 22,
                            height: 22,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: color.withValues(alpha: 0.18),
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: color.withValues(alpha: 0.1),
                              ),
                            ),
                            child: Text(
                              _romanNumeral(index + 1),
                              style: TextStyle(
                                color: color,
                                fontSize: 8,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                          if (index < points.length - 1)
                            Expanded(
                              child: Container(
                                width: 2,
                                color: color.withValues(alpha: 0.55),
                              ),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(
                          top: 1,
                          bottom: index == points.length - 1 ? 0 : stepGap,
                        ),
                        child: Text(
                          points[index],
                          textAlign: TextAlign.justify,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 13,
                            height: 1.35,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        );
      },
    ),

    _ThreatPointStyle.avoidance => Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final point in points)
          Container(
            constraints: const BoxConstraints(maxWidth: double.infinity),
            padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),

            decoration: BoxDecoration(
              color: AppColors.colorFF78D9A8.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: AppColors.colorFF78D9A8.withValues(alpha: 0.38),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.check_rounded,
                  color: AppColors.colorFF78D9A8.withValues(alpha: 0.8),
                  size: 15,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    point,
                    textAlign: TextAlign.justify,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      height: 1.3,
                    ),
                  ),
                ),
                const SizedBox(width: 5),
              ],
            ),
          ),
      ],
    ),
  };
}
