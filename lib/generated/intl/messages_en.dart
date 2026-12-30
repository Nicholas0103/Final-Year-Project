// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a en locale. All the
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
  String get localeName => 'en';

  static String m0(month, day, count) => "${month} ${day}: ${count}";

  static String m1(error) => "Could not save your answer or XP: ${error}";

  static String m2(unlocked, total) =>
      "${unlocked} of ${total} badges unlocked";

  static String m3(current, total) => "Card ${current} of ${total}";

  static String m4(error) =>
      "Your answer or XP could not be saved. Please try again. (${error})";

  static String m5(error) => "Could not load today\'s challenge: ${error}";

  static String m6(error) =>
      "Could not save your challenge progress. Please try again. (${error})";

  static String m7(error) =>
      "Could not save your review badge progress. Please try again. (${error})";

  static String m8(completed) =>
      "${completed} / 2 Completed · Finish both for +500 XP";

  static String m9(correct, total) =>
      "You got ${correct} out of ${total} right.";

  static String m10(error) => "Could not load daily progress: ${error}";

  static String m11(error) =>
      "Your game is complete, but daily task progress could not be saved: ${error}";

  static String m12(sender) => "From: ${sender}";

  static String m13(level) => "Level ${level} · capped at 100%";

  static String m14(level) => "Level ${level} of 100";

  static String m15(level, percentage) =>
      "Level ${level} = ${percentage}% (Max: 100%)";

  static String m16(count) =>
      "Well done! You completed today\'s ${count} scenarios.";

  static String m17(hours, minutes) => "${hours}h ${minutes}m left";

  static String m18(learned, total) => "${learned} of ${total} learned";

  static String m19(count) =>
      "Live overview of ${count} recorded alerts and your skills.";

  static String m20(maxLength) =>
      "Message cannot exceed ${maxLength} characters.";

  static String m21(minutes) => "${minutes}m left";

  static String m22(count) => ", ${count} partial";

  static String m23(count) => "Peak: ${count}";

  static String m24(month, day, year) => "${month} ${day}, ${year}";

  static String m25(current, total) => "${current} of ${total}";

  static String m26(current, total) => "${current} of ${total}";

  static String m27(share) => "${share}% of answers";

  static String m28(correct, partial, total) =>
      "${correct} correct${partial} of ${total}";

  static String m29(correct, total) => "${correct} correct of ${total}";

  static String m30(correct, total) => "${correct} of ${total} swipes";

  static String m31(tier) => "Tier ${tier}";

  static String m32(count) => "${count} total";

  static String m33(count) => "${count} total events";

  static String m34(action) => "Try this: ${action}";

  static String m35(error) => "Unable to load analytics: ${error}";

  static String m36(error) => "Unable to load swipe game analytics: ${error}";

  static String m37(error) => "Unable to refresh analytics: ${error}";

  static String m38(points) => "${points} XP earned";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "aBankShouldNeverAsk": MessageLookupByLibrary.simpleMessage(
      "A bank should never ask you to send a one-time code in a message",
    ),
    "aBankShouldNeverAsk2": MessageLookupByLibrary.simpleMessage(
      "A bank should never ask for your PIN in a message. Contact the bank using its official app or number.",
    ),
    "aBurstOfConnectionAttempts": MessageLookupByLibrary.simpleMessage(
      "A burst of connection attempts appears in network logs",
    ),
    "aCallerAsksYouTo": MessageLookupByLibrary.simpleMessage(
      "A caller asks you to read out a one-time sign-in code.",
    ),
    "aClassmateSharedAFile": MessageLookupByLibrary.simpleMessage(
      "A classmate shared a file. Sign in here to read it now.",
    ),
    "aDataBreachAlertWarning": MessageLookupByLibrary.simpleMessage(
      "A data breach alert warning your email was exposed",
    ),
    "aDenialofserviceAlertIsAbout": MessageLookupByLibrary.simpleMessage(
      "A denial-of-service alert is about service availability, and it does not by itself prove data theft.",
    ),
    "aDenialofserviceDosAttackOverwhelms": MessageLookupByLibrary.simpleMessage(
      "A denial-of-service (DoS) attack overwhelms a device or online service with fake traffic, making it slow or unavailable for real users.",
    ),
    "aDeviceScanMapsWhich": MessageLookupByLibrary.simpleMessage(
      "A device scan maps which devices are online on the network, not the private files inside them.",
    ),
    "aDeviceTriedSeveralUnused": MessageLookupByLibrary.simpleMessage(
      "A device tried several unused ports and the firewall logged it.",
    ),
    "aDosAttackFloodsA": MessageLookupByLibrary.simpleMessage(
      "A DoS attack floods a device or server with fake traffic until it slows down or crashes for normal users.",
    ),
    "aFakeAppDownloadTricks": MessageLookupByLibrary.simpleMessage(
      "A fake app download tricks you into installing an unverified app file, often an APK sent over chat, that hides spyware inside.",
    ),
    "aFamiliarNameCanBe": MessageLookupByLibrary.simpleMessage(
      "A familiar name can be copied. Confirm unexpected files with the person who sent them.",
    ),
    "aFamiliarVoiceCanBe": MessageLookupByLibrary.simpleMessage(
      "A familiar voice can be cloned; voice alone is not proof of identity",
    ),
    "aForwardedScreenshotClaimsEvery": MessageLookupByLibrary.simpleMessage(
      "A forwarded screenshot claims every Malaysian can collect RM1,000 ",
    ),
    "aFreecurrencyOfferAskingYou": MessageLookupByLibrary.simpleMessage(
      "A free-currency offer asking you to install an unknown file may expose your device or account. Use the official store.",
    ),
    "aFriendMessagesYouOn": MessageLookupByLibrary.simpleMessage(
      "A friend messages you on Instagram asking to borrow money urgently. How should you verify?",
    ),
    "aFriendSuddenlyAsksFor": MessageLookupByLibrary.simpleMessage(
      "A friend suddenly asks for money or a verification code over text",
    ),
    "aHarmlessGlitchInThe": MessageLookupByLibrary.simpleMessage(
      "A harmless glitch in the delivery system",
    ),
    "aKeywordMatchAloneDoes": MessageLookupByLibrary.simpleMessage(
      "A keyword match alone does not prove that a message is a scam.",
    ),
    "aLargeTrafficBurstMay": MessageLookupByLibrary.simpleMessage(
      "A large traffic burst may make a service slow or unavailable. It is an availability issue; this alert alone does not mean data was stolen.",
    ),
    "aLoginCodeArrivesBut": MessageLookupByLibrary.simpleMessage(
      "A login code arrives, but you are not trying to sign in.",
    ),
    "aLongUniquePasswordTakes": MessageLookupByLibrary.simpleMessage(
      "A long unique password takes ages to crack, and Multi-Factor Authentication blocks entry even if a password leaks.",
    ),
    "aNewDeviceAppearsIn": MessageLookupByLibrary.simpleMessage(
      "A new device appears in the list of connected devices.",
    ),
    "aNormalCourierFuelSurcharge": MessageLookupByLibrary.simpleMessage(
      "A normal courier fuel surcharge",
    ),
    "aOnetimeCodeCanLet": MessageLookupByLibrary.simpleMessage(
      "A one-time code can let someone sign in as you. Do not share it with callers.",
    ),
    "aPageAskingForDetails": MessageLookupByLibrary.simpleMessage(
      "A page asking for details the real service never requests",
    ),
    "aPasswordguessingAttackUsesAutomated": MessageLookupByLibrary.simpleMessage(
      "A password-guessing attack uses automated tools to try thousands of passwords until one unlocks your account.",
    ),
    "aPhishingLinkLeadsTo": MessageLookupByLibrary.simpleMessage(
      "A phishing link leads to a fake website pretending to be a trusted company, hoping you will sign in or type private information.",
    ),
    "aPortScanChecksOpen": MessageLookupByLibrary.simpleMessage(
      "A port scan checks open network services, and the alert alone does not prove a device was accessed.",
    ),
    "aPortScanChecksWhich": MessageLookupByLibrary.simpleMessage(
      "A port scan checks which services are listening so the attacker can look for known bugs to exploit later.",
    ),
    "aPracticeAnswerIsNot": MessageLookupByLibrary.simpleMessage(
      "A practice answer is not proof. Verify through a trusted, ",
    ),
    "aPublicSiteIsSlow": MessageLookupByLibrary.simpleMessage(
      "A public site is slow while its provider investigates an incident.",
    ),
    "aQrCodeAsksYou": MessageLookupByLibrary.simpleMessage(
      "A QR code asks you to log in just to view a menu or flyer",
    ),
    "aQrCodeScamHides": MessageLookupByLibrary.simpleMessage(
      "A QR code scam hides a phishing or fake payment link inside a QR code sticker, poster, or image so you cannot see the web address first.",
    ),
    "aQrStickerPastedUnevenly": MessageLookupByLibrary.simpleMessage(
      "A QR sticker pasted unevenly on top of an original sign",
    ),
    "aQuickReplyToMark": MessageLookupByLibrary.simpleMessage(
      "A quick reply to mark your number as active",
    ),
    "aQuizQuestionMustHave": MessageLookupByLibrary.simpleMessage(
      "A quiz question must have a valid correct answer.",
    ),
    "aRansomNoteFileAppears": MessageLookupByLibrary.simpleMessage(
      "A ransom note file appears on your desktop or folders",
    ),
    "aReportShowsOneDevice": MessageLookupByLibrary.simpleMessage(
      "A report shows one device checking several network ports.",
    ),
    "aRoutineMessageInA": MessageLookupByLibrary.simpleMessage(
      "A routine message in a known channel",
    ),
    "aScanIsAnEarly": MessageLookupByLibrary.simpleMessage(
      "A scan is an early warning rather than a confirmed hack, so reviewing the alert and keeping software patched is the right move.",
    ),
    "aScanPingedNearbyLaptops": MessageLookupByLibrary.simpleMessage(
      "A scan pinged nearby laptops in the student lounge.",
    ),
    "aServiceIsOpenOn": MessageLookupByLibrary.simpleMessage(
      "A service is open on your router, but you do not recognize it.",
    ),
    "aServiceIsReceivingAn": MessageLookupByLibrary.simpleMessage(
      "A service is receiving an unusual burst of requests and is becoming difficult to reach.",
    ),
    "aServiceReceivesASudden": MessageLookupByLibrary.simpleMessage(
      "A service receives a sudden, unusually large amount of traffic.",
    ),
    "aSharenowDemandIsNot": MessageLookupByLibrary.simpleMessage(
      "A share-now demand is not evidence that the claim is true",
    ),
    "aShortOnehourCountdownAnd": MessageLookupByLibrary.simpleMessage(
      "A short one-hour countdown and threat of losing your photos are meant to make you panic. Check your real storage status directly inside the official app.",
    ),
    "aSummaryOfAlertsFrom": MessageLookupByLibrary.simpleMessage(
      "A summary of alerts from the same recurring attack activity.",
    ),
    "aTextAsksForA": MessageLookupByLibrary.simpleMessage(
      "A text asks for a tiny RM1 fee via a link to redeliver your parcel. What is the real trap?",
    ),
    "aTextScamUsesSms": MessageLookupByLibrary.simpleMessage(
      "A text scam uses SMS or chat apps to fake a delivery notice, bank alert, or prize and pressure you into acting fast.",
    ),
    "aThisWillDirectlyDamage": MessageLookupByLibrary.simpleMessage(
      "A. This will directly damage the computer GPU hardware",
    ),
    "aToolChecksWhichDevices": MessageLookupByLibrary.simpleMessage(
      "A tool checks which devices are online",
    ),
    "aVoiceNoteThatSounds": MessageLookupByLibrary.simpleMessage(
      "A voice note that sounds like your cousin says they are stranded ",
    ),
    "aWayToImpersonateYou": MessageLookupByLibrary.simpleMessage(
      "A way to impersonate you and scam your friends",
    ),
    "aWebAdCannotReliably": MessageLookupByLibrary.simpleMessage(
      "A web ad cannot reliably diagnose your device this way. Close it and use security tools you already trust.",
    ),
    "aWebsiteIsSlowAnd": MessageLookupByLibrary.simpleMessage(
      "A website is slow and its status page reports an outage.",
    ),
    "accessToAnAccountThey": MessageLookupByLibrary.simpleMessage(
      "Access to an account they can take over",
    ),
    "accessToYourContactsPhotos": MessageLookupByLibrary.simpleMessage(
      "Access to your contacts, photos, and notifications",
    ),
    "accountImpersonation": MessageLookupByLibrary.simpleMessage(
      "Account Impersonation",
    ),
    "accountImpersonationHappensWhenScammer": MessageLookupByLibrary.simpleMessage(
      "Account impersonation happens when scammers copy a friend or creator profile, or hijack their real account, to ask you for cash or login codes.",
    ),
    "accountLockoutsThatYouDid": MessageLookupByLibrary.simpleMessage(
      "Account lockouts that you did not cause",
    ),
    "accountSecuritySigninAlert": MessageLookupByLibrary.simpleMessage(
      "Account security · Sign-in alert",
    ),
    "accountSettings": MessageLookupByLibrary.simpleMessage("Account Settings"),
    "accuracy": MessageLookupByLibrary.simpleMessage("ACCURACY"),
    "activityCalendar": MessageLookupByLibrary.simpleMessage(
      "Activity Calendar",
    ),
    "activityOnDate": m0,
    "addOurFreeExtensionTo": MessageLookupByLibrary.simpleMessage(
      "Add our free extension to unblock all movies and read and change all your data on every website you visit.",
    ),
    "aggregated": MessageLookupByLibrary.simpleMessage("AGGREGATED"),
    "aiAssessmentTooltip": MessageLookupByLibrary.simpleMessage(
      "Assessed in real time by Google Gemini AI.",
    ),
    "aiLangsungAtauMenganalisisMesej": MessageLookupByLibrary.simpleMessage(
      "AI langsung atau menganalisis mesej sebenar. Jangan masukkan ",
    ),
    "aiPowered": MessageLookupByLibrary.simpleMessage("AI Powered"),
    "aiResponseContainedAnInvalid": MessageLookupByLibrary.simpleMessage(
      "AI response contained an invalid list.",
    ),
    "aiResponseDidNotContain": MessageLookupByLibrary.simpleMessage(
      "AI response did not contain JSON.",
    ),
    "aiResponseHadAnInvalid": MessageLookupByLibrary.simpleMessage(
      "AI response had an invalid risk level.",
    ),
    "aiResponseOmittedRequiredGuidance": MessageLookupByLibrary.simpleMessage(
      "AI response omitted required guidance.",
    ),
    "aiResponseWasNotA": MessageLookupByLibrary.simpleMessage(
      "AI response was not a JSON object.",
    ),
    "aiUnavailableFallbackNotice": MessageLookupByLibrary.simpleMessage(
      "AI could not respond (for example, because of no internet connection or a timeout). The result below uses local rules and may miss scams.",
    ),
    "alertArchivist": MessageLookupByLibrary.simpleMessage("Alert Archivist"),
    "alertNotifications": MessageLookupByLibrary.simpleMessage(
      "Alert notifications",
    ),
    "alertNotificationsAreTurnedOff": MessageLookupByLibrary.simpleMessage(
      "Alert notifications are turned off on this device.",
    ),
    "alertNotificationsAreTurnedOff2": MessageLookupByLibrary.simpleMessage(
      "Alert notifications are turned off.",
    ),
    "alertOutcomes": MessageLookupByLibrary.simpleMessage("Alert Outcomes"),
    "alertTheNetworkOrService": MessageLookupByLibrary.simpleMessage(
      "Alert the network or service admin",
    ),
    "alertWatcher": MessageLookupByLibrary.simpleMessage("Alert Watcher"),
    "alerts": MessageLookupByLibrary.simpleMessage("alerts"),
    "alertsCaptured": MessageLookupByLibrary.simpleMessage("Alerts captured"),
    "alertsGroupedByTheDay": MessageLookupByLibrary.simpleMessage(
      "Alerts grouped by the day they were recorded",
    ),
    "alertsOverTime": MessageLookupByLibrary.simpleMessage("Alerts Over Time"),
    "allAlertFieldsHaveRecorded": MessageLookupByLibrary.simpleMessage(
      "All alert fields have recorded values.",
    ),
    "allQuietNewAlertsWill": MessageLookupByLibrary.simpleMessage(
      "All quiet. New alerts will appear here.",
    ),
    "allRanks": MessageLookupByLibrary.simpleMessage("All ranks"),
    "allRanks2": MessageLookupByLibrary.simpleMessage("ALL RANKS"),
    "allSavedPasswordsStoredOn": MessageLookupByLibrary.simpleMessage(
      "All saved passwords stored on those laptops.",
    ),
    "allTiers": MessageLookupByLibrary.simpleMessage("All tiers"),
    "alwaysCallOrVoiceverifyBefore": MessageLookupByLibrary.simpleMessage(
      "Always call or voice-verify before sending money to a friend",
    ),
    "anAlertRecordsSeveralService": MessageLookupByLibrary.simpleMessage(
      "An alert records several service checks close together",
    ),
    "anAppIsActivelyListening": MessageLookupByLibrary.simpleMessage(
      "An app is actively listening for connections",
    ),
    "anExplanationOfTheDetected": MessageLookupByLibrary.simpleMessage(
      "An explanation of the detected threat.",
    ),
    "anOpenPortAcceptsIncoming": MessageLookupByLibrary.simpleMessage(
      "An open port accepts incoming traffic for a specific app or service, so that app needs to stay updated.",
    ),
    "anUnfamiliarDeviceIsChecking": MessageLookupByLibrary.simpleMessage(
      "An unfamiliar device is checking many connection points on your home router.",
    ),
    "anUnusualNetworkEventWas": MessageLookupByLibrary.simpleMessage(
      "An unusual network event was recorded. Stay alert, check what happened, and keep your device settings locked down.",
    ),
    "anUpfrontFeeIsRequested": MessageLookupByLibrary.simpleMessage(
      "An upfront fee is requested through an informal payment channel",
    ),
    "anUrgentRequestForMoney": MessageLookupByLibrary.simpleMessage(
      "An urgent request for money and pressure to avoid a call",
    ),
    "analysisNotice": MessageLookupByLibrary.simpleMessage("Analysis Notice"),
    "analyzeMessage": MessageLookupByLibrary.simpleMessage("Analyze Message"),
    "analyzeSuspiciousMessagesAndLinks": MessageLookupByLibrary.simpleMessage(
      "Analyze suspicious messages and links",
    ),
    "analyzing": MessageLookupByLibrary.simpleMessage("Analyzing..."),
    "ancamanSegeraDanPautanYang": MessageLookupByLibrary.simpleMessage(
      "Ancaman segera dan pautan yang tidak dikenali",
    ),
    "anggapDakwaanItuBelumDisahkan": MessageLookupByLibrary.simpleMessage(
      "Anggap dakwaan itu belum disahkan, bukan terus benar atau palsu. ",
    ),
    "answer100QuickTests": MessageLookupByLibrary.simpleMessage(
      "Answer 100 Quick Tests.",
    ),
    "answer100SwipeSafetyScenarios": MessageLookupByLibrary.simpleMessage(
      "Answer 100 Swipe Safety scenarios correctly.",
    ),
    "answer10QuickTests": MessageLookupByLibrary.simpleMessage(
      "Answer 10 Quick Tests.",
    ),
    "answer10SwipeSafetyScenarios": MessageLookupByLibrary.simpleMessage(
      "Answer 10 Swipe Safety scenarios correctly.",
    ),
    "answer200SwipeSafetyScenarios": MessageLookupByLibrary.simpleMessage(
      "Answer 200 Swipe Safety scenarios correctly.",
    ),
    "answer25QuickTests": MessageLookupByLibrary.simpleMessage(
      "Answer 25 Quick Tests.",
    ),
    "answer30SwipeSafetyScenarios": MessageLookupByLibrary.simpleMessage(
      "Answer 30 Swipe Safety scenarios correctly.",
    ),
    "answer500QuickTests": MessageLookupByLibrary.simpleMessage(
      "Answer 500 Quick Tests.",
    ),
    "answer50QuickTests": MessageLookupByLibrary.simpleMessage(
      "Answer 50 Quick Tests.",
    ),
    "answer50SwipeSafetyScenarios": MessageLookupByLibrary.simpleMessage(
      "Answer 50 Swipe Safety scenarios correctly.",
    ),
    "answer5QuickTests": MessageLookupByLibrary.simpleMessage(
      "Answer 5 Quick Tests.",
    ),
    "answerAShortQuestionTo": MessageLookupByLibrary.simpleMessage(
      "Answer a short question to learn about this threat.",
    ),
    "answerSaveFailed": m1,
    "answerYourFirstQuickTest": MessageLookupByLibrary.simpleMessage(
      "Answer your first Quick Test.",
    ),
    "antivirusAlertsOrSecurityTools": MessageLookupByLibrary.simpleMessage(
      "Antivirus alerts or security tools turning off by themselves",
    ),
    "apakahTindakanAndaTerhadapMesej": MessageLookupByLibrary.simpleMessage(
      "Apakah tindakan anda terhadap mesej ini?",
    ),
    "apexCyberMaster": MessageLookupByLibrary.simpleMessage(
      "Apex Cyber Master",
    ),
    "apexMaster": MessageLookupByLibrary.simpleMessage("Apex Master"),
    "appLanguage": MessageLookupByLibrary.simpleMessage("App language"),
    "appUnusualNetworkPattern": MessageLookupByLibrary.simpleMessage(
      "The app logged an unusual network pattern that may need a quick check. It is a clue to inspect, not automatic proof of an attack—stay alert and verify what happened.",
    ),
    "apply": MessageLookupByLibrary.simpleMessage("Apply"),
    "approveTheResetToFind": MessageLookupByLibrary.simpleMessage(
      "Approve the reset to find out who asked.",
    ),
    "appsWillLogYouOut": MessageLookupByLibrary.simpleMessage(
      "Apps will log you out every ten minutes",
    ),
    "april": MessageLookupByLibrary.simpleMessage("April"),
    "aprilShort": MessageLookupByLibrary.simpleMessage("Apr"),
    "askAFamilyMemberIf": MessageLookupByLibrary.simpleMessage(
      "Ask a family member if the notice looks real.",
    ),
    "askANetworkAdministratorTo": MessageLookupByLibrary.simpleMessage(
      "Ask a network administrator to review the alert",
    ),
    "askATeacherIfThe": MessageLookupByLibrary.simpleMessage(
      "Ask a teacher if the maintenance is expected.",
    ),
    "askATrustedAdultBefore": MessageLookupByLibrary.simpleMessage(
      "Ask a trusted adult before replying to them.",
    ),
    "askSomeoneResponsibleForThe": MessageLookupByLibrary.simpleMessage(
      "Ask someone responsible for the network to check unfamiliar services and disable unneeded ones.",
    ),
    "askSomeoneYouTrustTo": MessageLookupByLibrary.simpleMessage(
      "Ask someone you trust to check the message.",
    ),
    "askTheNetworkAdminIf": MessageLookupByLibrary.simpleMessage(
      "Ask the network admin if anything looks off",
    ),
    "askTheNetworkAdminTo": MessageLookupByLibrary.simpleMessage(
      "Ask the network admin to review unknown scans",
    ),
    "askTheNetworkAdministratorTo": MessageLookupByLibrary.simpleMessage(
      "Ask the network administrator to review the alert.",
    ),
    "askTheNetworkOwnerTo": MessageLookupByLibrary.simpleMessage(
      "Ask the network owner to review repeated scans",
    ),
    "askTheRouterAdministratorTo": MessageLookupByLibrary.simpleMessage(
      "Ask the router administrator to identify it.",
    ),
    "askTheSenderIfThey": MessageLookupByLibrary.simpleMessage(
      "Ask the sender if they shipped a parcel to you.",
    ),
    "askTheSenderToProve": MessageLookupByLibrary.simpleMessage(
      "Ask the sender to prove they work for Discord.",
    ),
    "askWhoTheyAreBefore": MessageLookupByLibrary.simpleMessage(
      "Ask who they are before sharing anything.",
    ),
    "askYouToAllowInstalls": MessageLookupByLibrary.simpleMessage(
      "Ask you to allow installs from unknown sources",
    ),
    "askYouToTransferMoney": MessageLookupByLibrary.simpleMessage(
      "Ask you to transfer money or forward an SMS code they sent by mistake",
    ),
    "askYourHouseholdIfThey": MessageLookupByLibrary.simpleMessage(
      "Ask your household if they recognize the device.",
    ),
    "assessmentResult": MessageLookupByLibrary.simpleMessage(
      "ASSESSMENT RESULT",
    ),
    "attackersMayFakeIpsBelonging": MessageLookupByLibrary.simpleMessage(
      "Attackers may fake IPs belonging to innocent users",
    ),
    "attackersScanForDevicesRunning": MessageLookupByLibrary.simpleMessage(
      "Attackers scan for devices running outdated software because those known bugs are easy to break into.",
    ),
    "attackersSendALargeNumber": MessageLookupByLibrary.simpleMessage(
      "Attackers send a large number of ICMP Echo Request packets to your public or local IP address. If your device responds, the attacker confirms that the IP is active and can then proceed with port scanning or exploitation.",
    ),
    "attackersUseAutomatedScriptsTo": MessageLookupByLibrary.simpleMessage(
      "Attackers use automated scripts to guess passwords rapidly until one matches the account.",
    ),
    "august": MessageLookupByLibrary.simpleMessage("August"),
    "augustShort": MessageLookupByLibrary.simpleMessage("Aug"),
    "automatedChecksCanMissContext": MessageLookupByLibrary.simpleMessage(
      "Automated checks can miss context, impersonation, or new tactics.",
    ),
    "availability": MessageLookupByLibrary.simpleMessage("Availability"),
    "avoidClickingShadyLinksThat": MessageLookupByLibrary.simpleMessage(
      "Avoid clicking shady links that log your home IP address",
    ),
    "avoidExposingAdminPortsTo": MessageLookupByLibrary.simpleMessage(
      "Avoid exposing admin ports to the public internet",
    ),
    "avoidPiratedGamesCrackedSoftware": MessageLookupByLibrary.simpleMessage(
      "Avoid pirated games, cracked software, and cheat tools",
    ),
    "avoidScanningQrCodesSent": MessageLookupByLibrary.simpleMessage(
      "Avoid scanning QR codes sent in unexpected emails or DMs",
    ),
    "avoidTheShortenedLinkVisit": MessageLookupByLibrary.simpleMessage(
      "Avoid the shortened link; visit the official website directly.",
    ),
    "bItExposesTheHost": MessageLookupByLibrary.simpleMessage(
      "B. It exposes the host as online and makes it vulnerable to DDoS or further scanning",
    ),
    "back": MessageLookupByLibrary.simpleMessage("Back"),
    "backUpImportantSchoolWork": MessageLookupByLibrary.simpleMessage(
      "Back up important school work and photos to cloud or external storage",
    ),
    "badgesUnlocked": m2,
    "bahasaMelayu": MessageLookupByLibrary.simpleMessage("Bahasa Melayu"),
    "bankAktivitiLuarBiasaDikesan": MessageLookupByLibrary.simpleMessage(
      "BANK: Aktiviti luar biasa dikesan. Sahkan akaun anda sekarang di ",
    ),
    "bankCardDetailsOrPersonal": MessageLookupByLibrary.simpleMessage(
      "Bank card details or personal info",
    ),
    "bankSupport": MessageLookupByLibrary.simpleMessage("Bank Support"),
    "bankSuspensionMessage": MessageLookupByLibrary.simpleMessage(
      "Dear Customer,\n\nYour online banking access will be suspended today due to unusual login activity. Open the attached HTML form and enter your password to keep your account active.\n\nRegards,\nAccount Security Team",
    ),
    "bankTidakSepatutnyaMemintaKod": MessageLookupByLibrary.simpleMessage(
      "Bank tidak sepatutnya meminta kod sekali guna melalui mesej",
    ),
    "bankUnusualActivityDetectedVerify": MessageLookupByLibrary.simpleMessage(
      "BANK: Unusual activity detected. Verify your account now at ",
    ),
    "bayarYuranPendaftaranRm80Melalui": MessageLookupByLibrary.simpleMessage(
      "Bayar yuran pendaftaran RM80 melalui e-dompet hari ini untuk ",
    ),
    "bayaranPendahuluanDimintaMelaluiSalura":
        MessageLookupByLibrary.simpleMessage(
          "Bayaran pendahuluan diminta melalui saluran pembayaran tidak rasmi",
        ),
    "becauseAttackersCanSpoofSource": MessageLookupByLibrary.simpleMessage(
      "Because attackers can spoof source IP addresses, timed bans stop the flood without locking out real users forever.",
    ),
    "berlatihSemula": MessageLookupByLibrary.simpleMessage("Berlatih semula"),
    "blockAnIpAddressFor": MessageLookupByLibrary.simpleMessage(
      "Block an IP address for the first time.",
    ),
    "blockAndDeleteSuspiciousTexts": MessageLookupByLibrary.simpleMessage(
      "Block and delete suspicious texts right away",
    ),
    "blockAndReportTheSender": MessageLookupByLibrary.simpleMessage(
      "Block and report the sender inside the messaging app",
    ),
    "blockSourceIp": MessageLookupByLibrary.simpleMessage("BLOCK SOURCE IP"),
    "blockTheScanningIpOn": MessageLookupByLibrary.simpleMessage(
      "Block the scanning IP on your firewall",
    ),
    "blocked": MessageLookupByLibrary.simpleMessage("Blocked"),
    "blockedByFirewall": MessageLookupByLibrary.simpleMessage(
      "Blocked by firewall",
    ),
    "blockedTier3ThreatsDo": MessageLookupByLibrary.simpleMessage(
      "Blocked Tier 3 threats do not lower your score.",
    ),
    "blockingStatusUnavailable": MessageLookupByLibrary.simpleMessage(
      "Blocking status unavailable",
    ),
    "bothTasksDoneBonusReady": MessageLookupByLibrary.simpleMessage(
      "Both tasks done · bonus ready to claim",
    ),
    "bothTasksDoneXpEarned": MessageLookupByLibrary.simpleMessage(
      "Both tasks done · +500 XP earned",
    ),
    "botsConstantlyScanDefaultRemote": MessageLookupByLibrary.simpleMessage(
      "Bots constantly scan default remote ports, so turning them off when unused or locking them with MFA stops easy break-ins.",
    ),
    "breakIntoHighvalueAccountsLike": MessageLookupByLibrary.simpleMessage(
      "Break into high-value accounts like email, banking, or gaming",
    ),
    "breakdown": MessageLookupByLibrary.simpleMessage("Breakdown"),
    "broAreYouStillJoining": MessageLookupByLibrary.simpleMessage(
      "Bro are you still joining futsal at 8 tonight? I can grab a drink for you on the way.",
    ),
    "browserUpdateMessage": MessageLookupByLibrary.simpleMessage(
      "Critical Browser Update Required! Download Update_Patch.exe now or your browser will stop working.",
    ),
    "browserWarningsAboutUnsafeOr": MessageLookupByLibrary.simpleMessage(
      "Browser warnings about unsafe or invalid certificates",
    ),
    "buildAMapOfEvery": MessageLookupByLibrary.simpleMessage(
      "Build a map of every online device",
    ),
    "buildYourScoreToUnlock": MessageLookupByLibrary.simpleMessage(
      "Build your score to unlock the next rank.",
    ),
    "buildYourSkillsToSpot": MessageLookupByLibrary.simpleMessage(
      "Build your skills to spot internet threats and scams.",
    ),
    "byLeavingThousandsOfHalfopen": MessageLookupByLibrary.simpleMessage(
      "By leaving thousands of half-open connections waiting, the target runs out of memory for real connections.",
    ),
    "cItWillAutomaticallyLeak": MessageLookupByLibrary.simpleMessage(
      "C. It will automatically leak mobile banking passwords",
    ),
    "cafePublicWifi": MessageLookupByLibrary.simpleMessage("Cafe Public Wi-Fi"),
    "callOrVoiceNoteThem": MessageLookupByLibrary.simpleMessage(
      "Call or voice note them on another app first",
    ),
    "callTheNumberOnYour": MessageLookupByLibrary.simpleMessage(
      "Call the number on your bank card for help.",
    ),
    "callYourBankOrEwallet": MessageLookupByLibrary.simpleMessage(
      "Call your bank or e-wallet provider from another phone to freeze accounts",
    ),
    "callYourBankRightAway": MessageLookupByLibrary.simpleMessage(
      "Call your bank right away to freeze the card",
    ),
    "callYourBankToFreeze": MessageLookupByLibrary.simpleMessage(
      "Call your bank to freeze your card if you paid",
    ),
    "callYourFriendOnTheir": MessageLookupByLibrary.simpleMessage(
      "Call your friend on their real phone number to warn them",
    ),
    "campusItScheduledMaintenance": MessageLookupByLibrary.simpleMessage(
      "Campus IT · Scheduled maintenance",
    ),
    "campusLibrary": MessageLookupByLibrary.simpleMessage("Campus Library"),
    "campusWifiMonitor": MessageLookupByLibrary.simpleMessage(
      "Campus Wi-Fi Monitor",
    ),
    "cancel": MessageLookupByLibrary.simpleMessage("Cancel"),
    "cardPaymentsSentToA": MessageLookupByLibrary.simpleMessage(
      "Card payments sent to a scammer account",
    ),
    "cardProgress": m3,
    "catchThePressureTacticsIn": MessageLookupByLibrary.simpleMessage(
      "Catch the pressure tactics in suspicious texts",
    ),
    "categoryAttack": MessageLookupByLibrary.simpleMessage("ATTACK"),
    "categoryScam": MessageLookupByLibrary.simpleMessage("SCAM"),
    "categoryScanning": MessageLookupByLibrary.simpleMessage("SCANNING"),
    "categoryThreat": MessageLookupByLibrary.simpleMessage("THREAT"),
    "causeFrustratingLagAndDelays": MessageLookupByLibrary.simpleMessage(
      "Cause frustrating lag and delays during peak use",
    ),
    "challengeAnswerSaveFailed": m4,
    "challengeLoadFailed": m5,
    "challengeProgressSaveFailed": m6,
    "challengeReviewBadgeSaveFailed": m7,
    "challengeReviewIdentifyFailed": MessageLookupByLibrary.simpleMessage(
      "Could not identify this review. Please restart it.",
    ),
    "changeLanguageToBahasaMelayu": MessageLookupByLibrary.simpleMessage(
      "Change language to Bahasa Melayu",
    ),
    "changeLanguageToEnglish": MessageLookupByLibrary.simpleMessage(
      "Change language to English",
    ),
    "changePasswordsForAnyAccounts": MessageLookupByLibrary.simpleMessage(
      "Change passwords for any accounts opened on that network",
    ),
    "changeThePasswordOnEvery": MessageLookupByLibrary.simpleMessage(
      "Change the password on every account that used that same password",
    ),
    "changeTheSharedPasswordEvery": MessageLookupByLibrary.simpleMessage(
      "Change the shared password every few months.",
    ),
    "changeYourAccountPasswordRight": MessageLookupByLibrary.simpleMessage(
      "Change your account password right away",
    ),
    "changeYourMainPasswordsUsing": MessageLookupByLibrary.simpleMessage(
      "Change your main passwords using a separate clean device",
    ),
    "changeYourPasswordAndTurn": MessageLookupByLibrary.simpleMessage(
      "Change your password and turn on MFA if entered",
    ),
    "changeYourPasswordIfSignins": MessageLookupByLibrary.simpleMessage(
      "Change your password if sign-ins look unfamiliar",
    ),
    "changeYourPasswordIfYou": MessageLookupByLibrary.simpleMessage(
      "Change your password if you entered account details",
    ),
    "changeYourPasswordImmediatelyIn": MessageLookupByLibrary.simpleMessage(
      "Change your password immediately in the official app",
    ),
    "changeYourPasswordInGoogle": MessageLookupByLibrary.simpleMessage(
      "Change your password in Google settings.",
    ),
    "changeYourPasswordInThe": MessageLookupByLibrary.simpleMessage(
      "Change your password in the official app if you shared it",
    ),
    "changeYourPasswordOnThe": MessageLookupByLibrary.simpleMessage(
      "Change your password on the official app if you entered it",
    ),
    "changeYourPasswordRightAway": MessageLookupByLibrary.simpleMessage(
      "Change your password right away if you shared any login code",
    ),
    "changeYourWifiPasswordIf": MessageLookupByLibrary.simpleMessage(
      "Change your Wi-Fi password if an unknown device is on it",
    ),
    "checkADeliveryUsingThe": MessageLookupByLibrary.simpleMessage(
      "Check a delivery using the courier app or website that you open yourself.",
    ),
    "checkAppPermissionsBeforeTapping": MessageLookupByLibrary.simpleMessage(
      "Check app permissions before tapping Allow",
    ),
    "checkBillingInYourGoogle": MessageLookupByLibrary.simpleMessage(
      "Check billing in your Google account directly.",
    ),
    "checkBreachNotificationAlertsWhen": MessageLookupByLibrary.simpleMessage(
      "Check breach notification alerts when a site you use gets hacked",
    ),
    "checkConnectionAndTryAgain": MessageLookupByLibrary.simpleMessage(
      "Check your connection and try again.",
    ),
    "checkDeliveryOrBankUpdates": MessageLookupByLibrary.simpleMessage(
      "Check delivery or bank updates inside their official apps",
    ),
    "checkIfAPublicQr": MessageLookupByLibrary.simpleMessage(
      "Check if a public QR code is a sticker placed over another sign",
    ),
    "checkIfTheScanWas": MessageLookupByLibrary.simpleMessage(
      "Check if the scan was an approved security test",
    ),
    "checkRelevantOfficialSourcesBefore": MessageLookupByLibrary.simpleMessage(
      "Check relevant official sources before sharing it.",
    ),
    "checkShopeeOfficialAppOffer": MessageLookupByLibrary.simpleMessage(
      "Check the offer inside Shopee\'s official app.",
    ),
    "checkStorageWarningsInThe": MessageLookupByLibrary.simpleMessage(
      "Check storage warnings in the service you open directly, not through a pressured link.",
    ),
    "checkThatTheActivityMatches": MessageLookupByLibrary.simpleMessage(
      "Check that the activity matches the school notice.",
    ),
    "checkThatYourRecoveryEmail": MessageLookupByLibrary.simpleMessage(
      "Check that your recovery email and phone number are still yours",
    ),
    "checkTheAlertDetailsAnd": MessageLookupByLibrary.simpleMessage(
      "Check the alert details and update your apps",
    ),
    "checkTheDeviceDetailsIn": MessageLookupByLibrary.simpleMessage(
      "Check the device details in your router settings.",
    ),
    "checkTheEventDetails": MessageLookupByLibrary.simpleMessage(
      "Check the event details",
    ),
    "checkTheFullWebAddress": MessageLookupByLibrary.simpleMessage(
      "Check the full web address before logging in",
    ),
    "checkThroughTheOfficialApp": MessageLookupByLibrary.simpleMessage(
      "Check through the official app or website",
    ),
    "checkThroughTheOfficialApp2": MessageLookupByLibrary.simpleMessage(
      "Check through the official app you already use, not a link in an unexpected text.",
    ),
    "checkWhereAQrCode": MessageLookupByLibrary.simpleMessage(
      "Check where a QR code leads before scanning",
    ),
    "checkWhetherYouExpectedA": MessageLookupByLibrary.simpleMessage(
      "Check whether you expected a file from them.",
    ),
    "checkWhichNetworkServicesAre": MessageLookupByLibrary.simpleMessage(
      "Check which network services are exposed",
    ),
    "checkWhichPortsReplyAs": MessageLookupByLibrary.simpleMessage(
      "Check which ports reply as open or closed",
    ),
    "checkYourConnectionThenTry": MessageLookupByLibrary.simpleMessage(
      "Check your connection, then try again.",
    ),
    "checkYourRouterAndAsk": MessageLookupByLibrary.simpleMessage(
      "Check your router and ask people who use the network. Do not try to access an unknown device.",
    ),
    "checking": MessageLookupByLibrary.simpleMessage("Checking..."),
    "checkingFirewallStatus": MessageLookupByLibrary.simpleMessage(
      "Checking firewall status…",
    ),
    "checkingTheAlertSourceAnd": MessageLookupByLibrary.simpleMessage(
      "Checking the alert source and keeping your software patched stops most common threats before they spread.",
    ),
    "checkingYourAnswer": MessageLookupByLibrary.simpleMessage(
      "Checking your answer…",
    ),
    "chinese": MessageLookupByLibrary.simpleMessage("Chinese"),
    "chooseATier": MessageLookupByLibrary.simpleMessage("Choose a tier"),
    "chooseAppLanguage": MessageLookupByLibrary.simpleMessage(
      "Choose your preferred app language.",
    ),
    "chooseDate": MessageLookupByLibrary.simpleMessage("Choose date"),
    "chooseWhetherNetawareCanSend": MessageLookupByLibrary.simpleMessage(
      "Choose whether NetAware can send alert notifications to this device.",
    ),
    "clear": MessageLookupByLibrary.simpleMessage("Clear"),
    "clearAlerts": MessageLookupByLibrary.simpleMessage("Clear alerts"),
    "cloneAFriendProfilePhoto": MessageLookupByLibrary.simpleMessage(
      "Clone a friend profile photo and username or take over their login",
    ),
    "close": MessageLookupByLibrary.simpleMessage("Close"),
    "closeGame": MessageLookupByLibrary.simpleMessage("Close game"),
    "closeOrTurnOffServices": MessageLookupByLibrary.simpleMessage(
      "Close or turn off services you do not use",
    ),
    "closeTheBrowserTabAnd": MessageLookupByLibrary.simpleMessage(
      "Close the browser tab and hope for the best",
    ),
    "closeThePageRightAway": MessageLookupByLibrary.simpleMessage(
      "Close the page right away without typing anything",
    ),
    "closeTheRankList": MessageLookupByLibrary.simpleMessage(
      "Close the rank list.",
    ),
    "closeTheWebpageImmediatelyWithout": MessageLookupByLibrary.simpleMessage(
      "Close the webpage immediately without logging in or paying",
    ),
    "closeThreatDetails": MessageLookupByLibrary.simpleMessage(
      "Close threat details.",
    ),
    "cloudFilesDeletedMessage": MessageLookupByLibrary.simpleMessage(
      "“Your files will be deleted today. Sign in here immediately to keep them.”",
    ),
    "cloudStorageUnexpectedMessage": MessageLookupByLibrary.simpleMessage(
      "Cloud Storage · Unexpected message",
    ),
    "cloudStorageWarningMessage": MessageLookupByLibrary.simpleMessage(
      "Warning,\n\nYour cloud storage is 100% full. Log in using the attached verification link within 1 hour or all your synced photos and files will be permanently deleted.\n\nThanks,\nCloud Storage Support",
    ),
    "codingWorkshopMessage": MessageLookupByLibrary.simpleMessage(
      "Sponsored: Free coding workshop for students. See the schedule on your school\'s learning portal.",
    ),
    "collectDetailsThatMakeScam": MessageLookupByLibrary.simpleMessage(
      "Collect details that make scam messages look real",
    ),
    "compareCluesToIdentifyThe": MessageLookupByLibrary.simpleMessage(
      "Compare clues to identify the exact software version",
    ),
    "complete100BlockOrUnblock": MessageLookupByLibrary.simpleMessage(
      "Complete 100 block or unblock actions.",
    ),
    "complete10BlockOrUnblock": MessageLookupByLibrary.simpleMessage(
      "Complete 10 block or unblock actions.",
    ),
    "complete200BlockOrUnblock": MessageLookupByLibrary.simpleMessage(
      "Complete 200 block or unblock actions.",
    ),
    "complete500BlockOrUnblock": MessageLookupByLibrary.simpleMessage(
      "Complete 500 block or unblock actions.",
    ),
    "complete50BlockOrUnblock": MessageLookupByLibrary.simpleMessage(
      "Complete 50 block or unblock actions.",
    ),
    "completedTasksFinishBoth": m8,
    "completedToday": MessageLookupByLibrary.simpleMessage("Completed today"),
    "confidentiality": MessageLookupByLibrary.simpleMessage("Confidentiality"),
    "confirmWithYourClassmateAnother": MessageLookupByLibrary.simpleMessage(
      "Confirm with your classmate another way.",
    ),
    "connectToAnOpenPort": MessageLookupByLibrary.simpleMessage(
      "Connect to an open port on your device",
    ),
    "connectToTheDeviceTo": MessageLookupByLibrary.simpleMessage(
      "Connect to the device to inspect its files.",
    ),
    "connectionAttemptsUsingOddOr": MessageLookupByLibrary.simpleMessage(
      "Connection attempts using odd or malformed packets",
    ),
    "contactYourBankRightAway": MessageLookupByLibrary.simpleMessage(
      "Contact your bank right away if you entered card details",
    ),
    "controlOverYourCameraMicrophone": MessageLookupByLibrary.simpleMessage(
      "Control over your camera, microphone, or screen",
    ),
    "controlOverYourDeviceTo": MessageLookupByLibrary.simpleMessage(
      "Control over your device to drain banking or e-wallet apps",
    ),
    "copySensitiveFilesBeforeLocking": MessageLookupByLibrary.simpleMessage(
      "Copy sensitive files before locking them to threaten leaks",
    ),
    "correct": MessageLookupByLibrary.simpleMessage("Correct!"),
    "correctAndIncorrectResponsesAcross": MessageLookupByLibrary.simpleMessage(
      "Correct and incorrect responses across all rounds",
    ),
    "correctAnswer": MessageLookupByLibrary.simpleMessage("Correct answer"),
    "correctAnswersSummary": m9,
    "couldNotIdentifyThisReview": MessageLookupByLibrary.simpleMessage(
      "Could not identify this review. Please restart it.",
    ),
    "couldNotLoadDailyProgress": m10,
    "couldNotLoadYourKnowledge": MessageLookupByLibrary.simpleMessage(
      "Could not load your knowledge status.",
    ),
    "couldNotLoadYourLesson": MessageLookupByLibrary.simpleMessage(
      "Could not load your lesson progress.",
    ),
    "couldNotSaveLanguage": MessageLookupByLibrary.simpleMessage(
      "Couldn\'t save the language preference. Try again.",
    ),
    "couldNotSaveTheNotification": MessageLookupByLibrary.simpleMessage(
      "Could not save the notification preference.",
    ),
    "couldNotUpdateNotifications": MessageLookupByLibrary.simpleMessage(
      "Could not update notifications",
    ),
    "crackingWifiPasswordsWithBrute": MessageLookupByLibrary.simpleMessage(
      "Cracking Wi-Fi passwords with brute force",
    ),
    "createPanicWithAnAccount": MessageLookupByLibrary.simpleMessage(
      "Create panic with an account lock, fine, or missed parcel",
    ),
    "credentialStuffing": MessageLookupByLibrary.simpleMessage(
      "Credential Stuffing",
    ),
    "credentialStuffingHappensWhenAttackers": MessageLookupByLibrary.simpleMessage(
      "Credential stuffing happens when attackers take usernames and passwords leaked from one hacked website and test them across your other apps.",
    ),
    "criticalAttackSynFlood": MessageLookupByLibrary.simpleMessage(
      "Critical Attack (SYN Flood)",
    ),
    "cubaPertimbangkanSemula": MessageLookupByLibrary.simpleMessage(
      "Cuba pertimbangkan semula",
    ),
    "curiousMind": MessageLookupByLibrary.simpleMessage("Curious Mind"),
    "currentBlockStatusOfRecorded": MessageLookupByLibrary.simpleMessage(
      "Current block status of recorded alerts",
    ),
    "currentLoggingAndSourceipBlocking": MessageLookupByLibrary.simpleMessage(
      "Current logging and source-IP blocking state.",
    ),
    "currentRank": MessageLookupByLibrary.simpleMessage("CURRENT RANK"),
    "cyberScholar": MessageLookupByLibrary.simpleMessage("Cyber Scholar"),
    "cyberScout": MessageLookupByLibrary.simpleMessage("Cyber Scout"),
    "cyberSentinel": MessageLookupByLibrary.simpleMessage("Cyber Sentinel"),
    "cybersecurityAntiscamKnowledgeCard": MessageLookupByLibrary.simpleMessage(
      "Cybersecurity & Anti-Scam Knowledge Card",
    ),
    "dailyActivityAcrossAllRecorded": MessageLookupByLibrary.simpleMessage(
      "Daily activity across all recorded alerts",
    ),
    "dailyAlertsOverThePast": MessageLookupByLibrary.simpleMessage(
      "Daily alerts over the past 12 weeks",
    ),
    "dailyDecisionSpotCompleted": MessageLookupByLibrary.simpleMessage(
      "You\'re so great! You\'ve finished today\'s Decision Spot Challenge. Come back tomorrow for three new questions.",
    ),
    "dailyProgressSaveFailed": m11,
    "dailyTaskProgressCouldNot": MessageLookupByLibrary.simpleMessage(
      "Daily task progress could not be saved.",
    ),
    "dailyTasks": MessageLookupByLibrary.simpleMessage("Daily Tasks"),
    "dataComplete": MessageLookupByLibrary.simpleMessage("DATA COMPLETE"),
    "dataIncomplete": MessageLookupByLibrary.simpleMessage("DATA INCOMPLETE"),
    "day": MessageLookupByLibrary.simpleMessage("Day"),
    "december": MessageLookupByLibrary.simpleMessage("December"),
    "decemberShort": MessageLookupByLibrary.simpleMessage("Dec"),
    "decisionSpotChallenge": MessageLookupByLibrary.simpleMessage(
      "Decision Spot Challenge",
    ),
    "decisionSpotCompleteMessage": MessageLookupByLibrary.simpleMessage(
      "You\'re so great! You\'ve finished today\'s Decision Spot Challenge. Come back tomorrow for three new questions.",
    ),
    "decisionSpotExpert": MessageLookupByLibrary.simpleMessage(
      "Decision Spot Expert",
    ),
    "decisionSpotGrandmaster": MessageLookupByLibrary.simpleMessage(
      "Decision Spot Grandmaster",
    ),
    "decisionSpotLegend": MessageLookupByLibrary.simpleMessage(
      "Decision Spot Legend",
    ),
    "decisionSpotMaster": MessageLookupByLibrary.simpleMessage(
      "Decision Spot Master",
    ),
    "decisionSpotRegular": MessageLookupByLibrary.simpleMessage(
      "Decision Spot Regular",
    ),
    "decisionSpotStarter": MessageLookupByLibrary.simpleMessage(
      "Decision Spot Starter",
    ),
    "defaultfirebaseoptionsAreNotSupportedF":
        MessageLookupByLibrary.simpleMessage(
          "DefaultFirebaseOptions are not supported for this platform.",
        ),
    "defaultfirebaseoptionsHaveNotBeenConfi":
        MessageLookupByLibrary.simpleMessage(
          "DefaultFirebaseOptions have not been configured for linux - ",
        ),
    "deleteItAndCheckYour": MessageLookupByLibrary.simpleMessage(
      "Delete it and check your inbox again later.",
    ),
    "deleteTheLogsAndSend": MessageLookupByLibrary.simpleMessage(
      "Delete the logs and send more test traffic.",
    ),
    "desakanUntukBerkongsiBukanBukti": MessageLookupByLibrary.simpleMessage(
      "Desakan untuk berkongsi bukan bukti bahawa dakwaan itu benar",
    ),
    "destinationIp": MessageLookupByLibrary.simpleMessage("Destination IP"),
    "destinationPort": MessageLookupByLibrary.simpleMessage("Destination port"),
    "detectHarmfulProgramsHidingOn": MessageLookupByLibrary.simpleMessage(
      "Detect harmful programs hiding on your device",
    ),
    "devicePortScanningCategory": MessageLookupByLibrary.simpleMessage(
      "Device & Port Scanning",
    ),
    "deviceScanning": MessageLookupByLibrary.simpleMessage("Device Scanning"),
    "deviceScanning2": MessageLookupByLibrary.simpleMessage("Device scanning"),
    "deviceScanningLooksForActive": MessageLookupByLibrary.simpleMessage(
      "Device scanning looks for active devices on a network. It can be normal admin work, but an unexpected scan may be someone mapping who is connected.",
    ),
    "deviceScanningSendsQuickPings": MessageLookupByLibrary.simpleMessage(
      "Device scanning sends quick pings across the network to list every phone, laptop, or smart gadget currently connected.",
    ),
    "dhlDelivery": MessageLookupByLibrary.simpleMessage("DHL Delivery"),
    "digitalRookie": MessageLookupByLibrary.simpleMessage("Digital Rookie"),
    "directYourBrowserToA": MessageLookupByLibrary.simpleMessage(
      "Direct your browser to a fake login or checkout page",
    ),
    "disableUnusedNetworkServices": MessageLookupByLibrary.simpleMessage(
      "Disable unused network services",
    ),
    "disablingFileSharingAndDiscovery": MessageLookupByLibrary.simpleMessage(
      "Disabling file sharing and discovery keeps strangers on public Wi-Fi from finding your device.",
    ),
    "disablingFileSharingStopsOther": MessageLookupByLibrary.simpleMessage(
      "Disabling file sharing stops other people on the same public Wi-Fi from browsing your shared folders or probing your device.",
    ),
    "disconnectFromThePublicWifi": MessageLookupByLibrary.simpleMessage(
      "Disconnect from the public Wi-Fi immediately",
    ),
    "disconnectFromWifiAndUnplug": MessageLookupByLibrary.simpleMessage(
      "Disconnect from Wi-Fi and unplug external USB drives right away",
    ),
    "disconnectYourDeviceFromWifi": MessageLookupByLibrary.simpleMessage(
      "Disconnect your device from Wi-Fi and mobile data",
    ),
    "discordSupport": MessageLookupByLibrary.simpleMessage("Discord Support"),
    "dismiss": MessageLookupByLibrary.simpleMessage("Dismiss"),
    "displayARansomNoteDemanding": MessageLookupByLibrary.simpleMessage(
      "Display a ransom note demanding payment for the decryption key",
    ),
    "distributedDosUsesABotnet": MessageLookupByLibrary.simpleMessage(
      "Distributed DoS uses a botnet of many infected devices, so blocking just one IP address will not stop the flood.",
    ),
    "doNotOpenOrRevisit": MessageLookupByLibrary.simpleMessage(
      "Do not open or revisit the link",
    ),
    "doNotOpenTheLink": MessageLookupByLibrary.simpleMessage(
      "Do not open the link or share a code. Check your account in the ",
    ),
    "doNotOpenTheLink2": MessageLookupByLibrary.simpleMessage(
      "Do not open the link. Check your account in the official app.",
    ),
    "doNotPayTheRansom": MessageLookupByLibrary.simpleMessage(
      "Do not pay the ransom since payment rarely guarantees your files back",
    ),
    "doNotPayVerifyThe": MessageLookupByLibrary.simpleMessage(
      "Do not pay. Verify the employer using contact details from its ",
    ),
    "doNotReplyPayOr": MessageLookupByLibrary.simpleMessage(
      "Do not reply, pay, or share a verification code",
    ),
    "doNotSendPasswordsIn": MessageLookupByLibrary.simpleMessage(
      "Do not send passwords in messages. Open the official app yourself to review account security.",
    ),
    "doNotSendTrafficBack": MessageLookupByLibrary.simpleMessage(
      "Do not send traffic back to the source",
    ),
    "doNotShareSensitiveDetailsInResponse": MessageLookupByLibrary.simpleMessage(
      "Do not share OTP/TAC codes, passwords, or banking details in response to a message.",
    ),
    "doesThePadlockIconOr": MessageLookupByLibrary.simpleMessage(
      "Does the padlock icon or HTTPS in a website link mean the site is safe to trust?",
    ),
    "dosAttack": MessageLookupByLibrary.simpleMessage("DoS Attack"),
    "dosAttack2": MessageLookupByLibrary.simpleMessage("DoS attack"),
    "dosPasswordAttacksCategory": MessageLookupByLibrary.simpleMessage(
      "DoS & Password Guessing Attacks",
    ),
    "dosTargetsAvailabilityByStopping": MessageLookupByLibrary.simpleMessage(
      "DoS targets Availability by stopping authorized users from reaching apps, websites, or network services.",
    ),
    "downloadLeakedPasswordListsFrom": MessageLookupByLibrary.simpleMessage(
      "Download leaked password lists from past data breaches",
    ),
    "eachTierAsAShare": MessageLookupByLibrary.simpleMessage(
      "Each tier as a share of all recorded alerts",
    ),
    "earn500xp": MessageLookupByLibrary.simpleMessage("EARN 500XP"),
    "earnBadgesAsYouGrow": MessageLookupByLibrary.simpleMessage(
      "Earn badges as you grow your threat knowledge.",
    ),
    "earnedBadges": MessageLookupByLibrary.simpleMessage("Earned Badges"),
    "easyRemoteTaskPayingRm250": MessageLookupByLibrary.simpleMessage(
      "Easy remote task paying RM250 a day! Reply YES and deposit RM50 to unlock VIP tasks.",
    ),
    "emailFrom": m12,
    "enableMultifactorAuthenticationOnAll":
        MessageLookupByLibrary.simpleMessage(
          "Enable multi-factor authentication on all important apps",
        ),
    "enablePublicFolderSharingFor": MessageLookupByLibrary.simpleMessage(
      "Enable public folder sharing for everyone.",
    ),
    "endTimeOfTheLatest": MessageLookupByLibrary.simpleMessage(
      "End time of the latest activity in this group.",
    ),
    "english": MessageLookupByLibrary.simpleMessage("English"),
    "enterMessageToAnalyze": MessageLookupByLibrary.simpleMessage(
      "Enter a message to analyze.",
    ),
    "enterYourCardDetailsThrough": MessageLookupByLibrary.simpleMessage(
      "Enter your card details through the link.",
    ),
    "enterYourGooglePasswordOn": MessageLookupByLibrary.simpleMessage(
      "Enter your Google password on that page.",
    ),
    "evenHackedFriendAccountsCan": MessageLookupByLibrary.simpleMessage(
      "Even hacked friend accounts can send harmful links, so pausing to verify keeps malware off your device.",
    ),
    "evenIfScammersStealYour": MessageLookupByLibrary.simpleMessage(
      "Even if scammers steal your password, they still cannot get in without your phone approval or authenticator code.",
    ),
    "experienceLevel": MessageLookupByLibrary.simpleMessage("Experience Level"),
    "experienceLevelCapped": m13,
    "experienceLevelOf100": m14,
    "experienceLevelTooltip": m15,
    "experienceProgressCouldNotBe": MessageLookupByLibrary.simpleMessage(
      "Experience progress could not be saved.",
    ),
    "exploreCommonThreatExamplesAnd": MessageLookupByLibrary.simpleMessage(
      "Explore common threat examples and safe responses.",
    ),
    "fakeAccountsCopyingYourProfile": MessageLookupByLibrary.simpleMessage(
      "Fake accounts copying your profile photo and bio",
    ),
    "fakeApkInstallersBypassApp": MessageLookupByLibrary.simpleMessage(
      "Fake APK installers bypass app store safety checks and often steal SMS one-time passwords in the background.",
    ),
    "fakeAppDownload": MessageLookupByLibrary.simpleMessage(
      "Fake App Download",
    ),
    "fakeGiveawayLinksOftenCopy": MessageLookupByLibrary.simpleMessage(
      "Fake giveaway links often copy login pages to steal account credentials. Always check official accounts directly.",
    ),
    "fakeSenderDomainsThreatsOf": MessageLookupByLibrary.simpleMessage(
      "Fake sender domains, threats of immediate closure, and HTML login attachments are classic phishing signs. Check your account in the official bank app instead.",
    ),
    "february": MessageLookupByLibrary.simpleMessage("February"),
    "februaryShort": MessageLookupByLibrary.simpleMessage("Feb"),
    "fileNamesEndWithStrange": MessageLookupByLibrary.simpleMessage(
      "File names end with strange new extensions you do not recognize",
    ),
    "filterOutUnencryptedHttpRequests": MessageLookupByLibrary.simpleMessage(
      "Filter out unencrypted HTTP requests and logins",
    ),
    "filterThreatLogs": MessageLookupByLibrary.simpleMessage(
      "Filter threat logs",
    ),
    "filters": MessageLookupByLibrary.simpleMessage("Filters"),
    "findActivePhonesLaptopsAnd": MessageLookupByLibrary.simpleMessage(
      "Find active phones, laptops, and smart gadgets on the network",
    ),
    "findAnswersToCommonPassword": MessageLookupByLibrary.simpleMessage(
      "Find answers to common password reset questions",
    ),
    "findAppsAndServicesAccepting": MessageLookupByLibrary.simpleMessage(
      "Find apps and services accepting outside connections",
    ),
    "findOutYourExactOperating": MessageLookupByLibrary.simpleMessage(
      "Find out your exact operating system and app versions",
    ),
    "finishLearning": MessageLookupByLibrary.simpleMessage("Finish learning"),
    "finishReview": MessageLookupByLibrary.simpleMessage("Finish review"),
    "finishTheDailyDecisionSpot": MessageLookupByLibrary.simpleMessage(
      "Finish the daily Decision Spot Challenge once.",
    ),
    "finishTheDailyDecisionSpot2": MessageLookupByLibrary.simpleMessage(
      "Finish the daily Decision Spot Challenge 5 times.",
    ),
    "finishTheDailyDecisionSpot3": MessageLookupByLibrary.simpleMessage(
      "Finish the daily Decision Spot Challenge 10 times.",
    ),
    "finishTheDailyDecisionSpot4": MessageLookupByLibrary.simpleMessage(
      "Finish the daily Decision Spot Challenge 50 times.",
    ),
    "finishTheDailyDecisionSpot5": MessageLookupByLibrary.simpleMessage(
      "Finish the daily Decision Spot Challenge 100 times.",
    ),
    "finishTheDailyDecisionSpot6": MessageLookupByLibrary.simpleMessage(
      "Finish the daily Decision Spot Challenge 500 times.",
    ),
    "finishTodaysChallenge": MessageLookupByLibrary.simpleMessage(
      "Finish today\'s challenge",
    ),
    "firewallAlert": MessageLookupByLibrary.simpleMessage("Firewall Alert"),
    "firewallGuardian": MessageLookupByLibrary.simpleMessage(
      "Firewall Guardian",
    ),
    "firstLine": MessageLookupByLibrary.simpleMessage("First Line"),
    "firstSignals": MessageLookupByLibrary.simpleMessage("First Signals"),
    "fiveEqualPartsOfYour": MessageLookupByLibrary.simpleMessage(
      "Five equal parts of your rank",
    ),
    "followProviderStatusUpdatesAndWait": MessageLookupByLibrary.simpleMessage(
      "Follow the provider\'s status updates and wait.",
    ),
    "followTheCluesBeforeYou": MessageLookupByLibrary.simpleMessage(
      "Follow the clues before you tap a link",
    ),
    "followTheIncidentPlanAnd": MessageLookupByLibrary.simpleMessage(
      "Follow the incident plan and review monitoring.",
    ),
    "forRiskSignalAnalysisAnd": MessageLookupByLibrary.simpleMessage(
      "For risk signal analysis and awareness only. Does not guarantee safety, scan files for viruses, or verify URL safety.",
    ),
    "forgetPublicWifiNetworksAfter": MessageLookupByLibrary.simpleMessage(
      "Forget public Wi-Fi networks after leaving",
    ),
    "forward": MessageLookupByLibrary.simpleMessage("Forward"),
    "forwardItToAGroup": MessageLookupByLibrary.simpleMessage(
      "Forward it to a group chat to see if it works",
    ),
    "forwardTheLinkToA": MessageLookupByLibrary.simpleMessage(
      "Forward the link to a friend to test",
    ),
    "forwardYourBankingOtpMessages": MessageLookupByLibrary.simpleMessage(
      "Forward your banking OTP messages straight to scammers",
    ),
    "fridayShort": MessageLookupByLibrary.simpleMessage("Fri"),
    "fullAccessToYourAccount": MessageLookupByLibrary.simpleMessage(
      "Full access to your account and private messages",
    ),
    "fypThreatAlertPlatform": MessageLookupByLibrary.simpleMessage(
      "FYP Threat Alert Platform",
    ),
    "gajiLuarBiasaTinggiDan": MessageLookupByLibrary.simpleMessage(
      "Gaji luar biasa tinggi dan desakan untuk bertindak segera",
    ),
    "gameCompleteSummary": m16,
    "gameCreditsMessage": MessageLookupByLibrary.simpleMessage(
      "Hey Gamer,\n\nCongrats! You were randomly picked for 5,000 free game credits. Reply to this email with your username and password within 2 hours so we can top up your account.\n\nCheers,\nPlayer Rewards Team",
    ),
    "gamingConsolePrizeMessage": MessageLookupByLibrary.simpleMessage(
      "Congrats! You are selected for a free gaming console. Log in with your account here: [link]",
    ),
    "gatherPersonalCluesFromPublic": MessageLookupByLibrary.simpleMessage(
      "Gather personal clues from public social posts",
    ),
    "generalNetworkSecurity": MessageLookupByLibrary.simpleMessage(
      "General Network Security",
    ),
    "getUnlimitedGameGemsInstall": MessageLookupByLibrary.simpleMessage(
      "Get unlimited game gems! Install this file to unlock them.",
    ),
    "gettingStarted": MessageLookupByLibrary.simpleMessage("Getting Started"),
    "gmailSecurity": MessageLookupByLibrary.simpleMessage("Gmail Security"),
    "goodCall": MessageLookupByLibrary.simpleMessage("Good call!"),
    "googleAccount": MessageLookupByLibrary.simpleMessage("Google Account"),
    "googleCloudStatus": MessageLookupByLibrary.simpleMessage(
      "Google Cloud Status",
    ),
    "googleCloudStorage": MessageLookupByLibrary.simpleMessage(
      "Google Cloud Storage",
    ),
    "googleDrive": MessageLookupByLibrary.simpleMessage("Google Drive"),
    "googleHomeApp": MessageLookupByLibrary.simpleMessage("Google Home App"),
    "googlePlaySupport": MessageLookupByLibrary.simpleMessage(
      "Google Play Support",
    ),
    "grabPasswordsOrCardDetails": MessageLookupByLibrary.simpleMessage(
      "Grab passwords or card details sent without encryption",
    ),
    "guardianElite": MessageLookupByLibrary.simpleMessage("Guardian Elite"),
    "guruAndaMenulisDalamKumpulan": MessageLookupByLibrary.simpleMessage(
      "Guru anda menulis dalam kumpulan kelas yang biasa digunakan: ",
    ),
    "hackedSocialAccountsAreOften": MessageLookupByLibrary.simpleMessage(
      "Hacked social accounts are often used to message friends for cash, so calling them directly confirms their identity.",
    ),
    "hereIsHowYouDid": MessageLookupByLibrary.simpleMessage(
      "Here is how you did:",
    ),
    "hereIsTheSaferRead": MessageLookupByLibrary.simpleMessage(
      "Here is the safer read",
    ),
    "heyILostMyPhone": MessageLookupByLibrary.simpleMessage(
      "Hey, I lost my phone. Can you send me the six-digit sign-in code you just got?",
    ),
    "hideInsidePiratedGamesCracked": MessageLookupByLibrary.simpleMessage(
      "Hide inside pirated games, cracked software, or fake browser updates",
    ),
    "highImpactActivityNeedingImmediate": MessageLookupByLibrary.simpleMessage(
      "High impact activity needing immediate response.",
    ),
    "highestRank": MessageLookupByLibrary.simpleMessage("Highest rank"),
    "highvolumeFloodTrafficOrRepeated": MessageLookupByLibrary.simpleMessage(
      "High-volume flood traffic or repeated login guesses were detected. These active attacks try to knock services offline or break into user accounts.",
    ),
    "homeWifi": MessageLookupByLibrary.simpleMessage("Home Wi-Fi"),
    "homeWifiRouter": MessageLookupByLibrary.simpleMessage("Home Wi-Fi Router"),
    "hoursMinutesLeft": m17,
    "howCanIAvoidIt": MessageLookupByLibrary.simpleMessage(
      "How can I avoid it?",
    ),
    "howCanYouBetterProtect": MessageLookupByLibrary.simpleMessage(
      "How can you better protect your accounts?",
    ),
    "howCanYouCheckIf": MessageLookupByLibrary.simpleMessage(
      "How can you check if the alert is real?",
    ),
    "howCanYouCheckThis": MessageLookupByLibrary.simpleMessage(
      "How can you check this warning safely?",
    ),
    "howDoFakePhishingWebsites": MessageLookupByLibrary.simpleMessage(
      "How do fake phishing websites trick people into thinking they are real?",
    ),
    "howDoesATcpSyn": MessageLookupByLibrary.simpleMessage(
      "How does a TCP SYN Flood jam up a server or device?",
    ),
    "howDoesRateLimitingProtect": MessageLookupByLibrary.simpleMessage(
      "How does rate limiting protect a login page or server from floods?",
    ),
    "howDoesTurningOnFirewall": MessageLookupByLibrary.simpleMessage(
      "How does turning on firewall stealth mode protect your laptop?",
    ),
    "howDoesTurningOnMultifactor": MessageLookupByLibrary.simpleMessage(
      "How does turning on Multi-Factor Authentication help if you fall for a password phishing site?",
    ),
    "howLongTheRepeatedAttack": MessageLookupByLibrary.simpleMessage(
      "How long the repeated attack activity lasted.",
    ),
    "howShouldYouCheckThis": MessageLookupByLibrary.simpleMessage(
      "How should you check this offer?",
    ),
    "howShouldYouRespondTo": MessageLookupByLibrary.simpleMessage(
      "How should you respond to the scan?",
    ),
    "howShouldYouSecureRemote": MessageLookupByLibrary.simpleMessage(
      "How should you secure remote access ports like SSH or Remote Desktop?",
    ),
    "howThisPlatformHelps": MessageLookupByLibrary.simpleMessage(
      "How this platform helps",
    ),
    "howToRecognizeIt": MessageLookupByLibrary.simpleMessage(
      "How to recognize it?",
    ),
    "httpsKeepsTrafficPrivateIn": MessageLookupByLibrary.simpleMessage(
      "HTTPS keeps traffic private in transit, but scammers can easily get free SSL certificates for fake sites too.",
    ),
    "humanVerificationChecksNeverAsk": MessageLookupByLibrary.simpleMessage(
      "Human verification checks never ask you to enable browser notifications. Clicking Allow lets shady sites spam fake virus alerts to your screen.",
    ),
    "identifyExactSoftwareAndOs": MessageLookupByLibrary.simpleMessage(
      "Identify exact software and OS versions",
    ),
    "ifUnsureConfirmTheMaintenance": MessageLookupByLibrary.simpleMessage(
      "If unsure, confirm the maintenance notice with school IT.",
    ),
    "ifYourPersonalComputerOr": MessageLookupByLibrary.simpleMessage(
      "If your personal computer or server keeps responding to ping probes on the public internet, what is the main potential security risk?",
    ),
    "ignoreItAndCheckSecurity": MessageLookupByLibrary.simpleMessage(
      "Ignore it and check security in Discord.",
    ),
    "ignoreItBecauseTheSignins": MessageLookupByLibrary.simpleMessage(
      "Ignore it because the sign-ins failed.",
    ),
    "ignoreTheLinkAndCheck": MessageLookupByLibrary.simpleMessage(
      "Ignore the link and check the official app",
    ),
    "ignoreTheWarningAndKeep": MessageLookupByLibrary.simpleMessage(
      "Ignore the warning and keep browsing as normal",
    ),
    "in12Weeks": MessageLookupByLibrary.simpleMessage("in 12 weeks"),
    "inCredentialStuffingAttacksHackers": MessageLookupByLibrary.simpleMessage(
      "In credential stuffing attacks, hackers test leaked passwords from one breach on your email, bank, and social accounts.",
    ),
    "inThisApp": MessageLookupByLibrary.simpleMessage("In this app"),
    "incorrect": MessageLookupByLibrary.simpleMessage("Incorrect"),
    "incorrectAnswer": MessageLookupByLibrary.simpleMessage("Incorrect answer"),
    "instagramLogin": MessageLookupByLibrary.simpleMessage("Instagram Login"),
    "instagramSecurity": MessageLookupByLibrary.simpleMessage(
      "Instagram Security",
    ),
    "installItSoTheyCan": MessageLookupByLibrary.simpleMessage(
      "Install it so they can identify your device.",
    ),
    "installSilentlyInTheBackground": MessageLookupByLibrary.simpleMessage(
      "Install silently in the background when you run the file",
    ),
    "integrity": MessageLookupByLibrary.simpleMessage("Integrity"),
    "interruptNormalAccessForRegular": MessageLookupByLibrary.simpleMessage(
      "Interrupt normal access for regular users",
    ),
    "ipsBlocked": MessageLookupByLibrary.simpleMessage("IPS blocked"),
    "ipsBlocked2": MessageLookupByLibrary.simpleMessage("IPS BLOCKED"),
    "ipsResponse": MessageLookupByLibrary.simpleMessage("IPS response"),
    "itAutomaticallyDeletesAllYour": MessageLookupByLibrary.simpleMessage(
      "It automatically deletes all your phone photos",
    ),
    "itAutomaticallyDeletesTheScammer": MessageLookupByLibrary.simpleMessage(
      "It automatically deletes the scammer website",
    ),
    "itBlocksAllStreamingApps": MessageLookupByLibrary.simpleMessage(
      "It blocks all streaming apps from loading",
    ),
    "itBlocksLoginWithoutYour": MessageLookupByLibrary.simpleMessage(
      "It blocks login without your second verification step",
    ),
    "itCanHideSpywareThat": MessageLookupByLibrary.simpleMessage(
      "It can hide spyware that reads your OTP codes",
    ),
    "itCanOpenInternalPorts": MessageLookupByLibrary.simpleMessage(
      "It can open internal ports to the internet",
    ),
    "itCapsHowManyRequests": MessageLookupByLibrary.simpleMessage(
      "It caps how many requests one IP can send per second",
    ),
    "itComesFromThousandsOf": MessageLookupByLibrary.simpleMessage(
      "It comes from thousands of hacked devices at once",
    ),
    "itContainsAPrizeLottery": MessageLookupByLibrary.simpleMessage(
      "It contains a prize, lottery, or unusually attractive job lure.",
    ),
    "itDeletesAllSavedWifi": MessageLookupByLibrary.simpleMessage(
      "It deletes all saved Wi-Fi passwords",
    ),
    "itHidesYourFilesInside": MessageLookupByLibrary.simpleMessage(
      "It hides your files inside a zip folder",
    ),
    "itIgnoresScanProbesWithout": MessageLookupByLibrary.simpleMessage(
      "It ignores scan probes without replying",
    ),
    "itIncidentTeam": MessageLookupByLibrary.simpleMessage("IT Incident Team"),
    "itIncludesAShortenedLink": MessageLookupByLibrary.simpleMessage(
      "It includes a shortened link that hides the destination.",
    ),
    "itLetsYouLogIn": MessageLookupByLibrary.simpleMessage(
      "It lets you log in without typing a password",
    ),
    "itLowersYourMonitorBrightness": MessageLookupByLibrary.simpleMessage(
      "It lowers your monitor brightness during peak hours",
    ),
    "itMayBeCheckingWhether": MessageLookupByLibrary.simpleMessage(
      "It may be checking whether a device is online.",
    ),
    "itMayBeCheckingWhich": MessageLookupByLibrary.simpleMessage(
      "It may be checking which network services respond.",
    ),
    "itOnlyHappensWhenYour": MessageLookupByLibrary.simpleMessage(
      "It only happens when your phone screen is off",
    ),
    "itPermanentlyBreaksYourPhone": MessageLookupByLibrary.simpleMessage(
      "It permanently breaks your phone charging port",
    ),
    "itProvesFilesWereStolen": MessageLookupByLibrary.simpleMessage(
      "It proves files were stolen from the device.",
    ),
    "itProvesSomeoneStoleAccount": MessageLookupByLibrary.simpleMessage(
      "It proves someone stole account passwords.",
    ),
    "itRefersToAnOtp": MessageLookupByLibrary.simpleMessage(
      "It refers to an OTP, TAC, or verification code.",
    ),
    "itRequiresNoInternetConnection": MessageLookupByLibrary.simpleMessage(
      "It requires no internet connection to work",
    ),
    "itResetsYourWifiPassword": MessageLookupByLibrary.simpleMessage(
      "It resets your Wi-Fi password every hour",
    ),
    "itSaysItWillCheck": MessageLookupByLibrary.simpleMessage(
      "IT says it will check school computers during a planned update.",
    ),
    "itSendsHugeVideoFiles": MessageLookupByLibrary.simpleMessage(
      "It sends huge video files over Bluetooth",
    ),
    "itStartsConnectionsButNever": MessageLookupByLibrary.simpleMessage(
      "It starts connections but never finishes them",
    ),
    "itTurnsOffBluetoothWhen": MessageLookupByLibrary.simpleMessage(
      "It turns off Bluetooth when you walk away",
    ),
    "itTurnsOffTheRouter": MessageLookupByLibrary.simpleMessage(
      "It turns off the router every five minutes",
    ),
    "itemsNeedingCaution": MessageLookupByLibrary.simpleMessage(
      "Items needing caution",
    ),
    "janganBayarSahkanMajikanMelalui": MessageLookupByLibrary.simpleMessage(
      "Jangan bayar. Sahkan majikan melalui maklumat di laman web rasmi ",
    ),
    "janganBukaPautanAtauKongsi": MessageLookupByLibrary.simpleMessage(
      "Jangan buka pautan atau kongsi kod. Semak akaun melalui aplikasi ",
    ),
    "january": MessageLookupByLibrary.simpleMessage("January"),
    "januaryShort": MessageLookupByLibrary.simpleMessage("Jan"),
    "jawapanLatihanBukanBuktiSahkan": MessageLookupByLibrary.simpleMessage(
      "Jawapan latihan bukan bukti. Sahkan melalui saluran lain yang ",
    ),
    "jikaTidakPastiBerhentiSeketika": MessageLookupByLibrary.simpleMessage(
      "Jika tidak pasti, berhenti seketika, sahkan melalui sumber ",
    ),
    "joinAFreeOrPoorly": MessageLookupByLibrary.simpleMessage(
      "Join a free or poorly secured public Wi-Fi hotspot",
    ),
    "july": MessageLookupByLibrary.simpleMessage("July"),
    "julyShort": MessageLookupByLibrary.simpleMessage("Jul"),
    "june": MessageLookupByLibrary.simpleMessage("June"),
    "juneShort": MessageLookupByLibrary.simpleMessage("Jun"),
    "justNow": MessageLookupByLibrary.simpleMessage("Just now"),
    "keepAppsAndDevicesUpdated": MessageLookupByLibrary.simpleMessage(
      "Keep apps and devices updated",
    ),
    "keepBrowsingOnlyOnHttps": MessageLookupByLibrary.simpleMessage(
      "Keep browsing only on HTTPS websites.",
    ),
    "keepDeviceAndRouterSoftware": MessageLookupByLibrary.simpleMessage(
      "Keep device and router software updated",
    ),
    "keepFirewallStealthModeEnabled": MessageLookupByLibrary.simpleMessage(
      "Keep firewall stealth mode enabled on untrusted Wi-Fi",
    ),
    "keepInstallUnknownAppsTurned": MessageLookupByLibrary.simpleMessage(
      "Keep Install Unknown Apps turned off in phone settings",
    ),
    "keepItBecauseItIs": MessageLookupByLibrary.simpleMessage(
      "Keep it because it is long and hard to guess.",
    ),
    "keepItPrivateAndCheck": MessageLookupByLibrary.simpleMessage(
      "Keep it private and check Instagram security.",
    ),
    "keepItPrivateAndContact": MessageLookupByLibrary.simpleMessage(
      "Keep it private and contact support directly.",
    ),
    "keepLoginCodesPrivateSomeone": MessageLookupByLibrary.simpleMessage(
      "Keep login codes private. Someone asking for the code may be trying to access your account.",
    ),
    "keepMessagingYouSoYou": MessageLookupByLibrary.simpleMessage(
      "Keep messaging you so you do not stop to think",
    ),
    "keepOneBackupDisconnectedSo": MessageLookupByLibrary.simpleMessage(
      "Keep one backup disconnected so malware cannot reach it",
    ),
    "keepRefreshingThePageTo": MessageLookupByLibrary.simpleMessage(
      "Keep refreshing the page to bring it back.",
    ),
    "keepSoftwareAndDevicesPatched": MessageLookupByLibrary.simpleMessage(
      "Keep software and devices patched",
    ),
    "keepTheCodePrivateAnd": MessageLookupByLibrary.simpleMessage(
      "Keep the code private and check Google Play.",
    ),
    "keepTheRouterUpdatedAnd": MessageLookupByLibrary.simpleMessage(
      "Keep the router updated and ask the network owner to review it.",
    ),
    "keepYourDeviceAndApps": MessageLookupByLibrary.simpleMessage(
      "Keep your device and apps updated",
    ),
    "keepYourOperatingSystemAnd": MessageLookupByLibrary.simpleMessage(
      "Keep your operating system and browser updated",
    ),
    "keepYourOperatingSystemAnd2": MessageLookupByLibrary.simpleMessage(
      "Keep your operating system and security patches up to date",
    ),
    "keepYourRouterAndDevices": MessageLookupByLibrary.simpleMessage(
      "Keep your router and devices updated",
    ),
    "keepYourRouterFirmwareAnd": MessageLookupByLibrary.simpleMessage(
      "Keep your router firmware and devices updated",
    ),
    "keepingYourPhoneScreenBrightness": MessageLookupByLibrary.simpleMessage(
      "Keeping your phone screen brightness on low",
    ),
    "kemungkinanSelamat": MessageLookupByLibrary.simpleMessage(
      "Kemungkinan selamat",
    ),
    "kerjaPelajarDariRumahJana": MessageLookupByLibrary.simpleMessage(
      "Kerja pelajar dari rumah: jana RM500 sehari tanpa pengalaman. ",
    ),
    "knockAGameServerWebsite": MessageLookupByLibrary.simpleMessage(
      "Knock a game server, website, or Wi-Fi network offline",
    ),
    "knowingTheExactSoftwareVersion": MessageLookupByLibrary.simpleMessage(
      "Knowing the exact software version lets an attacker search for unpatched security flaws in that version.",
    ),
    "knowledgeAssessmentProgressCouldNot": MessageLookupByLibrary.simpleMessage(
      "Knowledge assessment progress could not be saved.",
    ),
    "knowledgeLegend": MessageLookupByLibrary.simpleMessage("Knowledge Legend"),
    "knowledgeSeeker": MessageLookupByLibrary.simpleMessage("Knowledge Seeker"),
    "kongsiSebelumTengahMalam": MessageLookupByLibrary.simpleMessage(
      "Kongsi sebelum tengah malam!",
    ),
    "latestActivity": MessageLookupByLibrary.simpleMessage("LATEST ACTIVITY"),
    "latihanSelesai": MessageLookupByLibrary.simpleMessage("Latihan selesai!"),
    "learnAboutThreatsAndTrack": MessageLookupByLibrary.simpleMessage(
      "Learn about threats and track what you have covered.",
    ),
    "learnAll6ThreatsGrouped": MessageLookupByLibrary.simpleMessage(
      "Learn all 6 threats, grouped by tier",
    ),
    "learnDigitalResilience": MessageLookupByLibrary.simpleMessage(
      "Learn digital resilience",
    ),
    "learnSafelyInTheLab": MessageLookupByLibrary.simpleMessage(
      "Learn safely in the lab",
    ),
    "learnYourSchoolWorkplaceOr": MessageLookupByLibrary.simpleMessage(
      "Learn your school, workplace, or daily routine",
    ),
    "learned": MessageLookupByLibrary.simpleMessage("Learned"),
    "leaveDefaultPasswordsSoYou": MessageLookupByLibrary.simpleMessage(
      "Leave default passwords so you never forget",
    ),
    "less": MessageLookupByLibrary.simpleMessage("Less"),
    "lessonCountDetail": m18,
    "letTheResponsibleAdministratorReview": MessageLookupByLibrary.simpleMessage(
      "Let the responsible administrator review unfamiliar network activity using approved tools.",
    ),
    "libraryReminderMessage": MessageLookupByLibrary.simpleMessage(
      "Hi,\n\nJust a quick reminder that your borrowed book is due next Wednesday. You can renew it at the main library counter before the due date.\n\nBest regards,\nCampus Library Desk",
    ),
    "lihatKeputusan": MessageLookupByLibrary.simpleMessage("Lihat keputusan"),
    "likelySafe": MessageLookupByLibrary.simpleMessage("Likely safe"),
    "linksThatDoNotMatch": MessageLookupByLibrary.simpleMessage(
      "Links that do not match the real company website",
    ),
    "listEveryActiveServiceFound": MessageLookupByLibrary.simpleMessage(
      "List every active service found on the device",
    ),
    "liveAnalyticsOverview": m19,
    "localRuleAnalysis": MessageLookupByLibrary.simpleMessage(
      "Local Rule Analysis",
    ),
    "localRulesFallbackTooltip": MessageLookupByLibrary.simpleMessage(
      "Gemini was unavailable or timed out; built-in rules produced this result.",
    ),
    "lockYouOutAsSoon": MessageLookupByLibrary.simpleMessage(
      "Lock you out as soon as a reused password works",
    ),
    "logInAndChangeRecovery": MessageLookupByLibrary.simpleMessage(
      "Log in and change recovery emails once a guess works",
    ),
    "logOutOfActiveSessions": MessageLookupByLibrary.simpleMessage(
      "Log out of active sessions from your account settings",
    ),
    "logOutOfAllActive": MessageLookupByLibrary.simpleMessage(
      "Log out of all active devices from security settings",
    ),
    "loggingIntoBankAccountsWithout": MessageLookupByLibrary.simpleMessage(
      "Logging into bank accounts without a VPN",
    ),
    "loginApprovalPromptsPoppingUp": MessageLookupByLibrary.simpleMessage(
      "Login approval prompts popping up while you are asleep",
    ),
    "logs": MessageLookupByLibrary.simpleMessage("Logs"),
    "logsHelpPeopleReviewUnusual": MessageLookupByLibrary.simpleMessage(
      "Logs help people review unusual activity, and they do not prove a device was compromised.",
    ),
    "lookForPressureImpersonationAnd": MessageLookupByLibrary.simpleMessage(
      "Look for pressure, impersonation, and suspicious links",
    ),
    "lookUpTheServiceBefore": MessageLookupByLibrary.simpleMessage(
      "Look up the service before changing settings.",
    ),
    "lookalikeWebAddressesWithTiny": MessageLookupByLibrary.simpleMessage(
      "Look-alike web addresses with tiny spelling changes",
    ),
    "lowerseverityActivityToNoticeAnd": MessageLookupByLibrary.simpleMessage(
      "Lower-severity activity to notice and monitor.",
    ),
    "lvl": MessageLookupByLibrary.simpleMessage("LVL"),
    "maklumatPalsu": MessageLookupByLibrary.simpleMessage("Maklumat palsu"),
    "makmalIsyaratPenipuan": MessageLookupByLibrary.simpleMessage(
      "Makmal Isyarat Penipuan",
    ),
    "malaysiaBolehMenerimaRm1000Hari": MessageLookupByLibrary.simpleMessage(
      "Malaysia boleh menerima RM1,000 hari ini. Tiada tarikh, sumber ",
    ),
    "malwareInfection": MessageLookupByLibrary.simpleMessage(
      "Malware Infection",
    ),
    "malwareIsHarmfulSoftwareThat": MessageLookupByLibrary.simpleMessage(
      "Malware is harmful software that sneaks onto your phone or laptop through cracked apps, fake updates, or shady downloads to spy or steal data.",
    ),
    "manyConnectionAttemptsTargetPorts": MessageLookupByLibrary.simpleMessage(
      "Many connection attempts target ports your team does not use.",
    ),
    "march": MessageLookupByLibrary.simpleMessage("March"),
    "marchShort": MessageLookupByLibrary.simpleMessage("Mar"),
    "markAsLearned": MessageLookupByLibrary.simpleMessage("Mark as Learned"),
    "matchYourSoftwareAgainstPublic": MessageLookupByLibrary.simpleMessage(
      "Match your software against public lists of known bugs",
    ),
    "maxRank": MessageLookupByLibrary.simpleMessage("MAX RANK"),
    "may": MessageLookupByLibrary.simpleMessage("May"),
    "mayShort": MessageLookupByLibrary.simpleMessage("May"),
    "maybankAlert": MessageLookupByLibrary.simpleMessage("Maybank Alert"),
    "mesejBiasaDalamSaluranYang": MessageLookupByLibrary.simpleMessage(
      "Mesej biasa dalam saluran yang dikenali",
    ),
    "mesejIniKelihatanSepertiMakluman": MessageLookupByLibrary.simpleMessage(
      "Mesej ini kelihatan seperti makluman kelas biasa. Jika ada perkara ",
    ),
    "messageCannotBeEmpty": MessageLookupByLibrary.simpleMessage(
      "Message cannot be empty.",
    ),
    "messageContent": MessageLookupByLibrary.simpleMessage("Message Content"),
    "messageContent2": MessageLookupByLibrary.simpleMessage("MESSAGE CONTENT"),
    "messageExceedsMaximumLength": m20,
    "messageLinkOrTextTo": MessageLookupByLibrary.simpleMessage(
      "Message, link, or text to assess",
    ),
    "messageYouWithAnUrgent": MessageLookupByLibrary.simpleMessage(
      "Message you with an urgent excuse like a lost wallet or emergency",
    ),
    "messagesSentFromARandom": MessageLookupByLibrary.simpleMessage(
      "Messages sent from a random personal mobile number",
    ),
    "microsoftAccount": MessageLookupByLibrary.simpleMessage(
      "Microsoft Account",
    ),
    "minutesLeft": m21,
    "monFri": MessageLookupByLibrary.simpleMessage("Mon - Fri"),
    "mondayShort": MessageLookupByLibrary.simpleMessage("Mon"),
    "month": MessageLookupByLibrary.simpleMessage("Month"),
    "more": MessageLookupByLibrary.simpleMessage("More"),
    "mostRecentThreat": MessageLookupByLibrary.simpleMessage(
      "Most recent threat",
    ),
    "multifactorAuthenticationAddsASecond": MessageLookupByLibrary.simpleMessage(
      "Multi-Factor Authentication adds a second check like an app prompt or code, blocking hackers even if they guess your password.",
    ),
    "multipleUsersReportTheSame": MessageLookupByLibrary.simpleMessage(
      "Multiple users report the same service crashing together",
    ),
    "mumPickupMessage": MessageLookupByLibrary.simpleMessage(
      "I\'m picking you up at the usual gate after practice. Call me if plans change.",
    ),
    "mustBeGreaterThanZero": MessageLookupByLibrary.simpleMessage(
      "Must be greater than zero.",
    ),
    "mustNotBeEmpty": MessageLookupByLibrary.simpleMessage(
      "Must not be empty.",
    ),
    "mustProvideOneCategoryFor": MessageLookupByLibrary.simpleMessage(
      "Must provide one category for every scenario.",
    ),
    "navAnalytics": MessageLookupByLibrary.simpleMessage("Analytics"),
    "navBadge": MessageLookupByLibrary.simpleMessage("Badge"),
    "navHome": MessageLookupByLibrary.simpleMessage("Home"),
    "navLearn": MessageLookupByLibrary.simpleMessage("Learn"),
    "navigateToPlay": MessageLookupByLibrary.simpleMessage("Navigate to play"),
    "netaware": MessageLookupByLibrary.simpleMessage("NetAware"),
    "netawareSystem": MessageLookupByLibrary.simpleMessage("NET-AWARE SYSTEM"),
    "networkChampion": MessageLookupByLibrary.simpleMessage("Network Champion"),
    "networkChecksCanBeRoutine": MessageLookupByLibrary.simpleMessage(
      "Network checks can be routine. Confirm unexpected activity with school staff.",
    ),
    "networkJourney": MessageLookupByLibrary.simpleMessage("Network Journey"),
    "networkMonitor": MessageLookupByLibrary.simpleMessage("Network Monitor"),
    "networkMonitorServiceDisruption": MessageLookupByLibrary.simpleMessage(
      "Network monitor · Service disruption",
    ),
    "networkProtector": MessageLookupByLibrary.simpleMessage(
      "Network Protector",
    ),
    "neverEnterOnetimeSigninCodes": MessageLookupByLibrary.simpleMessage(
      "Never enter one-time sign-in codes on a linked page",
    ),
    "neverInstallApkFilesSent": MessageLookupByLibrary.simpleMessage(
      "Never install APK files sent through WhatsApp or Telegram",
    ),
    "neverInstallAppsAtStrangersRequest": MessageLookupByLibrary.simpleMessage(
      "Never install apps at a stranger\'s request. Ask a trusted adult or device administrator instead.",
    ),
    "neverOpenUnexpectedZipOr": MessageLookupByLibrary.simpleMessage(
      "Never open unexpected zip or executable attachments",
    ),
    "neverPostPhotosOfId": MessageLookupByLibrary.simpleMessage(
      "Never post photos of ID cards, boarding passes, or parcel labels",
    ),
    "neverReuseTheSamePassword": MessageLookupByLibrary.simpleMessage(
      "Never reuse the same password across two different websites",
    ),
    "neverShareASigninCode": MessageLookupByLibrary.simpleMessage(
      "Never share a sign-in code, even with someone claiming to be a friend. Verify with them another way.",
    ),
    "neverSharePasswordsOrVerification": MessageLookupByLibrary.simpleMessage(
      "Never share passwords or verification codes over chat",
    ),
    "neverShareSixdigitVerificationCodes": MessageLookupByLibrary.simpleMessage(
      "Never share six-digit verification codes with anyone, even close friends",
    ),
    "neverUseBirthdaysPetNames": MessageLookupByLibrary.simpleMessage(
      "Never use birthdays, pet names, or simple number patterns",
    ),
    "newFeatureDarkThemeIs": MessageLookupByLibrary.simpleMessage(
      "New Feature: Dark theme is now available in your display settings. Try it anytime from the top menu.",
    ),
    "nextCard": MessageLookupByLibrary.simpleMessage("Next card"),
    "nextMonth": MessageLookupByLibrary.simpleMessage("Next month"),
    "nextQuestion": MessageLookupByLibrary.simpleMessage("Next question"),
    "nextScenario": MessageLookupByLibrary.simpleMessage("Next scenario"),
    "niceToSeeYouUser": MessageLookupByLibrary.simpleMessage(
      "Nice to see you, User.",
    ),
    "nmapIsAStandardNetwork": MessageLookupByLibrary.simpleMessage(
      "Nmap is a standard network scanner used by defenders to check exposed ports and by attackers to map targets.",
    ),
    "noActivityYet": MessageLookupByLibrary.simpleMessage("No activity yet"),
    "noAlertsWithTimestampsTo": MessageLookupByLibrary.simpleMessage(
      "No alerts with timestamps to display",
    ),
    "noAlertsYetTheSystem": MessageLookupByLibrary.simpleMessage(
      "No alerts yet. The system is running safely.",
    ),
    "noCommonScamKeywordsOr": MessageLookupByLibrary.simpleMessage(
      "No common scam keywords or shortened links were detected.",
    ),
    "noInternetConnection": MessageLookupByLibrary.simpleMessage(
      "No internet connection",
    ),
    "noItOnlyMeansThe": MessageLookupByLibrary.simpleMessage(
      "No, it only means the connection is encrypted",
    ),
    "noLessonsAvailableContributesZero": MessageLookupByLibrary.simpleMessage(
      "No lessons are available, so this part contributes 0%.",
    ),
    "noPressureUnexpectedLinkMoney": MessageLookupByLibrary.simpleMessage(
      "No pressure, unexpected link, money request, or sensitive-data request",
    ),
    "noRecentThreats": MessageLookupByLibrary.simpleMessage(
      "No recent threats",
    ),
    "noSourceOrDateIs": MessageLookupByLibrary.simpleMessage(
      "No source or date is provided",
    ),
    "noSwipesYet": MessageLookupByLibrary.simpleMessage("No swipes yet"),
    "noThreatLogsMatchThis": MessageLookupByLibrary.simpleMessage(
      "No threat logs match this date and filter.",
    ),
    "noThreatTypesAvailable": MessageLookupByLibrary.simpleMessage(
      "No threat types available.",
    ),
    "noThreatsInTheLast": MessageLookupByLibrary.simpleMessage(
      "No threats in the last 10 minutes",
    ),
    "normalSaleExplanation": MessageLookupByLibrary.simpleMessage(
      "This is a normal sale notice from a recognizable store. If unsure, open the store\'s official site yourself.",
    ),
    "notBlocked": MessageLookupByLibrary.simpleMessage("NOT BLOCKED"),
    "notBlocked2": MessageLookupByLibrary.simpleMessage("Not blocked"),
    "notLearned": MessageLookupByLibrary.simpleMessage("NOT LEARNED"),
    "notPlayedYet": MessageLookupByLibrary.simpleMessage("Not played yet"),
    "notQuite": MessageLookupByLibrary.simpleMessage("Not quite"),
    "notRecorded": MessageLookupByLibrary.simpleMessage("Not recorded"),
    "notaSuaraYangKedengaranSeperti": MessageLookupByLibrary.simpleMessage(
      "Nota suara yang kedengaran seperti sepupu anda mengatakan mereka ",
    ),
    "noteBirthdatesPetNamesAnd": MessageLookupByLibrary.simpleMessage(
      "Note birthdates, pet names, and school or work badges",
    ),
    "notebookSaleMessage": MessageLookupByLibrary.simpleMessage(
      "Sponsored: Save 20% on notebooks in the official school supplies store. Offer ends Sunday.",
    ),
    "noticeTheLookalikeDomainName": MessageLookupByLibrary.simpleMessage(
      "Notice the look-alike domain name and fake penalty threat. Always check subscription billing directly inside the official app or website.",
    ),
    "notificationPermissionIsDeniedEnable": MessageLookupByLibrary.simpleMessage(
      "Notification permission is denied. Enable notifications in device settings, then try again.",
    ),
    "notifications": MessageLookupByLibrary.simpleMessage("Notifications"),
    "notificationsDisabled": MessageLookupByLibrary.simpleMessage(
      "Notifications disabled",
    ),
    "notificationsEnabled": MessageLookupByLibrary.simpleMessage(
      "Notifications enabled",
    ),
    "november": MessageLookupByLibrary.simpleMessage("November"),
    "novemberShort": MessageLookupByLibrary.simpleMessage("Nov"),
    "october": MessageLookupByLibrary.simpleMessage("October"),
    "octoberShort": MessageLookupByLibrary.simpleMessage("Oct"),
    "offlineContentAvailable": MessageLookupByLibrary.simpleMessage(
      "Your saved app content is still available.",
    ),
    "onceYouEnterYourCard": MessageLookupByLibrary.simpleMessage(
      "Once you enter your card details for the small fee, scammers use that card info to drain much larger amounts.",
    ),
    "oneSiteLeakLetsBots": MessageLookupByLibrary.simpleMessage(
      "One site leak lets bots break into your other accounts",
    ),
    "oneSourceProbesManyPorts": MessageLookupByLibrary.simpleMessage(
      "One source probes many ports on your device",
    ),
    "onetimeCodesAreForYou": MessageLookupByLibrary.simpleMessage(
      "One-time codes are for you only. Never share them with someone who contacts you.",
    ),
    "onlyBlockASourceWhen": MessageLookupByLibrary.simpleMessage(
      "Only block a source when you understand the impact and are confident it is unwanted.",
    ),
    "onlyDownloadAppsAndUpdates": MessageLookupByLibrary.simpleMessage(
      "Only download apps and updates from official stores",
    ),
    "onlyDownloadAppsFromGoogle": MessageLookupByLibrary.simpleMessage(
      "Only download apps from Google Play Store or Apple App Store",
    ),
    "onlyEnterInfoOnWebsites": MessageLookupByLibrary.simpleMessage(
      "Only enter info on websites using HTTPS",
    ),
    "openGoogleDirectlyAndReview": MessageLookupByLibrary.simpleMessage(
      "Open Google directly and review account security.",
    ),
    "openGoogleDriveDirectlyAnd": MessageLookupByLibrary.simpleMessage(
      "Open Google Drive directly and check storage.",
    ),
    "openInstagramAndCheckIts": MessageLookupByLibrary.simpleMessage(
      "Open Instagram and check its security notices.",
    ),
    "openItFastSoThe": MessageLookupByLibrary.simpleMessage(
      "Open it fast so the sender knows you saw it",
    ),
    "openMorePortsToSee": MessageLookupByLibrary.simpleMessage(
      "Open more ports to see what they do.",
    ),
    "openTheLinkQuicklyTo": MessageLookupByLibrary.simpleMessage(
      "Open the link quickly to unlock it",
    ),
    "openTheMaybankAppAnd": MessageLookupByLibrary.simpleMessage(
      "Open the Maybank app and review transactions.",
    ),
    "openTheOfficialAppOr": MessageLookupByLibrary.simpleMessage(
      "Open the official app or use a saved bookmark instead",
    ),
    "openThePortalYourselfAnd": MessageLookupByLibrary.simpleMessage(
      "Open the portal yourself and check that the notice appears there.",
    ),
    "openTheServiceYourselfInstead": MessageLookupByLibrary.simpleMessage(
      "Open the service yourself instead of signing in through an unexpected message link.",
    ),
    "openYourGoogleAccountYourself": MessageLookupByLibrary.simpleMessage(
      "Open your Google account yourself to check payment notices before changing billing details.",
    ),
    "openYourOfficialEwalletApp": MessageLookupByLibrary.simpleMessage(
      "Open your official e-wallet app to check alerts.",
    ),
    "other": MessageLookupByLibrary.simpleMessage("Other"),
    "others": MessageLookupByLibrary.simpleMessage("Others"),
    "overloadTheTargetBandwidthOr": MessageLookupByLibrary.simpleMessage(
      "Overload the target bandwidth or connection queue",
    ),
    "oversharingHappensWhenPublicPosts": MessageLookupByLibrary.simpleMessage(
      "Oversharing happens when public posts, bios, and photos reveal personal facts that attackers collect to guess passwords or craft believable scams.",
    ),
    "oversharingOnline": MessageLookupByLibrary.simpleMessage(
      "Oversharing Online",
    ),
    "pancinganData": MessageLookupByLibrary.simpleMessage("Pancingan data"),
    "parcelDeliveryFeeMessage": MessageLookupByLibrary.simpleMessage(
      "Parcel delivery failed due to RM1.50 address fee. Pay here before 6 PM or item returns: [link]",
    ),
    "partialAnswerCount": m22,
    "partlyCorrect": MessageLookupByLibrary.simpleMessage("Partly correct"),
    "parttimeJobsMy": MessageLookupByLibrary.simpleMessage("PartTime Jobs MY"),
    "passwordAttack": MessageLookupByLibrary.simpleMessage("Password Attack"),
    "passwordGuessing": MessageLookupByLibrary.simpleMessage(
      "Password guessing",
    ),
    "passwordGuessingAttack": MessageLookupByLibrary.simpleMessage(
      "Password Guessing Attack",
    ),
    "passwordGuessingAttack2": MessageLookupByLibrary.simpleMessage(
      "Password guessing attack",
    ),
    "passwordResetEmailsArrivingFor": MessageLookupByLibrary.simpleMessage(
      "Password reset emails arriving for several apps at once",
    ),
    "passwordResetEmailsYouNever": MessageLookupByLibrary.simpleMessage(
      "Password reset emails you never requested",
    ),
    "passwordResetToolMessage": MessageLookupByLibrary.simpleMessage(
      "Urgent Notice,\n\nAll students must download and run the attached Password_Reset_Tool.exe file before midnight to keep campus Wi-Fi access.\n\nIT Department,\nCampus Helpdesk",
    ),
    "passwordguessingActivity": MessageLookupByLibrary.simpleMessage(
      "Password-Guessing Activity",
    ),
    "passwordsOrSmsVerificationCodes": MessageLookupByLibrary.simpleMessage(
      "Passwords or SMS verification codes",
    ),
    "paste": MessageLookupByLibrary.simpleMessage("Paste"),
    "pasteFakeQrStickersOver": MessageLookupByLibrary.simpleMessage(
      "Paste fake QR stickers over real parking or payment codes",
    ),
    "pasteMessageOrLinkTextToReview": MessageLookupByLibrary.simpleMessage(
      "Paste a message or link text to review its risk signals.",
    ),
    "pasteSuspiciousTextHere": MessageLookupByLibrary.simpleMessage(
      "Paste a suspicious SMS, WhatsApp message, email, or link here...",
    ),
    "pasteTheTextHere": MessageLookupByLibrary.simpleMessage(
      "Paste the text here...",
    ),
    "pauseAndDoublecheckUnexpectedWarnings":
        MessageLookupByLibrary.simpleMessage(
          "Pause and double-check unexpected warnings before clicking",
        ),
    "pauseTheTransferContactYour": MessageLookupByLibrary.simpleMessage(
      "Pause the transfer. Contact your cousin or another family member ",
    ),
    "pauseVerifyProtectAndReport": MessageLookupByLibrary.simpleMessage(
      "Pause, verify, protect, and report",
    ),
    "payTheFeeSoYour": MessageLookupByLibrary.simpleMessage(
      "Pay the fee so your prize is not cancelled.",
    ),
    "payThroughTheTextLink": MessageLookupByLibrary.simpleMessage(
      "Pay through the text link to release the parcel.",
    ),
    "paymentInCryptocurrencyOrGift": MessageLookupByLibrary.simpleMessage(
      "Payment in cryptocurrency or gift cards to unlock your files",
    ),
    "peakCount": m23,
    "peakOnDate": m24,
    "penipuanAtauMencurigakan": MessageLookupByLibrary.simpleMessage(
      "Penipuan atau mencurigakan",
    ),
    "permanentBansDeleteYourSaved": MessageLookupByLibrary.simpleMessage(
      "Permanent bans delete your saved browser bookmarks",
    ),
    "permintaanWangSegeraDanDesakan": MessageLookupByLibrary.simpleMessage(
      "Permintaan wang segera dan desakan supaya tidak menelefon",
    ),
    "permissionToLinkYourMessaging": MessageLookupByLibrary.simpleMessage(
      "Permission to link your messaging account to their device",
    ),
    "permissionToReadYourIncoming": MessageLookupByLibrary.simpleMessage(
      "Permission to read your incoming SMS and OTP codes",
    ),
    "phishingAttacksSentThroughSms": MessageLookupByLibrary.simpleMessage(
      "Phishing attacks sent through SMS text messages",
    ),
    "phishingLinksTextScamsCategory": MessageLookupByLibrary.simpleMessage(
      "Phishing Links & Text Scams",
    ),
    "phishingScam": MessageLookupByLibrary.simpleMessage("Phishing Scam"),
    "phishingScamLink": MessageLookupByLibrary.simpleMessage(
      "Phishing Scam Link",
    ),
    "phishingScamLink2": MessageLookupByLibrary.simpleMessage(
      "Phishing scam link",
    ),
    "photosAndDocumentsSuddenlyRefuse": MessageLookupByLibrary.simpleMessage(
      "Photos and documents suddenly refuse to open",
    ),
    "pickOutEasyTargetsFor": MessageLookupByLibrary.simpleMessage(
      "Pick out easy targets for a follow-up attack",
    ),
    "pickTheEasiestEntryPoint": MessageLookupByLibrary.simpleMessage(
      "Pick the easiest entry point to target next",
    ),
    "pie": MessageLookupByLibrary.simpleMessage("Pie"),
    "pilihanYangBaik": MessageLookupByLibrary.simpleMessage(
      "Pilihan yang baik!",
    ),
    "playAgain": MessageLookupByLibrary.simpleMessage("Play again"),
    "port": MessageLookupByLibrary.simpleMessage("PORT"),
    "portNumberUsedByThis": MessageLookupByLibrary.simpleMessage(
      "Port number used by this network endpoint.",
    ),
    "portScanning": MessageLookupByLibrary.simpleMessage("Port Scanning"),
    "portScanning2": MessageLookupByLibrary.simpleMessage("Port scanning"),
    "portScanningChecksWhichNetwork": MessageLookupByLibrary.simpleMessage(
      "Port scanning checks which network doors are open on a device. It can be an authorized admin check, or someone hunting for exposed apps to break into.",
    ),
    "possibleDenialofserviceActivity": MessageLookupByLibrary.simpleMessage(
      "Possible Denial-of-Service Activity",
    ),
    "possiblePhishingLink": MessageLookupByLibrary.simpleMessage(
      "Possible Phishing Link",
    ),
    "possibleTextbasedScam": MessageLookupByLibrary.simpleMessage(
      "Possible Text-Based Scam",
    ),
    "practiceAgain": MessageLookupByLibrary.simpleMessage("Practice again"),
    "practiceCheckingDetailsBeforeYou": MessageLookupByLibrary.simpleMessage(
      "Practice checking details before you act.",
    ),
    "practiceComplete": MessageLookupByLibrary.simpleMessage(
      "Practice complete!",
    ),
    "practiceDetectionAndPreventionResponsi":
        MessageLookupByLibrary.simpleMessage(
          "Practice detection and prevention responsibly",
        ),
    "practiceSimulatorOnlyThisBuild": MessageLookupByLibrary.simpleMessage(
      "Practice simulator only: this build does not use a live AI ",
    ),
    "practiceSpottingThreatsIn3": MessageLookupByLibrary.simpleMessage(
      "Practice spotting threats in 3 questions",
    ),
    "practiceWithPhishingDeepfakesAnd": MessageLookupByLibrary.simpleMessage(
      "Practice with phishing, deepfakes and fake claims",
    ),
    "precisionDefender": MessageLookupByLibrary.simpleMessage(
      "Precision Defender",
    ),
    "presentationSlidesMessage": MessageLookupByLibrary.simpleMessage(
      "Hey,\n\nI finished my part of the presentation slides for tomorrow. Let me know if the font size looks okay when you review it later.\n\nYour friend,\nThomas",
    ),
    "pressAllowOnTheBrowser": MessageLookupByLibrary.simpleMessage(
      "Press Allow on the browser notification box above to prove you are not a robot and unlock the video.",
    ),
    "pressureYouIntoPayingFast": MessageLookupByLibrary.simpleMessage(
      "Pressure you into paying fast with a countdown timer",
    ),
    "pretendToBeACourier": MessageLookupByLibrary.simpleMessage(
      "Pretend to be a courier, bank, or government office",
    ),
    "pretendToBeAFamiliar": MessageLookupByLibrary.simpleMessage(
      "Pretend to be a familiar bank, game, or social app",
    ),
    "previewTheUrlShownBy": MessageLookupByLibrary.simpleMessage(
      "Preview the URL shown by your camera before tapping to open",
    ),
    "previousMonth": MessageLookupByLibrary.simpleMessage("Previous month"),
    "protectYourFilesFromBeing": MessageLookupByLibrary.simpleMessage(
      "Protect your files from being locked for ransom",
    ),
    "protocolUsedForThisNetwork": MessageLookupByLibrary.simpleMessage(
      "Protocol used for this network connection: ",
    ),
    "publicWifiNetworksCanBe": MessageLookupByLibrary.simpleMessage(
      "Public Wi-Fi networks can be monitored by strangers, so avoid sensitive logins unless your traffic is protected.",
    ),
    "publicWifiSniffing": MessageLookupByLibrary.simpleMessage(
      "Public Wi-Fi Sniffing",
    ),
    "publicWifiSniffingHappensWhen": MessageLookupByLibrary.simpleMessage(
      "Public Wi-Fi sniffing happens when someone on the same open cafe, mall, or airport network captures data flying between your device and the router.",
    ),
    "pushYouToTapA": MessageLookupByLibrary.simpleMessage(
      "Push you to tap a link or send a verification code",
    ),
    "qrCodeScam": MessageLookupByLibrary.simpleMessage("QR Code Scam"),
    "questionProgress": m25,
    "quickLearner": MessageLookupByLibrary.simpleMessage("Quick Learner"),
    "quickMoneyTransfersSentOut": MessageLookupByLibrary.simpleMessage(
      "Quick money transfers sent out of trust",
    ),
    "quickPractice": MessageLookupByLibrary.simpleMessage("Quick practice"),
    "quickSpotProgress": m26,
    "quickTest": MessageLookupByLibrary.simpleMessage("Quick Test"),
    "quietlyEncryptFilesAcrossYour": MessageLookupByLibrary.simpleMessage(
      "Quietly encrypt files across your device and connected drives",
    ),
    "quizWhiz": MessageLookupByLibrary.simpleMessage("Quiz Whiz"),
    "rank": MessageLookupByLibrary.simpleMessage("RANK"),
    "rankPath": MessageLookupByLibrary.simpleMessage("RANK PATH"),
    "rankStatusCompleted": MessageLookupByLibrary.simpleMessage("COMPLETED"),
    "rankStatusCurrent": MessageLookupByLibrary.simpleMessage("CURRENT"),
    "rankStatusLocked": MessageLookupByLibrary.simpleMessage("LOCKED"),
    "ransomwareIsASevereType": MessageLookupByLibrary.simpleMessage(
      "Ransomware is a severe type of malware that scrambles your personal photos, school assignments, and files, demanding money to unlock them.",
    ),
    "ransomwareLockout": MessageLookupByLibrary.simpleMessage(
      "Ransomware Lockout",
    ),
    "rateLimitingSlowsDownOr": MessageLookupByLibrary.simpleMessage(
      "Rate limiting slows down or blocks bursts of repeated requests while letting normal human traffic through.",
    ),
    "reach1000CapturedAlerts": MessageLookupByLibrary.simpleMessage(
      "Reach 1,000 captured alerts.",
    ),
    "reach100CapturedAlerts": MessageLookupByLibrary.simpleMessage(
      "Reach 100 captured alerts.",
    ),
    "reach10CapturedAlerts": MessageLookupByLibrary.simpleMessage(
      "Reach 10 captured alerts.",
    ),
    "reach500CapturedAlerts": MessageLookupByLibrary.simpleMessage(
      "Reach 500 captured alerts.",
    ),
    "reach50CapturedAlerts": MessageLookupByLibrary.simpleMessage(
      "Reach 50 captured alerts.",
    ),
    "readTheCodeSoThey": MessageLookupByLibrary.simpleMessage(
      "Read the code so they can secure your account.",
    ),
    "readTheLinkCarefullyWithout": MessageLookupByLibrary.simpleMessage(
      "Read the link carefully without opening it.",
    ),
    "readTheQuestionThenTap": MessageLookupByLibrary.simpleMessage(
      "Read the question, then tap the answer you think is safest.",
    ),
    "readTheWelcomeBannerOr": MessageLookupByLibrary.simpleMessage(
      "Read the welcome banner or default response",
    ),
    "readingPublicNewsSitesOr": MessageLookupByLibrary.simpleMessage(
      "Reading public news sites or checking weather",
    ),
    "readyToReview": MessageLookupByLibrary.simpleMessage("Ready to review!"),
    "realBanksDoNotAsk": MessageLookupByLibrary.simpleMessage(
      "Real banks do not ask you to unlock accounts through random SMS links. Always open the official app directly.",
    ),
    "realBrowsersUpdateThroughTheir": MessageLookupByLibrary.simpleMessage(
      "Real browsers update through their built-in settings menu, never through random website pop-ups asking you to run an .exe file.",
    ),
    "realGameCompaniesWillNever": MessageLookupByLibrary.simpleMessage(
      "Real game companies will never ask for your password over email to send rewards. Do not reply or share login details.",
    ),
    "realItTeamsNeverAsk": MessageLookupByLibrary.simpleMessage(
      "Real IT teams never ask students to run .exe files sent over email to reset passwords. Executable attachments often carry malware.",
    ),
    "realJobsDoNotAsk": MessageLookupByLibrary.simpleMessage(
      "Real jobs do not ask you to pay a deposit to unlock tasks. Treat upfront payment requests as a scam.",
    ),
    "realScholarshipsNeverAskYou": MessageLookupByLibrary.simpleMessage(
      "Real scholarships never ask you to email photos of your IC or bank card details. This is an identity theft scam.",
    ),
    "recentThreats": MessageLookupByLibrary.simpleMessage("Recent threats"),
    "recognizeSocialengineeringTricksReadSn": MessageLookupByLibrary.simpleMessage(
      "Recognize social-engineering tricks, read Snort alert severity, and choose practical steps that protect your accounts and devices.",
    ),
    "recognizeTrafficFloodsThatDisrupt": MessageLookupByLibrary.simpleMessage(
      "Recognize traffic floods that disrupt a service",
    ),
    "recommendedActions": MessageLookupByLibrary.simpleMessage(
      "Recommended Actions",
    ),
    "recommendedActions2": MessageLookupByLibrary.simpleMessage(
      "Recommended actions",
    ),
    "recommendedStepsToRespondSafely": MessageLookupByLibrary.simpleMessage(
      "Recommended steps to respond safely.",
    ),
    "reconnaissanceScan": MessageLookupByLibrary.simpleMessage(
      "Reconnaissance Scan",
    ),
    "recordKeystrokesOrStealSaved": MessageLookupByLibrary.simpleMessage(
      "Record keystrokes or steal saved account tokens",
    ),
    "recordWhichDevicesSendA": MessageLookupByLibrary.simpleMessage(
      "Record which devices send a reply",
    ),
    "refuseTheAppAndAsk": MessageLookupByLibrary.simpleMessage(
      "Refuse the app and ask a trusted adult for help.",
    ),
    "rememberPauseCheckTheSource": MessageLookupByLibrary.simpleMessage(
      "Remember: pause, check the source, and choose a safe next step.",
    ),
    "reminderRoboticsClubMeetsIn": MessageLookupByLibrary.simpleMessage(
      "Reminder: robotics club meets in Room 12 at 3:30 today. Ask Ms. Lee if you need directions.",
    ),
    "remoteStudentJobEarnRm500": MessageLookupByLibrary.simpleMessage(
      "Remote student job: earn RM500 a day with no experience. Pay an ",
    ),
    "removeSensitiveInfoLikeBirthdays": MessageLookupByLibrary.simpleMessage(
      "Remove sensitive info like birthdays and phone numbers from bios",
    ),
    "renameYourPhoneToYour": MessageLookupByLibrary.simpleMessage(
      "Rename your phone to your full real name",
    ),
    "repeatTodaysQuestions": MessageLookupByLibrary.simpleMessage(
      "Repeat Today\'s Questions",
    ),
    "repeatedAttack": MessageLookupByLibrary.simpleMessage("Repeated Attack"),
    "repeatedAttackActivity": MessageLookupByLibrary.simpleMessage(
      "Repeated attack activity",
    ),
    "repeatedBannerRequestsFromAn": MessageLookupByLibrary.simpleMessage(
      "Repeated banner requests from an unknown IP",
    ),
    "repeatedDiscoveryOrPingAttempts": MessageLookupByLibrary.simpleMessage(
      "Repeated discovery or ping attempts in alerts",
    ),
    "repeatedFailedAttemptsMayBe": MessageLookupByLibrary.simpleMessage(
      "Repeated failed attempts may be someone trying to guess a password. It does not confirm they signed in, but it is worth protecting the account.",
    ),
    "repeatedFailedSigninAlertsIn": MessageLookupByLibrary.simpleMessage(
      "Repeated failed sign-in alerts in your email",
    ),
    "repeatedRefreshingAddsTraffic": MessageLookupByLibrary.simpleMessage(
      "Repeatedly refreshing can add traffic. Wait for the service owner\'s update.",
    ),
    "replayTheDecisionSpotQuestions": MessageLookupByLibrary.simpleMessage(
      "Replay the Decision Spot questions once.",
    ),
    "replayTheDecisionSpotQuestions2": MessageLookupByLibrary.simpleMessage(
      "Replay the Decision Spot questions 5 times.",
    ),
    "replayTheDecisionSpotQuestions3": MessageLookupByLibrary.simpleMessage(
      "Replay the Decision Spot questions 10 times.",
    ),
    "replayTheDecisionSpotQuestions4": MessageLookupByLibrary.simpleMessage(
      "Replay the Decision Spot questions 50 times.",
    ),
    "replayTheDecisionSpotQuestions5": MessageLookupByLibrary.simpleMessage(
      "Replay the Decision Spot questions 100 times.",
    ),
    "replayTheDecisionSpotQuestions6": MessageLookupByLibrary.simpleMessage(
      "Replay the Decision Spot questions 200 times.",
    ),
    "replayTodaysSet": MessageLookupByLibrary.simpleMessage(
      "Replay today\'s set",
    ),
    "reply": MessageLookupByLibrary.simpleMessage("Reply"),
    "replyOnInstagramAskingIf": MessageLookupByLibrary.simpleMessage(
      "Reply on Instagram asking if they are real",
    ),
    "replyStopToTheVerification": MessageLookupByLibrary.simpleMessage(
      "Reply STOP to the verification text message",
    ),
    "replyWithTheCodeWe": MessageLookupByLibrary.simpleMessage(
      "Reply with the code we sent you to stop account closure.",
    ),
    "reportAndDeleteTheSuspicious": MessageLookupByLibrary.simpleMessage(
      "Report and delete the suspicious message",
    ),
    "reportAnyFakeAccountsImpersonating": MessageLookupByLibrary.simpleMessage(
      "Report any fake accounts impersonating you",
    ),
    "reportTheFakeOrHacked": MessageLookupByLibrary.simpleMessage(
      "Report the fake or hacked profile to the social platform",
    ),
    "requestsForPasswordsOrSixdigit": MessageLookupByLibrary.simpleMessage(
      "Requests for passwords or six-digit OTP codes",
    ),
    "reset": MessageLookupByLibrary.simpleMessage("Reset"),
    "resetFilters": MessageLookupByLibrary.simpleMessage("Reset filters"),
    "resetToCurrentMonth": MessageLookupByLibrary.simpleMessage(
      "Reset to current month",
    ),
    "resetYourDeviceIfThe": MessageLookupByLibrary.simpleMessage(
      "Reset your device if the app refuses to uninstall",
    ),
    "respondWithoutPanic": MessageLookupByLibrary.simpleMessage(
      "Respond without panic",
    ),
    "restartTheRouterAndCheck": MessageLookupByLibrary.simpleMessage(
      "Restart the router and check the list again.",
    ),
    "restartYourRouterIfA": MessageLookupByLibrary.simpleMessage(
      "Restart your router if a home IP flood is targeting your connection",
    ),
    "result": MessageLookupByLibrary.simpleMessage("RESULT"),
    "retry": MessageLookupByLibrary.simpleMessage("Retry"),
    "retryBonus": MessageLookupByLibrary.simpleMessage("Retry bonus"),
    "retryLoading": MessageLookupByLibrary.simpleMessage("Retry loading"),
    "retryXp": MessageLookupByLibrary.simpleMessage("Retry XP"),
    "reviewExpert": MessageLookupByLibrary.simpleMessage("Review Expert"),
    "reviewLegend": MessageLookupByLibrary.simpleMessage("Review Legend"),
    "reviewMaster": MessageLookupByLibrary.simpleMessage("Review Master"),
    "reviewRecentSigninsAndTell": MessageLookupByLibrary.simpleMessage(
      "Review recent sign-ins and tell a trusted adult.",
    ),
    "reviewRegular": MessageLookupByLibrary.simpleMessage("Review Regular"),
    "reviewStarter": MessageLookupByLibrary.simpleMessage("Review Starter"),
    "reviewTheRouterListAnd": MessageLookupByLibrary.simpleMessage(
      "Review the router list and ask for help if needed.",
    ),
    "reviewVeteran": MessageLookupByLibrary.simpleMessage("Review Veteran"),
    "reviewWhichDevicesAreConnected": MessageLookupByLibrary.simpleMessage(
      "Review which devices are connected to your Wi-Fi",
    ),
    "reviewWhoCanSeeYour": MessageLookupByLibrary.simpleMessage(
      "Review who can see your friends list and tagged photos",
    ),
    "riskLevel": MessageLookupByLibrary.simpleMessage("Risk Level"),
    "rm500GiftCardPrize": MessageLookupByLibrary.simpleMessage(
      "You won a RM500 gift card! Claim your prize in 10 minutes: [link]",
    ),
    "rm80RegistrationFeeByEwallet": MessageLookupByLibrary.simpleMessage(
      "RM80 registration fee by e-wallet today to reserve your place.",
    ),
    "roundComplete": MessageLookupByLibrary.simpleMessage("Round complete!"),
    "roundComplete2": MessageLookupByLibrary.simpleMessage("Round complete"),
    "routerSecurity": MessageLookupByLibrary.simpleMessage("Router Security"),
    "runACaptureToolTo": MessageLookupByLibrary.simpleMessage(
      "Run a capture tool to listen to nearby wireless traffic",
    ),
    "runAFullSecurityScan": MessageLookupByLibrary.simpleMessage(
      "Run a full security scan with trusted antivirus software",
    ),
    "runAutomatedScriptsToTest": MessageLookupByLibrary.simpleMessage(
      "Run automated scripts to test common passwords rapidly",
    ),
    "runSilentlyInTheBackground": MessageLookupByLibrary.simpleMessage(
      "Run silently in the background after installation",
    ),
    "safe": MessageLookupByLibrary.simpleMessage("SAFE"),
    "safe2": MessageLookupByLibrary.simpleMessage("Safe"),
    "saferMoveOpenTheOfficial": MessageLookupByLibrary.simpleMessage(
      "Safer move: open the official app yourself",
    ),
    "safetyExpert": MessageLookupByLibrary.simpleMessage("Safety Expert"),
    "satSun": MessageLookupByLibrary.simpleMessage("Sat - Sun"),
    "saveAnyExposedPasswordsOr": MessageLookupByLibrary.simpleMessage(
      "Save any exposed passwords or account tokens",
    ),
    "saveTheAlertAndCheck": MessageLookupByLibrary.simpleMessage(
      "Save the alert and check if it happens again.",
    ),
    "saveTheAlertDetailsAnd": MessageLookupByLibrary.simpleMessage(
      "Save the alert details and note when the slowdown started",
    ),
    "saveTheAlertDetailsFor": MessageLookupByLibrary.simpleMessage(
      "Save the alert details for review",
    ),
    "savedBrowserPasswordsAndSession": MessageLookupByLibrary.simpleMessage(
      "Saved browser passwords and session cookies",
    ),
    "savedDailyTaskProgressIs": MessageLookupByLibrary.simpleMessage(
      "Saved daily task progress is invalid.",
    ),
    "savedExperienceProgressIsInvalid": MessageLookupByLibrary.simpleMessage(
      "Saved experience progress is invalid.",
    ),
    "savedKnowledgeAssessmentProgressIs": MessageLookupByLibrary.simpleMessage(
      "Saved knowledge assessment progress is invalid.",
    ),
    "savedPaymentCardsGameItems": MessageLookupByLibrary.simpleMessage(
      "Saved payment cards, game items, or rewards",
    ),
    "savedThreatLibraryProgressIs": MessageLookupByLibrary.simpleMessage(
      "Saved threat library progress is invalid.",
    ),
    "savedToLibrary": MessageLookupByLibrary.simpleMessage("Saved to library!"),
    "savingAnswer": MessageLookupByLibrary.simpleMessage("Saving…"),
    "savingProgress": MessageLookupByLibrary.simpleMessage(
      "Saving progress...",
    ),
    "savingXp": MessageLookupByLibrary.simpleMessage("Saving XP…"),
    "savingYourPasswordsInsideA": MessageLookupByLibrary.simpleMessage(
      "Saving your passwords inside a public note app",
    ),
    "scamMessagesThatMentionYour": MessageLookupByLibrary.simpleMessage(
      "Scam messages that mention your real school, city, or friends",
    ),
    "scamOrSuspicious": MessageLookupByLibrary.simpleMessage(
      "Scam or suspicious",
    ),
    "scamResilience": MessageLookupByLibrary.simpleMessage("Scam resilience"),
    "scamSignalLab": MessageLookupByLibrary.simpleMessage("Scam Signal Lab"),
    "scammersRegisterDomainsLikePaypa1com": MessageLookupByLibrary.simpleMessage(
      "Scammers register domains like paypa1.com or Maybank-secure.net that look real at a quick glance.",
    ),
    "scammersUseStolenCardInfo": MessageLookupByLibrary.simpleMessage(
      "Scammers use stolen card info within minutes, so freezing your card immediately stops unauthorized charges.",
    ),
    "scanDownloadedFilesBeforeOpening": MessageLookupByLibrary.simpleMessage(
      "Scan downloaded files before opening them",
    ),
    "scanEngine": MessageLookupByLibrary.simpleMessage("Scan Engine"),
    "scanEngine2": MessageLookupByLibrary.simpleMessage("SCAN ENGINE"),
    "scanEngineTooltip": MessageLookupByLibrary.simpleMessage(
      "Engine used to evaluate this message.",
    ),
    "scanTheSourceDeviceBack": MessageLookupByLibrary.simpleMessage(
      "Scan the source device back without permission.",
    ),
    "scanningOpenPortsOnA": MessageLookupByLibrary.simpleMessage(
      "Scanning open ports on a home router",
    ),
    "schoolIt": MessageLookupByLibrary.simpleMessage("School IT"),
    "schoolItNotice": MessageLookupByLibrary.simpleMessage("School IT Notice"),
    "schoolPortalExpectedNotice": MessageLookupByLibrary.simpleMessage(
      "School portal · Expected notice",
    ),
    "schoolRoboticsClub": MessageLookupByLibrary.simpleMessage(
      "School Robotics Club",
    ),
    "scienceExhibitionMessage": MessageLookupByLibrary.simpleMessage(
      "Hi everyone,\n\nThe science exhibition starts this Friday at 9:00 AM in the main hall. Please bring your printed poster by 8:30 AM to set up your booth.\n\nSee you there,\nMs. Lee",
    ),
    "scoreCalculation": MessageLookupByLibrary.simpleMessage(
      "Score Calculation",
    ),
    "searchForThePrizeOffer": MessageLookupByLibrary.simpleMessage(
      "Search for the prize offer before replying.",
    ),
    "searchOnlineForUnpatchedFlaws": MessageLookupByLibrary.simpleMessage(
      "Search online for unpatched flaws in that version",
    ),
    "searchTheAppNameBefore": MessageLookupByLibrary.simpleMessage(
      "Search the app name before deciding what to do.",
    ),
    "searchYourPublicSocialMedia": MessageLookupByLibrary.simpleMessage(
      "Search your public social media profiles and tagged photos",
    ),
    "secondChance": MessageLookupByLibrary.simpleMessage("Second Chance"),
    "seeMyScore": MessageLookupByLibrary.simpleMessage("See my score"),
    "seeResults": MessageLookupByLibrary.simpleMessage("See results"),
    "seeWhichWebsitesAndApps": MessageLookupByLibrary.simpleMessage(
      "See which websites and apps you are visiting",
    ),
    "sellWorkingAccountLoginsOnline": MessageLookupByLibrary.simpleMessage(
      "Sell working account logins online",
    ),
    "semakSumberRasmiYangBerkaitan": MessageLookupByLibrary.simpleMessage(
      "Semak sumber rasmi yang berkaitan sebelum berkongsi.",
    ),
    "senarioSeterusnya": MessageLookupByLibrary.simpleMessage(
      "Senario seterusnya",
    ),
    "sendAFakeWeddingInvite": MessageLookupByLibrary.simpleMessage(
      "Send a fake wedding invite, parcel app, or game mod file",
    ),
    "sendALinkWithAn": MessageLookupByLibrary.simpleMessage(
      "Send a link with an urgent warning or free reward",
    ),
    "sendAMassiveBurstOf": MessageLookupByLibrary.simpleMessage(
      "Send a massive burst of fake traffic or requests",
    ),
    "sendAttackTrafficBackAt": MessageLookupByLibrary.simpleMessage(
      "Send attack traffic back at the sender IP",
    ),
    "sendExtraRequestsToTest": MessageLookupByLibrary.simpleMessage(
      "Send extra requests to test the website.",
    ),
    "sendItToAnyoneAsking": MessageLookupByLibrary.simpleMessage(
      "Send it to anyone asking you to verify.",
    ),
    "sendQrCodesInEmails": MessageLookupByLibrary.simpleMessage(
      "Send QR codes in emails or chats claiming you won a reward",
    ),
    "sendQuickDiscoveryPingsAcross": MessageLookupByLibrary.simpleMessage(
      "Send quick discovery pings across the local network",
    ),
    "sendTestPacketsToMany": MessageLookupByLibrary.simpleMessage(
      "Send test packets to many network ports",
    ),
    "sendUsYourPasswordBy": MessageLookupByLibrary.simpleMessage(
      "Send us your password by message to keep your profile open.",
    ),
    "sendYourPasswordToProtect": MessageLookupByLibrary.simpleMessage(
      "Send your password to protect the profile.",
    ),
    "sendingAFakeParcelDelivery": MessageLookupByLibrary.simpleMessage(
      "Sending a fake parcel delivery link by SMS",
    ),
    "september": MessageLookupByLibrary.simpleMessage("September"),
    "septemberShort": MessageLookupByLibrary.simpleMessage("Sep"),
    "serviceFingerprinting": MessageLookupByLibrary.simpleMessage(
      "Service Fingerprinting",
    ),
    "serviceFingerprintingGoesOneStep": MessageLookupByLibrary.simpleMessage(
      "Service fingerprinting goes one step past port scanning by checking the exact app names and version numbers running on your device.",
    ),
    "sessionComplete": MessageLookupByLibrary.simpleMessage("SESSION COMPLETE"),
    "settings": MessageLookupByLibrary.simpleMessage("Settings"),
    "severalLocalDeviceAddressesShow": MessageLookupByLibrary.simpleMessage(
      "Several local device addresses show up at once",
    ),
    "shadowSentinel": MessageLookupByLibrary.simpleMessage("Shadow Sentinel"),
    "shadyBrowserExtensionsAskingTo": MessageLookupByLibrary.simpleMessage(
      "Shady browser extensions asking to read all website data can spy on your passwords and session cookies.",
    ),
    "shareOfAlertsAcrossSix": MessageLookupByLibrary.simpleMessage(
      "Share of alerts across six threats and others",
    ),
    "shareOfAnswers": m27,
    "shareTheCodeToKeep": MessageLookupByLibrary.simpleMessage(
      "Share the code to keep your account open.",
    ),
    "shareTheLoginPortIn": MessageLookupByLibrary.simpleMessage(
      "Share the login port in public group chats",
    ),
    "sharpEye": MessageLookupByLibrary.simpleMessage("Sharp Eye"),
    "shopeeRewards": MessageLookupByLibrary.simpleMessage("Shopee Rewards"),
    "shortenedLinksOrUnexpectedAttachments":
        MessageLookupByLibrary.simpleMessage(
          "Shortened links or unexpected attachments",
        ),
    "showAFakeLoginOr": MessageLookupByLibrary.simpleMessage(
      "Show a fake login or payment page that looks real",
    ),
    "signInThroughTheLink": MessageLookupByLibrary.simpleMessage(
      "Sign in through the link in the message.",
    ),
    "signInUsingTheMessage": MessageLookupByLibrary.simpleMessage(
      "Sign in using the message link to cancel it.",
    ),
    "signOutAllUnknownSessions": MessageLookupByLibrary.simpleMessage(
      "Sign out all unknown sessions in account settings",
    ),
    "signalSpotter": MessageLookupByLibrary.simpleMessage("Signal Spotter"),
    "signinNoticesFromAStrange": MessageLookupByLibrary.simpleMessage(
      "Sign-in notices from a strange city or device",
    ),
    "silaBawaKalkulatorUntukKelas": MessageLookupByLibrary.simpleMessage(
      "Sila bawa kalkulator untuk kelas matematik esok.",
    ),
    "simulasiLatihanSahajaVersiIni": MessageLookupByLibrary.simpleMessage(
      "Simulasi latihan sahaja: versi ini tidak menggunakan model ",
    ),
    "smallDeliveryFeesFromRandom": MessageLookupByLibrary.simpleMessage(
      "Small delivery fees from random numbers are classic card scams. Check your parcel tracking inside the official courier app instead.",
    ),
    "smallFeePaymentsThatCapture": MessageLookupByLibrary.simpleMessage(
      "Small fee payments that capture your card info",
    ),
    "smishingCombinesSmsAndPhishing": MessageLookupByLibrary.simpleMessage(
      "Smishing combines SMS and phishing, targeting victims through text messages instead of emails.",
    ),
    "sneakInThroughAMalicious": MessageLookupByLibrary.simpleMessage(
      "Sneak in through a malicious email attachment or fake download",
    ),
    "snortDetection": MessageLookupByLibrary.simpleMessage("Snort detection"),
    "someLessonsCoverTheCurrent": MessageLookupByLibrary.simpleMessage(
      "Some lessons cover the current project examples. Snort can also generate alerts from other configured rules. Tier names and responses are determined by the active rules and project configuration.",
    ),
    "someoneOnTheNetworkIs": MessageLookupByLibrary.simpleMessage(
      "Someone on the network is checking which devices are active and which ports are open. This early step helps attackers find weak spots before launching a real attack.",
    ),
    "someoneSaysTheyFoundYour": MessageLookupByLibrary.simpleMessage(
      "Someone says they found your device and asks you to install an app.",
    ),
    "someoneSendsAnApkOr": MessageLookupByLibrary.simpleMessage(
      "Someone sends an APK or installer file in a chat app",
    ),
    "sort6ScenariosSafeOr": MessageLookupByLibrary.simpleMessage(
      "Sort 6 scenarios: safe or suspicious",
    ),
    "sourceIp": MessageLookupByLibrary.simpleMessage("Source IP"),
    "sourcePort": MessageLookupByLibrary.simpleMessage("Source port"),
    "spotDevicesBeingDiscoveredOn": MessageLookupByLibrary.simpleMessage(
      "Spot devices being discovered on a network",
    ),
    "spotDevicesThatShareFiles": MessageLookupByLibrary.simpleMessage(
      "Spot devices that share files or info publicly",
    ),
    "spotFriendsAndFamilyNames": MessageLookupByLibrary.simpleMessage(
      "Spot friends and family names to impersonate",
    ),
    "spotOutdatedOrPoorlyProtected": MessageLookupByLibrary.simpleMessage(
      "Spot outdated or poorly protected services",
    ),
    "spotRepeatedAttemptsToGet": MessageLookupByLibrary.simpleMessage(
      "Spot repeated attempts to get into an account",
    ),
    "spotRiskyAppFilesSent": MessageLookupByLibrary.simpleMessage(
      "Spot risky app files sent outside app stores",
    ),
    "spotScamMessages": MessageLookupByLibrary.simpleMessage(
      "Spot scam messages",
    ),
    "spreadToConnectedUsbDrives": MessageLookupByLibrary.simpleMessage(
      "Spread to connected USB drives or contacts",
    ),
    "spyOnUnencryptedTrafficOver": MessageLookupByLibrary.simpleMessage(
      "Spy on unencrypted traffic over shared Wi-Fi",
    ),
    "startTimeOfThisGrouped": MessageLookupByLibrary.simpleMessage(
      "Start time of this grouped attack activity.",
    ),
    "startWithYourMainEmail": MessageLookupByLibrary.simpleMessage(
      "Start with your main email and banking accounts first",
    ),
    "statsDetailWithPartial": m28,
    "statsDetailWithoutPartial": m29,
    "status": MessageLookupByLibrary.simpleMessage("Status"),
    "status2": MessageLookupByLibrary.simpleMessage("STATUS"),
    "stayAlert": MessageLookupByLibrary.simpleMessage("Stay alert"),
    "steadyGuardian": MessageLookupByLibrary.simpleMessage("Steady Guardian"),
    "stealSessionCookiesToHijack": MessageLookupByLibrary.simpleMessage(
      "Steal session cookies to hijack active accounts",
    ),
    "stealWhateverDetailsYouType": MessageLookupByLibrary.simpleMessage(
      "Steal whatever details you type into the form",
    ),
    "stealingYourFullCardNumber": MessageLookupByLibrary.simpleMessage(
      "Stealing your full card number and CVV code",
    ),
    "stepsThatCanHelpReduce": MessageLookupByLibrary.simpleMessage(
      "Steps that can help reduce risk from this type of threat.",
    ),
    "stillWaitingForAlertData": MessageLookupByLibrary.simpleMessage(
      "Still waiting for alert data",
    ),
    "stillWaitingForThreatLogs": MessageLookupByLibrary.simpleMessage(
      "Still waiting for threat logs",
    ),
    "stopBotsReusingLeakedPasswords": MessageLookupByLibrary.simpleMessage(
      "Stop bots reusing leaked passwords on your accounts",
    ),
    "stopMessagingTheSuspiciousAccount": MessageLookupByLibrary.simpleMessage(
      "Stop messaging the suspicious account immediately",
    ),
    "stopReplyingAndDoNot": MessageLookupByLibrary.simpleMessage(
      "Stop replying and do not tap any links",
    ),
    "storeUniquePasswordsInA": MessageLookupByLibrary.simpleMessage(
      "Store unique passwords in a trusted password manager",
    ),
    "strangePopupAdsOrBrowser": MessageLookupByLibrary.simpleMessage(
      "Strange pop-up ads or browser homepage changes",
    ),
    "streamingPaymentMessage": MessageLookupByLibrary.simpleMessage(
      "Hi,\n\nYour monthly streaming payment failed and your plan is on hold. Update your credit card details here to avoid a late penalty fee: [link]\n\nSupport Team,\nStreamFlix Billing",
    ),
    "strongProtection": MessageLookupByLibrary.simpleMessage(
      "Strong protection",
    ),
    "studentGrantMessage": MessageLookupByLibrary.simpleMessage(
      "Hello Student,\n\nYou qualify for a RM1,500 youth education grant! To claim your funds, reply with a clear photo of your IC and your bank card number today.\n\nSincerely,\nStudent Grant Committee",
    ),
    "suaraYangDikenaliBolehDitiru": MessageLookupByLibrary.simpleMessage(
      "Suara yang dikenali boleh ditiru; suara sahaja bukan bukti identiti",
    ),
    "submitAnswer": MessageLookupByLibrary.simpleMessage("Submit answer"),
    "suddenDeviceLagOverheatingOr": MessageLookupByLibrary.simpleMessage(
      "Sudden device lag, overheating, or fast battery drain",
    ),
    "suddenExtremeLagOrTotal": MessageLookupByLibrary.simpleMessage(
      "Sudden extreme lag or total service outage",
    ),
    "sundayShort": MessageLookupByLibrary.simpleMessage("Sun"),
    "suspicious": MessageLookupByLibrary.simpleMessage("SUSPICIOUS"),
    "suspicious2": MessageLookupByLibrary.simpleMessage("Suspicious"),
    "suspiciousActivityThatDeservesCareful":
        MessageLookupByLibrary.simpleMessage(
          "Suspicious activity that deserves careful attention.",
        ),
    "suspiciousLinksOrScamMessage": MessageLookupByLibrary.simpleMessage(
      "Suspicious links or scam message patterns were spotted. Attackers often fake urgent alerts from banks, delivery apps, or friends to steal logins and money.",
    ),
    "suspiciousMessageAnalysis": MessageLookupByLibrary.simpleMessage(
      "SUSPICIOUS MESSAGE ANALYSIS",
    ),
    "suspiciousMessageRiskAnalysis": MessageLookupByLibrary.simpleMessage(
      "Suspicious Message Risk Analysis",
    ),
    "suspiciousSignals": MessageLookupByLibrary.simpleMessage(
      "Suspicious Signals",
    ),
    "swipe1000SwipeSafetyScenarios": MessageLookupByLibrary.simpleMessage(
      "Swipe 1,000 Swipe Safety scenarios.",
    ),
    "swipe100SwipeSafetyScenarios": MessageLookupByLibrary.simpleMessage(
      "Swipe 100 Swipe Safety scenarios.",
    ),
    "swipe10SwipeSafetyScenarios": MessageLookupByLibrary.simpleMessage(
      "Swipe 10 Swipe Safety scenarios.",
    ),
    "swipe500SwipeSafetyScenarios": MessageLookupByLibrary.simpleMessage(
      "Swipe 500 Swipe Safety scenarios.",
    ),
    "swipe50SwipeSafetyScenarios": MessageLookupByLibrary.simpleMessage(
      "Swipe 50 Swipe Safety scenarios.",
    ),
    "swipeCardAnswers": MessageLookupByLibrary.simpleMessage(
      "Swipe Card Answers",
    ),
    "swipeCardGame": MessageLookupByLibrary.simpleMessage("Swipe Card Game"),
    "swipeCardGame2": MessageLookupByLibrary.simpleMessage("SWIPE CARD GAME"),
    "swipeChampion": MessageLookupByLibrary.simpleMessage("Swipe Champion"),
    "swipeCount": m30,
    "swipeLeftForSafeOr": MessageLookupByLibrary.simpleMessage(
      "Swipe left for SAFE or right for SUSPICIOUS",
    ),
    "swipeLegend": MessageLookupByLibrary.simpleMessage("Swipe Legend"),
    "swipeMaster": MessageLookupByLibrary.simpleMessage("Swipe Master"),
    "swipeRegular": MessageLookupByLibrary.simpleMessage("Swipe Regular"),
    "swipeVeteran": MessageLookupByLibrary.simpleMessage("Swipe Veteran"),
    "switchToYourMobileData": MessageLookupByLibrary.simpleMessage(
      "Switch to your mobile data hotspot instead",
    ),
    "switchYourSocialMediaAccounts": MessageLookupByLibrary.simpleMessage(
      "Switch your social media accounts to private",
    ),
    "tabletPrizeMessage": MessageLookupByLibrary.simpleMessage(
      "You are today\'s lucky visitor. Enter your home address to claim a new tablet.",
    ),
    "takeAPhotoOfThe": MessageLookupByLibrary.simpleMessage(
      "Take a photo of the ransom screen and report it to a trusted adult or IT support",
    ),
    "takeAnotherLook": MessageLookupByLibrary.simpleMessage(
      "Take another look",
    ),
    "takeOverMultipleAccountsOwned": MessageLookupByLibrary.simpleMessage(
      "Take over multiple accounts owned by the same person",
    ),
    "tangguhkanPemindahanWangHubungiSepupu":
        MessageLookupByLibrary.simpleMessage(
          "Tangguhkan pemindahan wang. Hubungi sepupu atau ahli keluarga lain ",
        ),
    "tangkapanSkrinYangDikongsiSemula": MessageLookupByLibrary.simpleMessage(
      "Tangkapan skrin yang dikongsi semula mendakwa setiap rakyat ",
    ),
    "tapTheLinkAndEnter": MessageLookupByLibrary.simpleMessage(
      "Tap the link and enter your account PIN.",
    ),
    "tapToChooseThisAnswer": MessageLookupByLibrary.simpleMessage(
      "Tap to choose this answer.",
    ),
    "tapToExpandOrCollapse": MessageLookupByLibrary.simpleMessage(
      "Tap to expand or collapse this section.",
    ),
    "targetAccountsWithoutLoginAttempt": MessageLookupByLibrary.simpleMessage(
      "Target accounts without login attempt limits",
    ),
    "tellSchoolItThatThe": MessageLookupByLibrary.simpleMessage(
      "Tell school IT that the website is unavailable.",
    ),
    "tellTheNetworkOwnerOr": MessageLookupByLibrary.simpleMessage(
      "Tell the network owner or administrator",
    ),
    "tellTheServiceOwnerAnd": MessageLookupByLibrary.simpleMessage(
      "Tell the service owner and avoid repeatedly refreshing the page.",
    ),
    "tellTheServiceProviderOr": MessageLookupByLibrary.simpleMessage(
      "Tell the service provider or network administrator",
    ),
    "tellTheShopStaffOr": MessageLookupByLibrary.simpleMessage(
      "Tell the shop staff or building owner about fake stickers",
    ),
    "tellTheTeamAndKeep": MessageLookupByLibrary.simpleMessage(
      "Tell the team and keep the relevant logs.",
    ),
    "temporaryBansMakeYourWifi": MessageLookupByLibrary.simpleMessage(
      "Temporary bans make your Wi-Fi download faster",
    ),
    "textScam": MessageLookupByLibrary.simpleMessage("Text Scam"),
    "textbasedScam": MessageLookupByLibrary.simpleMessage("Text-Based Scam"),
    "textbasedScam2": MessageLookupByLibrary.simpleMessage("Text-based scam"),
    "textbasedScamDetected": MessageLookupByLibrary.simpleMessage(
      "Text-Based Scam Detected",
    ),
    "theAccountHasASlightly": MessageLookupByLibrary.simpleMessage(
      "The account has a slightly altered username or few recent posts",
    ),
    "theAlertDetectedABurst": MessageLookupByLibrary.simpleMessage(
      "The alert detected a burst of traffic that can slow down or knock offline a device or service. It targets availability rather than your personal files, though unusual spikes still deserve a look.",
    ),
    "theAlertDetectedActivityLooking": MessageLookupByLibrary.simpleMessage(
      "The alert detected activity looking for devices that respond on the network. This can help someone map what is connected, so treat it as an early heads-up rather than proof of a breach.",
    ),
    "theAlertDetectedChecksFor": MessageLookupByLibrary.simpleMessage(
      "The alert detected checks for open network ports, which can reveal services running on a device. It is usually early reconnaissance which is worth checking, even if no entry happened yet.",
    ),
    "theAlertDetectedRepeatedAttempts": MessageLookupByLibrary.simpleMessage(
      "The alert detected repeated attempts to guess a login password. Weak or reused passwords are the main risk here, so check your account activity and lock down sign-ins.",
    ),
    "theAlertMatchedALink": MessageLookupByLibrary.simpleMessage(
      "The alert matched a link pattern linked to phishing. A fake page may copy a trusted site to grab passwords, card details, or personal info, so treat the link as risky until verified.",
    ),
    "theAlertMatchedAMessage": MessageLookupByLibrary.simpleMessage(
      "The alert matched a message pattern linked to SMS or chat scams. Messages may fake a bank or delivery alert to rush you into paying or sharing a code, so double-check before acting.",
    ),
    "theAppAsksForSms": MessageLookupByLibrary.simpleMessage(
      "The app asks for SMS or accessibility permissions it does not need",
    ),
    "theAttemptsWereLoggedFor": MessageLookupByLibrary.simpleMessage(
      "The attempts were logged for someone to review.",
    ),
    "theDailyChallengeProgressCould": MessageLookupByLibrary.simpleMessage(
      "The daily challenge progress could not be saved.",
    ),
    "theDeviceWasDefinitelyTaken": MessageLookupByLibrary.simpleMessage(
      "The device was definitely taken over.",
    ),
    "theFirewallMayHaveBlocked": MessageLookupByLibrary.simpleMessage(
      "The firewall may have blocked some attempts.",
    ),
    "theIpAddressThatInitiated": MessageLookupByLibrary.simpleMessage(
      "The IP address that initiated the connection.",
    ),
    "theItTeamSaysIt": MessageLookupByLibrary.simpleMessage(
      "The IT team says it is checking which school devices are online during the announced maintenance window.",
    ),
    "theLocalIpAddressThat": MessageLookupByLibrary.simpleMessage(
      "The local IP address that received the connection.",
    ),
    "theMessageMentionsSendingMoney": MessageLookupByLibrary.simpleMessage(
      "The message mentions sending money or making a bank transfer.",
    ),
    "thePreviewLinkLooksStrange": MessageLookupByLibrary.simpleMessage(
      "The preview link looks strange or misspelled after scanning",
    ),
    "thePromotionPointsToA": MessageLookupByLibrary.simpleMessage(
      "The promotion points to a known school portal and does not request private information or rush you.",
    ),
    "theRawFieldsRecordedWith": MessageLookupByLibrary.simpleMessage(
      "The raw fields recorded with this alert.",
    ),
    "theRecordedPathAndConnection": MessageLookupByLibrary.simpleMessage(
      "The recorded path and connection details for this event.",
    ),
    "theSchoolWebsiteIsUnavailable": MessageLookupByLibrary.simpleMessage(
      "The school website is unavailable during a reported outage.",
    ),
    "theServiceMayBeSlower": MessageLookupByLibrary.simpleMessage(
      "The service may be slower than usual.",
    ),
    "theSwipeGameAnswerWas": MessageLookupByLibrary.simpleMessage(
      "The swipe game answer was not saved.",
    ),
    "theTotalNumberOfAlerts": MessageLookupByLibrary.simpleMessage(
      "The total number of alerts grouped into this attack.",
    ),
    "theTrafficMayKnockThe": MessageLookupByLibrary.simpleMessage(
      "The traffic may knock the service offline.",
    ),
    "theUrgentThreatAndUnexpected": MessageLookupByLibrary.simpleMessage(
      "The urgent threat and unexpected sign-in link are warning signs. A fake page could try to collect your password.",
    ),
    "thereWereRepeatedFailedSignin": MessageLookupByLibrary.simpleMessage(
      "There were repeated failed sign-in attempts that you did not make.",
    ),
    "theyOnlyLoadOnOlder": MessageLookupByLibrary.simpleMessage(
      "They only load on older desktop computers",
    ),
    "theyRefuseToAnswerA": MessageLookupByLibrary.simpleMessage(
      "They refuse to answer a quick voice call and push you to hurry",
    ),
    "theyUseBrightColorsOn": MessageLookupByLibrary.simpleMessage(
      "They use bright colors on every login button",
    ),
    "theyUseLookalikeDomainNames": MessageLookupByLibrary.simpleMessage(
      "They use look-alike domain names with tiny typos",
    ),
    "thisCheckIsExpectedAnd": MessageLookupByLibrary.simpleMessage(
      "This check is expected and comes from the identified IT team during a scheduled window. Device discovery is not automatically harmful.",
    ),
    "thisConfirmationMatchesAnExpected": MessageLookupByLibrary.simpleMessage(
      "This confirmation matches an expected event registration and asks for nothing sensitive online.",
    ),
    "thisExpectedNoticeFromA": MessageLookupByLibrary.simpleMessage(
      "This expected notice from a known teacher gives clear event details and does not pressure you to click links or share private info.",
    ),
    "thisIsACasualMessage": MessageLookupByLibrary.simpleMessage(
      "This is a casual message from a friend about normal plans and does not ask for money, codes, or links.",
    ),
    "thisIsANormalInapp": MessageLookupByLibrary.simpleMessage(
      "This is a normal in-app feature tip pointing to your own menu settings without external downloads or urgent threats.",
    ),
    "thisIsANormalMessage": MessageLookupByLibrary.simpleMessage(
      "This is a normal message from a classmate about ongoing group work with no suspicious attachments, urgency, or login requests.",
    ),
    "thisIsANormalReminder": MessageLookupByLibrary.simpleMessage(
      "This is a normal reminder with no urgent threat, payment request, or suspicious link.",
    ),
    "thisIsAStandardCookie": MessageLookupByLibrary.simpleMessage(
      "This is a standard cookie notice on a normal site and does not ask you to download files or enter passwords.",
    ),
    "thisIsAnExpectedMessage": MessageLookupByLibrary.simpleMessage(
      "This is an expected message from a known contact with no suspicious request or link.",
    ),
    "thisLooksConsistentWithA": MessageLookupByLibrary.simpleMessage(
      "This looks consistent with a normal class update. If anything ",
    ),
    "thisNormalReminderComesFrom": MessageLookupByLibrary.simpleMessage(
      "This normal reminder comes from an official school address and suggests an in-person action without asking for links or passwords.",
    ),
    "thisNoticeDoesNotDemand": MessageLookupByLibrary.simpleMessage(
      "This notice does not demand payment or private codes, and it directs you to an app you already use instead of an unknown link.",
    ),
    "thisProjectGroupsDetectedActivity": MessageLookupByLibrary.simpleMessage(
      "This project groups detected activity into three tiers: Tier 1 records lower-severity reconnaissance such as port probing; Tier 2 highlights patterns such as text-based scams; Tier 3 represents higher-severity activity such as flooding, where the IPS may block traffic. Read the alert details and blocked status together.",
    ),
    "thisRoutineReminderGivesClear": MessageLookupByLibrary.simpleMessage(
      "This routine reminder gives clear details and does not ask you to click, pay, or share private information.",
    ),
    "thisScenarioIsSafe": MessageLookupByLibrary.simpleMessage(
      "This scenario is safe.",
    ),
    "thisScenarioIsSuspicious": MessageLookupByLibrary.simpleMessage(
      "This scenario is suspicious.",
    ),
    "thisThreatWasDetectedAnd": MessageLookupByLibrary.simpleMessage(
      "This threat was detected and recorded.",
    ),
    "threatAnalytics": MessageLookupByLibrary.simpleMessage("Threat Analytics"),
    "threatAuthority": MessageLookupByLibrary.simpleMessage("Threat Authority"),
    "threatDetails": MessageLookupByLibrary.simpleMessage("Threat Details"),
    "threatDetected": MessageLookupByLibrary.simpleMessage("Threat detected"),
    "threatDetected2": MessageLookupByLibrary.simpleMessage("Threat Detected"),
    "threatDistribution": MessageLookupByLibrary.simpleMessage(
      "Threat Distribution",
    ),
    "threatHunter": MessageLookupByLibrary.simpleMessage("Threat Hunter"),
    "threatLessons": MessageLookupByLibrary.simpleMessage("THREAT LESSONS"),
    "threatLevelElevated": MessageLookupByLibrary.simpleMessage(
      "Threat level elevated",
    ),
    "threatLibrary": MessageLookupByLibrary.simpleMessage("Threat Library"),
    "threatLibraryProgressCouldNot": MessageLookupByLibrary.simpleMessage(
      "Threat library progress could not be saved.",
    ),
    "threatTracker": MessageLookupByLibrary.simpleMessage("Threat Tracker"),
    "threatTrainingCard": MessageLookupByLibrary.simpleMessage(
      "Threat Training Card",
    ),
    "threatType": MessageLookupByLibrary.simpleMessage("Threat Type"),
    "threatsBySeverity": MessageLookupByLibrary.simpleMessage(
      "Threats by Severity",
    ),
    "throwAwayYourPhoneAnd": MessageLookupByLibrary.simpleMessage(
      "Throw away your phone and buy a new one",
    ),
    "tiadaDesakanPautanLuarJangka": MessageLookupByLibrary.simpleMessage(
      "Tiada desakan, pautan luar jangka, permintaan wang atau data sensitif",
    ),
    "tiadaSumberAtauTarikhDiberikan": MessageLookupByLibrary.simpleMessage(
      "Tiada sumber atau tarikh diberikan",
    ),
    "tier": MessageLookupByLibrary.simpleMessage("Tier"),
    "tier1LessDangerousActivity": MessageLookupByLibrary.simpleMessage(
      "Tier 1: less dangerous activity, such as scanning or reconnaissance.",
    ),
    "tier2SuspiciousActivityThat": MessageLookupByLibrary.simpleMessage(
      "Tier 2: suspicious activity that may involve scams or social engineering.",
    ),
    "tier3HighriskAttackActivity": MessageLookupByLibrary.simpleMessage(
      "Tier 3: high-risk attack activity that may need urgent attention.",
    ),
    "tierAssignmentIsAProject": MessageLookupByLibrary.simpleMessage(
      "Tier assignment is a project learning guide; follow the tier shown by the actual alert.",
    ),
    "tierLabel": m31,
    "toBlockYourKeyboardFrom": MessageLookupByLibrary.simpleMessage(
      "To block your keyboard from typing",
    ),
    "toChangeYourDesktopWallpaper": MessageLookupByLibrary.simpleMessage(
      "To change your desktop wallpaper",
    ),
    "toChangeYourScreenWallpaper": MessageLookupByLibrary.simpleMessage(
      "To change your screen wallpaper without asking",
    ),
    "toCheckTheAppName": MessageLookupByLibrary.simpleMessage(
      "To check the app name and version",
    ),
    "toFindOpenServicesAnd": MessageLookupByLibrary.simpleMessage(
      "To find open services and weak spots",
    ),
    "toHelpYouSaveMobile": MessageLookupByLibrary.simpleMessage(
      "To help you save mobile data on replies",
    ),
    "toMakeYouPanicAnd": MessageLookupByLibrary.simpleMessage(
      "To make you panic and click without thinking",
    ),
    "toOverloadASystemSo": MessageLookupByLibrary.simpleMessage(
      "To overload a system so real users cannot access it",
    ),
    "toQuietlyCopyYourPrivate": MessageLookupByLibrary.simpleMessage(
      "To quietly copy your private chat history",
    ),
    "toReachNextRank": MessageLookupByLibrary.simpleMessage(
      "To reach next rank:",
    ),
    "toShowTheirCustomerService": MessageLookupByLibrary.simpleMessage(
      "To show their customer service is fast",
    ),
    "toSpeedUpYourWifi": MessageLookupByLibrary.simpleMessage(
      "To speed up your Wi-Fi connection",
    ),
    "toStealAllYourPhotos": MessageLookupByLibrary.simpleMessage(
      "To steal all your photos right away",
    ),
    "toYou": MessageLookupByLibrary.simpleMessage("To: You"),
    "top": MessageLookupByLibrary.simpleMessage("TOP"),
    "totalAlerts": m32,
    "totalEvents": m33,
    "totalHitCount": MessageLookupByLibrary.simpleMessage("TOTAL HIT COUNT"),
    "totalScore": MessageLookupByLibrary.simpleMessage("Total Score:"),
    "trafficFromThisSourceIp": MessageLookupByLibrary.simpleMessage(
      "Traffic from this source IP is blocked.",
    ),
    "trafficFromThisSourceIp2": MessageLookupByLibrary.simpleMessage(
      "Traffic from this source IP is not blocked.",
    ),
    "transferTheMoneyFirstAnd": MessageLookupByLibrary.simpleMessage(
      "Transfer the money first and ask later",
    ),
    "treatTheClaimAsUnverified": MessageLookupByLibrary.simpleMessage(
      "Treat the claim as unverified, not automatically true or false. ",
    ),
    "trickingAUserIntoSharing": MessageLookupByLibrary.simpleMessage(
      "Tricking a user into sharing their OTP code",
    ),
    "trustTracker": MessageLookupByLibrary.simpleMessage("Trust Tracker"),
    "trustworthyItems": MessageLookupByLibrary.simpleMessage(
      "Trustworthy items",
    ),
    "tryAgain": MessageLookupByLibrary.simpleMessage("Try again"),
    "tryAgainLaterWhenThe": MessageLookupByLibrary.simpleMessage(
      "Try again later when the service is available.",
    ),
    "tryThis": m34,
    "tryToBlockOrDisrupt": MessageLookupByLibrary.simpleMessage(
      "Try to block or disrupt the school network scan.",
    ),
    "tryToLogInTo": MessageLookupByLibrary.simpleMessage(
      "Try to log in to the unfamiliar device.",
    ),
    "tryingThousandsOfPasswordCombinations":
        MessageLookupByLibrary.simpleMessage(
          "Trying thousands of password combinations automatically",
        ),
    "turnOffAutoconnectForOpen": MessageLookupByLibrary.simpleMessage(
      "Turn off auto-connect for open Wi-Fi networks",
    ),
    "turnOffDeviceDiscoveryOn": MessageLookupByLibrary.simpleMessage(
      "Turn off device discovery on public Wi-Fi",
    ),
    "turnOffFileAndDevice": MessageLookupByLibrary.simpleMessage(
      "Turn off file and device sharing you do not need",
    ),
    "turnOffFileSharingAnd": MessageLookupByLibrary.simpleMessage(
      "Turn off file sharing and network discovery",
    ),
    "turnOffFileSharingAnd2": MessageLookupByLibrary.simpleMessage(
      "Turn off file sharing and network discovery.",
    ),
    "turnOffLiveLocationSharing": MessageLookupByLibrary.simpleMessage(
      "Turn off live location sharing on public posts",
    ),
    "turnOffServicesYouDo": MessageLookupByLibrary.simpleMessage(
      "Turn off services you do not use",
    ),
    "turnOffSharingOnPublic": MessageLookupByLibrary.simpleMessage(
      "Turn off sharing on public Wi-Fi",
    ),
    "turnOffUnnecessaryBackgroundServices":
        MessageLookupByLibrary.simpleMessage(
          "Turn off unnecessary background services",
        ),
    "turnOffUpnpOnYour": MessageLookupByLibrary.simpleMessage(
      "Turn off UPnP on your home router if you do not need it",
    ),
    "turnOffYourPhoneUntil": MessageLookupByLibrary.simpleMessage(
      "Turn off your phone until the next morning",
    ),
    "turnOffYourScreenLock": MessageLookupByLibrary.simpleMessage(
      "Turn off your screen lock for faster access",
    ),
    "turnOnAirplaneModeOr": MessageLookupByLibrary.simpleMessage(
      "Turn on Airplane Mode or disconnect Wi-Fi and mobile data",
    ),
    "turnOnAutomaticUpdatesFor": MessageLookupByLibrary.simpleMessage(
      "Turn on automatic updates for your apps and OS",
    ),
    "turnOnMultifactorAuthentication": MessageLookupByLibrary.simpleMessage(
      "Turn on multi-factor authentication",
    ),
    "turnOnMultifactorAuthenticationOn": MessageLookupByLibrary.simpleMessage(
      "Turn on multi-factor authentication on that account",
    ),
    "turnOnMultifactorAuthenticationOn2": MessageLookupByLibrary.simpleMessage(
      "Turn on multi-factor authentication on all social and chat apps",
    ),
    "turnOnMultifactorAuthenticationRight":
        MessageLookupByLibrary.simpleMessage(
          "Turn on multi-factor authentication right away",
        ),
    "turnOnMultifactorSigninAnd": MessageLookupByLibrary.simpleMessage(
      "Turn on multi-factor sign-in and never share login codes",
    ),
    "turnOnYourDeviceFirewall": MessageLookupByLibrary.simpleMessage(
      "Turn on your device firewall",
    ),
    "turningOnMultifactorAuthenticationEver":
        MessageLookupByLibrary.simpleMessage(
          "Turning on Multi-Factor Authentication everywhere",
        ),
    "twoWifiNetworksWithNearly": MessageLookupByLibrary.simpleMessage(
      "Two Wi-Fi networks with nearly identical names",
    ),
    "typeMessage": MessageLookupByLibrary.simpleMessage("Type Message..."),
    "unableToAnalyzeText": MessageLookupByLibrary.simpleMessage(
      "Unable to analyze this text. Please try again.",
    ),
    "unableToLoadAlertCount": MessageLookupByLibrary.simpleMessage(
      "Unable to load alert count",
    ),
    "unableToLoadAnalytics": m35,
    "unableToLoadBadgeProgress": MessageLookupByLibrary.simpleMessage(
      "Unable to load badge progress",
    ),
    "unableToLoadSwipeAnalytics": m36,
    "unableToLoadSwipeSafety": MessageLookupByLibrary.simpleMessage(
      "Unable to load Swipe Safety progress",
    ),
    "unableToReadTextFromClipboard": MessageLookupByLibrary.simpleMessage(
      "Unable to read text from the clipboard.",
    ),
    "unableToRefreshAnalytics": m37,
    "unblockAnIpAddressFor": MessageLookupByLibrary.simpleMessage(
      "Unblock an IP address for the first time.",
    ),
    "unblockSourceIp": MessageLookupByLibrary.simpleMessage(
      "UNBLOCK SOURCE IP",
    ),
    "unblocked": MessageLookupByLibrary.simpleMessage("Unblocked"),
    "understandSnortAlerts": MessageLookupByLibrary.simpleMessage(
      "Understand Snort alerts",
    ),
    "unexpectedLinkAskingYouTo": MessageLookupByLibrary.simpleMessage(
      "Unexpected link asking you to act",
    ),
    "unexpectedLoginPromptsOnCaptive": MessageLookupByLibrary.simpleMessage(
      "Unexpected login prompts on captive portal pages",
    ),
    "unexpectedLoginsOnAnOld": MessageLookupByLibrary.simpleMessage(
      "Unexpected logins on an old account you rarely open",
    ),
    "unexpectedNetworkActivity": MessageLookupByLibrary.simpleMessage(
      "Unexpected Network Activity",
    ),
    "unexpectedPortChecksCanBe": MessageLookupByLibrary.simpleMessage(
      "Unexpected port checks can be reconnaissance: they look for services that may be exposed. A scan does not prove that the device got in.",
    ),
    "unexpectedPrizesAndACountdown": MessageLookupByLibrary.simpleMessage(
      "Unexpected prizes and a countdown are pressure tactics. Do not open the link.",
    ),
    "unexpectedPrizesThatAskFor": MessageLookupByLibrary.simpleMessage(
      "Unexpected prizes that ask for money or personal details are a warning sign. Check in the official app.",
    ),
    "unfamiliarDevicesAppearOnYour": MessageLookupByLibrary.simpleMessage(
      "Unfamiliar devices appear on your router list",
    ),
    "uninstallOldSoftwareYouNo": MessageLookupByLibrary.simpleMessage(
      "Uninstall old software you no longer use",
    ),
    "uninstallSuspiciousAppsAndRemove": MessageLookupByLibrary.simpleMessage(
      "Uninstall suspicious apps and remove unknown browser extensions",
    ),
    "uninstallTheSuspiciousAppImmediately":
        MessageLookupByLibrary.simpleMessage(
          "Uninstall the suspicious app immediately from Settings",
        ),
    "uniquePasswordsStopOneExposed": MessageLookupByLibrary.simpleMessage(
      "Unique passwords stop one exposed account from putting your other accounts at risk.",
    ),
    "universalPlugAndPlayLets": MessageLookupByLibrary.simpleMessage(
      "Universal Plug and Play lets apps open router ports automatically, which can accidentally expose home devices to outsiders.",
    ),
    "unknownAppsOrBackgroundProcesses": MessageLookupByLibrary.simpleMessage(
      "Unknown apps or background processes you never installed",
    ),
    "unknownDeviceNetworkActivity": MessageLookupByLibrary.simpleMessage(
      "Unknown device · Network activity",
    ),
    "unknownNumber": MessageLookupByLibrary.simpleMessage("Unknown number"),
    "unknownNumber2": MessageLookupByLibrary.simpleMessage("Unknown Number"),
    "unknownSource": MessageLookupByLibrary.simpleMessage("Unknown source"),
    "unknownThreat": MessageLookupByLibrary.simpleMessage("Unknown threat"),
    "unknownTime": MessageLookupByLibrary.simpleMessage("Unknown time"),
    "unplugYourWifiRouterFor": MessageLookupByLibrary.simpleMessage(
      "Unplug your Wi-Fi router for the whole week",
    ),
    "unrequestedPrizesThatCollectPersonal": MessageLookupByLibrary.simpleMessage(
      "Unrequested prizes that collect personal details are suspicious. Do not enter your address.",
    ),
    "unsolicitedLoginAlertsMeanSomeone": MessageLookupByLibrary.simpleMessage(
      "Unsolicited login alerts mean someone already has your password and is trying to get past your second factor.",
    ),
    "unusualPaymentDetectedSignIn": MessageLookupByLibrary.simpleMessage(
      "Unusual payment detected. Sign in here to cancel it.",
    ),
    "unusualProbesRightAfterA": MessageLookupByLibrary.simpleMessage(
      "Unusual probes right after a port scan alert",
    ),
    "unusuallyHighIncomingTrafficAlerts": MessageLookupByLibrary.simpleMessage(
      "Unusually high incoming traffic alerts at the same time",
    ),
    "unusuallyHighPayAndPressure": MessageLookupByLibrary.simpleMessage(
      "Unusually high pay and pressure to act quickly",
    ),
    "updateAffectedAppsAndOperating": MessageLookupByLibrary.simpleMessage(
      "Update affected apps and operating systems",
    ),
    "updateAnyOutdatedSoftwareFlagged": MessageLookupByLibrary.simpleMessage(
      "Update any outdated software flagged in alerts",
    ),
    "updatePasswordsThatUsePet": MessageLookupByLibrary.simpleMessage(
      "Update passwords that use pet names or birth years",
    ),
    "updatesFixSecurityHolesThat": MessageLookupByLibrary.simpleMessage(
      "Updates fix security holes that hackers exploit",
    ),
    "updatesGiveYouUnlimitedFree": MessageLookupByLibrary.simpleMessage(
      "Updates give you unlimited free mobile data",
    ),
    "updatesMakeYourPhoneScreen": MessageLookupByLibrary.simpleMessage(
      "Updates make your phone screen brighter outside",
    ),
    "urgencyPushesYouToAct": MessageLookupByLibrary.simpleMessage(
      "Urgency pushes you to act on emotion before you notice spelling mistakes or fake sender numbers.",
    ),
    "urgentThreatAndAnUnfamiliar": MessageLookupByLibrary.simpleMessage(
      "Urgent threat and an unfamiliar link",
    ),
    "urgentThreatDesignedToRush": MessageLookupByLibrary.simpleMessage(
      "Urgent threat designed to rush you",
    ),
    "urgentThreatsSurpriseFeesOr": MessageLookupByLibrary.simpleMessage(
      "Urgent threats, surprise fees, or free prize claims",
    ),
    "useACopycatSiteAsking": MessageLookupByLibrary.simpleMessage(
      "Use a copycat site asking for your password.",
    ),
    "useADifferentPasswordFor": MessageLookupByLibrary.simpleMessage(
      "Use a different password for every account.",
    ),
    "useAFirewallToBlock": MessageLookupByLibrary.simpleMessage(
      "Use a firewall to block unwanted probes",
    ),
    "useALongUniquePassword": MessageLookupByLibrary.simpleMessage(
      "Use a long, unique password",
    ),
    "useANewUniquePassword": MessageLookupByLibrary.simpleMessage(
      "Use a new, unique password and check your account activity after unexpected sign-in attempts.",
    ),
    "useAPasswordManagerTo": MessageLookupByLibrary.simpleMessage(
      "Use a password manager to generate random passwords",
    ),
    "useAStrongWifiPassword": MessageLookupByLibrary.simpleMessage(
      "Use a strong Wi-Fi password",
    ),
    "useATrustedVpnWhen": MessageLookupByLibrary.simpleMessage(
      "Use a trusted VPN when working on public Wi-Fi",
    ),
    "useAUniquePasswordEnable": MessageLookupByLibrary.simpleMessage(
      "Use a unique password, enable MFA, and review recent sign-ins.",
    ),
    "useAnApprovedAlternativeAnd": MessageLookupByLibrary.simpleMessage(
      "Use an approved alternative and check updates.",
    ),
    "useBankOfficialAppOrCardNumber": MessageLookupByLibrary.simpleMessage(
      "Use your bank\'s official app or the number on your card to check unexpected payment alerts.",
    ),
    "useBotsToTestThose": MessageLookupByLibrary.simpleMessage(
      "Use bots to test those exact email and password pairs everywhere",
    ),
    "useDhlOfficialAppTracking": MessageLookupByLibrary.simpleMessage(
      "Use the tracking details in DHL\'s official app.",
    ),
    "useLongPassphrasesInsteadOf": MessageLookupByLibrary.simpleMessage(
      "Use long passphrases instead of short common words",
    ),
    "useManyInfectedDevicesAt": MessageLookupByLibrary.simpleMessage(
      "Use many infected devices at once in a DDoS flood",
    ),
    "useMobileDataForBanking": MessageLookupByLibrary.simpleMessage(
      "Use mobile data for banking, shopping, and sensitive logins",
    ),
    "useOfYourDeviceTo": MessageLookupByLibrary.simpleMessage(
      "Use of your device to attack others or mine crypto",
    ),
    "useOfficialMerchantAppsFor": MessageLookupByLibrary.simpleMessage(
      "Use official merchant apps for payments whenever possible",
    ),
    "useOfficialUpdatesAndDo": MessageLookupByLibrary.simpleMessage(
      "Use official updates and do not send extra traffic during a service disruption.",
    ),
    "useStrongKeysOrMfa": MessageLookupByLibrary.simpleMessage(
      "Use strong keys or MFA and close if unused",
    ),
    "useThatListToPlan": MessageLookupByLibrary.simpleMessage(
      "Use that list to plan a deeper attack",
    ),
    "useTheApprovedIncidentPlan": MessageLookupByLibrary.simpleMessage(
      "Use the approved incident plan and keep logs so the event can be reviewed.",
    ),
    "useTheLinkAndEnter": MessageLookupByLibrary.simpleMessage(
      "Use the link and enter your Google password.",
    ),
    "useTheOfficialAppOr": MessageLookupByLibrary.simpleMessage(
      "Use the official app or a saved bookmark",
    ),
    "useThosePersonalDetailsIn": MessageLookupByLibrary.simpleMessage(
      "Use those personal details in targeted scam messages",
    ),
    "useTrafficFilteringOrDdos": MessageLookupByLibrary.simpleMessage(
      "Use traffic filtering or DDoS protection for hosted servers",
    ),
    "useTrustedAlternativesAndAvoid": MessageLookupByLibrary.simpleMessage(
      "Use trusted alternatives and avoid unofficial sites during an outage.",
    ),
    "useYourRouterControlsOr": MessageLookupByLibrary.simpleMessage(
      "Use your router controls or ask its administrator rather than accessing an unknown device.",
    ),
    "usingALongUniquePassword": MessageLookupByLibrary.simpleMessage(
      "Using a long unique password with MFA enabled",
    ),
    "usingTheSameShortPassword": MessageLookupByLibrary.simpleMessage(
      "Using the same short password for faster typing",
    ),
    "usingYourBirthdaySoYou": MessageLookupByLibrary.simpleMessage(
      "Using your birthday so you never forget it",
    ),
    "verifyTheRequestThroughThe": MessageLookupByLibrary.simpleMessage(
      "Verify the request through the official app, website, or a contact you already trust.",
    ),
    "verifyWhenAFriendAsks": MessageLookupByLibrary.simpleMessage(
      "Verify when a friend asks for money or codes",
    ),
    "verifyWhoSentItBefore": MessageLookupByLibrary.simpleMessage(
      "Verify who sent it before clicking or downloading",
    ),
    "viewAllRanksAndTheir": MessageLookupByLibrary.simpleMessage(
      "View all ranks and their score ranges.",
    ),
    "viewLogs": MessageLookupByLibrary.simpleMessage("View logs"),
    "visitTheAccountDirectlyAnd": MessageLookupByLibrary.simpleMessage(
      "Visit the account directly and use its security settings rather than links in an unexpected email.",
    ),
    "vlcMediaPlayer": MessageLookupByLibrary.simpleMessage("VLC Media Player"),
    "votesOrLoginsOnA": MessageLookupByLibrary.simpleMessage(
      "Votes or logins on a fake contest link",
    ),
    "waitAWhileThenTry": MessageLookupByLibrary.simpleMessage(
      "Wait a while, then try the site again.",
    ),
    "waitAndAskSomeoneTo": MessageLookupByLibrary.simpleMessage(
      "Wait and ask someone to review the warning.",
    ),
    "waitAndSeeIfAnother": MessageLookupByLibrary.simpleMessage(
      "Wait and see if another login notice arrives.",
    ),
    "waitForProviderUpdatesInstead": MessageLookupByLibrary.simpleMessage(
      "Wait for provider updates instead of spamming refresh",
    ),
    "waitForSchoolUpdateBeforeRetry": MessageLookupByLibrary.simpleMessage(
      "Wait for the school\'s update before trying again.",
    ),
    "waitUntilTomorrowToCheck": MessageLookupByLibrary.simpleMessage(
      "Wait until tomorrow to check your balance",
    ),
    "walletRewards": MessageLookupByLibrary.simpleMessage("Wallet Rewards"),
    "weNoticedANewLogin": MessageLookupByLibrary.simpleMessage(
      "We noticed a new login. Sign in here to secure your account.",
    ),
    "weUseEssentialCookiesTo": MessageLookupByLibrary.simpleMessage(
      "We use essential cookies to keep this site running smoothly. Manage your cookie preferences or accept below.",
    ),
    "websiteSupport": MessageLookupByLibrary.simpleMessage("Website Support"),
    "websitesLoadingOverHttpInstead": MessageLookupByLibrary.simpleMessage(
      "Websites loading over HTTP instead of HTTPS",
    ),
    "wednesdayShort": MessageLookupByLibrary.simpleMessage("Wed"),
    "weekdayVsWeekend": MessageLookupByLibrary.simpleMessage(
      "Weekday vs Weekend",
    ),
    "weekdays": MessageLookupByLibrary.simpleMessage("Weekdays"),
    "weekends": MessageLookupByLibrary.simpleMessage("Weekends"),
    "whatCanYouConcludeFrom": MessageLookupByLibrary.simpleMessage(
      "What can you conclude from the alert?",
    ),
    "whatDoTheyDo": MessageLookupByLibrary.simpleMessage("What do they do?"),
    "whatDoTheyWant": MessageLookupByLibrary.simpleMessage(
      "What do they want?",
    ),
    "whatDoesItMeanIf": MessageLookupByLibrary.simpleMessage(
      "What does it mean if a port on your computer shows up as Open?",
    ),
    "whatDoesTheWordSmishing": MessageLookupByLibrary.simpleMessage(
      "What does the word Smishing mean in cybersecurity?",
    ),
    "whatDoesThisActivityMainly": MessageLookupByLibrary.simpleMessage(
      "What does this activity mainly reveal?",
    ),
    "whatDoesThisActivitySuggest": MessageLookupByLibrary.simpleMessage(
      "What does this activity suggest?",
    ),
    "whatHappened": MessageLookupByLibrary.simpleMessage("What happened?"),
    "whatHappensDuringADevice": MessageLookupByLibrary.simpleMessage(
      "What happens during a device scan on a local Wi-Fi network?",
    ),
    "whatIsABruteforcePassword": MessageLookupByLibrary.simpleMessage(
      "What is a brute-force password attack?",
    ),
    "whatIsASafeNext": MessageLookupByLibrary.simpleMessage(
      "What is a safe next step?",
    ),
    "whatIsASafeResponse": MessageLookupByLibrary.simpleMessage(
      "What is a safe response?",
    ),
    "whatIsASensibleNext": MessageLookupByLibrary.simpleMessage(
      "What is a sensible next step?",
    ),
    "whatIsTheBestDefense": MessageLookupByLibrary.simpleMessage(
      "What is the best defense against automated password-guessing attacks?",
    ),
    "whatIsTheBestFirst": MessageLookupByLibrary.simpleMessage(
      "What is the best first step when your alert app flags a port scan?",
    ),
    "whatIsTheBestFirst2": MessageLookupByLibrary.simpleMessage(
      "What is the best first step when your app flags an unusual network alert?",
    ),
    "whatIsTheMainGoal": MessageLookupByLibrary.simpleMessage(
      "What is the main goal of an attacker running a port scan on your device?",
    ),
    "whatIsTheMainGoal2": MessageLookupByLibrary.simpleMessage(
      "What is the main goal of a Denial of Service (DoS) attack?",
    ),
    "whatIsTheSafestChoice": MessageLookupByLibrary.simpleMessage(
      "What is the safest choice?",
    ),
    "whatIsTheSafestNext": MessageLookupByLibrary.simpleMessage(
      "What is the safest next step?",
    ),
    "whatIsTheSafestResponse": MessageLookupByLibrary.simpleMessage(
      "What is the safest response?",
    ),
    "whatIsTheSafestRule": MessageLookupByLibrary.simpleMessage(
      "What is the safest rule when someone sends an unexpected file or link?",
    ),
    "whatIsTheSafestSetting": MessageLookupByLibrary.simpleMessage(
      "What is the safest setting to check?",
    ),
    "whatIsTheSafestWay": MessageLookupByLibrary.simpleMessage(
      "What is the safest way to check?",
    ),
    "whatIsTheSmartestWay": MessageLookupByLibrary.simpleMessage(
      "What is the smartest way to stay safe when using cafe or mall Wi-Fi?",
    ),
    "whatIsThis": MessageLookupByLibrary.simpleMessage("What is this?"),
    "whatMakesADdosAttack": MessageLookupByLibrary.simpleMessage(
      "What makes a DDoS attack harder to block than a basic DoS attack?",
    ),
    "whatMightThisAlertMean": MessageLookupByLibrary.simpleMessage(
      "What might this alert mean?",
    ),
    "whatShouldAVisitorDo": MessageLookupByLibrary.simpleMessage(
      "What should a visitor do?",
    ),
    "whatShouldIDo": MessageLookupByLibrary.simpleMessage("What should I do?"),
    "whatShouldIDoIf": MessageLookupByLibrary.simpleMessage(
      "What should I do if it happens?",
    ),
    "whatShouldTheTeamDo": MessageLookupByLibrary.simpleMessage(
      "What should the team do first?",
    ),
    "whatShouldYouAvoidDoing": MessageLookupByLibrary.simpleMessage(
      "What should you avoid doing when connected to free public Wi-Fi?",
    ),
    "whatShouldYouCheckFirst": MessageLookupByLibrary.simpleMessage(
      "What should you check first?",
    ),
    "whatShouldYouDo": MessageLookupByLibrary.simpleMessage(
      "What should you do?",
    ),
    "whatShouldYouDoBefore": MessageLookupByLibrary.simpleMessage(
      "What should you do before signing in?",
    ),
    "whatShouldYouDoFirst": MessageLookupByLibrary.simpleMessage(
      "What should you do first?",
    ),
    "whatShouldYouDoNext": MessageLookupByLibrary.simpleMessage(
      "What should you do next?",
    ),
    "whatShouldYouDoWhile": MessageLookupByLibrary.simpleMessage(
      "What should you do while it is unavailable?",
    ),
    "whatShouldYouDoWith": MessageLookupByLibrary.simpleMessage(
      "What should you do with this message?",
    ),
    "whatShouldYouDoWith2": MessageLookupByLibrary.simpleMessage(
      "What should you do with the code?",
    ),
    "whatWouldYouDo": MessageLookupByLibrary.simpleMessage(
      "What would you do?",
    ),
    "whatWouldYouDoWith": MessageLookupByLibrary.simpleMessage(
      "What would you do with this message?",
    ),
    "whatYouWillLearn": MessageLookupByLibrary.simpleMessage(
      "What you will learn",
    ),
    "whenAiAnalysisIsAvailable": MessageLookupByLibrary.simpleMessage(
      "When AI analysis is available, avoid pasting private or sensitive information.",
    ),
    "whenTheFirstAlertIn": MessageLookupByLibrary.simpleMessage(
      "When the first alert in this repeated attack was detected.",
    ),
    "whenTheMostRecentAlert": MessageLookupByLibrary.simpleMessage(
      "When the most recent alert in this repeated attack was detected.",
    ),
    "whenUnsurePauseVerifyWith": MessageLookupByLibrary.simpleMessage(
      "When unsure, pause, verify with an official source or known ",
    ),
    "whenYourFirewallDropsScan": MessageLookupByLibrary.simpleMessage(
      "When your firewall drops scan requests silently, scanners cannot tell if your device is online.",
    ),
    "whereShouldYouCheckThe": MessageLookupByLibrary.simpleMessage(
      "Where should you check the delivery?",
    ),
    "whichActionIsSafest": MessageLookupByLibrary.simpleMessage(
      "Which action is safest?",
    ),
    "whichDevicesAreActiveOn": MessageLookupByLibrary.simpleMessage(
      "Which devices are active on the local network.",
    ),
    "whichHabitKeepsYourPersonal": MessageLookupByLibrary.simpleMessage(
      "Which habit keeps your personal accounts safest from unauthorized logins?",
    ),
    "whichPartOfTheCia": MessageLookupByLibrary.simpleMessage(
      "Which part of the CIA security triad does a DoS attack break?",
    ),
    "whichRouterChannelHasThe": MessageLookupByLibrary.simpleMessage(
      "Which router channel has the strongest signal.",
    ),
    "whichWellknownToolDoSecurity": MessageLookupByLibrary.simpleMessage(
      "Which well-known tool do security testers use to map networks and scan ports?",
    ),
    "whyCanLeavingUpnpTurned": MessageLookupByLibrary.simpleMessage(
      "Why can leaving UPnP turned on in your home router be risky?",
    ),
    "whyDoAttackersUseBanner": MessageLookupByLibrary.simpleMessage(
      "Why do attackers use banner grabbing after finding an open port?",
    ),
    "whyDoDefenseSystemsUse": MessageLookupByLibrary.simpleMessage(
      "Why do defense systems use temporary IP bans instead of permanent ones during an attack?",
    ),
    "whyDoScamMessagesAlways": MessageLookupByLibrary.simpleMessage(
      "Why do scam messages always sound super urgent, like acting within 10 minutes?",
    ),
    "whyIsInstallingAnApk": MessageLookupByLibrary.simpleMessage(
      "Why is installing an APK file sent through WhatsApp or Telegram so dangerous?",
    ),
    "whyIsInstallingSystemAnd": MessageLookupByLibrary.simpleMessage(
      "Why is installing system and app updates right away so important?",
    ),
    "whyIsReusingTheSame": MessageLookupByLibrary.simpleMessage(
      "Why is reusing the same password across multiple apps so risky?",
    ),
    "wipeTheInfectedDeviceAnd": MessageLookupByLibrary.simpleMessage(
      "Wipe the infected device and restore files from a clean offline backup",
    ),
    "workshopConfirmationMessage": MessageLookupByLibrary.simpleMessage(
      "Hi there,\n\nThanks for registering for Saturday\'s Youth Tech Workshop. Show your student ID at the registration desk when you arrive at 10:00 AM.\n\nWarm regards,\nYouth TechFest Organizers",
    ),
    "writingYourPasswordInsideYour": MessageLookupByLibrary.simpleMessage(
      "Writing your password inside your social bio",
    ),
    "xpEarned": m38,
    "year": MessageLookupByLibrary.simpleMessage("Year"),
    "yesBrowsersBlockAllScams": MessageLookupByLibrary.simpleMessage(
      "Yes, browsers block all scams on HTTPS sites",
    ),
    "yesOnlyVerifiedBusinessesCan": MessageLookupByLibrary.simpleMessage(
      "Yes, only verified businesses can get HTTPS",
    ),
    "youAlreadyTypedYourCard": MessageLookupByLibrary.simpleMessage(
      "You already typed your card details into a fake delivery link. What is your first move?",
    ),
    "youAreStartingToRecognize": MessageLookupByLibrary.simpleMessage(
      "You are starting to recognize common online threats. ",
    ),
    "youCanReceiveAlertNotifications": MessageLookupByLibrary.simpleMessage(
      "You can receive alert notifications.",
    ),
    "youCanSpotFamiliarWarning": MessageLookupByLibrary.simpleMessage(
      "You can spot familiar warning signs and are learning ",
    ),
    "youConnectToFreeCafe": MessageLookupByLibrary.simpleMessage(
      "You connect to free cafe Wi-Fi and notice local device pings.",
    ),
    "youConsistentlyNoticeSubtleThreats": MessageLookupByLibrary.simpleMessage(
      "You consistently notice subtle threats and make ",
    ),
    "youDidIt": MessageLookupByLibrary.simpleMessage("You did it!"),
    "youGetAnSmsSaying": MessageLookupByLibrary.simpleMessage(
      "You get an SMS saying your bank account is locked with a link to fix it. What should you do?",
    ),
    "youGetMultipleLoginCode": MessageLookupByLibrary.simpleMessage(
      "You get multiple login code notifications you did not request. What should you do first?",
    ),
    "youIdentifyManyThreatsAnd": MessageLookupByLibrary.simpleMessage(
      "You identify many threats and use evidence to make ",
    ),
    "youReceiveAPasswordReset": MessageLookupByLibrary.simpleMessage(
      "You receive a password reset email you did not request.",
    ),
    "youRecognizeOnlineRisksAnd": MessageLookupByLibrary.simpleMessage(
      "You recognize online risks and choose protective ",
    ),
    "youSeeSeveralSigninAttempts": MessageLookupByLibrary.simpleMessage(
      "You see several sign-in attempts that you did not make.",
    ),
    "youShowExceptionalThreatAwareness": MessageLookupByLibrary.simpleMessage(
      "You show exceptional threat awareness and reliably ",
    ),
    "youUseTheSamePassword": MessageLookupByLibrary.simpleMessage(
      "You use the same password for email, games, and shopping.",
    ),
    "youWonANewPhone": MessageLookupByLibrary.simpleMessage(
      "You won a new phone. Pay a fee today to claim your prize.",
    ),
    "yourAnswerIs": MessageLookupByLibrary.simpleMessage("Your answer is:"),
    "yourAntivirusSoftwareHasBeen": MessageLookupByLibrary.simpleMessage(
      "Your antivirus software has been deleted",
    ),
    "yourAssignmentFeedbackIsReady": MessageLookupByLibrary.simpleMessage(
      "Your assignment feedback is ready. Open the school portal app you normally use to view it.",
    ),
    "yourBankAccountIsLocked": MessageLookupByLibrary.simpleMessage(
      "Your bank account is locked. Send your PIN here to restore access immediately.",
    ),
    "yourBorrowedBookIsDue": MessageLookupByLibrary.simpleMessage(
      "Your borrowed book is due on Friday. You can renew it online through the student portal.",
    ),
    "yourBrowserHistoryGetsWiped": MessageLookupByLibrary.simpleMessage(
      "Your browser history gets wiped clean",
    ),
    "yourCurrentRank": MessageLookupByLibrary.simpleMessage(
      "YOUR CURRENT RANK",
    ),
    "yourDeviceIsDisconnectedFrom": MessageLookupByLibrary.simpleMessage(
      "Your device is disconnected from the router",
    ),
    "yourDeviceIsInfectedTap": MessageLookupByLibrary.simpleMessage(
      "Your device is infected! Tap to scan and remove viruses now.",
    ),
    "yourEwalletAccountWillBe": MessageLookupByLibrary.simpleMessage(
      "Your e-wallet account will be frozen today. Verify it here.",
    ),
    "yourEwalletOrBankingLogin": MessageLookupByLibrary.simpleMessage(
      "Your e-wallet or banking login details",
    ),
    "yourFilesWillBeDeleted": MessageLookupByLibrary.simpleMessage(
      "Your files will be deleted unless you verify through this link.",
    ),
    "yourLearningPath": MessageLookupByLibrary.simpleMessage(
      "Your learning path",
    ),
    "yourNetworkIsAtElevated": MessageLookupByLibrary.simpleMessage(
      "Your network is at elevated risk.",
    ),
    "yourNetworkIsCurrentlySafe": MessageLookupByLibrary.simpleMessage(
      "Your network is currently safe.",
    ),
    "yourNetworkNeedsAttention": MessageLookupByLibrary.simpleMessage(
      "Your network needs attention.",
    ),
    "yourNetworkSecurityAtA": MessageLookupByLibrary.simpleMessage(
      "Your network security at a glance.",
    ),
    "yourParcelIsWaitingPay": MessageLookupByLibrary.simpleMessage(
      "Your parcel is waiting. Pay a small redelivery fee using this link.",
    ),
    "yourPasswordOrOnetimeSignin": MessageLookupByLibrary.simpleMessage(
      "Your password or one-time sign-in code",
    ),
    "yourPercentageSetsYourRank": MessageLookupByLibrary.simpleMessage(
      "Your percentage sets your rank and sublevel.",
    ),
    "yourPhoneBatteryDrainsTwice": MessageLookupByLibrary.simpleMessage(
      "Your phone battery drains twice as fast",
    ),
    "yourPhoneHeatsUpLags": MessageLookupByLibrary.simpleMessage(
      "Your phone heats up, lags, or drains battery suddenly",
    ),
    "yourPhoneWarnsThatThe": MessageLookupByLibrary.simpleMessage(
      "Your phone warns that the app source is untrusted",
    ),
    "yourRank": MessageLookupByLibrary.simpleMessage("YOUR RANK"),
    "yourScreenBrightnessDropsOn": MessageLookupByLibrary.simpleMessage(
      "Your screen brightness drops on its own",
    ),
    "yourSixdigitVerificationCodeTo": MessageLookupByLibrary.simpleMessage(
      "Your six-digit verification code to hijack your account next",
    ),
    "yourStoragePaymentFailedUpdate": MessageLookupByLibrary.simpleMessage(
      "Your storage payment failed. Update your card using this link.",
    ),
    "yourTeamNoticesASudden": MessageLookupByLibrary.simpleMessage(
      "Your team notices a sudden traffic spike affecting a service.",
    ),
    "yourWifiAppReportsA": MessageLookupByLibrary.simpleMessage(
      "Your Wi-Fi app reports a device you do not recognize.",
    ),
  };
}
