import 'package:fyp_testing/generated/l10n.dart';
import 'dart:math';

class QuizQuestion {
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;

  QuizQuestion({
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });
}

class ThreatEducationData {
  final String categoryTitle;
  final String overview;
  final List<QuizQuestion> questions;

  ThreatEducationData({
    required this.categoryTitle,
    required this.overview,
    required this.questions,
  });

  QuizQuestion getRandomQuestion([Random? random]) {
    final generator = random ?? Random();
    final question = questions[generator.nextInt(questions.length)];
    final optionOrder = List.generate(question.options.length, (index) => index)
      ..shuffle(generator);
    final correctIndex = optionOrder.indexOf(question.correctIndex);
    if (correctIndex < 0) {
      throw StateError('A quiz question must have a valid correct answer.');
    }

    return QuizQuestion(
      question: question.question,
      options: optionOrder.map((index) => question.options[index]).toList(),
      correctIndex: correctIndex,
      explanation: question.explanation,
    );
  }
}

class ThreatGuidance {
  final String title;
  final String explanation;
  final List<String> recommendedActions;

  ThreatGuidance({
    required this.title,
    required this.explanation,
    required this.recommendedActions,
  });

  static ThreatGuidance get _deviceScanning => ThreatGuidance(
    title: S.current.deviceScanning,
    explanation:
        'The alert detected activity looking for devices that respond on the network. This can help someone map what is connected, so treat it as an early heads-up rather than proof of a breach.',
    recommendedActions: [
      'Keep device and router software updated',
      'Turn off sharing on public Wi-Fi',
      'Ask the network owner to review repeated scans',
    ],
  );

  static ThreatGuidance get _portScanning => ThreatGuidance(
    title: S.current.portScanning,
    explanation:
        'The alert detected checks for open network ports, which can reveal services running on a device. It is usually early reconnaissance which is worth checking, even if no entry happened yet.',
    recommendedActions: [
      'Turn off services you do not use',
      'Keep apps and devices updated',
      'Ask the network admin to review unknown scans',
    ],
  );

  static ThreatGuidance get _phishing => ThreatGuidance(
    title: S.current.possiblePhishingLink,
    explanation:
        'The alert matched a link pattern linked to phishing. A fake page may copy a trusted site to grab passwords, card details, or personal info, so treat the link as risky until verified.',
    recommendedActions: [
      'Do not open or revisit the link',
      'Use the official app or a saved bookmark',
      'Change your password and turn on MFA if entered',
    ],
  );

  static ThreatGuidance get _textScam => ThreatGuidance(
    title: S.current.possibleTextbasedScam,
    explanation:
        'The alert matched a message pattern linked to SMS or chat scams. Messages may fake a bank or delivery alert to rush you into paying or sharing a code, so double-check before acting.',
    recommendedActions: [
      'Do not reply, pay, or share a verification code',
      'Check through the official app or website',
      'Report and delete the suspicious message',
    ],
  );

  static ThreatGuidance get _denialOfService => ThreatGuidance(
    title: S.current.possibleDenialofserviceActivity,
    explanation:
        'The alert detected a burst of traffic that can slow down or knock offline a device or service. It targets availability rather than your personal files, though unusual spikes still deserve a look.',
    recommendedActions: [
      'Alert the network or service admin',
      'Save the alert details for review',
      'Do not send traffic back to the source',
    ],
  );

  static ThreatGuidance get _passwordGuessing => ThreatGuidance(
    title: S.current.passwordguessingActivity,
    explanation:
        'The alert detected repeated attempts to guess a login password. Weak or reused passwords are the main risk here, so check your account activity and lock down sign-ins.',
    recommendedActions: [
      'Use a long, unique password',
      'Turn on multi-factor authentication',
      'Change your password if sign-ins look unfamiliar',
    ],
  );

  static ThreatGuidance get _general => ThreatGuidance(
    title: S.current.unexpectedNetworkActivity,
    explanation:
        'The app logged an unusual network pattern that may need a quick check. It is a clue to inspect, not automatic proof of an attack—stay alert and verify what happened.',
    recommendedActions: [
      'Check the event details',
      'Keep your device and apps updated',
      'Ask the network admin if anything looks off',
    ],
  );

  static ThreatGuidance forThreat(String description) {
    final normalized = description.toLowerCase();
    if (normalized.contains('device scan')) return _deviceScanning;
    if (normalized.contains('port scan') ||
        normalized.contains('probe') ||
        normalized.contains('recon') ||
        normalized.contains('nmap') ||
        normalized.contains('scan')) {
      return _portScanning;
    }
    if (normalized.contains('password') ||
        normalized.contains('brute force') ||
        normalized.contains('guess')) {
      return _passwordGuessing;
    }
    if (normalized.contains('denial of service') ||
        normalized.contains('syn flood') ||
        normalized.contains('dos') ||
        normalized.contains('flood')) {
      return _denialOfService;
    }
    if (normalized.contains('text-based') ||
        normalized.contains('text based') ||
        normalized.contains('sms') ||
        normalized.contains('smish')) {
      return _textScam;
    }
    if (normalized.contains('phish') || normalized.contains('malicious link')) {
      return _phishing;
    }
    return _general;
  }
}

