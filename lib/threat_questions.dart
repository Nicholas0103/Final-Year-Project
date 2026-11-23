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

  QuizQuestion getRandomQuestion() {
    final random = Random();
    return questions[random.nextInt(questions.length)];
  }
}

class ThreatGuidance {
  final String title;
  final String explanation;
  final List<String> recommendedActions;

  const ThreatGuidance({
    required this.title,
    required this.explanation,
    required this.recommendedActions,
  });

  static const _deviceScanning = ThreatGuidance(
    title: 'Device scanning',
    explanation:
        'The alert detected activity looking for devices that respond on the network. This can help someone map what is connected, but a scan by itself does not mean your device was accessed or infected.',
    recommendedActions: [
      'Keep device and router software updated',
      'Turn off sharing on public Wi-Fi',
      'Ask the network owner to review repeated scans',
    ],
  );

  static const _portScanning = ThreatGuidance(
    title: 'Port scanning',
    explanation:
        'The alert detected checks for open network ports, which can reveal services running on a device. A scan is usually reconnaissance: it looks for possible entry points, but does not prove that one was used.',
    recommendedActions: [
      'Close services you do not use',
      'Keep apps and devices updated',
      'Ask the network administrator to review unknown scans',
    ],
  );

  static const _phishing = ThreatGuidance(
    title: 'Possible phishing link',
    explanation:
        'The alert matched a link pattern associated with phishing. A fake page may imitate a trusted service to collect passwords, payment details, or personal information. The alert alone cannot confirm that the link was opened or any details were taken.',
    recommendedActions: [
      'Do not open or revisit the link',
      'Use the official app or a saved address',
      'If you entered a password, change it and enable MFA',
    ],
  );

  static const _textScam = ThreatGuidance(
    title: 'Possible text-based scam',
    explanation:
        'The alert matched a message pattern associated with scams sent by SMS or messaging apps. These messages may impersonate a bank or delivery service and pressure you to click, pay, or share a code. The alert does not mean you have been scammed.',
    recommendedActions: [
      'Do not reply, pay, or share a verification code',
      'Verify through the service’s official app',
      'Report and delete the suspicious message',
    ],
  );

  static const _denialOfService = ThreatGuidance(
    title: 'Possible denial-of-service activity',
    explanation:
        'The alert detected a burst of network requests that may overwhelm a device or online service and make it slow or unavailable. This type of activity mainly affects availability; it does not by itself show that personal files were accessed.',
    recommendedActions: [
      'Tell the network or service administrator',
      'Save the alert details for investigation',
      'Do not respond with attack traffic',
    ],
  );

  static const _passwordGuessing = ThreatGuidance(
    title: 'Password-guessing activity',
    explanation:
        'The alert detected repeated attempts to guess a sign-in password. If a password is weak or reused, an attempt may eventually gain access, but this alert alone does not confirm a successful login.',
    recommendedActions: [
      'Use a long, unique password',
      'Enable multi-factor authentication',
      'Change your password if a login was not yours',
    ],
  );

