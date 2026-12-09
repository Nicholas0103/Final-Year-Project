// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(
      _current != null,
      'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(
      instance != null,
      'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `Threat Analytics`
  String get threatAnalytics {
    return Intl.message(
      'Threat Analytics',
      name: 'threatAnalytics',
      desc: '',
      args: [],
    );
  }

  /// `Alert Outcomes`
  String get alertOutcomes {
    return Intl.message(
      'Alert Outcomes',
      name: 'alertOutcomes',
      desc: '',
      args: [],
    );
  }

  /// `Threat Distribution`
  String get threatDistribution {
    return Intl.message(
      'Threat Distribution',
      name: 'threatDistribution',
      desc: '',
      args: [],
    );
  }

  /// `Weekday vs Weekend`
  String get weekdayVsWeekend {
    return Intl.message(
      'Weekday vs Weekend',
      name: 'weekdayVsWeekend',
      desc: '',
      args: [],
    );
  }

  /// `Threats by Severity`
  String get threatsBySeverity {
    return Intl.message(
      'Threats by Severity',
      name: 'threatsBySeverity',
      desc: '',
      args: [],
    );
  }

  /// `Activity Calendar`
  String get activityCalendar {
    return Intl.message(
      'Activity Calendar',
      name: 'activityCalendar',
      desc: '',
      args: [],
    );
  }

  /// `Alerts Over Time`
  String get alertsOverTime {
    return Intl.message(
      'Alerts Over Time',
      name: 'alertsOverTime',
      desc: '',
      args: [],
    );
  }

  /// `Swipe Card Answers`
  String get swipeCardAnswers {
    return Intl.message(
      'Swipe Card Answers',
      name: 'swipeCardAnswers',
      desc: '',
      args: [],
    );
  }

  /// `Weekdays`
  String get weekdays {
    return Intl.message('Weekdays', name: 'weekdays', desc: '', args: []);
  }

  /// `Weekends`
  String get weekends {
    return Intl.message('Weekends', name: 'weekends', desc: '', args: []);
  }

  /// `Pie`
  String get pie {
    return Intl.message('Pie', name: 'pie', desc: '', args: []);
  }

  /// `Breakdown`
  String get breakdown {
    return Intl.message('Breakdown', name: 'breakdown', desc: '', args: []);
  }

  /// `alerts`
  String get alerts {
    return Intl.message('alerts', name: 'alerts', desc: '', args: []);
  }

  /// `TOP`
  String get top {
    return Intl.message('TOP', name: 'top', desc: '', args: []);
  }

  /// `in 12 weeks`
  String get in12Weeks {
    return Intl.message('in 12 weeks', name: 'in12Weeks', desc: '', args: []);
  }

  /// `Less`
  String get less {
    return Intl.message('Less', name: 'less', desc: '', args: []);
  }

  /// `More`
  String get more {
    return Intl.message('More', name: 'more', desc: '', args: []);
  }

  /// `First Line`
  String get firstLine {
    return Intl.message('First Line', name: 'firstLine', desc: '', args: []);
  }

  /// `Second Chance`
  String get secondChance {
    return Intl.message(
      'Second Chance',
      name: 'secondChance',
      desc: '',
      args: [],
    );
  }

  /// `Steady Guardian`
  String get steadyGuardian {
    return Intl.message(
      'Steady Guardian',
      name: 'steadyGuardian',
      desc: '',
      args: [],
    );
  }

  /// `Cyber Sentinel`
  String get cyberSentinel {
    return Intl.message(
      'Cyber Sentinel',
      name: 'cyberSentinel',
      desc: '',
      args: [],
    );
  }

  /// `Network Champion`
  String get networkChampion {
    return Intl.message(
      'Network Champion',
      name: 'networkChampion',
      desc: '',
      args: [],
    );
  }

  /// `Network Protector`
  String get networkProtector {
    return Intl.message(
      'Network Protector',
      name: 'networkProtector',
      desc: '',
      args: [],
    );
  }

  /// `Guardian Elite`
  String get guardianElite {
    return Intl.message(
      'Guardian Elite',
      name: 'guardianElite',
      desc: '',
      args: [],
    );
  }

  /// `First Signals`
  String get firstSignals {
    return Intl.message(
      'First Signals',
      name: 'firstSignals',
      desc: '',
      args: [],
    );
  }

  /// `Signal Spotter`
  String get signalSpotter {
    return Intl.message(
      'Signal Spotter',
      name: 'signalSpotter',
      desc: '',
      args: [],
    );
  }

  /// `Alert Watcher`
  String get alertWatcher {
    return Intl.message(
      'Alert Watcher',
      name: 'alertWatcher',
      desc: '',
      args: [],
    );
  }

  /// `Threat Tracker`
  String get threatTracker {
    return Intl.message(
      'Threat Tracker',
      name: 'threatTracker',
      desc: '',
      args: [],
    );
  }

  /// `Alert Archivist`
  String get alertArchivist {
    return Intl.message(
      'Alert Archivist',
      name: 'alertArchivist',
      desc: '',
      args: [],
    );
  }

  /// `Curious Mind`
  String get curiousMind {
    return Intl.message(
      'Curious Mind',
      name: 'curiousMind',
      desc: '',
      args: [],
    );
  }

  /// `Quick Learner`
  String get quickLearner {
    return Intl.message(
      'Quick Learner',
      name: 'quickLearner',
      desc: '',
      args: [],
    );
  }

  /// `Knowledge Seeker`
  String get knowledgeSeeker {
    return Intl.message(
      'Knowledge Seeker',
      name: 'knowledgeSeeker',
      desc: '',
      args: [],
    );
  }

  /// `Cyber Scholar`
  String get cyberScholar {
    return Intl.message(
      'Cyber Scholar',
      name: 'cyberScholar',
      desc: '',
      args: [],
    );
  }

  /// `Threat Authority`
  String get threatAuthority {
    return Intl.message(
      'Threat Authority',
      name: 'threatAuthority',
      desc: '',
      args: [],
    );
  }

  /// `Quiz Whiz`
  String get quizWhiz {
    return Intl.message('Quiz Whiz', name: 'quizWhiz', desc: '', args: []);
  }

  /// `Knowledge Legend`
  String get knowledgeLegend {
    return Intl.message(
      'Knowledge Legend',
      name: 'knowledgeLegend',
      desc: '',
      args: [],
    );
  }

  /// `Sharp Eye`
  String get sharpEye {
    return Intl.message('Sharp Eye', name: 'sharpEye', desc: '', args: []);
  }

  /// `Trust Tracker`
  String get trustTracker {
    return Intl.message(
      'Trust Tracker',
      name: 'trustTracker',
      desc: '',
      args: [],
    );
  }

  /// `Safety Expert`
  String get safetyExpert {
    return Intl.message(
      'Safety Expert',
      name: 'safetyExpert',
      desc: '',
      args: [],
    );
  }

  /// `Swipe Champion`
  String get swipeChampion {
    return Intl.message(
      'Swipe Champion',
      name: 'swipeChampion',
      desc: '',
      args: [],
    );
  }

  /// `Precision Defender`
  String get precisionDefender {
    return Intl.message(
      'Precision Defender',
      name: 'precisionDefender',
      desc: '',
      args: [],
    );
  }

  /// `Getting Started`
  String get gettingStarted {
    return Intl.message(
      'Getting Started',
      name: 'gettingStarted',
      desc: '',
      args: [],
    );
  }

  /// `Swipe Regular`
  String get swipeRegular {
    return Intl.message(
      'Swipe Regular',
      name: 'swipeRegular',
      desc: '',
      args: [],
    );
  }

  /// `Swipe Veteran`
  String get swipeVeteran {
    return Intl.message(
      'Swipe Veteran',
      name: 'swipeVeteran',
      desc: '',
      args: [],
    );
  }

  /// `Swipe Legend`
  String get swipeLegend {
    return Intl.message(
      'Swipe Legend',
      name: 'swipeLegend',
      desc: '',
      args: [],
    );
  }

  /// `Swipe Master`
  String get swipeMaster {
    return Intl.message(
      'Swipe Master',
      name: 'swipeMaster',
      desc: '',
      args: [],
    );
  }

  /// `Decision Spot Starter`
  String get decisionSpotStarter {
    return Intl.message(
      'Decision Spot Starter',
      name: 'decisionSpotStarter',
      desc: '',
      args: [],
    );
  }

  /// `Decision Spot Regular`
  String get decisionSpotRegular {
    return Intl.message(
      'Decision Spot Regular',
      name: 'decisionSpotRegular',
      desc: '',
      args: [],
    );
  }

  /// `Decision Spot Expert`
  String get decisionSpotExpert {
    return Intl.message(
      'Decision Spot Expert',
      name: 'decisionSpotExpert',
      desc: '',
      args: [],
    );
  }

  /// `Decision Spot Master`
  String get decisionSpotMaster {
    return Intl.message(
      'Decision Spot Master',
      name: 'decisionSpotMaster',
      desc: '',
      args: [],
    );
  }

  /// `Decision Spot Legend`
  String get decisionSpotLegend {
    return Intl.message(
      'Decision Spot Legend',
      name: 'decisionSpotLegend',
      desc: '',
      args: [],
    );
  }

  /// `Decision Spot Grandmaster`
  String get decisionSpotGrandmaster {
    return Intl.message(
      'Decision Spot Grandmaster',
      name: 'decisionSpotGrandmaster',
      desc: '',
      args: [],
    );
  }

  /// `Review Starter`
  String get reviewStarter {
    return Intl.message(
      'Review Starter',
      name: 'reviewStarter',
      desc: '',
      args: [],
    );
  }

  /// `Review Regular`
  String get reviewRegular {
    return Intl.message(
      'Review Regular',
      name: 'reviewRegular',
      desc: '',
      args: [],
    );
  }

  /// `Review Expert`
  String get reviewExpert {
    return Intl.message(
      'Review Expert',
      name: 'reviewExpert',
      desc: '',
      args: [],
    );
  }

  /// `Review Veteran`
  String get reviewVeteran {
    return Intl.message(
      'Review Veteran',
      name: 'reviewVeteran',
      desc: '',
      args: [],
    );
  }

  /// `Review Legend`
  String get reviewLegend {
    return Intl.message(
      'Review Legend',
      name: 'reviewLegend',
      desc: '',
      args: [],
    );
  }

  /// `Review Master`
  String get reviewMaster {
    return Intl.message(
      'Review Master',
      name: 'reviewMaster',
      desc: '',
      args: [],
    );
  }

  /// `Earned Badges`
  String get earnedBadges {
    return Intl.message(
      'Earned Badges',
      name: 'earnedBadges',
      desc: '',
      args: [],
    );
  }

  /// `Earn badges as you grow your threat knowledge.`
  String get earnBadgesAsYouGrow {
    return Intl.message(
      'Earn badges as you grow your threat knowledge.',
      name: 'earnBadgesAsYouGrow',
      desc: '',
      args: [],
    );
  }

  /// `FYP Threat Alert Platform`
  String get fypThreatAlertPlatform {
    return Intl.message(
      'FYP Threat Alert Platform',
      name: 'fypThreatAlertPlatform',
      desc: '',
      args: [],
    );
  }

  /// `NetAware`
  String get netaware {
    return Intl.message('NetAware', name: 'netaware', desc: '', args: []);
  }

  /// `LVL`
  String get lvl {
    return Intl.message('LVL', name: 'lvl', desc: '', args: []);
  }

  /// `Settings`
  String get settings {
    return Intl.message('Settings', name: 'settings', desc: '', args: []);
  }

  /// `Retry`
  String get retry {
    return Intl.message('Retry', name: 'retry', desc: '', args: []);
  }

  /// `Still waiting for alert data`
  String get stillWaitingForAlertData {
    return Intl.message(
      'Still waiting for alert data',
      name: 'stillWaitingForAlertData',
      desc: '',
      args: [],
    );
  }

  /// `Check your connection, then try again.`
  String get checkYourConnectionThenTry {
    return Intl.message(
      'Check your connection, then try again.',
      name: 'checkYourConnectionThenTry',
      desc: '',
      args: [],
    );
  }

  /// `Nice to see you, User.`
  String get niceToSeeYouUser {
    return Intl.message(
      'Nice to see you, User.',
      name: 'niceToSeeYouUser',
      desc: '',
      args: [],
    );
  }

  /// `Your network security at a glance.`
  String get yourNetworkSecurityAtA {
    return Intl.message(
      'Your network security at a glance.',
      name: 'yourNetworkSecurityAtA',
      desc: '',
      args: [],
    );
  }

  /// `EARN 500XP`
  String get earn500xp {
    return Intl.message('EARN 500XP', name: 'earn500xp', desc: '', args: []);
  }

  /// `Daily Tasks`
  String get dailyTasks {
    return Intl.message('Daily Tasks', name: 'dailyTasks', desc: '', args: []);
  }

  /// `Retry bonus`
  String get retryBonus {
    return Intl.message('Retry bonus', name: 'retryBonus', desc: '', args: []);
  }

  /// `Retry loading`
  String get retryLoading {
    return Intl.message(
      'Retry loading',
      name: 'retryLoading',
      desc: '',
      args: [],
    );
  }

  /// `Blocked Tier 3 threats do not lower your score.`
  String get blockedTier3ThreatsDo {
    return Intl.message(
      'Blocked Tier 3 threats do not lower your score.',
      name: 'blockedTier3ThreatsDo',
      desc: '',
      args: [],
    );
  }

  /// `LATEST ACTIVITY`
  String get latestActivity {
    return Intl.message(
      'LATEST ACTIVITY',
      name: 'latestActivity',
      desc: '',
      args: [],
    );
  }

  /// `Most recent threat`
  String get mostRecentThreat {
    return Intl.message(
      'Most recent threat',
      name: 'mostRecentThreat',
      desc: '',
      args: [],
    );
  }

  /// `Logs`
  String get logs {
    return Intl.message('Logs', name: 'logs', desc: '', args: []);
  }

  /// `All quiet. New alerts will appear here.`
  String get allQuietNewAlertsWill {
    return Intl.message(
      'All quiet. New alerts will appear here.',
      name: 'allQuietNewAlertsWill',
      desc: '',
      args: [],
    );
  }

  /// `Recent threats`
  String get recentThreats {
    return Intl.message(
      'Recent threats',
      name: 'recentThreats',
      desc: '',
      args: [],
    );
  }

  /// `View logs`
  String get viewLogs {
    return Intl.message('View logs', name: 'viewLogs', desc: '', args: []);
  }

  /// `Blocking status unavailable`
  String get blockingStatusUnavailable {
    return Intl.message(
      'Blocking status unavailable',
      name: 'blockingStatusUnavailable',
      desc: '',
      args: [],
    );
  }

  /// `Checking firewall status…`
  String get checkingFirewallStatus {
    return Intl.message(
      'Checking firewall status…',
      name: 'checkingFirewallStatus',
      desc: '',
      args: [],
    );
  }

  /// `Cybersecurity & Anti-Scam Knowledge Card`
  String get cybersecurityAntiscamKnowledgeCard {
    return Intl.message(
      'Cybersecurity & Anti-Scam Knowledge Card',
      name: 'cybersecurityAntiscamKnowledgeCard',
      desc: '',
      args: [],
    );
  }

  /// `Learn digital resilience`
  String get learnDigitalResilience {
    return Intl.message(
      'Learn digital resilience',
      name: 'learnDigitalResilience',
      desc: '',
      args: [],
    );
  }

  /// `Build your skills to spot internet threats and scams.`
  String get buildYourSkillsToSpot {
    return Intl.message(
      'Build your skills to spot internet threats and scams.',
      name: 'buildYourSkillsToSpot',
      desc: '',
      args: [],
    );
  }

  /// `What you will learn`
  String get whatYouWillLearn {
    return Intl.message(
      'What you will learn',
      name: 'whatYouWillLearn',
      desc: '',
      args: [],
    );
  }

  /// `Your learning path`
  String get yourLearningPath {
    return Intl.message(
      'Your learning path',
      name: 'yourLearningPath',
      desc: '',
      args: [],
    );
  }

  /// `Spot scam messages`
  String get spotScamMessages {
    return Intl.message(
      'Spot scam messages',
      name: 'spotScamMessages',
      desc: '',
      args: [],
    );
  }

  /// `Understand Snort alerts`
  String get understandSnortAlerts {
    return Intl.message(
      'Understand Snort alerts',
      name: 'understandSnortAlerts',
      desc: '',
      args: [],
    );
  }

  /// `Respond without panic`
  String get respondWithoutPanic {
    return Intl.message(
      'Respond without panic',
      name: 'respondWithoutPanic',
      desc: '',
      args: [],
    );
  }

  /// `Learn safely in the lab`
  String get learnSafelyInTheLab {
    return Intl.message(
      'Learn safely in the lab',
      name: 'learnSafelyInTheLab',
      desc: '',
      args: [],
    );
  }

  /// `Quick practice`
  String get quickPractice {
    return Intl.message(
      'Quick practice',
      name: 'quickPractice',
      desc: '',
      args: [],
    );
  }

  /// `How this platform helps`
  String get howThisPlatformHelps {
    return Intl.message(
      'How this platform helps',
      name: 'howThisPlatformHelps',
      desc: '',
      args: [],
    );
  }

  /// `Could not load your knowledge status.`
  String get couldNotLoadYourKnowledge {
    return Intl.message(
      'Could not load your knowledge status.',
      name: 'couldNotLoadYourKnowledge',
      desc: '',
      args: [],
    );
  }

  /// `Try again`
  String get tryAgain {
    return Intl.message('Try again', name: 'tryAgain', desc: '', args: []);
  }

  /// `YOUR RANK`
  String get yourRank {
    return Intl.message('YOUR RANK', name: 'yourRank', desc: '', args: []);
  }

  /// `To reach next rank:`
  String get toReachNextRank {
    return Intl.message(
      'To reach next rank:',
      name: 'toReachNextRank',
      desc: '',
      args: [],
    );
  }

  /// `MAX RANK`
  String get maxRank {
    return Intl.message('MAX RANK', name: 'maxRank', desc: '', args: []);
  }

  /// `Score Calculation`
  String get scoreCalculation {
    return Intl.message(
      'Score Calculation',
      name: 'scoreCalculation',
      desc: '',
      args: [],
    );
  }

  /// `Five equal parts of your rank`
  String get fiveEqualPartsOfYour {
    return Intl.message(
      'Five equal parts of your rank',
      name: 'fiveEqualPartsOfYour',
      desc: '',
      args: [],
    );
  }

  /// `Total Score:`
  String get totalScore {
    return Intl.message('Total Score:', name: 'totalScore', desc: '', args: []);
  }

  /// `RANK`
  String get rank {
    return Intl.message('RANK', name: 'rank', desc: '', args: []);
  }

  /// `All ranks`
  String get allRanks {
    return Intl.message('All ranks', name: 'allRanks', desc: '', args: []);
  }

  /// `Your percentage sets your rank and sublevel.`
  String get yourPercentageSetsYourRank {
    return Intl.message(
      'Your percentage sets your rank and sublevel.',
      name: 'yourPercentageSetsYourRank',
      desc: '',
      args: [],
    );
  }

  /// `CURRENT RANK`
  String get currentRank {
    return Intl.message(
      'CURRENT RANK',
      name: 'currentRank',
      desc: '',
      args: [],
    );
  }

  /// `RANK PATH`
  String get rankPath {
    return Intl.message('RANK PATH', name: 'rankPath', desc: '', args: []);
  }

  /// `YOUR CURRENT RANK`
  String get yourCurrentRank {
    return Intl.message(
      'YOUR CURRENT RANK',
      name: 'yourCurrentRank',
      desc: '',
      args: [],
    );
  }

  /// `ALL RANKS`
  String get allRanks2 {
    return Intl.message('ALL RANKS', name: 'allRanks2', desc: '', args: []);
  }

  /// `Build your score to unlock the next rank.`
  String get buildYourScoreToUnlock {
    return Intl.message(
      'Build your score to unlock the next rank.',
      name: 'buildYourScoreToUnlock',
      desc: '',
      args: [],
    );
  }

  /// `Threat Library`
  String get threatLibrary {
    return Intl.message(
      'Threat Library',
      name: 'threatLibrary',
      desc: '',
      args: [],
    );
  }

  /// `Learn all 6 threats, grouped by tier`
  String get learnAll6ThreatsGrouped {
    return Intl.message(
      'Learn all 6 threats, grouped by tier',
      name: 'learnAll6ThreatsGrouped',
      desc: '',
      args: [],
    );
  }

  /// `Swipe Card Game`
  String get swipeCardGame {
    return Intl.message(
      'Swipe Card Game',
      name: 'swipeCardGame',
      desc: '',
      args: [],
    );
  }

  /// `Sort 6 scenarios: safe or suspicious`
  String get sort6ScenariosSafeOr {
    return Intl.message(
      'Sort 6 scenarios: safe or suspicious',
      name: 'sort6ScenariosSafeOr',
      desc: '',
      args: [],
    );
  }

  /// `Scam Signal Lab`
  String get scamSignalLab {
    return Intl.message(
      'Scam Signal Lab',
      name: 'scamSignalLab',
      desc: '',
      args: [],
    );
  }

  /// `Practice with phishing, deepfakes and fake claims`
  String get practiceWithPhishingDeepfakesAnd {
    return Intl.message(
      'Practice with phishing, deepfakes and fake claims',
      name: 'practiceWithPhishingDeepfakesAnd',
      desc: '',
      args: [],
    );
  }

  /// `Decision Spot Challenge`
  String get decisionSpotChallenge {
    return Intl.message(
      'Decision Spot Challenge',
      name: 'decisionSpotChallenge',
      desc: '',
      args: [],
    );
  }

  /// `Practice spotting threats in 3 questions`
  String get practiceSpottingThreatsIn3 {
    return Intl.message(
      'Practice spotting threats in 3 questions',
      name: 'practiceSpottingThreatsIn3',
      desc: '',
      args: [],
    );
  }

  /// `Close game`
  String get closeGame {
    return Intl.message('Close game', name: 'closeGame', desc: '', args: []);
  }

  /// `Swipe left for SAFE or right for SUSPICIOUS`
  String get swipeLeftForSafeOr {
    return Intl.message(
      'Swipe left for SAFE or right for SUSPICIOUS',
      name: 'swipeLeftForSafeOr',
      desc: '',
      args: [],
    );
  }

  /// `SAFE`
  String get safe {
    return Intl.message('SAFE', name: 'safe', desc: '', args: []);
  }

  /// `SUSPICIOUS`
  String get suspicious {
    return Intl.message('SUSPICIOUS', name: 'suspicious', desc: '', args: []);
  }

  /// `Round complete!`
  String get roundComplete {
    return Intl.message(
      'Round complete!',
      name: 'roundComplete',
      desc: '',
      args: [],
    );
  }

  /// `Remember: pause, check the source, and choose a safe next step.`
  String get rememberPauseCheckTheSource {
    return Intl.message(
      'Remember: pause, check the source, and choose a safe next step.',
      name: 'rememberPauseCheckTheSource',
      desc: '',
      args: [],
    );
  }

  /// `You did it!`
  String get youDidIt {
    return Intl.message('You did it!', name: 'youDidIt', desc: '', args: []);
  }

  /// `Your answer is:`
  String get yourAnswerIs {
    return Intl.message(
      'Your answer is:',
      name: 'yourAnswerIs',
      desc: '',
      args: [],
    );
  }

  /// `Filter threat logs`
  String get filterThreatLogs {
    return Intl.message(
      'Filter threat logs',
      name: 'filterThreatLogs',
      desc: '',
      args: [],
    );
  }

  /// `Previous month`
  String get previousMonth {
    return Intl.message(
      'Previous month',
      name: 'previousMonth',
      desc: '',
      args: [],
    );
  }

  /// `Next month`
  String get nextMonth {
    return Intl.message('Next month', name: 'nextMonth', desc: '', args: []);
  }

  /// `Choose date`
  String get chooseDate {
    return Intl.message('Choose date', name: 'chooseDate', desc: '', args: []);
  }

  /// `Tier`
  String get tier {
    return Intl.message('Tier', name: 'tier', desc: '', args: []);
  }

  /// `Status`
  String get status {
    return Intl.message('Status', name: 'status', desc: '', args: []);
  }

  /// `Threat Type`
  String get threatType {
    return Intl.message('Threat Type', name: 'threatType', desc: '', args: []);
  }

  /// `Filters`
  String get filters {
    return Intl.message('Filters', name: 'filters', desc: '', args: []);
  }

  /// `No threat types available.`
  String get noThreatTypesAvailable {
    return Intl.message(
      'No threat types available.',
      name: 'noThreatTypesAvailable',
      desc: '',
      args: [],
    );
  }

  /// `Reset`
  String get reset {
    return Intl.message('Reset', name: 'reset', desc: '', args: []);
  }

  /// `Cancel`
  String get cancel {
    return Intl.message('Cancel', name: 'cancel', desc: '', args: []);
  }

  /// `Apply`
  String get apply {
    return Intl.message('Apply', name: 'apply', desc: '', args: []);
  }

  /// `Suspicious Message Risk Analysis`
  String get suspiciousMessageRiskAnalysis {
    return Intl.message(
      'Suspicious Message Risk Analysis',
      name: 'suspiciousMessageRiskAnalysis',
      desc: '',
      args: [],
    );
  }

  /// `When AI analysis is available, avoid pasting private or sensitive information.`
  String get whenAiAnalysisIsAvailable {
    return Intl.message(
      'When AI analysis is available, avoid pasting private or sensitive information.',
      name: 'whenAiAnalysisIsAvailable',
      desc: '',
      args: [],
    );
  }

  /// `Message, link, or text to assess`
  String get messageLinkOrTextTo {
    return Intl.message(
      'Message, link, or text to assess',
      name: 'messageLinkOrTextTo',
      desc: '',
      args: [],
    );
  }

  /// `Paste the text here...`
  String get pasteTheTextHere {
    return Intl.message(
      'Paste the text here...',
      name: 'pasteTheTextHere',
      desc: '',
      args: [],
    );
  }

  /// `Suspicious Signals`
  String get suspiciousSignals {
    return Intl.message(
      'Suspicious Signals',
      name: 'suspiciousSignals',
      desc: '',
      args: [],
    );
  }

  /// `Recommended Actions`
  String get recommendedActions {
    return Intl.message(
      'Recommended Actions',
      name: 'recommendedActions',
      desc: '',
      args: [],
    );
  }

  /// `For risk signal analysis and awareness only. Does not guarantee safety, scan files for viruses, or verify URL safety.`
  String get forRiskSignalAnalysisAnd {
    return Intl.message(
      'For risk signal analysis and awareness only. Does not guarantee safety, scan files for viruses, or verify URL safety.',
      name: 'forRiskSignalAnalysisAnd',
      desc: '',
      args: [],
    );
  }

  /// `Risk Level`
  String get riskLevel {
    return Intl.message('Risk Level', name: 'riskLevel', desc: '', args: []);
  }

  /// `Back`
  String get back {
    return Intl.message('Back', name: 'back', desc: '', args: []);
  }

  /// `Notifications`
  String get notifications {
    return Intl.message(
      'Notifications',
      name: 'notifications',
      desc: '',
      args: [],
    );
  }

  /// `Choose whether NetAware can send alert notifications to this device.`
  String get chooseWhetherNetawareCanSend {
    return Intl.message(
      'Choose whether NetAware can send alert notifications to this device.',
      name: 'chooseWhetherNetawareCanSend',
      desc: '',
      args: [],
    );
  }

  /// `Alert notifications`
  String get alertNotifications {
    return Intl.message(
      'Alert notifications',
      name: 'alertNotifications',
      desc: '',
      args: [],
    );
  }

  /// `Checking your answer…`
  String get checkingYourAnswer {
    return Intl.message(
      'Checking your answer…',
      name: 'checkingYourAnswer',
      desc: '',
      args: [],
    );
  }

  /// `SWIPE CARD GAME`
  String get swipeCardGame2 {
    return Intl.message(
      'SWIPE CARD GAME',
      name: 'swipeCardGame2',
      desc: '',
      args: [],
    );
  }

  /// `What would you do?`
  String get whatWouldYouDo {
    return Intl.message(
      'What would you do?',
      name: 'whatWouldYouDo',
      desc: '',
      args: [],
    );
  }

  /// `Close`
  String get close {
    return Intl.message('Close', name: 'close', desc: '', args: []);
  }

  /// `Type Message...`
  String get typeMessage {
    return Intl.message(
      'Type Message...',
      name: 'typeMessage',
      desc: '',
      args: [],
    );
  }

  /// `Safe`
  String get safe2 {
    return Intl.message('Safe', name: 'safe2', desc: '', args: []);
  }

  /// `Suspicious`
  String get suspicious2 {
    return Intl.message('Suspicious', name: 'suspicious2', desc: '', args: []);
  }

  /// `SESSION COMPLETE`
  String get sessionComplete {
    return Intl.message(
      'SESSION COMPLETE',
      name: 'sessionComplete',
      desc: '',
      args: [],
    );
  }

  /// `ACCURACY`
  String get accuracy {
    return Intl.message('ACCURACY', name: 'accuracy', desc: '', args: []);
  }

  /// `NET-AWARE SYSTEM`
  String get netawareSystem {
    return Intl.message(
      'NET-AWARE SYSTEM',
      name: 'netawareSystem',
      desc: '',
      args: [],
    );
  }

  /// `Threat Training Card`
  String get threatTrainingCard {
    return Intl.message(
      'Threat Training Card',
      name: 'threatTrainingCard',
      desc: '',
      args: [],
    );
  }

  /// `Repeated Attack`
  String get repeatedAttack {
    return Intl.message(
      'Repeated Attack',
      name: 'repeatedAttack',
      desc: '',
      args: [],
    );
  }

  /// `What happened?`
  String get whatHappened {
    return Intl.message(
      'What happened?',
      name: 'whatHappened',
      desc: '',
      args: [],
    );
  }

  /// `What should I do?`
  String get whatShouldIDo {
    return Intl.message(
      'What should I do?',
      name: 'whatShouldIDo',
      desc: '',
      args: [],
    );
  }

  /// `Network Journey`
  String get networkJourney {
    return Intl.message(
      'Network Journey',
      name: 'networkJourney',
      desc: '',
      args: [],
    );
  }

  /// `Threat Details`
  String get threatDetails {
    return Intl.message(
      'Threat Details',
      name: 'threatDetails',
      desc: '',
      args: [],
    );
  }

  /// `Quick Test`
  String get quickTest {
    return Intl.message('Quick Test', name: 'quickTest', desc: '', args: []);
  }

  /// `Recommended actions`
  String get recommendedActions2 {
    return Intl.message(
      'Recommended actions',
      name: 'recommendedActions2',
      desc: '',
      args: [],
    );
  }

  /// `Repeated attack activity`
  String get repeatedAttackActivity {
    return Intl.message(
      'Repeated attack activity',
      name: 'repeatedAttackActivity',
      desc: '',
      args: [],
    );
  }

  /// `AGGREGATED`
  String get aggregated {
    return Intl.message('AGGREGATED', name: 'aggregated', desc: '', args: []);
  }

  /// `How long the repeated attack activity lasted.`
  String get howLongTheRepeatedAttack {
    return Intl.message(
      'How long the repeated attack activity lasted.',
      name: 'howLongTheRepeatedAttack',
      desc: '',
      args: [],
    );
  }

  /// `The total number of alerts grouped into this attack.`
  String get theTotalNumberOfAlerts {
    return Intl.message(
      'The total number of alerts grouped into this attack.',
      name: 'theTotalNumberOfAlerts',
      desc: '',
      args: [],
    );
  }

  /// `STATUS`
  String get status2 {
    return Intl.message('STATUS', name: 'status2', desc: '', args: []);
  }

  /// `PORT`
  String get port {
    return Intl.message('PORT', name: 'port', desc: '', args: []);
  }

  /// `Saving XP…`
  String get savingXp {
    return Intl.message('Saving XP…', name: 'savingXp', desc: '', args: []);
  }

  /// `Retry XP`
  String get retryXp {
    return Intl.message('Retry XP', name: 'retryXp', desc: '', args: []);
  }

  /// `Device Scanning`
  String get deviceScanning {
    return Intl.message(
      'Device Scanning',
      name: 'deviceScanning',
      desc: '',
      args: [],
    );
  }

  /// `Port Scanning`
  String get portScanning {
    return Intl.message(
      'Port Scanning',
      name: 'portScanning',
      desc: '',
      args: [],
    );
  }

  /// `Service Fingerprinting`
  String get serviceFingerprinting {
    return Intl.message(
      'Service Fingerprinting',
      name: 'serviceFingerprinting',
      desc: '',
      args: [],
    );
  }

  /// `Public Wi-Fi Sniffing`
  String get publicWifiSniffing {
    return Intl.message(
      'Public Wi-Fi Sniffing',
      name: 'publicWifiSniffing',
      desc: '',
      args: [],
    );
  }

  /// `Oversharing Online`
  String get oversharingOnline {
    return Intl.message(
      'Oversharing Online',
      name: 'oversharingOnline',
      desc: '',
      args: [],
    );
  }

  /// `Phishing Scam Link`
  String get phishingScamLink {
    return Intl.message(
      'Phishing Scam Link',
      name: 'phishingScamLink',
      desc: '',
      args: [],
    );
  }

  /// `Text-Based Scam`
  String get textbasedScam {
    return Intl.message(
      'Text-Based Scam',
      name: 'textbasedScam',
      desc: '',
      args: [],
    );
  }

  /// `Fake App Download`
  String get fakeAppDownload {
    return Intl.message(
      'Fake App Download',
      name: 'fakeAppDownload',
      desc: '',
      args: [],
    );
  }

  /// `QR Code Scam`
  String get qrCodeScam {
    return Intl.message('QR Code Scam', name: 'qrCodeScam', desc: '', args: []);
  }

  /// `Account Impersonation`
  String get accountImpersonation {
    return Intl.message(
      'Account Impersonation',
      name: 'accountImpersonation',
      desc: '',
      args: [],
    );
  }

  /// `DoS Attack`
  String get dosAttack {
    return Intl.message('DoS Attack', name: 'dosAttack', desc: '', args: []);
  }

  /// `Password Guessing Attack`
  String get passwordGuessingAttack {
    return Intl.message(
      'Password Guessing Attack',
      name: 'passwordGuessingAttack',
      desc: '',
      args: [],
    );
  }

  /// `Credential Stuffing`
  String get credentialStuffing {
    return Intl.message(
      'Credential Stuffing',
      name: 'credentialStuffing',
      desc: '',
      args: [],
    );
  }

  /// `Malware Infection`
  String get malwareInfection {
    return Intl.message(
      'Malware Infection',
      name: 'malwareInfection',
      desc: '',
      args: [],
    );
  }

  /// `Ransomware Lockout`
  String get ransomwareLockout {
    return Intl.message(
      'Ransomware Lockout',
      name: 'ransomwareLockout',
      desc: '',
      args: [],
    );
  }

  /// `THREAT LESSONS`
  String get threatLessons {
    return Intl.message(
      'THREAT LESSONS',
      name: 'threatLessons',
      desc: '',
      args: [],
    );
  }

  /// `Could not load your lesson progress.`
  String get couldNotLoadYourLesson {
    return Intl.message(
      'Could not load your lesson progress.',
      name: 'couldNotLoadYourLesson',
      desc: '',
      args: [],
    );
  }

  /// `Choose a tier`
  String get chooseATier {
    return Intl.message(
      'Choose a tier',
      name: 'chooseATier',
      desc: '',
      args: [],
    );
  }

  /// `Learn about threats and track what you have covered.`
  String get learnAboutThreatsAndTrack {
    return Intl.message(
      'Learn about threats and track what you have covered.',
      name: 'learnAboutThreatsAndTrack',
      desc: '',
      args: [],
    );
  }

  /// `What is this?`
  String get whatIsThis {
    return Intl.message(
      'What is this?',
      name: 'whatIsThis',
      desc: '',
      args: [],
    );
  }

  /// `What do they want?`
  String get whatDoTheyWant {
    return Intl.message(
      'What do they want?',
      name: 'whatDoTheyWant',
      desc: '',
      args: [],
    );
  }

  /// `What do they do?`
  String get whatDoTheyDo {
    return Intl.message(
      'What do they do?',
      name: 'whatDoTheyDo',
      desc: '',
      args: [],
    );
  }

  /// `How to recognize it?`
  String get howToRecognizeIt {
    return Intl.message(
      'How to recognize it?',
      name: 'howToRecognizeIt',
      desc: '',
      args: [],
    );
  }

  /// `What should I do if it happens?`
  String get whatShouldIDoIf {
    return Intl.message(
      'What should I do if it happens?',
      name: 'whatShouldIDoIf',
      desc: '',
      args: [],
    );
  }

  /// `How can I avoid it?`
  String get howCanIAvoidIt {
    return Intl.message(
      'How can I avoid it?',
      name: 'howCanIAvoidIt',
      desc: '',
      args: [],
    );
  }

  /// `In this app`
  String get inThisApp {
    return Intl.message('In this app', name: 'inThisApp', desc: '', args: []);
  }

  /// `Learned`
  String get learned {
    return Intl.message('Learned', name: 'learned', desc: '', args: []);
  }

  /// `Possible Phishing Link`
  String get possiblePhishingLink {
    return Intl.message(
      'Possible Phishing Link',
      name: 'possiblePhishingLink',
      desc: '',
      args: [],
    );
  }

  /// `Possible Text-Based Scam`
  String get possibleTextbasedScam {
    return Intl.message(
      'Possible Text-Based Scam',
      name: 'possibleTextbasedScam',
      desc: '',
      args: [],
    );
  }

  /// `Possible Denial-of-Service Activity`
  String get possibleDenialofserviceActivity {
    return Intl.message(
      'Possible Denial-of-Service Activity',
      name: 'possibleDenialofserviceActivity',
      desc: '',
      args: [],
    );
  }

  /// `Password-Guessing Activity`
  String get passwordguessingActivity {
    return Intl.message(
      'Password-Guessing Activity',
      name: 'passwordguessingActivity',
      desc: '',
      args: [],
    );
  }

  /// `Unexpected Network Activity`
  String get unexpectedNetworkActivity {
    return Intl.message(
      'Unexpected Network Activity',
      name: 'unexpectedNetworkActivity',
      desc: '',
      args: [],
    );
  }

  /// `App language`
  String get appLanguage {
    return Intl.message(
      'App language',
      name: 'appLanguage',
      desc: '',
      args: [],
    );
  }

  /// `Choose your preferred app language.`
  String get chooseAppLanguage {
    return Intl.message(
      'Choose your preferred app language.',
      name: 'chooseAppLanguage',
      desc: '',
      args: [],
    );
  }

  /// `English`
  String get english {
    return Intl.message('English', name: 'english', desc: '', args: []);
  }

  /// `Bahasa Melayu`
  String get bahasaMelayu {
    return Intl.message(
      'Bahasa Melayu',
      name: 'bahasaMelayu',
      desc: '',
      args: [],
    );
  }

  /// `Chinese`
  String get chinese {
    return Intl.message('Chinese', name: 'chinese', desc: '', args: []);
  }

  /// `Couldn't save the language preference. Try again.`
  String get couldNotSaveLanguage {
    return Intl.message(
      'Couldn\'t save the language preference. Try again.',
      name: 'couldNotSaveLanguage',
      desc: '',
      args: [],
    );
  }

  /// `AI Powered`
  String get aiPowered {
    return Intl.message('AI Powered', name: 'aiPowered', desc: '', args: []);
  }

  /// `Local Rule Analysis`
  String get localRuleAnalysis {
    return Intl.message(
      'Local Rule Analysis',
      name: 'localRuleAnalysis',
      desc: '',
      args: [],
    );
  }

  /// `AI could not respond (for example, because of no internet connection or a timeout). The result below uses local rules and may miss scams.`
  String get aiUnavailableFallbackNotice {
    return Intl.message(
      'AI could not respond (for example, because of no internet connection or a timeout). The result below uses local rules and may miss scams.',
      name: 'aiUnavailableFallbackNotice',
      desc: '',
      args: [],
    );
  }

  /// `Analyze Message`
  String get analyzeMessage {
    return Intl.message(
      'Analyze Message',
      name: 'analyzeMessage',
      desc: '',
      args: [],
    );
  }

  /// `Analyzing...`
  String get analyzing {
    return Intl.message('Analyzing...', name: 'analyzing', desc: '', args: []);
  }

  /// `Enter a message to analyze.`
  String get enterMessageToAnalyze {
    return Intl.message(
      'Enter a message to analyze.',
      name: 'enterMessageToAnalyze',
      desc: '',
      args: [],
    );
  }

  /// `Unable to analyze this text. Please try again.`
  String get unableToAnalyzeText {
    return Intl.message(
      'Unable to analyze this text. Please try again.',
      name: 'unableToAnalyzeText',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'ms'),
      Locale.fromSubtags(languageCode: 'zh'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