class QuizBank {
  static final Map<String, ThreatEducationData> bank = {
    // ------------------------------------------------------------------
    // 2. Reconnaissance & Scanning (Tier 1) - 10 Questions
    // ------------------------------------------------------------------
    "Reconnaissance Scan": ThreatEducationData(
      categoryTitle: "Device & Port Scanning",
      overview:
          "Someone on the network is checking which devices are active and which ports are open. This early step helps attackers find weak spots before launching a real attack.",
      questions: [
        QuizQuestion(
          question:
              "What is the main goal of an attacker running a port scan on your device?",
          options: [
            "To steal all your photos right away",
            "To find open services and weak spots",
            "To speed up your Wi-Fi connection",
          ],
          correctIndex: 1,
          explanation:
              "A port scan checks which services are listening so the attacker can look for known bugs to exploit later.",
        ),
        QuizQuestion(
          question:
              "What happens during a device scan on a local Wi-Fi network?",
          options: [
            "Your screen brightness drops on its own",
            "Your browser history gets wiped clean",
            "A tool checks which devices are online",
          ],
          correctIndex: 2,
          explanation:
              "Device scanning sends quick pings across the network to list every phone, laptop, or smart gadget currently connected.",
        ),
        QuizQuestion(
          question:
              "Why can leaving UPnP turned on in your home router be risky?",
          options: [
            "It can open internal ports to the internet",
            "It blocks all streaming apps from loading",
            "It resets your Wi-Fi password every hour",
          ],
          correctIndex: 0,
          explanation:
              "Universal Plug and Play lets apps open router ports automatically, which can accidentally expose home devices to outsiders.",
        ),
        QuizQuestion(
          question:
              "How does turning on firewall stealth mode protect your laptop?",
          options: [
            "It hides your files inside a zip folder",
            "It ignores scan probes without replying",
            "It turns off Bluetooth when you walk away",
          ],
          correctIndex: 1,
          explanation:
              "When your firewall drops scan requests silently, scanners cannot tell if your device is online.",
        ),
        QuizQuestion(
          question:
              "Which well-known tool do security testers use to map networks and scan ports?",
          options: ["VLC Media Player", "Notepad++", "Nmap"],
          correctIndex: 2,
          explanation:
              "Nmap is a standard network scanner used by defenders to check exposed ports and by attackers to map targets.",
        ),
        QuizQuestion(
          question:
              "What does it mean if a port on your computer shows up as Open?",
          options: [
            "An app is actively listening for connections",
            "Your antivirus software has been deleted",
            "Your device is disconnected from the router",
          ],
          correctIndex: 0,
          explanation:
              "An open port accepts incoming traffic for a specific app or service, so that app needs to stay updated.",
        ),
        QuizQuestion(
          question:
              "Why do attackers use banner grabbing after finding an open port?",
          options: [
            "To change your desktop wallpaper",
            "To check the app name and version",
            "To block your keyboard from typing",
          ],
          correctIndex: 1,
          explanation:
              "Knowing the exact software version lets an attacker search for unpatched security flaws in that version.",
        ),
        QuizQuestion(
          question:
              "What is the smartest way to stay safe when using cafe or mall Wi-Fi?",
          options: [
            "Rename your phone to your full real name",
            "Turn off your screen lock for faster access",
            "Turn off file sharing and network discovery",
          ],
          correctIndex: 2,
          explanation:
              "Disabling file sharing stops other people on the same public Wi-Fi from browsing your shared folders or probing your device.",
        ),
        QuizQuestion(
          question:
              "How should you secure remote access ports like SSH or Remote Desktop?",
          options: [
            "Use strong keys or MFA and close if unused",
            "Leave default passwords so you never forget",
            "Share the login port in public group chats",
          ],
          correctIndex: 0,
          explanation:
              "Bots constantly scan default remote ports, so turning them off when unused or locking them with MFA stops easy break-ins.",
        ),
        QuizQuestion(
          question:
              "What is the best first step when your alert app flags a port scan?",
          options: [
            "Throw away your phone and buy a new one",
            "Check the alert details and update your apps",
            "Send attack traffic back at the sender IP",
          ],
          correctIndex: 1,
          explanation:
              "A scan is an early warning rather than a confirmed hack, so reviewing the alert and keeping software patched is the right move.",
        ),
      ],
    ),
    // ------------------------------------------------------------------
    // 1. Text Scam & Social Engineering (Tier 2) - 10 Questions
    // ------------------------------------------------------------------
    "Text-Based Scam Detected": ThreatEducationData(
      categoryTitle: "Phishing Links & Text Scams",
      overview:
          "Suspicious links or scam message patterns were spotted. Attackers often fake urgent alerts from banks, delivery apps, or friends to steal logins and money.",
      questions: [
        QuizQuestion(
          question:
              "You get an SMS saying your bank account is locked with a link to fix it. What should you do?",
          options: [
            "Open the link quickly to unlock it",
            "Forward the link to a friend to test",
            "Ignore the link and check the official app",
          ],
          correctIndex: 2,
          explanation:
              "Real banks do not ask you to unlock accounts through random SMS links. Always open the official app directly.",
        ),
        QuizQuestion(
          question:
              "How do fake phishing websites trick people into thinking they are real?",
          options: [
            "They use look-alike domain names with tiny typos",
            "They only load on older desktop computers",
            "They use bright colors on every login button",
          ],
          correctIndex: 0,
          explanation:
              "Scammers register domains like paypa1.com or Maybank-secure.net that look real at a quick glance.",
        ),
        QuizQuestion(
          question:
              "Why do scam messages always sound super urgent, like acting within 10 minutes?",
          options: [
            "To help you save mobile data on replies",
            "To make you panic and click without thinking",
            "To show their customer service is fast",
          ],
          correctIndex: 1,
          explanation:
              "Urgency pushes you to act on emotion before you notice spelling mistakes or fake sender numbers.",
        ),
        QuizQuestion(
          question:
              "You already typed your card details into a fake delivery link. What is your first move?",
          options: [
            "Close the browser tab and hope for the best",
            "Wait until tomorrow to check your balance",
            "Call your bank right away to freeze the card",
          ],
          correctIndex: 2,
          explanation:
              "Scammers use stolen card info within minutes, so freezing your card immediately stops unauthorized charges.",
        ),
        QuizQuestion(
          question:
              "Does the padlock icon or HTTPS in a website link mean the site is safe to trust?",
          options: [
            "No, it only means the connection is encrypted",
            "Yes, only verified businesses can get HTTPS",
            "Yes, browsers block all scams on HTTPS sites",
          ],
          correctIndex: 0,
          explanation:
              "HTTPS keeps traffic private in transit, but scammers can easily get free SSL certificates for fake sites too.",
        ),
        QuizQuestion(
          question:
              "A text asks for a tiny RM1 fee via a link to redeliver your parcel. What is the real trap?",
          options: [
            "A normal courier fuel surcharge",
            "Stealing your full card number and CVV code",
            "A harmless glitch in the delivery system",
          ],
          correctIndex: 1,
          explanation:
              "Once you enter your card details for the small fee, scammers use that card info to drain much larger amounts.",
        ),
        QuizQuestion(
          question: "What does the word Smishing mean in cybersecurity?",
          options: [
            "Scanning open ports on a home router",
            "Cracking Wi-Fi passwords with brute force",
            "Phishing attacks sent through SMS text messages",
          ],
          correctIndex: 2,
          explanation:
              "Smishing combines SMS and phishing, targeting victims through text messages instead of emails.",
        ),
        QuizQuestion(
          question:
              "Why is installing an APK file sent through WhatsApp or Telegram so dangerous?",
          options: [
            "It can hide spyware that reads your OTP codes",
            "It automatically deletes all your phone photos",
            "It permanently breaks your phone charging port",
          ],
          correctIndex: 0,
          explanation:
              "Fake APK installers bypass app store safety checks and often steal SMS one-time passwords in the background.",
        ),
        QuizQuestion(
          question:
              "How does turning on Multi-Factor Authentication help if you fall for a password phishing site?",
          options: [
            "It lets you log in without typing a password",
            "It blocks login without your second verification step",
            "It automatically deletes the scammer website",
          ],
          correctIndex: 1,
          explanation:
              "Even if scammers steal your password, they still cannot get in without your phone approval or authenticator code.",
        ),
        QuizQuestion(
          question:
              "A friend messages you on Instagram asking to borrow money urgently. How should you verify?",
          options: [
            "Transfer the money first and ask later",
            "Reply on Instagram asking if they are real",
            "Call or voice note them on another app first",
          ],
          correctIndex: 2,
          explanation:
              "Hacked social accounts are often used to message friends for cash, so calling them directly confirms their identity.",
        ),
      ],
    ),
    // ------------------------------------------------------------------
    // 3. DoS & Password Guessing Attack (Tier 3) - 10 Questions
    // ------------------------------------------------------------------
    "Critical Attack (SYN Flood)": ThreatEducationData(
      categoryTitle: "DoS & Password Guessing Attacks",
      overview:
          "High-volume flood traffic or repeated login guesses were detected. These active attacks try to knock services offline or break into user accounts.",
      questions: [
        QuizQuestion(
          question:
              "What is the main goal of a Denial of Service (DoS) attack?",
          options: [
            "To overload a system so real users cannot access it",
            "To quietly copy your private chat history",
            "To change your screen wallpaper without asking",
          ],
          correctIndex: 0,
          explanation:
              "A DoS attack floods a device or server with fake traffic until it slows down or crashes for normal users.",
        ),
        QuizQuestion(
          question: "How does a TCP SYN Flood jam up a server or device?",
          options: [
            "It sends huge video files over Bluetooth",
            "It starts connections but never finishes them",
            "It deletes all saved Wi-Fi passwords",
          ],
          correctIndex: 1,
          explanation:
              "By leaving thousands of half-open connections waiting, the target runs out of memory for real connections.",
        ),
        QuizQuestion(
          question:
              "What makes a DDoS attack harder to block than a basic DoS attack?",
          options: [
            "It only happens when your phone screen is off",
            "It requires no internet connection to work",
            "It comes from thousands of hacked devices at once",
          ],
          correctIndex: 2,
          explanation:
              "Distributed DoS uses a botnet of many infected devices, so blocking just one IP address will not stop the flood.",
        ),
        QuizQuestion(
          question:
              "Which part of the CIA security triad does a DoS attack break?",
          options: ["Availability", "Confidentiality", "Integrity"],
          correctIndex: 0,
          explanation:
              "DoS targets Availability by stopping authorized users from reaching apps, websites, or network services.",
        ),
        QuizQuestion(
          question:
              "How does rate limiting protect a login page or server from floods?",
          options: [
            "It turns off the router every five minutes",
            "It caps how many requests one IP can send per second",
            "It lowers your monitor brightness during peak hours",
          ],
          correctIndex: 1,
          explanation:
              "Rate limiting slows down or blocks bursts of repeated requests while letting normal human traffic through.",
        ),
        QuizQuestion(
          question: "What is a brute-force password attack?",
          options: [
            "Tricking a user into sharing their OTP code",
            "Sending a fake parcel delivery link by SMS",
            "Trying thousands of password combinations automatically",
          ],
          correctIndex: 2,
          explanation:
              "Attackers use automated scripts to guess passwords rapidly until one matches the account.",
        ),
        QuizQuestion(
          question:
              "Why is reusing the same password across multiple apps so risky?",
          options: [
            "One site leak lets bots break into your other accounts",
            "Your phone battery drains twice as fast",
            "Apps will log you out every ten minutes",
          ],
          correctIndex: 0,
          explanation:
              "In credential stuffing attacks, hackers test leaked passwords from one breach on your email, bank, and social accounts.",
        ),
        QuizQuestion(
          question:
              "What is the best defense against automated password-guessing attacks?",
          options: [
            "Using your birthday so you never forget it",
            "Using a long unique password with MFA enabled",
            "Writing your password inside your social bio",
          ],
          correctIndex: 1,
          explanation:
              "A long unique password takes ages to crack, and Multi-Factor Authentication blocks entry even if a password leaks.",
        ),
        QuizQuestion(
          question:
              "Why do defense systems use temporary IP bans instead of permanent ones during an attack?",
          options: [
            "Permanent bans delete your saved browser bookmarks",
            "Temporary bans make your Wi-Fi download faster",
            "Attackers may fake IPs belonging to innocent users",
          ],
          correctIndex: 2,
          explanation:
              "Because attackers can spoof source IP addresses, timed bans stop the flood without locking out real users forever.",
        ),
        QuizQuestion(
          question:
              "You get multiple login code notifications you did not request. What should you do first?",
          options: [
            "Change your account password right away",
            "Reply STOP to the verification text message",
            "Turn off your phone until the next morning",
          ],
          correctIndex: 0,
          explanation:
              "Unsolicited login alerts mean someone already has your password and is trying to get past your second factor.",
        ),
      ],
    ),
  };