  static const _general = ThreatGuidance(
    title: 'Unexpected network activity',
    explanation:
        'The system recorded a network pattern that may need review. An alert is a signal for investigation, not proof that your device or account was compromised.',
    recommendedActions: [
      'Review the event details',
      'Keep your device and apps updated',
      'Ask the network administrator if activity is unfamiliar',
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
    // 1. Text Scam & Social Engineering (Tier 2) - 10 Questions
    // ------------------------------------------------------------------
    "Text-Based Scam Detected": ThreatEducationData(
      categoryTitle: "⚠️ Social Engineering & Phishing Threat",
      overview:
          "High-risk keywords or unauthorized links detected in incoming payload. These attacks manipulate urgency to trick users into revealing credentials.",
      questions: [
        QuizQuestion(
          question:
              "You receive an SMS stating 'Account suspended. Click here to verify'. What is the safest response?",
          options: [
            "Click immediately to verify",
            "Do not click; verify via official app or customer support",
            "Forward it to a friend to test the link",
          ],
          correctIndex: 1,
          explanation:
              "Legitimate institutions never request sensitive credentials via unverified SMS or HTTP links.",
        ),
        QuizQuestion(
          question:
              "What is a primary tactic used in phishing URLs to deceive victims?",
          options: [
            "Using look-alike domain misspellings (e.g., barclay-login.com)",
            "Using excessively long text strings",
            "Requiring access strictly from desktop computers",
          ],
          correctIndex: 0,
          explanation:
              "Attackers register typo-squatted domains to mimic legitimate service portals.",
        ),
        QuizQuestion(
          question:
              "Why do phishing scams frequently emphasize extreme urgency?",
          options: [
            "To demonstrate efficient customer support",
            "To induce panic and prevent logical evaluation",
            "To speed up SMS delivery times",
          ],
          correctIndex: 1,
          explanation:
              "Artificial urgency is a psychological trigger used in social engineering to bypass critical thinking.",
        ),
        QuizQuestion(
          question:
              "If you accidentally submitted banking details on a suspicious link, what should you do immediately?",
          options: [
            "Close the page and ignore it",
            "Contact your bank to freeze accounts and reset credentials",
            "Wait a few hours to check for unauthorized transactions",
          ],
          correctIndex: 1,
          explanation:
              "Stolen OTPs and card details are exploited instantly; immediate mitigation with your financial vendor is required.",
        ),
        QuizQuestion(
          question:
              "What is the key difference between HTTP and HTTPS regarding phishing threats?",
          options: [
            "HTTPS encrypts transit, but does not guarantee the destination site itself is trustworthy",
            "HTTP provides stronger security than HTTPS",
            "Only HTTPS can load image assets properly",
          ],
          correctIndex: 0,
          explanation:
              "HTTPS encrypts the connection, but attackers can easily issue SSL certificates for malicious phishing domains.",
        ),
        QuizQuestion(
          question:
              "An SMS requests a small RM1 fee via a link to reschedule package delivery. What threat does this indicate?",
          options: [
            "Standard logistics fee collection",
            "Credit card credential harvesting scam (Carding Scam)",
            "A temporary system glitch",
          ],
          correctIndex: 1,
          explanation:
              "Nominal fee requests are disguised traps designed to capture full card details and CVV security codes.",
        ),
        QuizQuestion(
          question: "What does the term 'Smishing' refer to?",
          options: [
            "Phishing attacks conducted specifically via SMS text messages",
            "A physical hardware malware strain",
            "A network port scanning method",
          ],
          correctIndex: 0,
          explanation:
              "Smishing stands for SMS Phishing, one of the most prevalent mobile threat vectors.",
        ),
        QuizQuestion(
          question:
              "What risk is associated with downloading an unverified `.apk` file from a scam text link?",
          options: [
            "It may execute a trojan to spy on SMS and steal banking tokens",
            "It is simply a harmless plain-text document",
            "It automatically cleans phone storage",
          ],
          correctIndex: 0,
          explanation:
              "Side-loaded APKs bypass app store verification and frequently drop banking trojans.",
        ),
        QuizQuestion(
          question:
              "What primary benefit does Multi-Factor Authentication (MFA) provide against phishing?",
          options: [
            "Requires a secondary token even if primary credentials are compromised",
            "Accelerates overall login speeds",
            "Completely eliminates the need for passwords",
          ],
          correctIndex: 0,
          explanation:
              "MFA blocks unauthorized entry even if an attacker harvests the user's primary password.",
        ),
        QuizQuestion(
          question:
              "Which security posture is recommended when receiving unexpected financial or identity requests?",
          options: [
            "Zero Trust: Verify independently before trusting any request",
            "Implicit Trust: Believe presented badges or identity cards",
            "Exploration: Click links to investigate origin",
          ],
          correctIndex: 0,
          explanation:
              "The Zero Trust paradigm mandates strict independent verification prior to granting access or sharing data.",
        ),
      ],
    ),

    // ------------------------------------------------------------------
    // 2. Reconnaissance & Scanning (Tier 1) - 10 Questions
    // ------------------------------------------------------------------
    "Reconnaissance Scan": ThreatEducationData(
      categoryTitle: "🔍 Reconnaissance & Port Scan Threat",
      overview:
          "External host attempting to probe open network ports. This reconnaissance phase precedes targeted system exploitation.",
      questions: [
        QuizQuestion(
          question:
              "What primary objective does an attacker pursue when conducting a Port Scan?",
          options: [
            "To map active services and identify unpatched system vulnerabilities",
            "To immediately exfiltrate internal system files",
            "To optimize target network latency",
          ],
          correctIndex: 0,
          explanation:
              "Port scans map exposed entry points to discover vulnerable services for subsequent attacks.",
        ),
        QuizQuestion(
          question:
              "What security vulnerability is introduced when Universal Plug and Play (UPnP) is active?",
          options: [
            "It may autonomously map internal device ports to the public internet",
            "It completely disables local Wi-Fi connectivity",
            "It disconnects physical network cables",
          ],
          correctIndex: 0,
          explanation:
              "UPnP permits unauthenticated port forwarding, potentially exposing private local services globally.",
        ),
        QuizQuestion(
          question:
              "How does a firewall 'Stealth Mode' mitigate network reconnaissance?",
          options: [
            "It drops unauthorized probe packets without sending ICMP or TCP response packets",
            "It automatically turns off device monitors",
            "It clears local system log records",
          ],
          correctIndex: 0,
          explanation:
              "Stealth mode silences responses, making the target host invisible to basic sweeping tools.",
        ),
        QuizQuestion(
          question:
              "Which open-source tool is widely utilized for network discovery and security auditing?",
          options: ["Nmap", "Notepad++", "VLC Media Player"],
          correctIndex: 0,
          explanation:
              "Nmap is the industry standard for network mapping, port scanning, and OS fingerprinting.",
        ),
        QuizQuestion(
          question:
              "What does a high volume of ICMP Echo Requests (Pings) targeting a subnet signify?",
          options: [
            "An automated sweep identifying active live hosts",
            "An inbound email transmission",
            "Network bandwidth optimization",
          ],
          correctIndex: 0,
          explanation:
              "ICMP sweeping is the preliminary phase used by adversaries to enumerate responsive target hosts.",
        ),
        QuizQuestion(
          question:
              "Which port status indicates an active service listening for incoming connections?",
          options: ["Open", "Closed", "Filtered"],
          correctIndex: 0,
          explanation:
              "An 'Open' port accepts connections, requiring rigorous patch management to prevent exploit execution.",
        ),
        QuizQuestion(
          question:
              "What is the recommended defense for administrative ports like SSH (22) or RDP (3389)?",
          options: [
            "Change default ports and enforce key-based or MFA authentication",
            "Turn off physical display monitors",
            "Leave default settings exposed to the public internet",
          ],
          correctIndex: 0,
          explanation:
              "Altering default ports filters automated script sweeps, while key authentication stops brute-force attempts.",
        ),
        QuizQuestion(
          question:
              "What information is collected during a 'Banner Grabbing' attack?",
          options: [
            "Service application names and exact software version strings",
            "Unencrypted network image files",
            "Local router hardware routing tables",
          ],
          correctIndex: 0,
          explanation:
              "Banner information exposes specific version numbers, allowing attackers to lookup matching CVE exploits.",
        ),
        QuizQuestion(
          question:
              "What action does a Tier 1 security policy typically trigger upon detecting port probes?",
          options: [
            "Audit log creation and event tracking without proactive blocking",
            "Immediate physical system shutdown",
            "Automatic hard drive reformatting",
          ],
          correctIndex: 0,
          explanation:
              "Tier 1 addresses low-severity events through logging to track anomaly trends before active intervention.",
        ),
        QuizQuestion(
          question:
              "How can users minimize device exposure when connected to public Wi-Fi networks?",
          options: [
            "Enable host firewalls and disable local network discovery/sharing",
            "Set the device hostname to their full legal name",
            "Remove local device authentication passwords",
          ],
          correctIndex: 0,
          explanation:
              "Configuring public profile rules blocks inbound SMB and discovery probes from local network peers.",
        ),
      ],
    ),

    // ------------------------------------------------------------------
    // 3. DoS & Flooding Attack (Tier 3) - 10 Questions
    // ------------------------------------------------------------------
    "Critical Attack (SYN Flood)": ThreatEducationData(
      categoryTitle: "🚨 Denial of Service (DoS / SYN Flood)",
      overview:
          "Burst of high-frequency TCP SYN packets detected. The attack exhausts system connection queues, preventing legitimate traffic.",
      questions: [
        QuizQuestion(
          question:
              "How does a TCP SYN Flood exploit the Three-Way Handshake mechanism?",
          options: [
            "It sends SYN requests while suppressing final ACK responses, saturating backlogs",
            "It transmits corrupted payload files",
            "It exploits weak account passwords",
          ],
          correctIndex: 0,
          explanation:
              "Uncompleted handshakes leave connections in SYN_RECV state, consuming memory until new connections are denied.",
        ),
        QuizQuestion(
          question:
              "When a SYN Flood triggers a Tier 3 alert, what action does the IPS module take?",
          options: [
            "Instantly blocks the source IP at the kernel firewall level (iptables)",
            "Dispatches an email notice to the originating host",
            "Closes active browser windows",
          ],
          correctIndex: 0,
          explanation:
              "Tier 3 imposes immediate IPS countermeasures to block malicious traffic at the OS packet filter layer.",
        ),
        QuizQuestion(
          question:
              "What distinguishes a Distributed Denial of Service (DDoS) from a single DoS attack?",
          options: [
            "DDoS originates simultaneously from a botnet of compromised hosts",
            "DDoS targets mobile devices exclusively",
            "DDoS operates without requiring network connectivity",
          ],
          correctIndex: 0,
          explanation:
              "DDoS leverages distributed botnets to multiply traffic volume, making simple single-IP blocks insufficient.",
        ),
        QuizQuestion(
          question:
              "Which kernel-level technique helps mitigate SYN Flood state table exhaustion?",
          options: [
            "SYN Cookies",
            "Automatic system rebooting",
            "Clearing local DNS caches",
          ],
          correctIndex: 0,
          explanation:
              "SYN Cookies encode sequence details into initial responses, removing the need to allocate queue memory during handshakes.",
        ),
        QuizQuestion(
          question:
              "Which core principle of the CIA Triad does a Denial of Service attack target?",
          options: ["Availability", "Confidentiality", "Integrity"],
          correctIndex: 0,
          explanation:
              "DoS attacks focus specifically on disrupting operational Availability by overwhelming host resources.",
        ),
        QuizQuestion(
          question:
              "What does 'Rate Limiting' accomplish when configured on a network firewall?",
          options: [
            "Restricts the maximum allowable connection requests per IP per second",
            "Throttles global file download speeds",
            "Caps monitor refresh rates",
          ],
          correctIndex: 0,
          explanation:
              "Rate limiting throttles traffic bursts exceeding threshold boundaries to prevent buffer saturation.",
        ),
        QuizQuestion(
          question:
              "What mechanism causes resource exhaustion during a UDP Flood attack?",
          options: [
            "Flooding random ports forces continuous host inspection and ICMP unreachable processing",
            "Sending high-definition video streams",
            "Distributing bulk spam emails",
          ],
          correctIndex: 0,
          explanation:
              "UDP floods overwhelm target network interfaces and CPU processing with connectionless datagram processing.",
        ),
        QuizQuestion(
          question:
              "What advantage does 'Dynamic Temporary Blacklisting' offer in IPS design?",
          options: [
            "Mitigates immediate threats while mitigating risks from IP spoofing collateral damage",
            "Eliminates memory overhead completely",
            "Retains records permanently without cleanup",
          ],
          correctIndex: 0,
          explanation:
              "Temporary bans neutralize active floods while preventing legitimate hosts from being permanently locked out if IP spoofing occurred.",
        ),
        QuizQuestion(
          question:
              "Which infrastructure solution is deployed upstream to absorb large-scale volumetric DDoS traffic?",
          options: [
            "Cloud Scrubbing Centers / CDNs (e.g., Cloudflare)",
            "Local unmanaged network switches",
            "External USB storage media",
          ],
          correctIndex: 0,
          explanation:
              "Cloud scrubbing services provide massive edge network capacity to absorb and filter volumetric attack traffic.",
        ),
        QuizQuestion(
          question:
              "What does the 'CIA Triad' stand for in cybersecurity engineering?",
          options: [
            "Confidentiality, Integrity, Availability",
            "Control, Inspection, Auditing",
            "Crypto, Interpretation, Authentication",
          ],
          correctIndex: 0,
          explanation:
              "The CIA Triad forms the foundational framework for evaluating security controls and system protections.",
        ),
      ],
    ),
  };

  static ThreatEducationData getFallbackData() {
    return ThreatEducationData(
      categoryTitle: "🛡️ General Cyber Threat Advisory",
      overview:
          "An unexpected network event was recorded. Maintain active security configurations and verify incoming network traffic.",
      questions: [
        QuizQuestion(
          question:
              "What is the recommended baseline practice when security alerts are generated?",
          options: [
            "Verify event source details and ensure host systems apply current security patches",
            "Ignore warnings and continue operations",
            "Power off hardware immediately",
          ],
          correctIndex: 0,
          explanation:
              "Auditing system logs and applying security updates form essential defenses against persistent vulnerabilities.",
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
    QuickSpotQuestion(
      threatType: 'Text-based scam',
      sender: 'Unknown number',
      message: 'Your bank account will close today. Verify it here.',
      question: 'What is the safest next step?',
      choices: [
        QuickSpotChoice(
          text: 'Open your bank app and check for alerts.',
          level: QuickSpotAnswerLevel.correct,
        ),
        QuickSpotChoice(
          text: 'Ask someone you trust to check the message.',
          level: QuickSpotAnswerLevel.partial,
        ),
        QuickSpotChoice(
          text: 'Tap the link and enter your account details.',
          level: QuickSpotAnswerLevel.incorrect,
        ),
      ],
      explanation:
          'Check through the bank app you already use, not a link in an unexpected text.',
    ),
    QuickSpotQuestion(
      threatType: 'Text-based scam',
      sender: 'Shopee Rewards',
      message: 'You won a new phone. Pay a fee today to claim your prize.',
      question: 'How should you check this offer?',
      choices: [
        QuickSpotChoice(
          text: 'Check the offer in Shopee’s official app.',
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
      threatType: 'Text-based scam',
      sender: 'Instagram Security',
      message: 'Send us your password by message to keep your profile open.',
      question: 'What should you do with this message?',
      choices: [
        QuickSpotChoice(
          text: 'Ignore it and check security in Instagram.',
          level: QuickSpotAnswerLevel.correct,
        ),
        QuickSpotChoice(
          text: 'Ask the sender to prove they work for Instagram.',
          level: QuickSpotAnswerLevel.partial,
        ),
        QuickSpotChoice(
          text: 'Send your password to protect the profile.',
          level: QuickSpotAnswerLevel.incorrect,
        ),
      ],
      explanation:
          'Do not send passwords in messages. Open Instagram yourself to review account security.',
    ),
    QuickSpotQuestion(
      threatType: 'Text-based scam',
      sender: 'DHL Delivery',
      message:
          'Your parcel is waiting. Pay a small redelivery fee using this link.',
      question: 'Where should you check the delivery?',
      choices: [
        QuickSpotChoice(
          text: 'Use the tracking details in DHL’s official app.',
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
          'Check a delivery using the courier’s app or website that you open yourself.',
    ),
    QuickSpotQuestion(
      threatType: 'Text-based scam',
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
      threatType: 'Phishing scam link',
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
      threatType: 'Phishing scam link',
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
      threatType: 'Phishing scam link',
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
      threatType: 'Phishing scam link',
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
          'Use your bank’s official app or the number on your card to check unexpected payment alerts.',
    ),
    QuickSpotQuestion(
      threatType: 'Phishing scam link',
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
    QuickSpotQuestion(
      threatType: 'Password guessing attack',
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
      threatType: 'Password guessing attack',
      sender: 'Instagram Login',
      message: 'A login code arrives, but you are not trying to sign in.',
      question: 'What should you do with the code?',
      choices: [
        QuickSpotChoice(
          text: 'Do not share it; check Instagram security.',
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
      threatType: 'Password guessing attack',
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
      threatType: 'Password guessing attack',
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
      threatType: 'Password guessing attack',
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
      threatType: 'Port scanning',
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
          'A port scan checks network services; the alert alone does not prove a device was accessed.',
    ),
    QuickSpotQuestion(
      threatType: 'Port scanning',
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
          text: 'Scan the source device without permission.',
          level: QuickSpotAnswerLevel.incorrect,
        ),
      ],
      explanation:
          'Let the responsible administrator review unfamiliar network activity using approved tools.',
    ),
    QuickSpotQuestion(
      threatType: 'Port scanning',
      sender: 'School IT Notice',
      message:
          'IT says it will check school computers during a planned update.',
      question: 'How should you respond to the scan?',
      choices: [
        QuickSpotChoice(
          text: 'Check that it matches the school notice.',
          level: QuickSpotAnswerLevel.correct,
        ),
        QuickSpotChoice(
          text: 'Ask a teacher if the maintenance is expected.',
          level: QuickSpotAnswerLevel.partial,
        ),
        QuickSpotChoice(
          text: 'Try to disrupt the school network scan.',
          level: QuickSpotAnswerLevel.incorrect,
        ),
      ],
      explanation:
          'Network checks can be routine. Confirm unexpected activity with school staff.',
    ),
    QuickSpotQuestion(
      threatType: 'Port scanning',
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
          text: 'Open more services to see what they do.',
          level: QuickSpotAnswerLevel.incorrect,
        ),
      ],
      explanation:
          'Ask someone responsible for the network to check unfamiliar services and disable unneeded ones.',
    ),
    QuickSpotQuestion(
      threatType: 'Port scanning',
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
          'Logs help people assess activity; they do not prove a device was compromised.',
    ),
    QuickSpotQuestion(
      threatType: 'Device scanning',
      sender: 'Home Wi-Fi',
      message: 'A new device appears in the list of connected devices.',
      question: 'What should you check first?',
      choices: [
        QuickSpotChoice(
          text: 'Ask your household if they recognize the device.',
          level: QuickSpotAnswerLevel.correct,
        ),
        QuickSpotChoice(
          text: 'Check the device list in your router settings.',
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
      threatType: 'Device scanning',
      sender: 'School IT Notice',
      message: 'School IT is listing computers during a scheduled check.',
      question: 'What is the best way to handle this?',
      choices: [
        QuickSpotChoice(
          text: 'Confirm it matches the school’s IT notice.',
          level: QuickSpotAnswerLevel.correct,
        ),
        QuickSpotChoice(
          text: 'Ask a teacher if the check is planned.',
          level: QuickSpotAnswerLevel.partial,
        ),
        QuickSpotChoice(
          text: 'Try to block the school’s network check.',
          level: QuickSpotAnswerLevel.incorrect,
        ),
      ],
      explanation:
          'Device checks can be part of normal IT work. Confirm the notice if you are unsure.',
    ),
    QuickSpotQuestion(
      threatType: 'Device scanning',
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
          'Use your router’s controls or ask its administrator rather than accessing an unknown device.',
    ),
    QuickSpotQuestion(
      threatType: 'Device scanning',
      sender: 'Network Monitor',
      message: 'A report lists computers that responded on a local network.',
      question: 'What does this report show?',
      choices: [
        QuickSpotChoice(
          text: 'It found devices that responded to the check.',
          level: QuickSpotAnswerLevel.correct,
        ),
        QuickSpotChoice(
          text: 'It may show which devices are currently online.',
          level: QuickSpotAnswerLevel.partial,
        ),
        QuickSpotChoice(
          text: 'It proves every listed computer was hacked.',
          level: QuickSpotAnswerLevel.incorrect,
        ),
      ],
      explanation:
          'A device scan can show which devices respond, but not whether their data was accessed.',
    ),
    QuickSpotQuestion(
      threatType: 'Device scanning',
      sender: 'Unknown number',
      message:
          'Someone says they found your device and asks you to install an app.',
      question: 'What should you do?',
      choices: [
        QuickSpotChoice(
          text: 'Do not install it; ask a trusted adult for help.',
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
          'Do not install apps at a stranger’s request. Ask a trusted adult or device administrator.',
    ),
    QuickSpotQuestion(
      threatType: 'DoS attack',
      sender: 'Google Cloud Status',
      message: 'A website is slow and its status page reports an outage.',
      question: 'What should you do while it is unavailable?',
      choices: [
        QuickSpotChoice(
          text: 'Follow the provider’s status updates and wait.',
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
      threatType: 'DoS attack',
      sender: 'Network Monitor',
      message:
          'A service receives a sudden, unusually large amount of traffic.',
      question: 'What might this alert mean?',
      choices: [
        QuickSpotChoice(
          text: 'The traffic may make the service hard to use.',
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
          'A denial-of-service alert is about service availability; it does not by itself prove data theft.',
    ),
    QuickSpotQuestion(
      threatType: 'DoS attack',
      sender: 'School IT',
      message: 'The school website is unavailable during a reported outage.',
      question: 'What is the safest choice?',
      choices: [
        QuickSpotChoice(
          text: 'Wait for the school’s update before trying again.',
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
          'Repeatedly refreshing can add traffic. Wait for the service owner’s update.',
    ),
    QuickSpotQuestion(
      threatType: 'DoS attack',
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
      threatType: 'DoS attack',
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
    'Port scanning' || 'Device scanning' => 1,
    'Text-based scam' || 'Phishing scam link' => 2,
    'DoS attack' || 'Password guessing attack' => 3,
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
