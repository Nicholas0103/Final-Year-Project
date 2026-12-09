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
      throw StateError(S.current.aQuizQuestionMustHave);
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
    explanation: S.current.theAlertDetectedActivityLooking,
    recommendedActions: [
      S.current.keepDeviceAndRouterSoftware,
      S.current.turnOffSharingOnPublic,
      S.current.askTheNetworkOwnerTo,
    ],
  );

  static ThreatGuidance get _portScanning => ThreatGuidance(
    title: S.current.portScanning,
    explanation: S.current.theAlertDetectedChecksFor,
    recommendedActions: [
      S.current.turnOffServicesYouDo,
      S.current.keepAppsAndDevicesUpdated,
      S.current.askTheNetworkAdminTo,
    ],
  );

  static ThreatGuidance get _phishing => ThreatGuidance(
    title: S.current.possiblePhishingLink,
    explanation: S.current.theAlertMatchedALink,
    recommendedActions: [
      S.current.doNotOpenOrRevisit,
      S.current.useTheOfficialAppOr,
      S.current.changeYourPasswordAndTurn,
    ],
  );

  static ThreatGuidance get _textScam => ThreatGuidance(
    title: S.current.possibleTextbasedScam,
    explanation: S.current.theAlertMatchedAMessage,
    recommendedActions: [
      S.current.doNotReplyPayOr,
      S.current.checkThroughTheOfficialApp,
      S.current.reportAndDeleteTheSuspicious,
    ],
  );

  static ThreatGuidance get _denialOfService => ThreatGuidance(
    title: S.current.possibleDenialofserviceActivity,
    explanation: S.current.theAlertDetectedABurst,
    recommendedActions: [
      S.current.alertTheNetworkOrService,
      S.current.saveTheAlertDetailsFor,
      S.current.doNotSendTrafficBack,
    ],
  );

  static ThreatGuidance get _passwordGuessing => ThreatGuidance(
    title: S.current.passwordguessingActivity,
    explanation: S.current.theAlertDetectedRepeatedAttempts,
    recommendedActions: [
      S.current.useALongUniquePassword,
      S.current.turnOnMultifactorAuthentication,
      S.current.changeYourPasswordIfSignins,
    ],
  );

  static ThreatGuidance get _general => ThreatGuidance(
    title: S.current.unexpectedNetworkActivity,
    explanation:
        'The app logged an unusual network pattern that may need a quick check. It is a clue to inspect, not automatic proof of an attack—stay alert and verify what happened.',
    recommendedActions: [
      S.current.checkTheEventDetails,
      S.current.keepYourDeviceAndApps,
      S.current.askTheNetworkAdminIf,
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
    S.current.reconnaissanceScan: ThreatEducationData(
      categoryTitle: "Device & Port Scanning",
      overview: S.current.someoneOnTheNetworkIs,
      questions: [
        QuizQuestion(
          question: S.current.whatIsTheMainGoal,
          options: [
            S.current.toStealAllYourPhotos,
            S.current.toFindOpenServicesAnd,
            S.current.toSpeedUpYourWifi,
          ],
          correctIndex: 1,
          explanation: S.current.aPortScanChecksWhich,
        ),
        QuizQuestion(
          question: S.current.whatHappensDuringADevice,
          options: [
            S.current.yourScreenBrightnessDropsOn,
            S.current.yourBrowserHistoryGetsWiped,
            S.current.aToolChecksWhichDevices,
          ],
          correctIndex: 2,
          explanation: S.current.deviceScanningSendsQuickPings,
        ),
        QuizQuestion(
          question: S.current.whyCanLeavingUpnpTurned,
          options: [
            S.current.itCanOpenInternalPorts,
            S.current.itBlocksAllStreamingApps,
            S.current.itResetsYourWifiPassword,
          ],
          correctIndex: 0,
          explanation: S.current.universalPlugAndPlayLets,
        ),
        QuizQuestion(
          question: S.current.howDoesTurningOnFirewall,
          options: [
            S.current.itHidesYourFilesInside,
            S.current.itIgnoresScanProbesWithout,
            S.current.itTurnsOffBluetoothWhen,
          ],
          correctIndex: 1,
          explanation: S.current.whenYourFirewallDropsScan,
        ),
        QuizQuestion(
          question: S.current.whichWellknownToolDoSecurity,
          options: [S.current.vlcMediaPlayer, "Notepad++", "Nmap"],
          correctIndex: 2,
          explanation: S.current.nmapIsAStandardNetwork,
        ),
        QuizQuestion(
          question: S.current.whatDoesItMeanIf,
          options: [
            S.current.anAppIsActivelyListening,
            S.current.yourAntivirusSoftwareHasBeen,
            S.current.yourDeviceIsDisconnectedFrom,
          ],
          correctIndex: 0,
          explanation: S.current.anOpenPortAcceptsIncoming,
        ),
        QuizQuestion(
          question: S.current.whyDoAttackersUseBanner,
          options: [
            S.current.toChangeYourDesktopWallpaper,
            S.current.toCheckTheAppName,
            S.current.toBlockYourKeyboardFrom,
          ],
          correctIndex: 1,
          explanation: S.current.knowingTheExactSoftwareVersion,
        ),
        QuizQuestion(
          question: S.current.whatIsTheSmartestWay,
          options: [
            S.current.renameYourPhoneToYour,
            S.current.turnOffYourScreenLock,
            S.current.turnOffFileSharingAnd,
          ],
          correctIndex: 2,
          explanation: S.current.disablingFileSharingStopsOther,
        ),
        QuizQuestion(
          question: S.current.howShouldYouSecureRemote,
          options: [
            S.current.useStrongKeysOrMfa,
            S.current.leaveDefaultPasswordsSoYou,
            S.current.shareTheLoginPortIn,
          ],
          correctIndex: 0,
          explanation: S.current.botsConstantlyScanDefaultRemote,
        ),
        QuizQuestion(
          question: S.current.whatIsTheBestFirst,
          options: [
            S.current.throwAwayYourPhoneAnd,
            S.current.checkTheAlertDetailsAnd,
            S.current.sendAttackTrafficBackAt,
          ],
          correctIndex: 1,
          explanation: S.current.aScanIsAnEarly,
        ),
      ],
    ),
    // ------------------------------------------------------------------
    // 1. Text Scam & Social Engineering (Tier 2) - 10 Questions
    // ------------------------------------------------------------------
    S.current.textbasedScamDetected: ThreatEducationData(
      categoryTitle: "Phishing Links & Text Scams",
      overview: S.current.suspiciousLinksOrScamMessage,
      questions: [
        QuizQuestion(
          question: S.current.youGetAnSmsSaying,
          options: [
            S.current.openTheLinkQuicklyTo,
            S.current.forwardTheLinkToA,
            S.current.ignoreTheLinkAndCheck,
          ],
          correctIndex: 2,
          explanation: S.current.realBanksDoNotAsk,
        ),
        QuizQuestion(
          question: S.current.howDoFakePhishingWebsites,
          options: [
            S.current.theyUseLookalikeDomainNames,
            S.current.theyOnlyLoadOnOlder,
            S.current.theyUseBrightColorsOn,
          ],
          correctIndex: 0,
          explanation: S.current.scammersRegisterDomainsLikePaypa1com,
        ),
        QuizQuestion(
          question: S.current.whyDoScamMessagesAlways,
          options: [
            S.current.toHelpYouSaveMobile,
            S.current.toMakeYouPanicAnd,
            S.current.toShowTheirCustomerService,
          ],
          correctIndex: 1,
          explanation: S.current.urgencyPushesYouToAct,
        ),
        QuizQuestion(
          question: S.current.youAlreadyTypedYourCard,
          options: [
            S.current.closeTheBrowserTabAnd,
            S.current.waitUntilTomorrowToCheck,
            S.current.callYourBankRightAway,
          ],
          correctIndex: 2,
          explanation: S.current.scammersUseStolenCardInfo,
        ),
        QuizQuestion(
          question: S.current.doesThePadlockIconOr,
          options: [
            S.current.noItOnlyMeansThe,
            S.current.yesOnlyVerifiedBusinessesCan,
            S.current.yesBrowsersBlockAllScams,
          ],
          correctIndex: 0,
          explanation: S.current.httpsKeepsTrafficPrivateIn,
        ),
        QuizQuestion(
          question: S.current.aTextAsksForA,
          options: [
            S.current.aNormalCourierFuelSurcharge,
            S.current.stealingYourFullCardNumber,
            S.current.aHarmlessGlitchInThe,
          ],
          correctIndex: 1,
          explanation: S.current.onceYouEnterYourCard,
        ),
        QuizQuestion(
          question: S.current.whatDoesTheWordSmishing,
          options: [
            S.current.scanningOpenPortsOnA,
            S.current.crackingWifiPasswordsWithBrute,
            S.current.phishingAttacksSentThroughSms,
          ],
          correctIndex: 2,
          explanation: S.current.smishingCombinesSmsAndPhishing,
        ),
        QuizQuestion(
          question: S.current.whyIsInstallingAnApk,
          options: [
            S.current.itCanHideSpywareThat,
            S.current.itAutomaticallyDeletesAllYour,
            S.current.itPermanentlyBreaksYourPhone,
          ],
          correctIndex: 0,
          explanation: S.current.fakeApkInstallersBypassApp,
        ),
        QuizQuestion(
          question: S.current.howDoesTurningOnMultifactor,
          options: [
            S.current.itLetsYouLogIn,
            S.current.itBlocksLoginWithoutYour,
            S.current.itAutomaticallyDeletesTheScammer,
          ],
          correctIndex: 1,
          explanation: S.current.evenIfScammersStealYour,
        ),
        QuizQuestion(
          question: S.current.aFriendMessagesYouOn,
          options: [
            S.current.transferTheMoneyFirstAnd,
            S.current.replyOnInstagramAskingIf,
            S.current.callOrVoiceNoteThem,
          ],
          correctIndex: 2,
          explanation: S.current.hackedSocialAccountsAreOften,
        ),
      ],
    ),
    // ------------------------------------------------------------------
    // 3. DoS & Password Guessing Attack (Tier 3) - 10 Questions
    // ------------------------------------------------------------------
    S.current.criticalAttackSynFlood: ThreatEducationData(
      categoryTitle: "DoS & Password Guessing Attacks",
      overview: S.current.highvolumeFloodTrafficOrRepeated,
      questions: [
        QuizQuestion(
          question: S.current.whatIsTheMainGoal2,
          options: [
            S.current.toOverloadASystemSo,
            S.current.toQuietlyCopyYourPrivate,
            S.current.toChangeYourScreenWallpaper,
          ],
          correctIndex: 0,
          explanation: S.current.aDosAttackFloodsA,
        ),
        QuizQuestion(
          question: S.current.howDoesATcpSyn,
          options: [
            S.current.itSendsHugeVideoFiles,
            S.current.itStartsConnectionsButNever,
            S.current.itDeletesAllSavedWifi,
          ],
          correctIndex: 1,
          explanation: S.current.byLeavingThousandsOfHalfopen,
        ),
        QuizQuestion(
          question: S.current.whatMakesADdosAttack,
          options: [
            S.current.itOnlyHappensWhenYour,
            S.current.itRequiresNoInternetConnection,
            S.current.itComesFromThousandsOf,
          ],
          correctIndex: 2,
          explanation: S.current.distributedDosUsesABotnet,
        ),
        QuizQuestion(
          question: S.current.whichPartOfTheCia,
          options: ["Availability", "Confidentiality", "Integrity"],
          correctIndex: 0,
          explanation: S.current.dosTargetsAvailabilityByStopping,
        ),
        QuizQuestion(
          question: S.current.howDoesRateLimitingProtect,
          options: [
            S.current.itTurnsOffTheRouter,
            S.current.itCapsHowManyRequests,
            S.current.itLowersYourMonitorBrightness,
          ],
          correctIndex: 1,
          explanation: S.current.rateLimitingSlowsDownOr,
        ),
        QuizQuestion(
          question: S.current.whatIsABruteforcePassword,
          options: [
            S.current.trickingAUserIntoSharing,
            S.current.sendingAFakeParcelDelivery,
            S.current.tryingThousandsOfPasswordCombinations,
          ],
          correctIndex: 2,
          explanation: S.current.attackersUseAutomatedScriptsTo,
        ),
        QuizQuestion(
          question: S.current.whyIsReusingTheSame,
          options: [
            S.current.oneSiteLeakLetsBots,
            S.current.yourPhoneBatteryDrainsTwice,
            S.current.appsWillLogYouOut,
          ],
          correctIndex: 0,
          explanation: S.current.inCredentialStuffingAttacksHackers,
        ),
        QuizQuestion(
          question: S.current.whatIsTheBestDefense,
          options: [
            S.current.usingYourBirthdaySoYou,
            S.current.usingALongUniquePassword,
            S.current.writingYourPasswordInsideYour,
          ],
          correctIndex: 1,
          explanation: S.current.aLongUniquePasswordTakes,
        ),
        QuizQuestion(
          question: S.current.whyDoDefenseSystemsUse,
          options: [
            S.current.permanentBansDeleteYourSaved,
            S.current.temporaryBansMakeYourWifi,
            S.current.attackersMayFakeIpsBelonging,
          ],
          correctIndex: 2,
          explanation: S.current.becauseAttackersCanSpoofSource,
        ),
        QuizQuestion(
          question: S.current.youGetMultipleLoginCode,
          options: [
            S.current.changeYourAccountPasswordRight,
            S.current.replyStopToTheVerification,
            S.current.turnOffYourPhoneUntil,
          ],
          correctIndex: 0,
          explanation: S.current.unsolicitedLoginAlertsMeanSomeone,
        ),
      ],
    ),
  };

  static ThreatEducationData getFallbackData() {
    return ThreatEducationData(
      categoryTitle: S.current.generalNetworkSecurity,
      overview: S.current.anUnusualNetworkEventWas,
      questions: [
        QuizQuestion(
          question: S.current.whatIsTheBestFirst2,
          options: [
            S.current.ignoreTheWarningAndKeep,
            S.current.checkTheAlertDetailsAnd,
            S.current.unplugYourWifiRouterFor,
          ],
          correctIndex: 1,
          explanation: S.current.checkingTheAlertSourceAnd,
        ),
        QuizQuestion(
          question: S.current.whyIsInstallingSystemAnd,
          options: [
            S.current.updatesFixSecurityHolesThat,
            S.current.updatesMakeYourPhoneScreen,
            S.current.updatesGiveYouUnlimitedFree,
          ],
          correctIndex: 0,
          explanation: S.current.attackersScanForDevicesRunning,
        ),
        QuizQuestion(
          question: S.current.whatShouldYouAvoidDoing,
          options: [
            S.current.readingPublicNewsSitesOr,
            S.current.loggingIntoBankAccountsWithout,
            S.current.keepingYourPhoneScreenBrightness,
          ],
          correctIndex: 1,
          explanation: S.current.publicWifiNetworksCanBe,
        ),
        QuizQuestion(
          question: S.current.whichHabitKeepsYourPersonal,
          options: [
            S.current.usingTheSameShortPassword,
            S.current.savingYourPasswordsInsideA,
            S.current.turningOnMultifactorAuthenticationEver,
          ],
          correctIndex: 2,
          explanation: S.current.multifactorAuthenticationAddsASecond,
        ),
        QuizQuestion(
          question: S.current.whatIsTheSafestRule,
          options: [
            S.current.verifyWhoSentItBefore,
            S.current.openItFastSoThe,
            S.current.forwardItToAGroup,
          ],
          correctIndex: 0,
          explanation: S.current.evenHackedFriendAccountsCan,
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
  static dynamic get questions => <QuickSpotQuestion>[
    // TIER 1
    // TIER 1
    QuickSpotQuestion(
      threatType: S.current.portScanning,
      sender: S.current.homeWifiRouter,
      message: S.current.aReportShowsOneDevice,
      question: S.current.whatDoesThisActivitySuggest,
      choices: [
        QuickSpotChoice(
          text: S.current.itMayBeCheckingWhich,
          level: QuickSpotAnswerLevel.correct,
        ),
        QuickSpotChoice(
          text: S.current.itMayBeCheckingWhether,
          level: QuickSpotAnswerLevel.partial,
        ),
        QuickSpotChoice(
          text: S.current.itProvesFilesWereStolen,
          level: QuickSpotAnswerLevel.incorrect,
        ),
      ],
      explanation: S.current.aPortScanChecksOpen,
    ),
    QuickSpotQuestion(
      threatType: S.current.portScanning,
      sender: S.current.networkMonitor,
      message: S.current.manyConnectionAttemptsTargetPorts,
      question: S.current.whatIsASafeResponse,
      choices: [
        QuickSpotChoice(
          text: S.current.askTheNetworkAdministratorTo,
          level: QuickSpotAnswerLevel.correct,
        ),
        QuickSpotChoice(
          text: S.current.saveTheAlertAndCheck,
          level: QuickSpotAnswerLevel.partial,
        ),
        QuickSpotChoice(
          text: S.current.scanTheSourceDeviceBack,
          level: QuickSpotAnswerLevel.incorrect,
        ),
      ],
      explanation: S.current.letTheResponsibleAdministratorReview,
    ),
    QuickSpotQuestion(
      threatType: S.current.portScanning,
      sender: S.current.schoolItNotice,
      message: S.current.itSaysItWillCheck,
      question: S.current.howShouldYouRespondTo,
      choices: [
        QuickSpotChoice(
          text: S.current.checkThatTheActivityMatches,
          level: QuickSpotAnswerLevel.correct,
        ),
        QuickSpotChoice(
          text: S.current.askATeacherIfThe,
          level: QuickSpotAnswerLevel.partial,
        ),
        QuickSpotChoice(
          text: S.current.tryToBlockOrDisrupt,
          level: QuickSpotAnswerLevel.incorrect,
        ),
      ],
      explanation: S.current.networkChecksCanBeRoutine,
    ),
    QuickSpotQuestion(
      threatType: S.current.portScanning,
      sender: S.current.routerSecurity,
      message: S.current.aServiceIsOpenOn,
      question: S.current.whatShouldYouDoNext,
      choices: [
        QuickSpotChoice(
          text: S.current.askTheRouterAdministratorTo,
          level: QuickSpotAnswerLevel.correct,
        ),
        QuickSpotChoice(
          text: S.current.lookUpTheServiceBefore,
          level: QuickSpotAnswerLevel.partial,
        ),
        QuickSpotChoice(
          text: S.current.openMorePortsToSee,
          level: QuickSpotAnswerLevel.incorrect,
        ),
      ],
      explanation: S.current.askSomeoneResponsibleForThe,
    ),
    QuickSpotQuestion(
      threatType: S.current.portScanning,
      sender: S.current.firewallAlert,
      message: S.current.aDeviceTriedSeveralUnused,
      question: S.current.whatCanYouConcludeFrom,
      choices: [
        QuickSpotChoice(
          text: S.current.theAttemptsWereLoggedFor,
          level: QuickSpotAnswerLevel.correct,
        ),
        QuickSpotChoice(
          text: S.current.theFirewallMayHaveBlocked,
          level: QuickSpotAnswerLevel.partial,
        ),
        QuickSpotChoice(
          text: S.current.theDeviceWasDefinitelyTaken,
          level: QuickSpotAnswerLevel.incorrect,
        ),
      ],
      explanation: S.current.logsHelpPeopleReviewUnusual,
    ),

    QuickSpotQuestion(
      threatType: S.current.deviceScanning,
      sender: S.current.homeWifi,
      message: S.current.aNewDeviceAppearsIn,
      question: S.current.whatShouldYouCheckFirst,
      choices: [
        QuickSpotChoice(
          text: S.current.askYourHouseholdIfThey,
          level: QuickSpotAnswerLevel.correct,
        ),
        QuickSpotChoice(
          text: S.current.checkTheDeviceDetailsIn,
          level: QuickSpotAnswerLevel.partial,
        ),
        QuickSpotChoice(
          text: S.current.tryToLogInTo,
          level: QuickSpotAnswerLevel.incorrect,
        ),
      ],
      explanation: S.current.checkYourRouterAndAsk,
    ),
    QuickSpotQuestion(
      threatType: S.current.deviceScanning,
      sender: S.current.cafePublicWifi,
      message: S.current.youConnectToFreeCafe,
      question: S.current.whatIsTheSafestSetting,
      choices: [
        QuickSpotChoice(
          text: S.current.turnOffFileSharingAnd2,
          level: QuickSpotAnswerLevel.correct,
        ),
        QuickSpotChoice(
          text: S.current.keepBrowsingOnlyOnHttps,
          level: QuickSpotAnswerLevel.partial,
        ),
        QuickSpotChoice(
          text: S.current.enablePublicFolderSharingFor,
          level: QuickSpotAnswerLevel.incorrect,
        ),
      ],
      explanation: S.current.disablingFileSharingAndDiscovery,
    ),
    QuickSpotQuestion(
      threatType: S.current.deviceScanning,
      sender: S.current.googleHomeApp,
      message: S.current.yourWifiAppReportsA,
      question: S.current.whatIsASafeNext,
      choices: [
        QuickSpotChoice(
          text: S.current.reviewTheRouterListAnd,
          level: QuickSpotAnswerLevel.correct,
        ),
        QuickSpotChoice(
          text: S.current.restartTheRouterAndCheck,
          level: QuickSpotAnswerLevel.partial,
        ),
        QuickSpotChoice(
          text: S.current.connectToTheDeviceTo,
          level: QuickSpotAnswerLevel.incorrect,
        ),
      ],
      explanation: S.current.useYourRouterControlsOr,
    ),
    QuickSpotQuestion(
      threatType: S.current.deviceScanning,
      sender: S.current.campusWifiMonitor,
      message: S.current.aScanPingedNearbyLaptops,
      question: S.current.whatDoesThisActivityMainly,
      choices: [
        QuickSpotChoice(
          text: S.current.whichDevicesAreActiveOn,
          level: QuickSpotAnswerLevel.correct,
        ),
        QuickSpotChoice(
          text: S.current.whichRouterChannelHasThe,
          level: QuickSpotAnswerLevel.partial,
        ),
        QuickSpotChoice(
          text: S.current.allSavedPasswordsStoredOn,
          level: QuickSpotAnswerLevel.incorrect,
        ),
      ],
      explanation: S.current.aDeviceScanMapsWhich,
    ),
    QuickSpotQuestion(
      threatType: S.current.deviceScanning,
      sender: S.current.unknownNumber2,
      message: S.current.someoneSaysTheyFoundYour,
      question: S.current.whatShouldYouDo,
      choices: [
        QuickSpotChoice(
          text: S.current.refuseTheAppAndAsk,
          level: QuickSpotAnswerLevel.correct,
        ),
        QuickSpotChoice(
          text: S.current.searchTheAppNameBefore,
          level: QuickSpotAnswerLevel.partial,
        ),
        QuickSpotChoice(
          text: S.current.installItSoTheyCan,
          level: QuickSpotAnswerLevel.incorrect,
        ),
      ],
      explanation:
          'Never install apps at a stranger\'s request. Ask a trusted adult or device administrator instead.',
    ),

    // TIER 2
    QuickSpotQuestion(
      threatType: S.current.textScam,
      sender: S.current.unknownNumber2,
      message: S.current.yourEwalletAccountWillBe,
      question: S.current.whatIsTheSafestNext,
      choices: [
        QuickSpotChoice(
          text: S.current.openYourOfficialEwalletApp,
          level: QuickSpotAnswerLevel.correct,
        ),
        QuickSpotChoice(
          text: S.current.askSomeoneYouTrustTo,
          level: QuickSpotAnswerLevel.partial,
        ),
        QuickSpotChoice(
          text: S.current.tapTheLinkAndEnter,
          level: QuickSpotAnswerLevel.incorrect,
        ),
      ],
      explanation: S.current.checkThroughTheOfficialApp2,
    ),
    QuickSpotQuestion(
      threatType: S.current.textScam,
      sender: S.current.shopeeRewards,
      message: S.current.youWonANewPhone,
      question: S.current.howShouldYouCheckThis,
      choices: [
        QuickSpotChoice(
          text: 'Check the offer inside Shopee\'s official app.',
          level: QuickSpotAnswerLevel.correct,
        ),
        QuickSpotChoice(
          text: S.current.searchForThePrizeOffer,
          level: QuickSpotAnswerLevel.partial,
        ),
        QuickSpotChoice(
          text: S.current.payTheFeeSoYour,
          level: QuickSpotAnswerLevel.incorrect,
        ),
      ],
      explanation: S.current.unexpectedPrizesThatAskFor,
    ),
    QuickSpotQuestion(
      threatType: S.current.textScam,
      sender: S.current.discordSupport,
      message: S.current.sendUsYourPasswordBy,
      question: S.current.whatShouldYouDoWith,
      choices: [
        QuickSpotChoice(
          text: S.current.ignoreItAndCheckSecurity,
          level: QuickSpotAnswerLevel.correct,
        ),
        QuickSpotChoice(
          text: S.current.askTheSenderToProve,
          level: QuickSpotAnswerLevel.partial,
        ),
        QuickSpotChoice(
          text: S.current.sendYourPasswordToProtect,
          level: QuickSpotAnswerLevel.incorrect,
        ),
      ],
      explanation: S.current.doNotSendPasswordsIn,
    ),
    QuickSpotQuestion(
      threatType: S.current.textScam,
      sender: S.current.dhlDelivery,
      message: S.current.yourParcelIsWaitingPay,
      question: S.current.whereShouldYouCheckThe,
      choices: [
        QuickSpotChoice(
          text: 'Use the tracking details in DHL\'s official app.',
          level: QuickSpotAnswerLevel.correct,
        ),
        QuickSpotChoice(
          text: S.current.askTheSenderIfThey,
          level: QuickSpotAnswerLevel.partial,
        ),
        QuickSpotChoice(
          text: S.current.payThroughTheTextLink,
          level: QuickSpotAnswerLevel.incorrect,
        ),
      ],
      explanation: S.current.checkADeliveryUsingThe,
    ),
    QuickSpotQuestion(
      threatType: S.current.textScam,
      sender: S.current.googlePlaySupport,
      message: S.current.replyWithTheCodeWe,
      question: S.current.whatIsTheSafestResponse,
      choices: [
        QuickSpotChoice(
          text: S.current.keepTheCodePrivateAnd,
          level: QuickSpotAnswerLevel.correct,
        ),
        QuickSpotChoice(
          text: S.current.askATrustedAdultBefore,
          level: QuickSpotAnswerLevel.partial,
        ),
        QuickSpotChoice(
          text: S.current.shareTheCodeToKeep,
          level: QuickSpotAnswerLevel.incorrect,
        ),
      ],
      explanation: S.current.onetimeCodesAreForYou,
    ),
    QuickSpotQuestion(
      threatType: S.current.phishingScam,
      sender: S.current.instagramSecurity,
      message: S.current.weNoticedANewLogin,
      question: S.current.howCanYouCheckIf,
      choices: [
        QuickSpotChoice(
          text: S.current.openInstagramAndCheckIts,
          level: QuickSpotAnswerLevel.correct,
        ),
        QuickSpotChoice(
          text: S.current.readTheLinkCarefullyWithout,
          level: QuickSpotAnswerLevel.partial,
        ),
        QuickSpotChoice(
          text: S.current.signInThroughTheLink,
          level: QuickSpotAnswerLevel.incorrect,
        ),
      ],
      explanation: S.current.openTheServiceYourselfInstead,
    ),
    QuickSpotQuestion(
      threatType: S.current.phishingScam,
      sender: S.current.googleDrive,
      message: S.current.aClassmateSharedAFile,
      question: S.current.whatShouldYouDoBefore,
      choices: [
        QuickSpotChoice(
          text: S.current.confirmWithYourClassmateAnother,
          level: QuickSpotAnswerLevel.correct,
        ),
        QuickSpotChoice(
          text: S.current.checkWhetherYouExpectedA,
          level: QuickSpotAnswerLevel.partial,
        ),
        QuickSpotChoice(
          text: S.current.enterYourGooglePasswordOn,
          level: QuickSpotAnswerLevel.incorrect,
        ),
      ],
      explanation: S.current.aFamiliarNameCanBe,
    ),
    QuickSpotQuestion(
      threatType: S.current.phishingScam,
      sender: S.current.googleCloudStorage,
      message: S.current.yourFilesWillBeDeleted,
      question: S.current.howCanYouCheckThis,
      choices: [
        QuickSpotChoice(
          text: S.current.openGoogleDriveDirectlyAnd,
          level: QuickSpotAnswerLevel.correct,
        ),
        QuickSpotChoice(
          text: S.current.waitAndAskSomeoneTo,
          level: QuickSpotAnswerLevel.partial,
        ),
        QuickSpotChoice(
          text: S.current.useTheLinkAndEnter,
          level: QuickSpotAnswerLevel.incorrect,
        ),
      ],
      explanation: S.current.checkStorageWarningsInThe,
    ),
    QuickSpotQuestion(
      threatType: S.current.phishingScam,
      sender: S.current.maybankAlert,
      message: S.current.unusualPaymentDetectedSignIn,
      question: S.current.whatIsTheSafestWay,
      choices: [
        QuickSpotChoice(
          text: S.current.openTheMaybankAppAnd,
          level: QuickSpotAnswerLevel.correct,
        ),
        QuickSpotChoice(
          text: S.current.callTheNumberOnYour,
          level: QuickSpotAnswerLevel.partial,
        ),
        QuickSpotChoice(
          text: S.current.signInUsingTheMessage,
          level: QuickSpotAnswerLevel.incorrect,
        ),
      ],
      explanation:
          'Use your bank\'s official app or the number on your card to check unexpected payment alerts.',
    ),
    QuickSpotQuestion(
      threatType: S.current.phishingScam,
      sender: S.current.googleAccount,
      message: S.current.yourStoragePaymentFailedUpdate,
      question: S.current.whichActionIsSafest,
      choices: [
        QuickSpotChoice(
          text: S.current.checkBillingInYourGoogle,
          level: QuickSpotAnswerLevel.correct,
        ),
        QuickSpotChoice(
          text: S.current.askAFamilyMemberIf,
          level: QuickSpotAnswerLevel.partial,
        ),
        QuickSpotChoice(
          text: S.current.enterYourCardDetailsThrough,
          level: QuickSpotAnswerLevel.incorrect,
        ),
      ],
      explanation: S.current.openYourGoogleAccountYourself,
    ),

    // TIER 3
    // TIER 3
    QuickSpotQuestion(
      threatType: S.current.passwordAttack,
      sender: S.current.googleAccount,
      message: S.current.youSeeSeveralSigninAttempts,
      question: S.current.whatShouldYouDoFirst,
      choices: [
        QuickSpotChoice(
          text: S.current.changeYourPasswordInGoogle,
          level: QuickSpotAnswerLevel.correct,
        ),
        QuickSpotChoice(
          text: S.current.reviewRecentSigninsAndTell,
          level: QuickSpotAnswerLevel.partial,
        ),
        QuickSpotChoice(
          text: S.current.ignoreItBecauseTheSignins,
          level: QuickSpotAnswerLevel.incorrect,
        ),
      ],
      explanation: S.current.useANewUniquePassword,
    ),
    QuickSpotQuestion(
      threatType: S.current.passwordAttack,
      sender: S.current.instagramLogin,
      message: S.current.aLoginCodeArrivesBut,
      question: S.current.whatShouldYouDoWith2,
      choices: [
        QuickSpotChoice(
          text: S.current.keepItPrivateAndCheck,
          level: QuickSpotAnswerLevel.correct,
        ),
        QuickSpotChoice(
          text: S.current.waitAndSeeIfAnother,
          level: QuickSpotAnswerLevel.partial,
        ),
        QuickSpotChoice(
          text: S.current.sendItToAnyoneAsking,
          level: QuickSpotAnswerLevel.incorrect,
        ),
      ],
      explanation: S.current.keepLoginCodesPrivateSomeone,
    ),
    QuickSpotQuestion(
      threatType: S.current.passwordAttack,
      sender: S.current.gmailSecurity,
      message: S.current.youReceiveAPasswordReset,
      question: S.current.whatIsASensibleNext,
      choices: [
        QuickSpotChoice(
          text: S.current.openGoogleDirectlyAndReview,
          level: QuickSpotAnswerLevel.correct,
        ),
        QuickSpotChoice(
          text: S.current.deleteItAndCheckYour,
          level: QuickSpotAnswerLevel.partial,
        ),
        QuickSpotChoice(
          text: S.current.approveTheResetToFind,
          level: QuickSpotAnswerLevel.incorrect,
        ),
      ],
      explanation: S.current.visitTheAccountDirectlyAnd,
    ),
    QuickSpotQuestion(
      threatType: S.current.passwordAttack,
      sender: S.current.accountSettings,
      message: S.current.youUseTheSamePassword,
      question: S.current.howCanYouBetterProtect,
      choices: [
        QuickSpotChoice(
          text: S.current.useADifferentPasswordFor,
          level: QuickSpotAnswerLevel.correct,
        ),
        QuickSpotChoice(
          text: S.current.changeTheSharedPasswordEvery,
          level: QuickSpotAnswerLevel.partial,
        ),
        QuickSpotChoice(
          text: S.current.keepItBecauseItIs,
          level: QuickSpotAnswerLevel.incorrect,
        ),
      ],
      explanation: S.current.uniquePasswordsStopOneExposed,
    ),
    QuickSpotQuestion(
      threatType: S.current.passwordAttack,
      sender: S.current.microsoftAccount,
      message: S.current.aCallerAsksYouTo,
      question: S.current.whatIsTheSafestResponse,
      choices: [
        QuickSpotChoice(
          text: S.current.keepItPrivateAndContact,
          level: QuickSpotAnswerLevel.correct,
        ),
        QuickSpotChoice(
          text: S.current.askWhoTheyAreBefore,
          level: QuickSpotAnswerLevel.partial,
        ),
        QuickSpotChoice(
          text: S.current.readTheCodeSoThey,
          level: QuickSpotAnswerLevel.incorrect,
        ),
      ],
      explanation: S.current.aOnetimeCodeCanLet,
    ),

    QuickSpotQuestion(
      threatType: S.current.dosAttack,
      sender: S.current.googleCloudStatus,
      message: S.current.aWebsiteIsSlowAnd,
      question: S.current.whatShouldYouDoWhile,
      choices: [
        QuickSpotChoice(
          text: 'Follow the provider\'s status updates and wait.',
          level: QuickSpotAnswerLevel.correct,
        ),
        QuickSpotChoice(
          text: S.current.tryAgainLaterWhenThe,
          level: QuickSpotAnswerLevel.partial,
        ),
        QuickSpotChoice(
          text: S.current.sendExtraRequestsToTest,
          level: QuickSpotAnswerLevel.incorrect,
        ),
      ],
      explanation: S.current.useOfficialUpdatesAndDo,
    ),
    QuickSpotQuestion(
      threatType: S.current.dosAttack,
      sender: S.current.networkMonitor,
      message: S.current.aServiceReceivesASudden,
      question: S.current.whatMightThisAlertMean,
      choices: [
        QuickSpotChoice(
          text: S.current.theTrafficMayKnockThe,
          level: QuickSpotAnswerLevel.correct,
        ),
        QuickSpotChoice(
          text: S.current.theServiceMayBeSlower,
          level: QuickSpotAnswerLevel.partial,
        ),
        QuickSpotChoice(
          text: S.current.itProvesSomeoneStoleAccount,
          level: QuickSpotAnswerLevel.incorrect,
        ),
      ],
      explanation: S.current.aDenialofserviceAlertIsAbout,
    ),
    QuickSpotQuestion(
      threatType: S.current.dosAttack,
      sender: S.current.schoolIt,
      message: S.current.theSchoolWebsiteIsUnavailable,
      question: S.current.whatIsTheSafestChoice,
      choices: [
        QuickSpotChoice(
          text: 'Wait for the school\'s update before trying again.',
          level: QuickSpotAnswerLevel.correct,
        ),
        QuickSpotChoice(
          text: S.current.tellSchoolItThatThe,
          level: QuickSpotAnswerLevel.partial,
        ),
        QuickSpotChoice(
          text: S.current.keepRefreshingThePageTo,
          level: QuickSpotAnswerLevel.incorrect,
        ),
      ],
      explanation:
          'Repeatedly refreshing can add traffic. Wait for the service owner\'s update.',
    ),
    QuickSpotQuestion(
      threatType: S.current.dosAttack,
      sender: S.current.websiteSupport,
      message: S.current.aPublicSiteIsSlow,
      question: S.current.whatShouldAVisitorDo,
      choices: [
        QuickSpotChoice(
          text: S.current.useAnApprovedAlternativeAnd,
          level: QuickSpotAnswerLevel.correct,
        ),
        QuickSpotChoice(
          text: S.current.waitAWhileThenTry,
          level: QuickSpotAnswerLevel.partial,
        ),
        QuickSpotChoice(
          text: S.current.useACopycatSiteAsking,
          level: QuickSpotAnswerLevel.incorrect,
        ),
      ],
      explanation: S.current.useTrustedAlternativesAndAvoid,
    ),
    QuickSpotQuestion(
      threatType: S.current.dosAttack,
      sender: S.current.itIncidentTeam,
      message: S.current.yourTeamNoticesASudden,
      question: S.current.whatShouldTheTeamDo,
      choices: [
        QuickSpotChoice(
          text: S.current.followTheIncidentPlanAnd,
          level: QuickSpotAnswerLevel.correct,
        ),
        QuickSpotChoice(
          text: S.current.tellTheTeamAndKeep,
          level: QuickSpotAnswerLevel.partial,
        ),
        QuickSpotChoice(
          text: S.current.deleteTheLogsAndSend,
          level: QuickSpotAnswerLevel.incorrect,
        ),
      ],
      explanation: S.current.useTheApprovedIncidentPlan,
    ),
  ];

  static int tierForThreat(String threatType) {
    final s = S.current;
    if (threatType == s.portScanning || threatType == s.deviceScanning) {
      return 1;
    }
    if (threatType == s.textScam || threatType == s.phishingScam) {
      return 2;
    }
    if (threatType == s.dosAttack || threatType == s.passwordAttack) {
      return 3;
    }
    throw ArgumentError.value(threatType, 'threatType', s.unknownThreat);
  }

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
  static List<SwipeSafetyCard> get cards => <SwipeSafetyCard>[
    SwipeSafetyCard(
      threatType: S.current.deviceScanning2,
      context: 'Campus IT · Scheduled maintenance',
      message: S.current.theItTeamSaysIt,
      isSuspicious: false,
      explanation: S.current.thisCheckIsExpectedAnd,
      recommendedAction: S.current.ifUnsureConfirmTheMaintenance,
    ),
    SwipeSafetyCard(
      threatType: S.current.portScanning2,
      context: 'Unknown device · Network activity',
      message: S.current.anUnfamiliarDeviceIsChecking,
      isSuspicious: true,
      explanation: S.current.unexpectedPortChecksCanBe,
      recommendedAction: S.current.keepTheRouterUpdatedAnd,
    ),
    SwipeSafetyCard(
      threatType: S.current.phishingScamLink2,
      context: 'Cloud Storage · Unexpected message',
      message:
          '“Your files will be deleted today. Sign in here immediately to keep them.”',
      isSuspicious: true,
      explanation: S.current.theUrgentThreatAndUnexpected,
      recommendedAction: S.current.doNotOpenTheLink2,
    ),
    SwipeSafetyCard(
      threatType: S.current.textbasedScam2,
      context: 'School portal · Expected notice',
      message: S.current.yourAssignmentFeedbackIsReady,
      isSuspicious: false,
      explanation: S.current.thisNoticeDoesNotDemand,
      recommendedAction: S.current.openThePortalYourselfAnd,
    ),
    SwipeSafetyCard(
      threatType: S.current.dosAttack2,
      context: 'Network monitor · Service disruption',
      message: S.current.aServiceIsReceivingAn,
      isSuspicious: true,
      explanation: S.current.aLargeTrafficBurstMay,
      recommendedAction: S.current.tellTheServiceOwnerAnd,
    ),
    SwipeSafetyCard(
      threatType: S.current.passwordGuessingAttack2,
      context: 'Account security · Sign-in alert',
      message: S.current.thereWereRepeatedFailedSignin,
      isSuspicious: true,
      explanation: S.current.repeatedFailedAttemptsMayBe,
      recommendedAction: S.current.useAUniquePasswordEnable,
    ),
  ];

  static List<SwipeSafetyCard> shuffledRound(Random random) =>
      List<SwipeSafetyCard>.of(cards)..shuffle(random);
}