  static ThreatEducationData getFallbackData() {
    return ThreatEducationData(
      categoryTitle: "General Network Security",
      overview:
          "An unusual network event was recorded. Stay alert, check what happened, and keep your device settings locked down.",
      questions: [
        QuizQuestion(
          question:
              "What is the best first step when your app flags an unusual network alert?",
          options: [
            "Ignore the warning and keep browsing as normal",
            "Check the alert details and update your apps",
            "Unplug your Wi-Fi router for the whole week",
          ],
          correctIndex: 1,
          explanation:
              "Checking the alert source and keeping your software patched stops most common threats before they spread.",
        ),
        QuizQuestion(
          question:
              "Why is installing system and app updates right away so important?",
          options: [
            "Updates fix security holes that hackers exploit",
            "Updates make your phone screen brighter outside",
            "Updates give you unlimited free mobile data",
          ],
          correctIndex: 0,
          explanation:
              "Attackers scan for devices running outdated software because those known bugs are easy to break into.",
        ),
        QuizQuestion(
          question:
              "What should you avoid doing when connected to free public Wi-Fi?",
          options: [
            "Reading public news sites or checking weather",
            "Logging into bank accounts without a VPN",
            "Keeping your phone screen brightness on low",
          ],
          correctIndex: 1,
          explanation:
              "Public Wi-Fi networks can be monitored by strangers, so avoid sensitive logins unless your traffic is protected.",
        ),
        QuizQuestion(
          question:
              "Which habit keeps your personal accounts safest from unauthorized logins?",
          options: [
            "Using the same short password for faster typing",
            "Saving your passwords inside a public note app",
            "Turning on Multi-Factor Authentication everywhere",
          ],
          correctIndex: 2,
          explanation:
              "Multi-Factor Authentication adds a second check like an app prompt or code, blocking hackers even if they guess your password.",
        ),
        QuizQuestion(
          question:
              "What is the safest rule when someone sends an unexpected file or link?",
          options: [
            "Verify who sent it before clicking or downloading",
            "Open it fast so the sender knows you saw it",
            "Forward it to a group chat to see if it works",
          ],
          correctIndex: 0,
          explanation:
              "Even hacked friend accounts can send harmful links, so pausing to verify keeps malware off your device.",
        ),
      ],
    );
  }
}

