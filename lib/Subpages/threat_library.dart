import 'package:net_aware/generated/l10n.dart';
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

Map<int, List<ThreatLesson>> get threatLessonsByTier =>
    <int, List<ThreatLesson>>{
      1: [
        ThreatLesson(
          id: 'device-scanning',
          title: S.current.deviceScanning,
          icon: Icons.devices_rounded,
          summary: S.current.spotDevicesBeingDiscoveredOn,
          whatIsThis: S.current.deviceScanningLooksForActive,
          whatTheyWant: [
            S.current.findActivePhonesLaptopsAnd,
            S.current.spotDevicesThatShareFiles,
            S.current.pickOutEasyTargetsFor,
          ],
          whatTheyDo: [
            S.current.sendQuickDiscoveryPingsAcross,
            S.current.recordWhichDevicesSendA,
            S.current.buildAMapOfEvery,
          ],
          howToRecognize: [
            S.current.repeatedDiscoveryOrPingAttempts,
            S.current.severalLocalDeviceAddressesShow,
            S.current.unfamiliarDevicesAppearOnYour,
          ],
          howToSolve: [
            S.current.tellTheNetworkOwnerOr,
            S.current.reviewWhichDevicesAreConnected,
            S.current.turnOffFileAndDevice,
            S.current.changeYourWifiPasswordIf,
          ],
          howToAvoid: [
            S.current.keepYourRouterAndDevices,
            S.current.turnOnYourDeviceFirewall,
            S.current.turnOffDeviceDiscoveryOn,
            S.current.useAStrongWifiPassword,
          ],
        ),
        ThreatLesson(
          id: 'port-scanning',
          title: S.current.portScanning,
          icon: Icons.settings_ethernet_rounded,
          summary: S.current.checkWhichNetworkServicesAre,
          whatIsThis: S.current.portScanningChecksWhichNetwork,
          whatTheyWant: [
            S.current.findAppsAndServicesAccepting,
            S.current.spotOutdatedOrPoorlyProtected,
            S.current.pickTheEasiestEntryPoint,
          ],
          whatTheyDo: [
            S.current.sendTestPacketsToMany,
            S.current.checkWhichPortsReplyAs,
            S.current.listEveryActiveServiceFound,
            S.current.useThatListToPlan,
          ],
          howToRecognize: [
            S.current.oneSourceProbesManyPorts,
            S.current.aBurstOfConnectionAttempts,
            S.current.anAlertRecordsSeveralService,
          ],
          howToSolve: [
            S.current.askANetworkAdministratorTo,
            S.current.closeOrTurnOffServices,
            S.current.updateAffectedAppsAndOperating,
            S.current.checkIfTheScanWas,
          ],
          howToAvoid: [
            S.current.disableUnusedNetworkServices,
            S.current.keepSoftwareAndDevicesPatched,
            S.current.useAFirewallToBlock,
            S.current.avoidExposingAdminPortsTo,
            S.current.turnOffUpnpOnYour,
          ],
        ),
        ThreatLesson(
          id: 'service-fingerprinting',
          title: S.current.serviceFingerprinting,
          icon: Icons.fingerprint_rounded,
          summary: S.current.identifyExactSoftwareAndOs,
          whatIsThis: S.current.serviceFingerprintingGoesOneStep,
          whatTheyWant: [
            S.current.findOutYourExactOperating,
            S.current.matchYourSoftwareAgainstPublic,
          ],
          whatTheyDo: [
            S.current.connectToAnOpenPort,
            S.current.readTheWelcomeBannerOr,
            S.current.compareCluesToIdentifyThe,
            S.current.searchOnlineForUnpatchedFlaws,
          ],
          howToRecognize: [
            S.current.unusualProbesRightAfterA,
            S.current.repeatedBannerRequestsFromAn,
            S.current.connectionAttemptsUsingOddOr,
          ],
          howToSolve: [
            S.current.updateAnyOutdatedSoftwareFlagged,
            S.current.turnOffUnnecessaryBackgroundServices,
            S.current.blockTheScanningIpOn,
          ],
          howToAvoid: [
            S.current.turnOnAutomaticUpdatesFor,
            S.current.uninstallOldSoftwareYouNo,
            S.current.keepFirewallStealthModeEnabled,
          ],
        ),
        ThreatLesson(
          id: 'public-wi-fi-sniffing',
          title: S.current.publicWifiSniffing,
          icon: Icons.wifi_tethering_error_rounded,
          summary: S.current.spyOnUnencryptedTrafficOver,
          whatIsThis: S.current.publicWifiSniffingHappensWhen,
          whatTheyWant: [
            S.current.seeWhichWebsitesAndApps,
            S.current.grabPasswordsOrCardDetails,
            S.current.stealSessionCookiesToHijack,
          ],
          whatTheyDo: [
            S.current.joinAFreeOrPoorly,
            S.current.runACaptureToolTo,
            S.current.filterOutUnencryptedHttpRequests,
            S.current.saveAnyExposedPasswordsOr,
          ],
          howToRecognize: [
            S.current.browserWarningsAboutUnsafeOr,
            S.current.websitesLoadingOverHttpInstead,
            S.current.twoWifiNetworksWithNearly,
            S.current.unexpectedLoginPromptsOnCaptive,
          ],
          howToSolve: [
            S.current.disconnectFromThePublicWifi,
            S.current.switchToYourMobileData,
            S.current.changePasswordsForAnyAccounts,
            S.current.logOutOfActiveSessions,
          ],
          howToAvoid: [
            S.current.useMobileDataForBanking,
            S.current.turnOffAutoconnectForOpen,
            S.current.onlyEnterInfoOnWebsites,
            S.current.useATrustedVpnWhen,
            S.current.forgetPublicWifiNetworksAfter,
          ],
        ),
        ThreatLesson(
          id: 'oversharing-online',
          title: S.current.oversharingOnline,
          icon: Icons.person_search_rounded,
          summary: S.current.gatherPersonalCluesFromPublic,
          whatIsThis: S.current.oversharingHappensWhenPublicPosts,
          whatTheyWant: [
            S.current.findAnswersToCommonPassword,
            S.current.learnYourSchoolWorkplaceOr,
            S.current.spotFriendsAndFamilyNames,
            S.current.collectDetailsThatMakeScam,
          ],
          whatTheyDo: [
            S.current.searchYourPublicSocialMedia,
            S.current.noteBirthdatesPetNamesAnd,
            S.current.useThosePersonalDetailsIn,
          ],
          howToRecognize: [
            S.current.scamMessagesThatMentionYour,
            S.current.passwordResetEmailsYouNever,
            S.current.fakeAccountsCopyingYourProfile,
          ],
          howToSolve: [
            S.current.switchYourSocialMediaAccounts,
            S.current.removeSensitiveInfoLikeBirthdays,
            S.current.updatePasswordsThatUsePet,
            S.current.reportAnyFakeAccountsImpersonating,
          ],
          howToAvoid: [
            S.current.neverPostPhotosOfId,
            S.current.turnOffLiveLocationSharing,
            S.current.reviewWhoCanSeeYour,
          ],
        ),
      ],
      2: [
        ThreatLesson(
          id: 'phishing-scam-link',
          title: S.current.phishingScamLink,
          icon: Icons.link_rounded,
          summary: S.current.followTheCluesBeforeYou,
          whatIsThis: S.current.aPhishingLinkLeadsTo,
          whatTheyWant: [
            S.current.yourPasswordOrOnetimeSignin,
            S.current.bankCardDetailsOrPersonal,
            S.current.accessToAnAccountThey,
          ],
          whatTheyDo: [
            S.current.pretendToBeAFamiliar,
            S.current.sendALinkWithAn,
            S.current.showAFakeLoginOr,
            S.current.stealWhateverDetailsYouType,
          ],
          howToRecognize: [
            S.current.lookalikeWebAddressesWithTiny,
            S.current.shortenedLinksOrUnexpectedAttachments,
            S.current.aPageAskingForDetails,
          ],
          howToSolve: [
            S.current.closeThePageRightAway,
            S.current.changeYourPasswordOnThe,
            S.current.turnOnMultifactorAuthenticationOn,
            S.current.contactYourBankRightAway,
          ],
          howToAvoid: [
            S.current.openTheOfficialAppOr,
            S.current.checkTheFullWebAddress,
            S.current.neverEnterOnetimeSigninCodes,
            S.current.pauseAndDoublecheckUnexpectedWarnings,
          ],
        ),
        ThreatLesson(
          id: 'text-based-scam',
          title: S.current.textbasedScam,
          icon: Icons.sms_rounded,
          summary: S.current.catchThePressureTacticsIn,
          whatIsThis: S.current.aTextScamUsesSms,
          whatTheyWant: [
            S.current.passwordsOrSmsVerificationCodes,
            S.current.smallFeePaymentsThatCapture,
            S.current.aQuickReplyToMark,
          ],
          whatTheyDo: [
            S.current.pretendToBeACourier,
            S.current.createPanicWithAnAccount,
            S.current.pushYouToTapA,
            S.current.keepMessagingYouSoYou,
          ],
          howToRecognize: [
            S.current.urgentThreatsSurpriseFeesOr,
            S.current.messagesSentFromARandom,
            S.current.requestsForPasswordsOrSixdigit,
            S.current.linksThatDoNotMatch,
          ],
          howToSolve: [
            S.current.stopReplyingAndDoNot,
            S.current.changeYourPasswordInThe,
            S.current.callYourBankToFreeze,
            S.current.blockAndReportTheSender,
          ],
          howToAvoid: [
            S.current.checkDeliveryOrBankUpdates,
            S.current.neverSharePasswordsOrVerification,
            S.current.blockAndDeleteSuspiciousTexts,
          ],
        ),
        ThreatLesson(
          id: 'fake-app-download',
          title: S.current.fakeAppDownload,
          icon: Icons.install_mobile_rounded,
          summary: S.current.spotRiskyAppFilesSent,
          whatIsThis: S.current.aFakeAppDownloadTricks,
          whatTheyWant: [
            S.current.permissionToReadYourIncoming,
            S.current.accessToYourContactsPhotos,
            S.current.controlOverYourDeviceTo,
          ],
          whatTheyDo: [
            S.current.sendAFakeWeddingInvite,
            S.current.askYouToAllowInstalls,
            S.current.runSilentlyInTheBackground,
            S.current.forwardYourBankingOtpMessages,
          ],
          howToRecognize: [
            S.current.someoneSendsAnApkOr,
            S.current.yourPhoneWarnsThatThe,
            S.current.theAppAsksForSms,
            S.current.yourPhoneHeatsUpLags,
          ],
          howToSolve: [
            S.current.turnOnAirplaneModeOr,
            S.current.uninstallTheSuspiciousAppImmediately,
            S.current.callYourBankOrEwallet,
            S.current.resetYourDeviceIfThe,
          ],
          howToAvoid: [
            S.current.onlyDownloadAppsFromGoogle,
            S.current.neverInstallApkFilesSent,
            S.current.keepInstallUnknownAppsTurned,
            S.current.checkAppPermissionsBeforeTapping,
          ],
        ),
        ThreatLesson(
          id: 'qr-code-scam',
          title: S.current.qrCodeScam,
          icon: Icons.qr_code_scanner_rounded,
          summary: S.current.checkWhereAQrCode,
          whatIsThis: S.current.aQrCodeScamHides,
          whatTheyWant: [
            S.current.yourEwalletOrBankingLogin,
            S.current.cardPaymentsSentToA,
            S.current.permissionToLinkYourMessaging,
          ],
          whatTheyDo: [
            S.current.pasteFakeQrStickersOver,
            S.current.sendQrCodesInEmails,
            S.current.directYourBrowserToA,
          ],
          howToRecognize: [
            S.current.aQrStickerPastedUnevenly,
            S.current.thePreviewLinkLooksStrange,
            S.current.aQrCodeAsksYou,
          ],
          howToSolve: [
            S.current.closeTheWebpageImmediatelyWithout,
            S.current.changeYourPasswordIfYou,
            S.current.tellTheShopStaffOr,
          ],
          howToAvoid: [
            S.current.previewTheUrlShownBy,
            S.current.checkIfAPublicQr,
            S.current.avoidScanningQrCodesSent,
            S.current.useOfficialMerchantAppsFor,
          ],
        ),
        ThreatLesson(
          id: 'account-impersonation',
          title: S.current.accountImpersonation,
          icon: Icons.switch_account_rounded,
          summary: S.current.verifyWhenAFriendAsks,
          whatIsThis: S.current.accountImpersonationHappensWhenScammer,
          whatTheyWant: [
            S.current.quickMoneyTransfersSentOut,
            S.current.yourSixdigitVerificationCodeTo,
            S.current.votesOrLoginsOnA,
          ],
          whatTheyDo: [
            S.current.cloneAFriendProfilePhoto,
            S.current.messageYouWithAnUrgent,
            S.current.askYouToTransferMoney,
          ],
          howToRecognize: [
            S.current.aFriendSuddenlyAsksFor,
            S.current.theAccountHasASlightly,
            S.current.theyRefuseToAnswerA,
          ],
          howToSolve: [
            S.current.stopMessagingTheSuspiciousAccount,
            S.current.callYourFriendOnTheir,
            S.current.reportTheFakeOrHacked,
            S.current.changeYourPasswordRightAway,
          ],
          howToAvoid: [
            S.current.alwaysCallOrVoiceverifyBefore,
            S.current.neverShareSixdigitVerificationCodes,
            S.current.turnOnMultifactorAuthenticationOn2,
          ],
        ),
      ],
      3: [
        ThreatLesson(
          id: 'dos-attack',
          title: S.current.dosAttack,
          icon: Icons.speed_rounded,
          summary: S.current.recognizeTrafficFloodsThatDisrupt,
          whatIsThis: S.current.aDenialofserviceDosAttackOverwhelms,
          whatTheyWant: [
            S.current.knockAGameServerWebsite,
            S.current.interruptNormalAccessForRegular,
            S.current.causeFrustratingLagAndDelays,
          ],
          whatTheyDo: [
            S.current.sendAMassiveBurstOf,
            S.current.overloadTheTargetBandwidthOr,
            S.current.useManyInfectedDevicesAt,
          ],
          howToRecognize: [
            S.current.suddenExtremeLagOrTotal,
            S.current.unusuallyHighIncomingTrafficAlerts,
            S.current.multipleUsersReportTheSame,
          ],
          howToSolve: [
            S.current.tellTheServiceProviderOr,
            S.current.saveTheAlertDetailsAnd,
            S.current.restartYourRouterIfA,
            S.current.waitForProviderUpdatesInstead,
          ],
          howToAvoid: [
            S.current.keepYourRouterFirmwareAnd,
            S.current.avoidClickingShadyLinksThat,
            S.current.useTrafficFilteringOrDdos,
          ],
        ),
        ThreatLesson(
          id: 'password-guessing-attack',
          title: S.current.passwordGuessingAttack,
          icon: Icons.password_rounded,
          summary: S.current.spotRepeatedAttemptsToGet,
          whatIsThis: S.current.aPasswordguessingAttackUsesAutomated,
          whatTheyWant: [
            S.current.fullAccessToYourAccount,
            S.current.savedPaymentCardsGameItems,
            S.current.aWayToImpersonateYou,
          ],
          whatTheyDo: [
            S.current.runAutomatedScriptsToTest,
            S.current.targetAccountsWithoutLoginAttempt,
            S.current.logInAndChangeRecovery,
          ],
          howToRecognize: [
            S.current.repeatedFailedSigninAlertsIn,
            S.current.accountLockoutsThatYouDid,
            S.current.loginApprovalPromptsPoppingUp,
            S.current.signinNoticesFromAStrange,
          ],
          howToSolve: [
            S.current.changeYourPasswordImmediatelyIn,
            S.current.logOutOfAllActive,
            S.current.turnOnMultifactorAuthenticationRight,
            S.current.checkThatYourRecoveryEmail,
          ],
          howToAvoid: [
            S.current.useLongPassphrasesInsteadOf,
            S.current.neverUseBirthdaysPetNames,
            S.current.turnOnMultifactorSigninAnd,
            S.current.storeUniquePasswordsInA,
          ],
        ),
        ThreatLesson(
          id: 'credential-stuffing',
          title: S.current.credentialStuffing,
          icon: Icons.vpn_key_off_rounded,
          summary: S.current.stopBotsReusingLeakedPasswords,
          whatIsThis: S.current.credentialStuffingHappensWhenAttackers,
          whatTheyWant: [
            S.current.breakIntoHighvalueAccountsLike,
            S.current.takeOverMultipleAccountsOwned,
            S.current.sellWorkingAccountLoginsOnline,
          ],
          whatTheyDo: [
            S.current.downloadLeakedPasswordListsFrom,
            S.current.useBotsToTestThose,
            S.current.lockYouOutAsSoon,
          ],
          howToRecognize: [
            S.current.aDataBreachAlertWarning,
            S.current.unexpectedLoginsOnAnOld,
            S.current.passwordResetEmailsArrivingFor,
          ],
          howToSolve: [
            S.current.changeThePasswordOnEvery,
            S.current.startWithYourMainEmail,
            S.current.enableMultifactorAuthenticationOnAll,
            S.current.signOutAllUnknownSessions,
          ],
          howToAvoid: [
            S.current.neverReuseTheSamePassword,
            S.current.useAPasswordManagerTo,
            S.current.checkBreachNotificationAlertsWhen,
          ],
        ),
        ThreatLesson(
          id: 'malware-infection',
          title: S.current.malwareInfection,
          icon: Icons.bug_report_rounded,
          summary: S.current.detectHarmfulProgramsHidingOn,
          whatIsThis: S.current.malwareIsHarmfulSoftwareThat,
          whatTheyWant: [
            S.current.savedBrowserPasswordsAndSession,
            S.current.controlOverYourCameraMicrophone,
            S.current.useOfYourDeviceTo,
          ],
          whatTheyDo: [
            S.current.hideInsidePiratedGamesCracked,
            S.current.installSilentlyInTheBackground,
            S.current.recordKeystrokesOrStealSaved,
            S.current.spreadToConnectedUsbDrives,
          ],
          howToRecognize: [
            S.current.suddenDeviceLagOverheatingOr,
            S.current.strangePopupAdsOrBrowser,
            S.current.unknownAppsOrBackgroundProcesses,
            S.current.antivirusAlertsOrSecurityTools,
          ],
          howToSolve: [
            S.current.disconnectYourDeviceFromWifi,
            S.current.runAFullSecurityScan,
            S.current.uninstallSuspiciousAppsAndRemove,
            S.current.changeYourMainPasswordsUsing,
          ],
          howToAvoid: [
            S.current.avoidPiratedGamesCrackedSoftware,
            S.current.onlyDownloadAppsAndUpdates,
            S.current.keepYourOperatingSystemAnd,
            S.current.scanDownloadedFilesBeforeOpening,
          ],
        ),
        ThreatLesson(
          id: 'ransomware-lockout',
          title: S.current.ransomwareLockout,
          icon: Icons.lock_clock_rounded,
          summary: S.current.protectYourFilesFromBeing,
          whatIsThis: S.current.ransomwareIsASevereType,
          whatTheyWant: [
            S.current.paymentInCryptocurrencyOrGift,
            S.current.pressureYouIntoPayingFast,
            S.current.copySensitiveFilesBeforeLocking,
          ],
          whatTheyDo: [
            S.current.sneakInThroughAMalicious,
            S.current.quietlyEncryptFilesAcrossYour,
            S.current.displayARansomNoteDemanding,
          ],
          howToRecognize: [
            S.current.photosAndDocumentsSuddenlyRefuse,
            S.current.fileNamesEndWithStrange,
            S.current.aRansomNoteFileAppears,
          ],
          howToSolve: [
            S.current.disconnectFromWifiAndUnplug,
            S.current.doNotPayTheRansom,
            S.current.takeAPhotoOfThe,
            S.current.wipeTheInfectedDeviceAnd,
          ],
          howToAvoid: [
            S.current.backUpImportantSchoolWork,
            S.current.keepOneBackupDisconnectedSo,
            S.current.neverOpenUnexpectedZipOr,
            S.current.keepYourOperatingSystemAnd2,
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
                        tooltip: lesson == null
                            ? S.of(context).allTiers
                            : 'Threats',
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
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.info_outline_rounded, color: Colors.white54, size: 18),
            SizedBox(width: 9),
            Expanded(
              child: Text(
                S.of(context).someLessonsCoverTheCurrent,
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
                      S
                          .of(context)
                          .lessonCountDetail(learnedCount, lessons.length),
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
          S.of(context).tierAssignmentIsAProject,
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
              ? S.of(context).savingProgress
              : isLearned
              ? 'Learned'
              : S.of(context).markAsLearned,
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
                  isLearned
                      ? S.of(context).savedToLibrary
                      : S.of(context).readyToReview,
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
            label: isLearned ? 'LEARNED' : S.of(context).notLearned,
            color: statusColor,
            icon: isLearned ? Icons.school_rounded : Icons.schedule_rounded,
          ),
        ],
      ),
    );
  }

  String _threatCategory(ThreatLesson lesson) {
    final title = lesson.title.toLowerCase();
    if (title.contains('scan')) return S.of(context).categoryScanning;
    if (title.contains('phishing') || title.contains('scam')) {
      return S.of(context).categoryScam;
    }
    if (title.contains('password')) return S.of(context).categoryAttack;
    if (title.contains('dos')) return S.of(context).categoryAttack;
    return S.of(context).categoryThreat;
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
                      Expanded(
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
  1 => S.current.lowerseverityActivityToNoticeAnd,
  2 => S.current.suspiciousActivityThatDeservesCareful,
  3 => S.current.highImpactActivityNeedingImmediate,
  _ => S.current.exploreCommonThreatExamplesAnd,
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