enum QuickSpotAnswerLevel { correct, partial, incorrect }

class QuickSpotChoice {
  const QuickSpotChoice({required this.text, required this.level});

  final String text;
  final QuickSpotAnswerLevel level;
}

class QuickSpotQuestion {
  const QuickSpotQuestion({
    required this.threatType,
    required this.sender,
    required this.message,
    required this.question,
    required this.choices,
    required this.explanation,
  });

  final String threatType;
  final String sender;
  final String message;
  final String question;
  final List<QuickSpotChoice> choices;
  final String explanation;
}

class QuickSpotChallengeBank {
  static const questions = <QuickSpotQuestion>[
    // TIER 1
    // TIER 1
    QuickSpotQuestion(
      threatType: 'Port Scanning',
      sender: 'Home Wi-Fi Router',
      message: 'A report shows one device checking several network ports.',
      question: 'What does this activity suggest?',
      choices: [
        QuickSpotChoice(
          text: 'It may be checking which network services respond.',
          level: QuickSpotAnswerLevel.correct,
        ),
        QuickSpotChoice(
          text: 'It may be checking whether a device is online.',
          level: QuickSpotAnswerLevel.partial,
        ),
        QuickSpotChoice(
          text: 'It proves files were stolen from the device.',
          level: QuickSpotAnswerLevel.incorrect,
        ),
      ],
      explanation:
          'A port scan checks open network services, and the alert alone does not prove a device was accessed.',
    ),
    QuickSpotQuestion(
      threatType: 'Port Scanning',
      sender: 'Network Monitor',
      message: 'Many connection attempts target ports your team does not use.',
      question: 'What is a safe response?',
      choices: [
        QuickSpotChoice(
          text: 'Ask the network administrator to review the alert.',
          level: QuickSpotAnswerLevel.correct,
        ),
        QuickSpotChoice(
          text: 'Save the alert and check if it happens again.',
          level: QuickSpotAnswerLevel.partial,
        ),
        QuickSpotChoice(
          text: 'Scan the source device back without permission.',
          level: QuickSpotAnswerLevel.incorrect,
        ),
      ],
      explanation:
          'Let the responsible administrator review unfamiliar network activity using approved tools.',
    ),
    QuickSpotQuestion(
      threatType: 'Port Scanning',
      sender: 'School IT Notice',
      message:
          'IT says it will check school computers during a planned update.',
      question: 'How should you respond to the scan?',
      choices: [
        QuickSpotChoice(
          text: 'Check that the activity matches the school notice.',
          level: QuickSpotAnswerLevel.correct,
        ),
        QuickSpotChoice(
          text: 'Ask a teacher if the maintenance is expected.',
          level: QuickSpotAnswerLevel.partial,
        ),
        QuickSpotChoice(
          text: 'Try to block or disrupt the school network scan.',
          level: QuickSpotAnswerLevel.incorrect,
        ),
      ],
      explanation:
          'Network checks can be routine. Confirm unexpected activity with school staff.',
    ),
    QuickSpotQuestion(
      threatType: 'Port Scanning',
      sender: 'Router Security',
      message: 'A service is open on your router, but you do not recognize it.',
      question: 'What should you do next?',
      choices: [
        QuickSpotChoice(
          text: 'Ask the router administrator to identify it.',
          level: QuickSpotAnswerLevel.correct,
        ),
        QuickSpotChoice(
          text: 'Look up the service before changing settings.',
          level: QuickSpotAnswerLevel.partial,
        ),
        QuickSpotChoice(
          text: 'Open more ports to see what they do.',
          level: QuickSpotAnswerLevel.incorrect,
        ),
      ],
      explanation:
          'Ask someone responsible for the network to check unfamiliar services and disable unneeded ones.',
    ),
    QuickSpotQuestion(
      threatType: 'Port Scanning',
      sender: 'Firewall Alert',
      message:
          'A device tried several unused ports and the firewall logged it.',
      question: 'What can you conclude from the alert?',
      choices: [
        QuickSpotChoice(
          text: 'The attempts were logged for someone to review.',
          level: QuickSpotAnswerLevel.correct,
        ),
        QuickSpotChoice(
          text: 'The firewall may have blocked some attempts.',
          level: QuickSpotAnswerLevel.partial,
        ),
        QuickSpotChoice(
          text: 'The device was definitely taken over.',
          level: QuickSpotAnswerLevel.incorrect,
        ),
      ],
      explanation:
          'Logs help people review unusual activity, and they do not prove a device was compromised.',
    ),

    QuickSpotQuestion(
      threatType: 'Device Scanning',
      sender: 'Home Wi-Fi',
      message: 'A new device appears in the list of connected devices.',
      question: 'What should you check first?',
      choices: [
        QuickSpotChoice(
          text: 'Ask your household if they recognize the device.',
          level: QuickSpotAnswerLevel.correct,
        ),
        QuickSpotChoice(
          text: 'Check the device details in your router settings.',
          level: QuickSpotAnswerLevel.partial,
        ),
        QuickSpotChoice(
          text: 'Try to log in to the unfamiliar device.',
          level: QuickSpotAnswerLevel.incorrect,
        ),
      ],
      explanation:
          'Check your router and ask people who use the network. Do not try to access an unknown device.',
    ),
    QuickSpotQuestion(
      threatType: 'Device Scanning',
      sender: 'Cafe Public Wi-Fi',
      message: 'You connect to free cafe Wi-Fi and notice local device pings.',
      question: 'What is the safest setting to check?',
      choices: [
        QuickSpotChoice(
          text: 'Turn off file sharing and network discovery.',
          level: QuickSpotAnswerLevel.correct,
        ),
        QuickSpotChoice(
          text: 'Keep browsing only on HTTPS websites.',
          level: QuickSpotAnswerLevel.partial,
        ),
        QuickSpotChoice(
          text: 'Enable public folder sharing for everyone.',
          level: QuickSpotAnswerLevel.incorrect,
        ),
      ],
      explanation:
          'Disabling file sharing and discovery keeps strangers on public Wi-Fi from finding your device.',
    ),
    QuickSpotQuestion(
      threatType: 'Device Scanning',
      sender: 'Google Home App',
      message: 'Your Wi-Fi app reports a device you do not recognize.',
      question: 'What is a safe next step?',
      choices: [
        QuickSpotChoice(
          text: 'Review the router list and ask for help if needed.',
          level: QuickSpotAnswerLevel.correct,
        ),
        QuickSpotChoice(
          text: 'Restart the router and check the list again.',
          level: QuickSpotAnswerLevel.partial,
        ),
        QuickSpotChoice(
          text: 'Connect to the device to inspect its files.',
          level: QuickSpotAnswerLevel.incorrect,
        ),
      ],
      explanation:
          'Use your router controls or ask its administrator rather than accessing an unknown device.',
    ),
    QuickSpotQuestion(
      threatType: 'Device Scanning',
      sender: 'Campus Wi-Fi Monitor',
      message: 'A scan pinged nearby laptops in the student lounge.',
      question: 'What does this activity mainly reveal?',
      choices: [
        QuickSpotChoice(
          text: 'Which devices are active on the local network.',
          level: QuickSpotAnswerLevel.correct,
        ),
        QuickSpotChoice(
          text: 'Which router channel has the strongest signal.',
          level: QuickSpotAnswerLevel.partial,
        ),
        QuickSpotChoice(
          text: 'All saved passwords stored on those laptops.',
          level: QuickSpotAnswerLevel.incorrect,
        ),
      ],
      explanation:
          'A device scan maps which devices are online on the network, not the private files inside them.',
    ),
    QuickSpotQuestion(
      threatType: 'Device Scanning',
      sender: 'Unknown Number',
      message:
          'Someone says they found your device and asks you to install an app.',
      question: 'What should you do?',
      choices: [
        QuickSpotChoice(
          text: 'Refuse the app and ask a trusted adult for help.',
          level: QuickSpotAnswerLevel.correct,
        ),
        QuickSpotChoice(
          text: 'Search the app name before deciding what to do.',
          level: QuickSpotAnswerLevel.partial,
        ),
        QuickSpotChoice(
          text: 'Install it so they can identify your device.',
          level: QuickSpotAnswerLevel.incorrect,
        ),
      ],
      explanation:
          'Never install apps at a stranger\'s request. Ask a trusted adult or device administrator instead.',
    ),

    // TIER 2
    QuickSpotQuestion(
      threatType: 'Text Scam',
      sender: 'Unknown Number',
      message: 'Your e-wallet account will be frozen today. Verify it here.',
      question: 'What is the safest next step?',
      choices: [
        QuickSpotChoice(
          text: 'Open your official e-wallet app to check alerts.',
          level: QuickSpotAnswerLevel.correct,
        ),
        QuickSpotChoice(
          text: 'Ask someone you trust to check the message.',
          level: QuickSpotAnswerLevel.partial,
        ),
        QuickSpotChoice(
          text: 'Tap the link and enter your account PIN.',
          level: QuickSpotAnswerLevel.incorrect,
        ),
      ],
      explanation:
          'Check through the official app you already use, not a link in an unexpected text.',
    ),
    QuickSpotQuestion(
      threatType: 'Text Scam',
      sender: 'Shopee Rewards',
      message: 'You won a new phone. Pay a fee today to claim your prize.',
      question: 'How should you check this offer?',
      choices: [
        QuickSpotChoice(
          text: 'Check the offer inside Shopee\'s official app.',
          level: QuickSpotAnswerLevel.correct,
        ),
        QuickSpotChoice(
          text: 'Search for the prize offer before replying.',
          level: QuickSpotAnswerLevel.partial,
        ),
        QuickSpotChoice(
          text: 'Pay the fee so your prize is not cancelled.',
          level: QuickSpotAnswerLevel.incorrect,
        ),
      ],
      explanation:
          'Unexpected prizes that ask for money or personal details are a warning sign. Check in the official app.',
    ),
    QuickSpotQuestion(
      threatType: 'Text Scam',
      sender: 'Discord Support',
      message: 'Send us your password by message to keep your profile open.',
      question: 'What should you do with this message?',
      choices: [
        QuickSpotChoice(
          text: 'Ignore it and check security in Discord.',
          level: QuickSpotAnswerLevel.correct,
        ),
        QuickSpotChoice(
          text: 'Ask the sender to prove they work for Discord.',
          level: QuickSpotAnswerLevel.partial,
        ),
        QuickSpotChoice(
          text: 'Send your password to protect the profile.',
          level: QuickSpotAnswerLevel.incorrect,
        ),
      ],
      explanation:
          'Do not send passwords in messages. Open the official app yourself to review account security.',
    ),
    QuickSpotQuestion(
      threatType: 'Text Scam',
      sender: 'DHL Delivery',
      message:
          'Your parcel is waiting. Pay a small redelivery fee using this link.',
      question: 'Where should you check the delivery?',
      choices: [
        QuickSpotChoice(
          text: 'Use the tracking details in DHL\'s official app.',
          level: QuickSpotAnswerLevel.correct,
        ),
        QuickSpotChoice(
          text: 'Ask the sender if they shipped a parcel to you.',
          level: QuickSpotAnswerLevel.partial,
        ),
        QuickSpotChoice(
          text: 'Pay through the text link to release the parcel.',
          level: QuickSpotAnswerLevel.incorrect,
        ),
      ],
      explanation:
          'Check a delivery using the courier app or website that you open yourself.',
    ),
    QuickSpotQuestion(
      threatType: 'Text Scam',
      sender: 'Google Play Support',
      message: 'Reply with the code we sent you to stop account closure.',
      question: 'What is the safest response?',
      choices: [
        QuickSpotChoice(
          text: 'Keep the code private and check Google Play.',
          level: QuickSpotAnswerLevel.correct,
        ),
        QuickSpotChoice(
          text: 'Ask a trusted adult before replying to them.',
          level: QuickSpotAnswerLevel.partial,
        ),
        QuickSpotChoice(
          text: 'Share the code to keep your account open.',
          level: QuickSpotAnswerLevel.incorrect,
        ),
      ],
      explanation:
          'One-time codes are for you only. Never share them with someone who contacts you.',
    ),
    QuickSpotQuestion(
      threatType: 'Phishing Scam',
      sender: 'Instagram Security',
      message: 'We noticed a new login. Sign in here to secure your account.',
      question: 'How can you check if the alert is real?',
      choices: [
        QuickSpotChoice(
          text: 'Open Instagram and check its security notices.',
          level: QuickSpotAnswerLevel.correct,
        ),
        QuickSpotChoice(
          text: 'Read the link carefully without opening it.',
          level: QuickSpotAnswerLevel.partial,
        ),
        QuickSpotChoice(
          text: 'Sign in through the link in the message.',
          level: QuickSpotAnswerLevel.incorrect,
        ),
      ],
      explanation:
          'Open the service yourself instead of signing in through an unexpected message link.',
    ),
    QuickSpotQuestion(
      threatType: 'Phishing Scam',
      sender: 'Google Drive',
      message: 'A classmate shared a file. Sign in here to read it now.',
      question: 'What should you do before signing in?',
      choices: [
        QuickSpotChoice(
          text: 'Confirm with your classmate another way.',
          level: QuickSpotAnswerLevel.correct,
        ),
        QuickSpotChoice(
          text: 'Check whether you expected a file from them.',
          level: QuickSpotAnswerLevel.partial,
        ),
        QuickSpotChoice(
          text: 'Enter your Google password on that page.',
          level: QuickSpotAnswerLevel.incorrect,
        ),
      ],
      explanation:
          'A familiar name can be copied. Confirm unexpected files with the person who sent them.',
    ),
    QuickSpotQuestion(
      threatType: 'Phishing Scam',
      sender: 'Google Cloud Storage',
      message:
          'Your files will be deleted unless you verify through this link.',
      question: 'How can you check this warning safely?',
      choices: [
        QuickSpotChoice(
          text: 'Open Google Drive directly and check storage.',
          level: QuickSpotAnswerLevel.correct,
        ),
        QuickSpotChoice(
          text: 'Wait and ask someone to review the warning.',
          level: QuickSpotAnswerLevel.partial,
        ),
        QuickSpotChoice(
          text: 'Use the link and enter your Google password.',
          level: QuickSpotAnswerLevel.incorrect,
        ),
      ],
      explanation:
          'Check storage warnings in the service you open directly, not through a pressured link.',
    ),
    QuickSpotQuestion(
      threatType: 'Phishing Scam',
      sender: 'Maybank Alert',
      message: 'Unusual payment detected. Sign in here to cancel it.',
      question: 'What is the safest way to check?',
      choices: [
        QuickSpotChoice(
          text: 'Open the Maybank app and review transactions.',
          level: QuickSpotAnswerLevel.correct,
        ),
        QuickSpotChoice(
          text: 'Call the number on your bank card for help.',
          level: QuickSpotAnswerLevel.partial,
        ),
        QuickSpotChoice(
          text: 'Sign in using the message link to cancel it.',
          level: QuickSpotAnswerLevel.incorrect,
        ),
      ],
      explanation:
          'Use your bank\'s official app or the number on your card to check unexpected payment alerts.',
    ),
    QuickSpotQuestion(
      threatType: 'Phishing Scam',
      sender: 'Google Account',
      message: 'Your storage payment failed. Update your card using this link.',
      question: 'Which action is safest?',
      choices: [
        QuickSpotChoice(
          text: 'Check billing in your Google account directly.',
          level: QuickSpotAnswerLevel.correct,
        ),
        QuickSpotChoice(
          text: 'Ask a family member if the notice looks real.',
          level: QuickSpotAnswerLevel.partial,
        ),
        QuickSpotChoice(
          text: 'Enter your card details through the link.',
          level: QuickSpotAnswerLevel.incorrect,
        ),
      ],
      explanation:
          'Open your Google account yourself to check payment notices before changing billing details.',
    ),

    // TIER 3
    // TIER 3
    QuickSpotQuestion(
      threatType: 'Password Attack',
      sender: 'Google Account',
      message: 'You see several sign-in attempts that you did not make.',
      question: 'What should you do first?',
      choices: [
        QuickSpotChoice(
          text: 'Change your password in Google settings.',
          level: QuickSpotAnswerLevel.correct,
        ),
        QuickSpotChoice(
          text: 'Review recent sign-ins and tell a trusted adult.',
          level: QuickSpotAnswerLevel.partial,
        ),
        QuickSpotChoice(
          text: 'Ignore it because the sign-ins failed.',
          level: QuickSpotAnswerLevel.incorrect,
        ),
      ],
      explanation:
          'Use a new, unique password and check your account activity after unexpected sign-in attempts.',
    ),
    QuickSpotQuestion(
      threatType: 'Password Attack',
      sender: 'Instagram Login',
      message: 'A login code arrives, but you are not trying to sign in.',
      question: 'What should you do with the code?',
      choices: [
        QuickSpotChoice(
          text: 'Keep it private and check Instagram security.',
          level: QuickSpotAnswerLevel.correct,
        ),
        QuickSpotChoice(
          text: 'Wait and see if another login notice arrives.',
          level: QuickSpotAnswerLevel.partial,
        ),
        QuickSpotChoice(
          text: 'Send it to anyone asking you to verify.',
          level: QuickSpotAnswerLevel.incorrect,
        ),
      ],
      explanation:
          'Keep login codes private. Someone asking for the code may be trying to access your account.',
    ),
    QuickSpotQuestion(
      threatType: 'Password Attack',
      sender: 'Gmail Security',
      message: 'You receive a password reset email you did not request.',
      question: 'What is a sensible next step?',
      choices: [
        QuickSpotChoice(
          text: 'Open Google directly and review account security.',
          level: QuickSpotAnswerLevel.correct,
        ),
        QuickSpotChoice(
          text: 'Delete it and check your inbox again later.',
          level: QuickSpotAnswerLevel.partial,
        ),
        QuickSpotChoice(
          text: 'Approve the reset to find out who asked.',
          level: QuickSpotAnswerLevel.incorrect,
        ),
      ],
      explanation:
          'Visit the account directly and use its security settings rather than links in an unexpected email.',
    ),
    QuickSpotQuestion(
      threatType: 'Password Attack',
      sender: 'Account Settings',
      message: 'You use the same password for email, games, and shopping.',
      question: 'How can you better protect your accounts?',
      choices: [
        QuickSpotChoice(
          text: 'Use a different password for every account.',
          level: QuickSpotAnswerLevel.correct,
        ),
        QuickSpotChoice(
          text: 'Change the shared password every few months.',
          level: QuickSpotAnswerLevel.partial,
        ),
        QuickSpotChoice(
          text: 'Keep it because it is long and hard to guess.',
          level: QuickSpotAnswerLevel.incorrect,
        ),
      ],
      explanation:
          'Unique passwords stop one exposed account from putting your other accounts at risk.',
    ),
    QuickSpotQuestion(
      threatType: 'Password Attack',
      sender: 'Microsoft Account',
      message: 'A caller asks you to read out a one-time sign-in code.',
      question: 'What is the safest response?',
      choices: [
        QuickSpotChoice(
          text: 'Keep it private and contact support directly.',
          level: QuickSpotAnswerLevel.correct,
        ),
        QuickSpotChoice(
          text: 'Ask who they are before sharing anything.',
          level: QuickSpotAnswerLevel.partial,
        ),
        QuickSpotChoice(
          text: 'Read the code so they can secure your account.',
          level: QuickSpotAnswerLevel.incorrect,
        ),
      ],
      explanation:
          'A one-time code can let someone sign in as you. Do not share it with callers.',
    ),

    QuickSpotQuestion(
      threatType: 'DoS Attack',
      sender: 'Google Cloud Status',
      message: 'A website is slow and its status page reports an outage.',
      question: 'What should you do while it is unavailable?',
      choices: [
        QuickSpotChoice(
          text: 'Follow the provider\'s status updates and wait.',
          level: QuickSpotAnswerLevel.correct,
        ),
        QuickSpotChoice(
          text: 'Try again later when the service is available.',
          level: QuickSpotAnswerLevel.partial,
        ),
        QuickSpotChoice(
          text: 'Send extra requests to test the website.',
          level: QuickSpotAnswerLevel.incorrect,
        ),
      ],
      explanation:
          'Use official updates and do not send extra traffic during a service disruption.',
    ),
    QuickSpotQuestion(
      threatType: 'DoS Attack',
      sender: 'Network Monitor',
      message:
          'A service receives a sudden, unusually large amount of traffic.',
      question: 'What might this alert mean?',
      choices: [
        QuickSpotChoice(
          text: 'The traffic may knock the service offline.',
          level: QuickSpotAnswerLevel.correct,
        ),
        QuickSpotChoice(
          text: 'The service may be slower than usual.',
          level: QuickSpotAnswerLevel.partial,
        ),
        QuickSpotChoice(
          text: 'It proves someone stole account passwords.',
          level: QuickSpotAnswerLevel.incorrect,
        ),
      ],
      explanation:
          'A denial-of-service alert is about service availability, and it does not by itself prove data theft.',
    ),
    QuickSpotQuestion(
      threatType: 'DoS Attack',
      sender: 'School IT',
      message: 'The school website is unavailable during a reported outage.',
      question: 'What is the safest choice?',
      choices: [
        QuickSpotChoice(
          text: 'Wait for the school\'s update before trying again.',
          level: QuickSpotAnswerLevel.correct,
        ),
        QuickSpotChoice(
          text: 'Tell school IT that the website is unavailable.',
          level: QuickSpotAnswerLevel.partial,
        ),
        QuickSpotChoice(
          text: 'Keep refreshing the page to bring it back.',
          level: QuickSpotAnswerLevel.incorrect,
        ),
      ],
      explanation:
          'Repeatedly refreshing can add traffic. Wait for the service owner\'s update.',
    ),
    QuickSpotQuestion(
      threatType: 'DoS Attack',
      sender: 'Website Support',
      message:
          'A public site is slow while its provider investigates an incident.',
      question: 'What should a visitor do?',
      choices: [
        QuickSpotChoice(
          text: 'Use an approved alternative and check updates.',
          level: QuickSpotAnswerLevel.correct,
        ),
        QuickSpotChoice(
          text: 'Wait a while, then try the site again.',
          level: QuickSpotAnswerLevel.partial,
        ),
        QuickSpotChoice(
          text: 'Use a copycat site asking for your password.',
          level: QuickSpotAnswerLevel.incorrect,
        ),
      ],
      explanation:
          'Use trusted alternatives and avoid unofficial sites during an outage.',
    ),
    QuickSpotQuestion(
      threatType: 'DoS Attack',
      sender: 'IT Incident Team',
      message: 'Your team notices a sudden traffic spike affecting a service.',
      question: 'What should the team do first?',
      choices: [
        QuickSpotChoice(
          text: 'Follow the incident plan and review monitoring.',
          level: QuickSpotAnswerLevel.correct,
        ),
        QuickSpotChoice(
          text: 'Tell the team and keep the relevant logs.',
          level: QuickSpotAnswerLevel.partial,
        ),
        QuickSpotChoice(
          text: 'Delete the logs and send more test traffic.',
          level: QuickSpotAnswerLevel.incorrect,
        ),
      ],
      explanation:
          'Use the approved incident plan and keep logs so the event can be reviewed.',
    ),
  ];

  static int tierForThreat(String threatType) => switch (threatType) {
    'Port Scanning' || 'Device Scanning' => 1,
    'Text Scam' || 'Phishing Scam' => 2,
    'DoS Attack' || 'Password Attack' => 3,
    _ => throw ArgumentError.value(threatType, 'threatType', 'Unknown threat'),
  };

  static List<int> selectDailyQuestions(Random random) {
    final selected = <int>[];
    for (var tier = 1; tier <= 3; tier++) {
      final candidates = [
        for (var index = 0; index < questions.length; index++)
          if (tierForThreat(questions[index].threatType) == tier) index,
      ]..shuffle(random);
      if (candidates.isEmpty) {
        throw StateError('No Decision Spot questions exist for tier $tier.');
      }
      selected.add(candidates.first);
    }
    return selected;
  }

  static List<int> randomChoiceOrder(Random random) =>
      [0, 1, 2]..shuffle(random);
}

class SwipeSafetyCard {
  const SwipeSafetyCard({
    required this.threatType,
    required this.context,
    required this.message,
    required this.isSuspicious,
    required this.explanation,
    required this.recommendedAction,
  });

  final String threatType;
  final String context;
  final String message;
  final bool isSuspicious;
  final String explanation;
  final String recommendedAction;
}

class SwipeSafetyGameBank {
  static const cards = <SwipeSafetyCard>[
    SwipeSafetyCard(
      threatType: 'Device scanning',
      context: 'Campus IT · Scheduled maintenance',
      message:
          'The IT team says it is checking which school devices are online during the announced maintenance window.',
      isSuspicious: false,
      explanation:
          'This check is expected and comes from the identified IT team during a scheduled window. Device discovery is not automatically harmful.',
      recommendedAction:
          'If unsure, confirm the maintenance notice with school IT.',
    ),
    SwipeSafetyCard(
      threatType: 'Port scanning',
      context: 'Unknown device · Network activity',
      message:
          'An unfamiliar device is checking many connection points on your home router.',
      isSuspicious: true,
      explanation:
          'Unexpected port checks can be reconnaissance: they look for services that may be exposed. A scan does not prove that the device got in.',
      recommendedAction:
          'Keep the router updated and ask the network owner to review it.',
    ),
    SwipeSafetyCard(
      threatType: 'Phishing scam link',
      context: 'Cloud Storage · Unexpected message',
      message:
          '“Your files will be deleted today. Sign in here immediately to keep them.”',
      isSuspicious: true,
      explanation:
          'The urgent threat and unexpected sign-in link are warning signs. A fake page could try to collect your password.',
      recommendedAction:
          'Do not open the link. Check your account in the official app.',
    ),
    SwipeSafetyCard(
      threatType: 'Text-based scam',
      context: 'School portal · Expected notice',
      message:
          'Your assignment feedback is ready. Open the school portal app you normally use to view it.',
      isSuspicious: false,
      explanation:
          'This notice does not demand payment or private codes, and it directs you to an app you already use instead of an unknown link.',
      recommendedAction:
          'Open the portal yourself and check that the notice appears there.',
    ),
    SwipeSafetyCard(
      threatType: 'DoS attack',
      context: 'Network monitor · Service disruption',
      message:
          'A service is receiving an unusual burst of requests and is becoming difficult to reach.',
      isSuspicious: true,
      explanation:
          'A large traffic burst may make a service slow or unavailable. It is an availability issue; this alert alone does not mean data was stolen.',
      recommendedAction:
          'Tell the service owner and avoid repeatedly refreshing the page.',
    ),
    SwipeSafetyCard(
      threatType: 'Password guessing attack',
      context: 'Account security · Sign-in alert',
      message:
          'There were repeated failed sign-in attempts that you did not make.',
      isSuspicious: true,
      explanation:
          'Repeated failed attempts may be someone trying to guess a password. It does not confirm they signed in, but it is worth protecting the account.',
      recommendedAction:
          'Use a unique password, enable MFA, and review recent sign-ins.',
    ),
  ];

  static List<SwipeSafetyCard> shuffledRound(Random random) =>
      List<SwipeSafetyCard>.of(cards)..shuffle(random);
}
