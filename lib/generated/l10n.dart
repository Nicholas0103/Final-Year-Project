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

  /// `SCANNING`
  String get categoryScanning {
    return Intl.message(
      'SCANNING',
      name: 'categoryScanning',
      desc: '',
      args: [],
    );
  }

  /// `SCAM`
  String get categoryScam {
    return Intl.message('SCAM', name: 'categoryScam', desc: '', args: []);
  }

  /// `ATTACK`
  String get categoryAttack {
    return Intl.message('ATTACK', name: 'categoryAttack', desc: '', args: []);
  }

  /// `THREAT`
  String get categoryThreat {
    return Intl.message('THREAT', name: 'categoryThreat', desc: '', args: []);
  }

  /// `Month`
  String get month {
    return Intl.message('Month', name: 'month', desc: '', args: []);
  }

  /// `Year`
  String get year {
    return Intl.message('Year', name: 'year', desc: '', args: []);
  }

  /// `Day`
  String get day {
    return Intl.message('Day', name: 'day', desc: '', args: []);
  }

  /// `January`
  String get january {
    return Intl.message('January', name: 'january', desc: '', args: []);
  }

  /// `February`
  String get february {
    return Intl.message('February', name: 'february', desc: '', args: []);
  }

  /// `March`
  String get march {
    return Intl.message('March', name: 'march', desc: '', args: []);
  }

  /// `April`
  String get april {
    return Intl.message('April', name: 'april', desc: '', args: []);
  }

  /// `May`
  String get may {
    return Intl.message('May', name: 'may', desc: '', args: []);
  }

  /// `June`
  String get june {
    return Intl.message('June', name: 'june', desc: '', args: []);
  }

  /// `July`
  String get july {
    return Intl.message('July', name: 'july', desc: '', args: []);
  }

  /// `August`
  String get august {
    return Intl.message('August', name: 'august', desc: '', args: []);
  }

  /// `September`
  String get september {
    return Intl.message('September', name: 'september', desc: '', args: []);
  }

  /// `October`
  String get october {
    return Intl.message('October', name: 'october', desc: '', args: []);
  }

  /// `November`
  String get november {
    return Intl.message('November', name: 'november', desc: '', args: []);
  }

  /// `December`
  String get december {
    return Intl.message('December', name: 'december', desc: '', args: []);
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

  /// `No internet connection`
  String get noInternetConnection {
    return Intl.message(
      'No internet connection',
      name: 'noInternetConnection',
      desc: '',
      args: [],
    );
  }

  /// `Your saved app content is still available.`
  String get offlineContentAvailable {
    return Intl.message(
      'Your saved app content is still available.',
      name: 'offlineContentAvailable',
      desc: '',
      args: [],
    );
  }

  /// `Try again`
  String get tryAgain {
    return Intl.message('Try again', name: 'tryAgain', desc: '', args: []);
  }

  /// `Checking...`
  String get checking {
    return Intl.message('Checking...', name: 'checking', desc: '', args: []);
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

  /// `Still waiting for threat logs`
  String get stillWaitingForThreatLogs {
    return Intl.message(
      'Still waiting for threat logs',
      name: 'stillWaitingForThreatLogs',
      desc: '',
      args: [],
    );
  }

  /// `Check your connection and try again.`
  String get checkConnectionAndTryAgain {
    return Intl.message(
      'Check your connection and try again.',
      name: 'checkConnectionAndTryAgain',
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

  /// `Home`
  String get navHome {
    return Intl.message('Home', name: 'navHome', desc: '', args: []);
  }

  /// `Analytics`
  String get navAnalytics {
    return Intl.message('Analytics', name: 'navAnalytics', desc: '', args: []);
  }

  /// `Learn`
  String get navLearn {
    return Intl.message('Learn', name: 'navLearn', desc: '', args: []);
  }

  /// `Badge`
  String get navBadge {
    return Intl.message('Badge', name: 'navBadge', desc: '', args: []);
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

  /// `This scenario is suspicious.`
  String get thisScenarioIsSuspicious {
    return Intl.message(
      'This scenario is suspicious.',
      name: 'thisScenarioIsSuspicious',
      desc: '',
      args: [],
    );
  }

  /// `This scenario is safe.`
  String get thisScenarioIsSafe {
    return Intl.message(
      'This scenario is safe.',
      name: 'thisScenarioIsSafe',
      desc: '',
      args: [],
    );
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

  /// `Paste a message or link text to review its risk signals.`
  String get pasteMessageOrLinkTextToReview {
    return Intl.message(
      'Paste a message or link text to review its risk signals.',
      name: 'pasteMessageOrLinkTextToReview',
      desc: '',
      args: [],
    );
  }

  /// `Message Content`
  String get messageContent {
    return Intl.message(
      'Message Content',
      name: 'messageContent',
      desc: '',
      args: [],
    );
  }

  /// `Paste`
  String get paste {
    return Intl.message('Paste', name: 'paste', desc: '', args: []);
  }

  /// `Clear`
  String get clear {
    return Intl.message('Clear', name: 'clear', desc: '', args: []);
  }

  /// `Paste a suspicious SMS, WhatsApp message, email, or link here...`
  String get pasteSuspiciousTextHere {
    return Intl.message(
      'Paste a suspicious SMS, WhatsApp message, email, or link here...',
      name: 'pasteSuspiciousTextHere',
      desc: '',
      args: [],
    );
  }

  /// `Unable to read text from the clipboard.`
  String get unableToReadTextFromClipboard {
    return Intl.message(
      'Unable to read text from the clipboard.',
      name: 'unableToReadTextFromClipboard',
      desc: '',
      args: [],
    );
  }

  /// `Analysis Notice`
  String get analysisNotice {
    return Intl.message(
      'Analysis Notice',
      name: 'analysisNotice',
      desc: '',
      args: [],
    );
  }

  /// `Dismiss`
  String get dismiss {
    return Intl.message('Dismiss', name: 'dismiss', desc: '', args: []);
  }

  /// `Scan Engine`
  String get scanEngine {
    return Intl.message('Scan Engine', name: 'scanEngine', desc: '', args: []);
  }

  /// `Engine used to evaluate this message.`
  String get scanEngineTooltip {
    return Intl.message(
      'Engine used to evaluate this message.',
      name: 'scanEngineTooltip',
      desc: '',
      args: [],
    );
  }

  /// `Assessed in real time by Google Gemini AI.`
  String get aiAssessmentTooltip {
    return Intl.message(
      'Assessed in real time by Google Gemini AI.',
      name: 'aiAssessmentTooltip',
      desc: '',
      args: [],
    );
  }

  /// `Gemini was unavailable or timed out; built-in rules produced this result.`
  String get localRulesFallbackTooltip {
    return Intl.message(
      'Gemini was unavailable or timed out; built-in rules produced this result.',
      name: 'localRulesFallbackTooltip',
      desc: '',
      args: [],
    );
  }

  /// `Message cannot exceed {maxLength} characters.`
  String messageExceedsMaximumLength(int maxLength) {
    return Intl.message(
      'Message cannot exceed $maxLength characters.',
      name: 'messageExceedsMaximumLength',
      desc: '',
      args: [maxLength],
    );
  }

  /// `Do not share OTP/TAC codes, passwords, or banking details in response to a message.`
  String get doNotShareSensitiveDetailsInResponse {
    return Intl.message(
      'Do not share OTP/TAC codes, passwords, or banking details in response to a message.',
      name: 'doNotShareSensitiveDetailsInResponse',
      desc: '',
      args: [],
    );
  }

  /// `Repeat Today's Questions`
  String get repeatTodaysQuestions {
    return Intl.message(
      'Repeat Today\'s Questions',
      name: 'repeatTodaysQuestions',
      desc: '',
      args: [],
    );
  }

  /// `No lessons are available, so this part contributes 0%.`
  String get noLessonsAvailableContributesZero {
    return Intl.message(
      'No lessons are available, so this part contributes 0%.',
      name: 'noLessonsAvailableContributesZero',
      desc: '',
      args: [],
    );
  }

  /// `Level {level} = {percentage}% (Max: 100%)`
  String experienceLevelTooltip(int level, int percentage) {
    return Intl.message(
      'Level $level = $percentage% (Max: 100%)',
      name: 'experienceLevelTooltip',
      desc: '',
      args: [level, percentage],
    );
  }

  /// `Level {level} · capped at 100%`
  String experienceLevelCapped(int level) {
    return Intl.message(
      'Level $level · capped at 100%',
      name: 'experienceLevelCapped',
      desc: '',
      args: [level],
    );
  }

  /// `Level {level} of 100`
  String experienceLevelOf100(int level) {
    return Intl.message(
      'Level $level of 100',
      name: 'experienceLevelOf100',
      desc: '',
      args: [level],
    );
  }

  /// `{learned} of {total} learned`
  String lessonCountDetail(int learned, int total) {
    return Intl.message(
      '$learned of $total learned',
      name: 'lessonCountDetail',
      desc: '',
      args: [learned, total],
    );
  }

  /// `{correct} correct of {total}`
  String statsDetailWithoutPartial(int correct, int total) {
    return Intl.message(
      '$correct correct of $total',
      name: 'statsDetailWithoutPartial',
      desc: '',
      args: [correct, total],
    );
  }

  /// `{correct} correct{partial} of {total}`
  String statsDetailWithPartial(int correct, String partial, int total) {
    return Intl.message(
      '$correct correct$partial of $total',
      name: 'statsDetailWithPartial',
      desc: '',
      args: [correct, partial, total],
    );
  }

  /// `, {count} partial`
  String partialAnswerCount(int count) {
    return Intl.message(
      ', $count partial',
      name: 'partialAnswerCount',
      desc: '',
      args: [count],
    );
  }

  /// `Card {current} of {total}`
  String cardProgress(int current, int total) {
    return Intl.message(
      'Card $current of $total',
      name: 'cardProgress',
      desc: '',
      args: [current, total],
    );
  }

  /// `{current} of {total}`
  String quickSpotProgress(int current, int total) {
    return Intl.message(
      '$current of $total',
      name: 'quickSpotProgress',
      desc: '',
      args: [current, total],
    );
  }

  /// `You got {correct} out of {total} right.`
  String correctAnswersSummary(int correct, int total) {
    return Intl.message(
      'You got $correct out of $total right.',
      name: 'correctAnswersSummary',
      desc: '',
      args: [correct, total],
    );
  }

  /// `You're so great! You've finished today's Decision Spot Challenge. Come back tomorrow for three new questions.`
  String get dailyDecisionSpotCompleted {
    return Intl.message(
      'You\'re so great! You\'ve finished today\'s Decision Spot Challenge. Come back tomorrow for three new questions.',
      name: 'dailyDecisionSpotCompleted',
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

  /// `Device scanning`
  String get deviceScanning2 {
    return Intl.message(
      'Device scanning',
      name: 'deviceScanning2',
      desc: '',
      args: [],
    );
  }

  /// `Port scanning`
  String get portScanning2 {
    return Intl.message(
      'Port scanning',
      name: 'portScanning2',
      desc: '',
      args: [],
    );
  }

  /// `Phishing scam link`
  String get phishingScamLink2 {
    return Intl.message(
      'Phishing scam link',
      name: 'phishingScamLink2',
      desc: '',
      args: [],
    );
  }

  /// `Text-based scam`
  String get textbasedScam2 {
    return Intl.message(
      'Text-based scam',
      name: 'textbasedScam2',
      desc: '',
      args: [],
    );
  }

  /// `DoS attack`
  String get dosAttack2 {
    return Intl.message('DoS attack', name: 'dosAttack2', desc: '', args: []);
  }

  /// `Password guessing`
  String get passwordGuessing {
    return Intl.message(
      'Password guessing',
      name: 'passwordGuessing',
      desc: '',
      args: [],
    );
  }

  /// `Current block status of recorded alerts`
  String get currentBlockStatusOfRecorded {
    return Intl.message(
      'Current block status of recorded alerts',
      name: 'currentBlockStatusOfRecorded',
      desc: '',
      args: [],
    );
  }

  /// `Share of alerts across six threats and others`
  String get shareOfAlertsAcrossSix {
    return Intl.message(
      'Share of alerts across six threats and others',
      name: 'shareOfAlertsAcrossSix',
      desc: '',
      args: [],
    );
  }

  /// `Alerts grouped by the day they were recorded`
  String get alertsGroupedByTheDay {
    return Intl.message(
      'Alerts grouped by the day they were recorded',
      name: 'alertsGroupedByTheDay',
      desc: '',
      args: [],
    );
  }

  /// `Each tier as a share of all recorded alerts`
  String get eachTierAsAShare {
    return Intl.message(
      'Each tier as a share of all recorded alerts',
      name: 'eachTierAsAShare',
      desc: '',
      args: [],
    );
  }

  /// `Daily alerts over the past 12 weeks`
  String get dailyAlertsOverThePast {
    return Intl.message(
      'Daily alerts over the past 12 weeks',
      name: 'dailyAlertsOverThePast',
      desc: '',
      args: [],
    );
  }

  /// `Daily activity across all recorded alerts`
  String get dailyActivityAcrossAllRecorded {
    return Intl.message(
      'Daily activity across all recorded alerts',
      name: 'dailyActivityAcrossAllRecorded',
      desc: '',
      args: [],
    );
  }

  /// `No alerts with timestamps to display`
  String get noAlertsWithTimestampsTo {
    return Intl.message(
      'No alerts with timestamps to display',
      name: 'noAlertsWithTimestampsTo',
      desc: '',
      args: [],
    );
  }

  /// `Correct and incorrect responses across all rounds`
  String get correctAndIncorrectResponsesAcross {
    return Intl.message(
      'Correct and incorrect responses across all rounds',
      name: 'correctAndIncorrectResponsesAcross',
      desc: '',
      args: [],
    );
  }

  /// `Unknown threat`
  String get unknownThreat {
    return Intl.message(
      'Unknown threat',
      name: 'unknownThreat',
      desc: '',
      args: [],
    );
  }

  /// `No swipes yet`
  String get noSwipesYet {
    return Intl.message(
      'No swipes yet',
      name: 'noSwipesYet',
      desc: '',
      args: [],
    );
  }

  /// `No activity yet`
  String get noActivityYet {
    return Intl.message(
      'No activity yet',
      name: 'noActivityYet',
      desc: '',
      args: [],
    );
  }

  /// `Mon - Fri`
  String get monFri {
    return Intl.message('Mon - Fri', name: 'monFri', desc: '', args: []);
  }

  /// `Sat - Sun`
  String get satSun {
    return Intl.message('Sat - Sun', name: 'satSun', desc: '', args: []);
  }

  /// `Block an IP address for the first time.`
  String get blockAnIpAddressFor {
    return Intl.message(
      'Block an IP address for the first time.',
      name: 'blockAnIpAddressFor',
      desc: '',
      args: [],
    );
  }

  /// `Unblock an IP address for the first time.`
  String get unblockAnIpAddressFor {
    return Intl.message(
      'Unblock an IP address for the first time.',
      name: 'unblockAnIpAddressFor',
      desc: '',
      args: [],
    );
  }

  /// `Complete 10 block or unblock actions.`
  String get complete10BlockOrUnblock {
    return Intl.message(
      'Complete 10 block or unblock actions.',
      name: 'complete10BlockOrUnblock',
      desc: '',
      args: [],
    );
  }

  /// `Complete 50 block or unblock actions.`
  String get complete50BlockOrUnblock {
    return Intl.message(
      'Complete 50 block or unblock actions.',
      name: 'complete50BlockOrUnblock',
      desc: '',
      args: [],
    );
  }

  /// `Complete 100 block or unblock actions.`
  String get complete100BlockOrUnblock {
    return Intl.message(
      'Complete 100 block or unblock actions.',
      name: 'complete100BlockOrUnblock',
      desc: '',
      args: [],
    );
  }

  /// `Complete 200 block or unblock actions.`
  String get complete200BlockOrUnblock {
    return Intl.message(
      'Complete 200 block or unblock actions.',
      name: 'complete200BlockOrUnblock',
      desc: '',
      args: [],
    );
  }

  /// `Complete 500 block or unblock actions.`
  String get complete500BlockOrUnblock {
    return Intl.message(
      'Complete 500 block or unblock actions.',
      name: 'complete500BlockOrUnblock',
      desc: '',
      args: [],
    );
  }

  /// `Reach 10 captured alerts.`
  String get reach10CapturedAlerts {
    return Intl.message(
      'Reach 10 captured alerts.',
      name: 'reach10CapturedAlerts',
      desc: '',
      args: [],
    );
  }

  /// `Reach 50 captured alerts.`
  String get reach50CapturedAlerts {
    return Intl.message(
      'Reach 50 captured alerts.',
      name: 'reach50CapturedAlerts',
      desc: '',
      args: [],
    );
  }

  /// `Reach 100 captured alerts.`
  String get reach100CapturedAlerts {
    return Intl.message(
      'Reach 100 captured alerts.',
      name: 'reach100CapturedAlerts',
      desc: '',
      args: [],
    );
  }

  /// `Reach 500 captured alerts.`
  String get reach500CapturedAlerts {
    return Intl.message(
      'Reach 500 captured alerts.',
      name: 'reach500CapturedAlerts',
      desc: '',
      args: [],
    );
  }

  /// `Reach 1,000 captured alerts.`
  String get reach1000CapturedAlerts {
    return Intl.message(
      'Reach 1,000 captured alerts.',
      name: 'reach1000CapturedAlerts',
      desc: '',
      args: [],
    );
  }

  /// `Answer your first Quick Test.`
  String get answerYourFirstQuickTest {
    return Intl.message(
      'Answer your first Quick Test.',
      name: 'answerYourFirstQuickTest',
      desc: '',
      args: [],
    );
  }

  /// `Answer 5 Quick Tests.`
  String get answer5QuickTests {
    return Intl.message(
      'Answer 5 Quick Tests.',
      name: 'answer5QuickTests',
      desc: '',
      args: [],
    );
  }

  /// `Answer 10 Quick Tests.`
  String get answer10QuickTests {
    return Intl.message(
      'Answer 10 Quick Tests.',
      name: 'answer10QuickTests',
      desc: '',
      args: [],
    );
  }

  /// `Answer 25 Quick Tests.`
  String get answer25QuickTests {
    return Intl.message(
      'Answer 25 Quick Tests.',
      name: 'answer25QuickTests',
      desc: '',
      args: [],
    );
  }

  /// `Answer 50 Quick Tests.`
  String get answer50QuickTests {
    return Intl.message(
      'Answer 50 Quick Tests.',
      name: 'answer50QuickTests',
      desc: '',
      args: [],
    );
  }

  /// `Answer 100 Quick Tests.`
  String get answer100QuickTests {
    return Intl.message(
      'Answer 100 Quick Tests.',
      name: 'answer100QuickTests',
      desc: '',
      args: [],
    );
  }

  /// `Answer 500 Quick Tests.`
  String get answer500QuickTests {
    return Intl.message(
      'Answer 500 Quick Tests.',
      name: 'answer500QuickTests',
      desc: '',
      args: [],
    );
  }

  /// `Answer 10 Swipe Safety scenarios correctly.`
  String get answer10SwipeSafetyScenarios {
    return Intl.message(
      'Answer 10 Swipe Safety scenarios correctly.',
      name: 'answer10SwipeSafetyScenarios',
      desc: '',
      args: [],
    );
  }

  /// `Answer 30 Swipe Safety scenarios correctly.`
  String get answer30SwipeSafetyScenarios {
    return Intl.message(
      'Answer 30 Swipe Safety scenarios correctly.',
      name: 'answer30SwipeSafetyScenarios',
      desc: '',
      args: [],
    );
  }

  /// `Answer 50 Swipe Safety scenarios correctly.`
  String get answer50SwipeSafetyScenarios {
    return Intl.message(
      'Answer 50 Swipe Safety scenarios correctly.',
      name: 'answer50SwipeSafetyScenarios',
      desc: '',
      args: [],
    );
  }

  /// `Answer 100 Swipe Safety scenarios correctly.`
  String get answer100SwipeSafetyScenarios {
    return Intl.message(
      'Answer 100 Swipe Safety scenarios correctly.',
      name: 'answer100SwipeSafetyScenarios',
      desc: '',
      args: [],
    );
  }

  /// `Answer 200 Swipe Safety scenarios correctly.`
  String get answer200SwipeSafetyScenarios {
    return Intl.message(
      'Answer 200 Swipe Safety scenarios correctly.',
      name: 'answer200SwipeSafetyScenarios',
      desc: '',
      args: [],
    );
  }

  /// `Swipe 10 Swipe Safety scenarios.`
  String get swipe10SwipeSafetyScenarios {
    return Intl.message(
      'Swipe 10 Swipe Safety scenarios.',
      name: 'swipe10SwipeSafetyScenarios',
      desc: '',
      args: [],
    );
  }

  /// `Swipe 50 Swipe Safety scenarios.`
  String get swipe50SwipeSafetyScenarios {
    return Intl.message(
      'Swipe 50 Swipe Safety scenarios.',
      name: 'swipe50SwipeSafetyScenarios',
      desc: '',
      args: [],
    );
  }

  /// `Swipe 100 Swipe Safety scenarios.`
  String get swipe100SwipeSafetyScenarios {
    return Intl.message(
      'Swipe 100 Swipe Safety scenarios.',
      name: 'swipe100SwipeSafetyScenarios',
      desc: '',
      args: [],
    );
  }

  /// `Swipe 500 Swipe Safety scenarios.`
  String get swipe500SwipeSafetyScenarios {
    return Intl.message(
      'Swipe 500 Swipe Safety scenarios.',
      name: 'swipe500SwipeSafetyScenarios',
      desc: '',
      args: [],
    );
  }

  /// `Swipe 1,000 Swipe Safety scenarios.`
  String get swipe1000SwipeSafetyScenarios {
    return Intl.message(
      'Swipe 1,000 Swipe Safety scenarios.',
      name: 'swipe1000SwipeSafetyScenarios',
      desc: '',
      args: [],
    );
  }

  /// `Finish the daily Decision Spot Challenge once.`
  String get finishTheDailyDecisionSpot {
    return Intl.message(
      'Finish the daily Decision Spot Challenge once.',
      name: 'finishTheDailyDecisionSpot',
      desc: '',
      args: [],
    );
  }

  /// `Finish the daily Decision Spot Challenge 5 times.`
  String get finishTheDailyDecisionSpot2 {
    return Intl.message(
      'Finish the daily Decision Spot Challenge 5 times.',
      name: 'finishTheDailyDecisionSpot2',
      desc: '',
      args: [],
    );
  }

  /// `Finish the daily Decision Spot Challenge 10 times.`
  String get finishTheDailyDecisionSpot3 {
    return Intl.message(
      'Finish the daily Decision Spot Challenge 10 times.',
      name: 'finishTheDailyDecisionSpot3',
      desc: '',
      args: [],
    );
  }

  /// `Finish the daily Decision Spot Challenge 50 times.`
  String get finishTheDailyDecisionSpot4 {
    return Intl.message(
      'Finish the daily Decision Spot Challenge 50 times.',
      name: 'finishTheDailyDecisionSpot4',
      desc: '',
      args: [],
    );
  }

  /// `Finish the daily Decision Spot Challenge 100 times.`
  String get finishTheDailyDecisionSpot5 {
    return Intl.message(
      'Finish the daily Decision Spot Challenge 100 times.',
      name: 'finishTheDailyDecisionSpot5',
      desc: '',
      args: [],
    );
  }

  /// `Finish the daily Decision Spot Challenge 500 times.`
  String get finishTheDailyDecisionSpot6 {
    return Intl.message(
      'Finish the daily Decision Spot Challenge 500 times.',
      name: 'finishTheDailyDecisionSpot6',
      desc: '',
      args: [],
    );
  }

  /// `Replay the Decision Spot questions once.`
  String get replayTheDecisionSpotQuestions {
    return Intl.message(
      'Replay the Decision Spot questions once.',
      name: 'replayTheDecisionSpotQuestions',
      desc: '',
      args: [],
    );
  }

  /// `Replay the Decision Spot questions 5 times.`
  String get replayTheDecisionSpotQuestions2 {
    return Intl.message(
      'Replay the Decision Spot questions 5 times.',
      name: 'replayTheDecisionSpotQuestions2',
      desc: '',
      args: [],
    );
  }

  /// `Replay the Decision Spot questions 10 times.`
  String get replayTheDecisionSpotQuestions3 {
    return Intl.message(
      'Replay the Decision Spot questions 10 times.',
      name: 'replayTheDecisionSpotQuestions3',
      desc: '',
      args: [],
    );
  }

  /// `Replay the Decision Spot questions 50 times.`
  String get replayTheDecisionSpotQuestions4 {
    return Intl.message(
      'Replay the Decision Spot questions 50 times.',
      name: 'replayTheDecisionSpotQuestions4',
      desc: '',
      args: [],
    );
  }

  /// `Replay the Decision Spot questions 100 times.`
  String get replayTheDecisionSpotQuestions5 {
    return Intl.message(
      'Replay the Decision Spot questions 100 times.',
      name: 'replayTheDecisionSpotQuestions5',
      desc: '',
      args: [],
    );
  }

  /// `Replay the Decision Spot questions 200 times.`
  String get replayTheDecisionSpotQuestions6 {
    return Intl.message(
      'Replay the Decision Spot questions 200 times.',
      name: 'replayTheDecisionSpotQuestions6',
      desc: '',
      args: [],
    );
  }

  /// `Unable to load Swipe Safety progress`
  String get unableToLoadSwipeSafety {
    return Intl.message(
      'Unable to load Swipe Safety progress',
      name: 'unableToLoadSwipeSafety',
      desc: '',
      args: [],
    );
  }

  /// `Unable to load badge progress`
  String get unableToLoadBadgeProgress {
    return Intl.message(
      'Unable to load badge progress',
      name: 'unableToLoadBadgeProgress',
      desc: '',
      args: [],
    );
  }

  /// `Unable to load alert count`
  String get unableToLoadAlertCount {
    return Intl.message(
      'Unable to load alert count',
      name: 'unableToLoadAlertCount',
      desc: '',
      args: [],
    );
  }

  /// `Completed today`
  String get completedToday {
    return Intl.message(
      'Completed today',
      name: 'completedToday',
      desc: '',
      args: [],
    );
  }

  /// `Navigate to play`
  String get navigateToPlay {
    return Intl.message(
      'Navigate to play',
      name: 'navigateToPlay',
      desc: '',
      args: [],
    );
  }

  /// `Strong protection`
  String get strongProtection {
    return Intl.message(
      'Strong protection',
      name: 'strongProtection',
      desc: '',
      args: [],
    );
  }

  /// `Stay alert`
  String get stayAlert {
    return Intl.message('Stay alert', name: 'stayAlert', desc: '', args: []);
  }

  /// `Threat level elevated`
  String get threatLevelElevated {
    return Intl.message(
      'Threat level elevated',
      name: 'threatLevelElevated',
      desc: '',
      args: [],
    );
  }

  /// `Your network is currently safe.`
  String get yourNetworkIsCurrentlySafe {
    return Intl.message(
      'Your network is currently safe.',
      name: 'yourNetworkIsCurrentlySafe',
      desc: '',
      args: [],
    );
  }

  /// `Your network needs attention.`
  String get yourNetworkNeedsAttention {
    return Intl.message(
      'Your network needs attention.',
      name: 'yourNetworkNeedsAttention',
      desc: '',
      args: [],
    );
  }

  /// `Your network is at elevated risk.`
  String get yourNetworkIsAtElevated {
    return Intl.message(
      'Your network is at elevated risk.',
      name: 'yourNetworkIsAtElevated',
      desc: '',
      args: [],
    );
  }

  /// `No threats in the last 10 minutes`
  String get noThreatsInTheLast {
    return Intl.message(
      'No threats in the last 10 minutes',
      name: 'noThreatsInTheLast',
      desc: '',
      args: [],
    );
  }

  /// `Alerts captured`
  String get alertsCaptured {
    return Intl.message(
      'Alerts captured',
      name: 'alertsCaptured',
      desc: '',
      args: [],
    );
  }

  /// `IPS blocked`
  String get ipsBlocked {
    return Intl.message('IPS blocked', name: 'ipsBlocked', desc: '', args: []);
  }

  /// `Unknown source`
  String get unknownSource {
    return Intl.message(
      'Unknown source',
      name: 'unknownSource',
      desc: '',
      args: [],
    );
  }

  /// `No recent threats`
  String get noRecentThreats {
    return Intl.message(
      'No recent threats',
      name: 'noRecentThreats',
      desc: '',
      args: [],
    );
  }

  /// `Threat detected`
  String get threatDetected {
    return Intl.message(
      'Threat detected',
      name: 'threatDetected',
      desc: '',
      args: [],
    );
  }

  /// `IPS BLOCKED`
  String get ipsBlocked2 {
    return Intl.message('IPS BLOCKED', name: 'ipsBlocked2', desc: '', args: []);
  }

  /// `NOT BLOCKED`
  String get notBlocked {
    return Intl.message('NOT BLOCKED', name: 'notBlocked', desc: '', args: []);
  }

  /// `Blocked by firewall`
  String get blockedByFirewall {
    return Intl.message(
      'Blocked by firewall',
      name: 'blockedByFirewall',
      desc: '',
      args: [],
    );
  }

  /// `Not blocked`
  String get notBlocked2 {
    return Intl.message('Not blocked', name: 'notBlocked2', desc: '', args: []);
  }

  /// `Threat Detected`
  String get threatDetected2 {
    return Intl.message(
      'Threat Detected',
      name: 'threatDetected2',
      desc: '',
      args: [],
    );
  }

  /// `Attackers send a large number of ICMP Echo Request packets to your public or local IP address. If your device responds, the attacker confirms that the IP is active and can then proceed with port scanning or exploitation.`
  String get attackersSendALargeNumber {
    return Intl.message(
      'Attackers send a large number of ICMP Echo Request packets to your public or local IP address. If your device responds, the attacker confirms that the IP is active and can then proceed with port scanning or exploitation.',
      name: 'attackersSendALargeNumber',
      desc: '',
      args: [],
    );
  }

  /// `If your personal computer or server keeps responding to ping probes on the public internet, what is the main potential security risk?`
  String get ifYourPersonalComputerOr {
    return Intl.message(
      'If your personal computer or server keeps responding to ping probes on the public internet, what is the main potential security risk?',
      name: 'ifYourPersonalComputerOr',
      desc: '',
      args: [],
    );
  }

  /// `A. This will directly damage the computer GPU hardware`
  String get aThisWillDirectlyDamage {
    return Intl.message(
      'A. This will directly damage the computer GPU hardware',
      name: 'aThisWillDirectlyDamage',
      desc: '',
      args: [],
    );
  }

  /// `B. It exposes the host as online and makes it vulnerable to DDoS or further scanning`
  String get bItExposesTheHost {
    return Intl.message(
      'B. It exposes the host as online and makes it vulnerable to DDoS or further scanning',
      name: 'bItExposesTheHost',
      desc: '',
      args: [],
    );
  }

  /// `C. It will automatically leak mobile banking passwords`
  String get cItWillAutomaticallyLeak {
    return Intl.message(
      'C. It will automatically leak mobile banking passwords',
      name: 'cItWillAutomaticallyLeak',
      desc: '',
      args: [],
    );
  }

  /// `Finish learning`
  String get finishLearning {
    return Intl.message(
      'Finish learning',
      name: 'finishLearning',
      desc: '',
      args: [],
    );
  }

  /// `Submit answer`
  String get submitAnswer {
    return Intl.message(
      'Submit answer',
      name: 'submitAnswer',
      desc: '',
      args: [],
    );
  }

  /// `Recognize social-engineering tricks, read Snort alert severity, and choose practical steps that protect your accounts and devices.`
  String get recognizeSocialengineeringTricksReadSn {
    return Intl.message(
      'Recognize social-engineering tricks, read Snort alert severity, and choose practical steps that protect your accounts and devices.',
      name: 'recognizeSocialengineeringTricksReadSn',
      desc: '',
      args: [],
    );
  }

  /// `Look for pressure, impersonation, and suspicious links`
  String get lookForPressureImpersonationAnd {
    return Intl.message(
      'Look for pressure, impersonation, and suspicious links',
      name: 'lookForPressureImpersonationAnd',
      desc: '',
      args: [],
    );
  }

  /// `This project groups detected activity into three tiers: Tier 1 records lower-severity reconnaissance such as port probing; Tier 2 highlights patterns such as text-based scams; Tier 3 represents higher-severity activity such as flooding, where the IPS may block traffic. Read the alert details and blocked status together.`
  String get thisProjectGroupsDetectedActivity {
    return Intl.message(
      'This project groups detected activity into three tiers: Tier 1 records lower-severity reconnaissance such as port probing; Tier 2 highlights patterns such as text-based scams; Tier 3 represents higher-severity activity such as flooding, where the IPS may block traffic. Read the alert details and blocked status together.',
      name: 'thisProjectGroupsDetectedActivity',
      desc: '',
      args: [],
    );
  }

  /// `Pause, verify, protect, and report`
  String get pauseVerifyProtectAndReport {
    return Intl.message(
      'Pause, verify, protect, and report',
      name: 'pauseVerifyProtectAndReport',
      desc: '',
      args: [],
    );
  }

  /// `Practice detection and prevention responsibly`
  String get practiceDetectionAndPreventionResponsi {
    return Intl.message(
      'Practice detection and prevention responsibly',
      name: 'practiceDetectionAndPreventionResponsi',
      desc: '',
      args: [],
    );
  }

  /// `Urgent threat designed to rush you`
  String get urgentThreatDesignedToRush {
    return Intl.message(
      'Urgent threat designed to rush you',
      name: 'urgentThreatDesignedToRush',
      desc: '',
      args: [],
    );
  }

  /// `Unexpected link asking you to act`
  String get unexpectedLinkAskingYouTo {
    return Intl.message(
      'Unexpected link asking you to act',
      name: 'unexpectedLinkAskingYouTo',
      desc: '',
      args: [],
    );
  }

  /// `Safer move: open the official app yourself`
  String get saferMoveOpenTheOfficial {
    return Intl.message(
      'Safer move: open the official app yourself',
      name: 'saferMoveOpenTheOfficial',
      desc: '',
      args: [],
    );
  }

  /// `Snort detection`
  String get snortDetection {
    return Intl.message(
      'Snort detection',
      name: 'snortDetection',
      desc: '',
      args: [],
    );
  }

  /// `Clear alerts`
  String get clearAlerts {
    return Intl.message(
      'Clear alerts',
      name: 'clearAlerts',
      desc: '',
      args: [],
    );
  }

  /// `IPS response`
  String get ipsResponse {
    return Intl.message(
      'IPS response',
      name: 'ipsResponse',
      desc: '',
      args: [],
    );
  }

  /// `Scam resilience`
  String get scamResilience {
    return Intl.message(
      'Scam resilience',
      name: 'scamResilience',
      desc: '',
      args: [],
    );
  }

  /// `Experience Level`
  String get experienceLevel {
    return Intl.message(
      'Experience Level',
      name: 'experienceLevel',
      desc: '',
      args: [],
    );
  }

  /// `View all ranks and their score ranges.`
  String get viewAllRanksAndTheir {
    return Intl.message(
      'View all ranks and their score ranges.',
      name: 'viewAllRanksAndTheir',
      desc: '',
      args: [],
    );
  }

  /// `Highest rank`
  String get highestRank {
    return Intl.message(
      'Highest rank',
      name: 'highestRank',
      desc: '',
      args: [],
    );
  }

  /// `Not played yet`
  String get notPlayedYet {
    return Intl.message(
      'Not played yet',
      name: 'notPlayedYet',
      desc: '',
      args: [],
    );
  }

  /// `Close the rank list.`
  String get closeTheRankList {
    return Intl.message(
      'Close the rank list.',
      name: 'closeTheRankList',
      desc: '',
      args: [],
    );
  }

  /// `Password guessing attack`
  String get passwordGuessingAttack2 {
    return Intl.message(
      'Password guessing attack',
      name: 'passwordGuessingAttack2',
      desc: '',
      args: [],
    );
  }

  /// `Round complete`
  String get roundComplete2 {
    return Intl.message(
      'Round complete',
      name: 'roundComplete2',
      desc: '',
      args: [],
    );
  }

  /// `See my score`
  String get seeMyScore {
    return Intl.message('See my score', name: 'seeMyScore', desc: '', args: []);
  }

  /// `Next card`
  String get nextCard {
    return Intl.message('Next card', name: 'nextCard', desc: '', args: []);
  }

  /// `Good call!`
  String get goodCall {
    return Intl.message('Good call!', name: 'goodCall', desc: '', args: []);
  }

  /// `Here is the safer read`
  String get hereIsTheSaferRead {
    return Intl.message(
      'Here is the safer read',
      name: 'hereIsTheSaferRead',
      desc: '',
      args: [],
    );
  }

  /// `Try this: {action}`
  String tryThis(Object action) {
    return Intl.message(
      'Try this: $action',
      name: 'tryThis',
      desc: '',
      args: [action],
    );
  }

  /// `Play again`
  String get playAgain {
    return Intl.message('Play again', name: 'playAgain', desc: '', args: []);
  }

  /// `You're so great! You've finished today's Decision Spot Challenge. Come back tomorrow for three new questions.`
  String get decisionSpotCompleteMessage {
    return Intl.message(
      'You\'re so great! You\'ve finished today\'s Decision Spot Challenge. Come back tomorrow for three new questions.',
      name: 'decisionSpotCompleteMessage',
      desc: '',
      args: [],
    );
  }

  /// `Finish today's challenge`
  String get finishTodaysChallenge {
    return Intl.message(
      'Finish today\'s challenge',
      name: 'finishTodaysChallenge',
      desc: '',
      args: [],
    );
  }

  /// `{points} XP earned`
  String xpEarned(Object points) {
    return Intl.message(
      '$points XP earned',
      name: 'xpEarned',
      desc: '',
      args: [points],
    );
  }

  /// `Could not load today's challenge: {error}`
  String challengeLoadFailed(Object error) {
    return Intl.message(
      'Could not load today\'s challenge: $error',
      name: 'challengeLoadFailed',
      desc: '',
      args: [error],
    );
  }

  /// `Your answer or XP could not be saved. Please try again. ({error})`
  String challengeAnswerSaveFailed(Object error) {
    return Intl.message(
      'Your answer or XP could not be saved. Please try again. ($error)',
      name: 'challengeAnswerSaveFailed',
      desc: '',
      args: [error],
    );
  }

  /// `Could not save your challenge progress. Please try again. ({error})`
  String challengeProgressSaveFailed(Object error) {
    return Intl.message(
      'Could not save your challenge progress. Please try again. ($error)',
      name: 'challengeProgressSaveFailed',
      desc: '',
      args: [error],
    );
  }

  /// `Could not identify this review. Please restart it.`
  String get challengeReviewIdentifyFailed {
    return Intl.message(
      'Could not identify this review. Please restart it.',
      name: 'challengeReviewIdentifyFailed',
      desc: '',
      args: [],
    );
  }

  /// `Could not save your review badge progress. Please try again. ({error})`
  String challengeReviewBadgeSaveFailed(Object error) {
    return Intl.message(
      'Could not save your review badge progress. Please try again. ($error)',
      name: 'challengeReviewBadgeSaveFailed',
      desc: '',
      args: [error],
    );
  }

  /// `{current} of {total}`
  String questionProgress(Object current, Object total) {
    return Intl.message(
      '$current of $total',
      name: 'questionProgress',
      desc: '',
      args: [current, total],
    );
  }

  /// `The daily challenge progress could not be saved.`
  String get theDailyChallengeProgressCould {
    return Intl.message(
      'The daily challenge progress could not be saved.',
      name: 'theDailyChallengeProgressCould',
      desc: '',
      args: [],
    );
  }

  /// `Could not identify this review. Please restart it.`
  String get couldNotIdentifyThisReview {
    return Intl.message(
      'Could not identify this review. Please restart it.',
      name: 'couldNotIdentifyThisReview',
      desc: '',
      args: [],
    );
  }

  /// `Correct answer`
  String get correctAnswer {
    return Intl.message(
      'Correct answer',
      name: 'correctAnswer',
      desc: '',
      args: [],
    );
  }

  /// `Partly correct`
  String get partlyCorrect {
    return Intl.message(
      'Partly correct',
      name: 'partlyCorrect',
      desc: '',
      args: [],
    );
  }

  /// `Incorrect answer`
  String get incorrectAnswer {
    return Intl.message(
      'Incorrect answer',
      name: 'incorrectAnswer',
      desc: '',
      args: [],
    );
  }

  /// `Finish review`
  String get finishReview {
    return Intl.message(
      'Finish review',
      name: 'finishReview',
      desc: '',
      args: [],
    );
  }

  /// `Next question`
  String get nextQuestion {
    return Intl.message(
      'Next question',
      name: 'nextQuestion',
      desc: '',
      args: [],
    );
  }

  /// `Reset to current month`
  String get resetToCurrentMonth {
    return Intl.message(
      'Reset to current month',
      name: 'resetToCurrentMonth',
      desc: '',
      args: [],
    );
  }

  /// `Reset filters`
  String get resetFilters {
    return Intl.message(
      'Reset filters',
      name: 'resetFilters',
      desc: '',
      args: [],
    );
  }

  /// `No alerts yet. The system is running safely.`
  String get noAlertsYetTheSystem {
    return Intl.message(
      'No alerts yet. The system is running safely.',
      name: 'noAlertsYetTheSystem',
      desc: '',
      args: [],
    );
  }

  /// `No threat logs match this date and filter.`
  String get noThreatLogsMatchThis {
    return Intl.message(
      'No threat logs match this date and filter.',
      name: 'noThreatLogsMatchThis',
      desc: '',
      args: [],
    );
  }

  /// `Unknown time`
  String get unknownTime {
    return Intl.message(
      'Unknown time',
      name: 'unknownTime',
      desc: '',
      args: [],
    );
  }

  /// `Just now`
  String get justNow {
    return Intl.message('Just now', name: 'justNow', desc: '', args: []);
  }

  /// `Not recorded`
  String get notRecorded {
    return Intl.message(
      'Not recorded',
      name: 'notRecorded',
      desc: '',
      args: [],
    );
  }

  /// `Message cannot be empty.`
  String get messageCannotBeEmpty {
    return Intl.message(
      'Message cannot be empty.',
      name: 'messageCannotBeEmpty',
      desc: '',
      args: [],
    );
  }

  /// `AI response did not contain JSON.`
  String get aiResponseDidNotContain {
    return Intl.message(
      'AI response did not contain JSON.',
      name: 'aiResponseDidNotContain',
      desc: '',
      args: [],
    );
  }

  /// `AI response was not a JSON object.`
  String get aiResponseWasNotA {
    return Intl.message(
      'AI response was not a JSON object.',
      name: 'aiResponseWasNotA',
      desc: '',
      args: [],
    );
  }

  /// `AI response had an invalid risk level.`
  String get aiResponseHadAnInvalid {
    return Intl.message(
      'AI response had an invalid risk level.',
      name: 'aiResponseHadAnInvalid',
      desc: '',
      args: [],
    );
  }

  /// `AI response omitted required guidance.`
  String get aiResponseOmittedRequiredGuidance {
    return Intl.message(
      'AI response omitted required guidance.',
      name: 'aiResponseOmittedRequiredGuidance',
      desc: '',
      args: [],
    );
  }

  /// `AI response contained an invalid list.`
  String get aiResponseContainedAnInvalid {
    return Intl.message(
      'AI response contained an invalid list.',
      name: 'aiResponseContainedAnInvalid',
      desc: '',
      args: [],
    );
  }

  /// `The message mentions sending money or making a bank transfer.`
  String get theMessageMentionsSendingMoney {
    return Intl.message(
      'The message mentions sending money or making a bank transfer.',
      name: 'theMessageMentionsSendingMoney',
      desc: '',
      args: [],
    );
  }

  /// `It refers to an OTP, TAC, or verification code.`
  String get itRefersToAnOtp {
    return Intl.message(
      'It refers to an OTP, TAC, or verification code.',
      name: 'itRefersToAnOtp',
      desc: '',
      args: [],
    );
  }

  /// `It contains a prize, lottery, or unusually attractive job lure.`
  String get itContainsAPrizeLottery {
    return Intl.message(
      'It contains a prize, lottery, or unusually attractive job lure.',
      name: 'itContainsAPrizeLottery',
      desc: '',
      args: [],
    );
  }

  /// `It includes a shortened link that hides the destination.`
  String get itIncludesAShortenedLink {
    return Intl.message(
      'It includes a shortened link that hides the destination.',
      name: 'itIncludesAShortenedLink',
      desc: '',
      args: [],
    );
  }

  /// `No common scam keywords or shortened links were detected.`
  String get noCommonScamKeywordsOr {
    return Intl.message(
      'No common scam keywords or shortened links were detected.',
      name: 'noCommonScamKeywordsOr',
      desc: '',
      args: [],
    );
  }

  /// `Automated checks can miss context, impersonation, or new tactics.`
  String get automatedChecksCanMissContext {
    return Intl.message(
      'Automated checks can miss context, impersonation, or new tactics.',
      name: 'automatedChecksCanMissContext',
      desc: '',
      args: [],
    );
  }

  /// `A keyword match alone does not prove that a message is a scam.`
  String get aKeywordMatchAloneDoes {
    return Intl.message(
      'A keyword match alone does not prove that a message is a scam.',
      name: 'aKeywordMatchAloneDoes',
      desc: '',
      args: [],
    );
  }

  /// `Verify the request through the official app, website, or a contact you already trust.`
  String get verifyTheRequestThroughThe {
    return Intl.message(
      'Verify the request through the official app, website, or a contact you already trust.',
      name: 'verifyTheRequestThroughThe',
      desc: '',
      args: [],
    );
  }

  /// `Avoid the shortened link; visit the official website directly.`
  String get avoidTheShortenedLinkVisit {
    return Intl.message(
      'Avoid the shortened link; visit the official website directly.',
      name: 'avoidTheShortenedLinkVisit',
      desc: '',
      args: [],
    );
  }

  /// `Pancingan data`
  String get pancinganData {
    return Intl.message(
      'Pancingan data',
      name: 'pancinganData',
      desc: '',
      args: [],
    );
  }

  /// `BANK: Unusual activity detected. Verify your account now at `
  String get bankUnusualActivityDetectedVerify {
    return Intl.message(
      'BANK: Unusual activity detected. Verify your account now at ',
      name: 'bankUnusualActivityDetectedVerify',
      desc: '',
      args: [],
    );
  }

  /// `BANK: Aktiviti luar biasa dikesan. Sahkan akaun anda sekarang di `
  String get bankAktivitiLuarBiasaDikesan {
    return Intl.message(
      'BANK: Aktiviti luar biasa dikesan. Sahkan akaun anda sekarang di ',
      name: 'bankAktivitiLuarBiasaDikesan',
      desc: '',
      args: [],
    );
  }

  /// `Urgent threat and an unfamiliar link`
  String get urgentThreatAndAnUnfamiliar {
    return Intl.message(
      'Urgent threat and an unfamiliar link',
      name: 'urgentThreatAndAnUnfamiliar',
      desc: '',
      args: [],
    );
  }

  /// `A bank should never ask you to send a one-time code in a message`
  String get aBankShouldNeverAsk {
    return Intl.message(
      'A bank should never ask you to send a one-time code in a message',
      name: 'aBankShouldNeverAsk',
      desc: '',
      args: [],
    );
  }

  /// `Ancaman segera dan pautan yang tidak dikenali`
  String get ancamanSegeraDanPautanYang {
    return Intl.message(
      'Ancaman segera dan pautan yang tidak dikenali',
      name: 'ancamanSegeraDanPautanYang',
      desc: '',
      args: [],
    );
  }

  /// `Bank tidak sepatutnya meminta kod sekali guna melalui mesej`
  String get bankTidakSepatutnyaMemintaKod {
    return Intl.message(
      'Bank tidak sepatutnya meminta kod sekali guna melalui mesej',
      name: 'bankTidakSepatutnyaMemintaKod',
      desc: '',
      args: [],
    );
  }

  /// `Do not open the link or share a code. Check your account in the `
  String get doNotOpenTheLink {
    return Intl.message(
      'Do not open the link or share a code. Check your account in the ',
      name: 'doNotOpenTheLink',
      desc: '',
      args: [],
    );
  }

  /// `Jangan buka pautan atau kongsi kod. Semak akaun melalui aplikasi `
  String get janganBukaPautanAtauKongsi {
    return Intl.message(
      'Jangan buka pautan atau kongsi kod. Semak akaun melalui aplikasi ',
      name: 'janganBukaPautanAtauKongsi',
      desc: '',
      args: [],
    );
  }

  /// `Remote student job: earn RM500 a day with no experience. Pay an `
  String get remoteStudentJobEarnRm500 {
    return Intl.message(
      'Remote student job: earn RM500 a day with no experience. Pay an ',
      name: 'remoteStudentJobEarnRm500',
      desc: '',
      args: [],
    );
  }

  /// `RM80 registration fee by e-wallet today to reserve your place.`
  String get rm80RegistrationFeeByEwallet {
    return Intl.message(
      'RM80 registration fee by e-wallet today to reserve your place.',
      name: 'rm80RegistrationFeeByEwallet',
      desc: '',
      args: [],
    );
  }

  /// `Kerja pelajar dari rumah: jana RM500 sehari tanpa pengalaman. `
  String get kerjaPelajarDariRumahJana {
    return Intl.message(
      'Kerja pelajar dari rumah: jana RM500 sehari tanpa pengalaman. ',
      name: 'kerjaPelajarDariRumahJana',
      desc: '',
      args: [],
    );
  }

  /// `Bayar yuran pendaftaran RM80 melalui e-dompet hari ini untuk `
  String get bayarYuranPendaftaranRm80Melalui {
    return Intl.message(
      'Bayar yuran pendaftaran RM80 melalui e-dompet hari ini untuk ',
      name: 'bayarYuranPendaftaranRm80Melalui',
      desc: '',
      args: [],
    );
  }

  /// `Unusually high pay and pressure to act quickly`
  String get unusuallyHighPayAndPressure {
    return Intl.message(
      'Unusually high pay and pressure to act quickly',
      name: 'unusuallyHighPayAndPressure',
      desc: '',
      args: [],
    );
  }

  /// `An upfront fee is requested through an informal payment channel`
  String get anUpfrontFeeIsRequested {
    return Intl.message(
      'An upfront fee is requested through an informal payment channel',
      name: 'anUpfrontFeeIsRequested',
      desc: '',
      args: [],
    );
  }

  /// `Gaji luar biasa tinggi dan desakan untuk bertindak segera`
  String get gajiLuarBiasaTinggiDan {
    return Intl.message(
      'Gaji luar biasa tinggi dan desakan untuk bertindak segera',
      name: 'gajiLuarBiasaTinggiDan',
      desc: '',
      args: [],
    );
  }

  /// `Bayaran pendahuluan diminta melalui saluran pembayaran tidak rasmi`
  String get bayaranPendahuluanDimintaMelaluiSalura {
    return Intl.message(
      'Bayaran pendahuluan diminta melalui saluran pembayaran tidak rasmi',
      name: 'bayaranPendahuluanDimintaMelaluiSalura',
      desc: '',
      args: [],
    );
  }

  /// `Do not pay. Verify the employer using contact details from its `
  String get doNotPayVerifyThe {
    return Intl.message(
      'Do not pay. Verify the employer using contact details from its ',
      name: 'doNotPayVerifyThe',
      desc: '',
      args: [],
    );
  }

  /// `Jangan bayar. Sahkan majikan melalui maklumat di laman web rasmi `
  String get janganBayarSahkanMajikanMelalui {
    return Intl.message(
      'Jangan bayar. Sahkan majikan melalui maklumat di laman web rasmi ',
      name: 'janganBayarSahkanMajikanMelalui',
      desc: '',
      args: [],
    );
  }

  /// `A voice note that sounds like your cousin says they are stranded `
  String get aVoiceNoteThatSounds {
    return Intl.message(
      'A voice note that sounds like your cousin says they are stranded ',
      name: 'aVoiceNoteThatSounds',
      desc: '',
      args: [],
    );
  }

  /// `Nota suara yang kedengaran seperti sepupu anda mengatakan mereka `
  String get notaSuaraYangKedengaranSeperti {
    return Intl.message(
      'Nota suara yang kedengaran seperti sepupu anda mengatakan mereka ',
      name: 'notaSuaraYangKedengaranSeperti',
      desc: '',
      args: [],
    );
  }

  /// `An urgent request for money and pressure to avoid a call`
  String get anUrgentRequestForMoney {
    return Intl.message(
      'An urgent request for money and pressure to avoid a call',
      name: 'anUrgentRequestForMoney',
      desc: '',
      args: [],
    );
  }

  /// `A familiar voice can be cloned; voice alone is not proof of identity`
  String get aFamiliarVoiceCanBe {
    return Intl.message(
      'A familiar voice can be cloned; voice alone is not proof of identity',
      name: 'aFamiliarVoiceCanBe',
      desc: '',
      args: [],
    );
  }

  /// `Permintaan wang segera dan desakan supaya tidak menelefon`
  String get permintaanWangSegeraDanDesakan {
    return Intl.message(
      'Permintaan wang segera dan desakan supaya tidak menelefon',
      name: 'permintaanWangSegeraDanDesakan',
      desc: '',
      args: [],
    );
  }

  /// `Suara yang dikenali boleh ditiru; suara sahaja bukan bukti identiti`
  String get suaraYangDikenaliBolehDitiru {
    return Intl.message(
      'Suara yang dikenali boleh ditiru; suara sahaja bukan bukti identiti',
      name: 'suaraYangDikenaliBolehDitiru',
      desc: '',
      args: [],
    );
  }

  /// `Pause the transfer. Contact your cousin or another family member `
  String get pauseTheTransferContactYour {
    return Intl.message(
      'Pause the transfer. Contact your cousin or another family member ',
      name: 'pauseTheTransferContactYour',
      desc: '',
      args: [],
    );
  }

  /// `Tangguhkan pemindahan wang. Hubungi sepupu atau ahli keluarga lain `
  String get tangguhkanPemindahanWangHubungiSepupu {
    return Intl.message(
      'Tangguhkan pemindahan wang. Hubungi sepupu atau ahli keluarga lain ',
      name: 'tangguhkanPemindahanWangHubungiSepupu',
      desc: '',
      args: [],
    );
  }

  /// `Maklumat palsu`
  String get maklumatPalsu {
    return Intl.message(
      'Maklumat palsu',
      name: 'maklumatPalsu',
      desc: '',
      args: [],
    );
  }

  /// `A forwarded screenshot claims every Malaysian can collect RM1,000 `
  String get aForwardedScreenshotClaimsEvery {
    return Intl.message(
      'A forwarded screenshot claims every Malaysian can collect RM1,000 ',
      name: 'aForwardedScreenshotClaimsEvery',
      desc: '',
      args: [],
    );
  }

  /// `Tangkapan skrin yang dikongsi semula mendakwa setiap rakyat `
  String get tangkapanSkrinYangDikongsiSemula {
    return Intl.message(
      'Tangkapan skrin yang dikongsi semula mendakwa setiap rakyat ',
      name: 'tangkapanSkrinYangDikongsiSemula',
      desc: '',
      args: [],
    );
  }

  /// `Malaysia boleh menerima RM1,000 hari ini. Tiada tarikh, sumber `
  String get malaysiaBolehMenerimaRm1000Hari {
    return Intl.message(
      'Malaysia boleh menerima RM1,000 hari ini. Tiada tarikh, sumber ',
      name: 'malaysiaBolehMenerimaRm1000Hari',
      desc: '',
      args: [],
    );
  }

  /// `Kongsi sebelum tengah malam!`
  String get kongsiSebelumTengahMalam {
    return Intl.message(
      'Kongsi sebelum tengah malam!',
      name: 'kongsiSebelumTengahMalam',
      desc: '',
      args: [],
    );
  }

  /// `No source or date is provided`
  String get noSourceOrDateIs {
    return Intl.message(
      'No source or date is provided',
      name: 'noSourceOrDateIs',
      desc: '',
      args: [],
    );
  }

  /// `A share-now demand is not evidence that the claim is true`
  String get aSharenowDemandIsNot {
    return Intl.message(
      'A share-now demand is not evidence that the claim is true',
      name: 'aSharenowDemandIsNot',
      desc: '',
      args: [],
    );
  }

  /// `Tiada sumber atau tarikh diberikan`
  String get tiadaSumberAtauTarikhDiberikan {
    return Intl.message(
      'Tiada sumber atau tarikh diberikan',
      name: 'tiadaSumberAtauTarikhDiberikan',
      desc: '',
      args: [],
    );
  }

  /// `Desakan untuk berkongsi bukan bukti bahawa dakwaan itu benar`
  String get desakanUntukBerkongsiBukanBukti {
    return Intl.message(
      'Desakan untuk berkongsi bukan bukti bahawa dakwaan itu benar',
      name: 'desakanUntukBerkongsiBukanBukti',
      desc: '',
      args: [],
    );
  }

  /// `Treat the claim as unverified, not automatically true or false. `
  String get treatTheClaimAsUnverified {
    return Intl.message(
      'Treat the claim as unverified, not automatically true or false. ',
      name: 'treatTheClaimAsUnverified',
      desc: '',
      args: [],
    );
  }

  /// `Check relevant official sources before sharing it.`
  String get checkRelevantOfficialSourcesBefore {
    return Intl.message(
      'Check relevant official sources before sharing it.',
      name: 'checkRelevantOfficialSourcesBefore',
      desc: '',
      args: [],
    );
  }

  /// `Anggap dakwaan itu belum disahkan, bukan terus benar atau palsu. `
  String get anggapDakwaanItuBelumDisahkan {
    return Intl.message(
      'Anggap dakwaan itu belum disahkan, bukan terus benar atau palsu. ',
      name: 'anggapDakwaanItuBelumDisahkan',
      desc: '',
      args: [],
    );
  }

  /// `Semak sumber rasmi yang berkaitan sebelum berkongsi.`
  String get semakSumberRasmiYangBerkaitan {
    return Intl.message(
      'Semak sumber rasmi yang berkaitan sebelum berkongsi.',
      name: 'semakSumberRasmiYangBerkaitan',
      desc: '',
      args: [],
    );
  }

  /// `Likely safe`
  String get likelySafe {
    return Intl.message('Likely safe', name: 'likelySafe', desc: '', args: []);
  }

  /// `Kemungkinan selamat`
  String get kemungkinanSelamat {
    return Intl.message(
      'Kemungkinan selamat',
      name: 'kemungkinanSelamat',
      desc: '',
      args: [],
    );
  }

  /// `Guru anda menulis dalam kumpulan kelas yang biasa digunakan: `
  String get guruAndaMenulisDalamKumpulan {
    return Intl.message(
      'Guru anda menulis dalam kumpulan kelas yang biasa digunakan: ',
      name: 'guruAndaMenulisDalamKumpulan',
      desc: '',
      args: [],
    );
  }

  /// `Sila bawa kalkulator untuk kelas matematik esok.`
  String get silaBawaKalkulatorUntukKelas {
    return Intl.message(
      'Sila bawa kalkulator untuk kelas matematik esok.',
      name: 'silaBawaKalkulatorUntukKelas',
      desc: '',
      args: [],
    );
  }

  /// `A routine message in a known channel`
  String get aRoutineMessageInA {
    return Intl.message(
      'A routine message in a known channel',
      name: 'aRoutineMessageInA',
      desc: '',
      args: [],
    );
  }

  /// `No pressure, unexpected link, money request, or sensitive-data request`
  String get noPressureUnexpectedLinkMoney {
    return Intl.message(
      'No pressure, unexpected link, money request, or sensitive-data request',
      name: 'noPressureUnexpectedLinkMoney',
      desc: '',
      args: [],
    );
  }

  /// `Mesej biasa dalam saluran yang dikenali`
  String get mesejBiasaDalamSaluranYang {
    return Intl.message(
      'Mesej biasa dalam saluran yang dikenali',
      name: 'mesejBiasaDalamSaluranYang',
      desc: '',
      args: [],
    );
  }

  /// `Tiada desakan, pautan luar jangka, permintaan wang atau data sensitif`
  String get tiadaDesakanPautanLuarJangka {
    return Intl.message(
      'Tiada desakan, pautan luar jangka, permintaan wang atau data sensitif',
      name: 'tiadaDesakanPautanLuarJangka',
      desc: '',
      args: [],
    );
  }

  /// `This looks consistent with a normal class update. If anything `
  String get thisLooksConsistentWithA {
    return Intl.message(
      'This looks consistent with a normal class update. If anything ',
      name: 'thisLooksConsistentWithA',
      desc: '',
      args: [],
    );
  }

  /// `Mesej ini kelihatan seperti makluman kelas biasa. Jika ada perkara `
  String get mesejIniKelihatanSepertiMakluman {
    return Intl.message(
      'Mesej ini kelihatan seperti makluman kelas biasa. Jika ada perkara ',
      name: 'mesejIniKelihatanSepertiMakluman',
      desc: '',
      args: [],
    );
  }

  /// `Makmal Isyarat Penipuan`
  String get makmalIsyaratPenipuan {
    return Intl.message(
      'Makmal Isyarat Penipuan',
      name: 'makmalIsyaratPenipuan',
      desc: '',
      args: [],
    );
  }

  /// `Change language to Bahasa Melayu`
  String get changeLanguageToBahasaMelayu {
    return Intl.message(
      'Change language to Bahasa Melayu',
      name: 'changeLanguageToBahasaMelayu',
      desc: '',
      args: [],
    );
  }

  /// `Change language to English`
  String get changeLanguageToEnglish {
    return Intl.message(
      'Change language to English',
      name: 'changeLanguageToEnglish',
      desc: '',
      args: [],
    );
  }

  /// `Practice simulator only: this build does not use a live AI `
  String get practiceSimulatorOnlyThisBuild {
    return Intl.message(
      'Practice simulator only: this build does not use a live AI ',
      name: 'practiceSimulatorOnlyThisBuild',
      desc: '',
      args: [],
    );
  }

  /// `Simulasi latihan sahaja: versi ini tidak menggunakan model `
  String get simulasiLatihanSahajaVersiIni {
    return Intl.message(
      'Simulasi latihan sahaja: versi ini tidak menggunakan model ',
      name: 'simulasiLatihanSahajaVersiIni',
      desc: '',
      args: [],
    );
  }

  /// `AI langsung atau menganalisis mesej sebenar. Jangan masukkan `
  String get aiLangsungAtauMenganalisisMesej {
    return Intl.message(
      'AI langsung atau menganalisis mesej sebenar. Jangan masukkan ',
      name: 'aiLangsungAtauMenganalisisMesej',
      desc: '',
      args: [],
    );
  }

  /// `What would you do with this message?`
  String get whatWouldYouDoWith {
    return Intl.message(
      'What would you do with this message?',
      name: 'whatWouldYouDoWith',
      desc: '',
      args: [],
    );
  }

  /// `Apakah tindakan anda terhadap mesej ini?`
  String get apakahTindakanAndaTerhadapMesej {
    return Intl.message(
      'Apakah tindakan anda terhadap mesej ini?',
      name: 'apakahTindakanAndaTerhadapMesej',
      desc: '',
      args: [],
    );
  }

  /// `Scam or suspicious`
  String get scamOrSuspicious {
    return Intl.message(
      'Scam or suspicious',
      name: 'scamOrSuspicious',
      desc: '',
      args: [],
    );
  }

  /// `Penipuan atau mencurigakan`
  String get penipuanAtauMencurigakan {
    return Intl.message(
      'Penipuan atau mencurigakan',
      name: 'penipuanAtauMencurigakan',
      desc: '',
      args: [],
    );
  }

  /// `See results`
  String get seeResults {
    return Intl.message('See results', name: 'seeResults', desc: '', args: []);
  }

  /// `Lihat keputusan`
  String get lihatKeputusan {
    return Intl.message(
      'Lihat keputusan',
      name: 'lihatKeputusan',
      desc: '',
      args: [],
    );
  }

  /// `Next scenario`
  String get nextScenario {
    return Intl.message(
      'Next scenario',
      name: 'nextScenario',
      desc: '',
      args: [],
    );
  }

  /// `Senario seterusnya`
  String get senarioSeterusnya {
    return Intl.message(
      'Senario seterusnya',
      name: 'senarioSeterusnya',
      desc: '',
      args: [],
    );
  }

  /// `Take another look`
  String get takeAnotherLook {
    return Intl.message(
      'Take another look',
      name: 'takeAnotherLook',
      desc: '',
      args: [],
    );
  }

  /// `Pilihan yang baik!`
  String get pilihanYangBaik {
    return Intl.message(
      'Pilihan yang baik!',
      name: 'pilihanYangBaik',
      desc: '',
      args: [],
    );
  }

  /// `Cuba pertimbangkan semula`
  String get cubaPertimbangkanSemula {
    return Intl.message(
      'Cuba pertimbangkan semula',
      name: 'cubaPertimbangkanSemula',
      desc: '',
      args: [],
    );
  }

  /// `A practice answer is not proof. Verify through a trusted, `
  String get aPracticeAnswerIsNot {
    return Intl.message(
      'A practice answer is not proof. Verify through a trusted, ',
      name: 'aPracticeAnswerIsNot',
      desc: '',
      args: [],
    );
  }

  /// `Jawapan latihan bukan bukti. Sahkan melalui saluran lain yang `
  String get jawapanLatihanBukanBuktiSahkan {
    return Intl.message(
      'Jawapan latihan bukan bukti. Sahkan melalui saluran lain yang ',
      name: 'jawapanLatihanBukanBuktiSahkan',
      desc: '',
      args: [],
    );
  }

  /// `Practice complete!`
  String get practiceComplete {
    return Intl.message(
      'Practice complete!',
      name: 'practiceComplete',
      desc: '',
      args: [],
    );
  }

  /// `Latihan selesai!`
  String get latihanSelesai {
    return Intl.message(
      'Latihan selesai!',
      name: 'latihanSelesai',
      desc: '',
      args: [],
    );
  }

  /// `When unsure, pause, verify with an official source or known `
  String get whenUnsurePauseVerifyWith {
    return Intl.message(
      'When unsure, pause, verify with an official source or known ',
      name: 'whenUnsurePauseVerifyWith',
      desc: '',
      args: [],
    );
  }

  /// `Jika tidak pasti, berhenti seketika, sahkan melalui sumber `
  String get jikaTidakPastiBerhentiSeketika {
    return Intl.message(
      'Jika tidak pasti, berhenti seketika, sahkan melalui sumber ',
      name: 'jikaTidakPastiBerhentiSeketika',
      desc: '',
      args: [],
    );
  }

  /// `Practice again`
  String get practiceAgain {
    return Intl.message(
      'Practice again',
      name: 'practiceAgain',
      desc: '',
      args: [],
    );
  }

  /// `Berlatih semula`
  String get berlatihSemula {
    return Intl.message(
      'Berlatih semula',
      name: 'berlatihSemula',
      desc: '',
      args: [],
    );
  }

  /// `Notifications enabled`
  String get notificationsEnabled {
    return Intl.message(
      'Notifications enabled',
      name: 'notificationsEnabled',
      desc: '',
      args: [],
    );
  }

  /// `Notifications disabled`
  String get notificationsDisabled {
    return Intl.message(
      'Notifications disabled',
      name: 'notificationsDisabled',
      desc: '',
      args: [],
    );
  }

  /// `Could not update notifications`
  String get couldNotUpdateNotifications {
    return Intl.message(
      'Could not update notifications',
      name: 'couldNotUpdateNotifications',
      desc: '',
      args: [],
    );
  }

  /// `Alert notifications are turned off on this device.`
  String get alertNotificationsAreTurnedOff {
    return Intl.message(
      'Alert notifications are turned off on this device.',
      name: 'alertNotificationsAreTurnedOff',
      desc: '',
      args: [],
    );
  }

  /// `You can receive alert notifications.`
  String get youCanReceiveAlertNotifications {
    return Intl.message(
      'You can receive alert notifications.',
      name: 'youCanReceiveAlertNotifications',
      desc: '',
      args: [],
    );
  }

  /// `Alert notifications are turned off.`
  String get alertNotificationsAreTurnedOff2 {
    return Intl.message(
      'Alert notifications are turned off.',
      name: 'alertNotificationsAreTurnedOff2',
      desc: '',
      args: [],
    );
  }

  /// `Must provide one category for every scenario.`
  String get mustProvideOneCategoryFor {
    return Intl.message(
      'Must provide one category for every scenario.',
      name: 'mustProvideOneCategoryFor',
      desc: '',
      args: [],
    );
  }

  /// `Unknown number`
  String get unknownNumber {
    return Intl.message(
      'Unknown number',
      name: 'unknownNumber',
      desc: '',
      args: [],
    );
  }

  /// `Unexpected prizes and a countdown are pressure tactics. Do not open the link.`
  String get unexpectedPrizesAndACountdown {
    return Intl.message(
      'Unexpected prizes and a countdown are pressure tactics. Do not open the link.',
      name: 'unexpectedPrizesAndACountdown',
      desc: '',
      args: [],
    );
  }

  /// `Bank Support`
  String get bankSupport {
    return Intl.message(
      'Bank Support',
      name: 'bankSupport',
      desc: '',
      args: [],
    );
  }

  /// `Your bank account is locked. Send your PIN here to restore access immediately.`
  String get yourBankAccountIsLocked {
    return Intl.message(
      'Your bank account is locked. Send your PIN here to restore access immediately.',
      name: 'yourBankAccountIsLocked',
      desc: '',
      args: [],
    );
  }

  /// `A bank should never ask for your PIN in a message. Contact the bank using its official app or number.`
  String get aBankShouldNeverAsk2 {
    return Intl.message(
      'A bank should never ask for your PIN in a message. Contact the bank using its official app or number.',
      name: 'aBankShouldNeverAsk2',
      desc: '',
      args: [],
    );
  }

  /// `Hey, I lost my phone. Can you send me the six-digit sign-in code you just got?`
  String get heyILostMyPhone {
    return Intl.message(
      'Hey, I lost my phone. Can you send me the six-digit sign-in code you just got?',
      name: 'heyILostMyPhone',
      desc: '',
      args: [],
    );
  }

  /// `Never share a sign-in code, even with someone claiming to be a friend. Verify with them another way.`
  String get neverShareASigninCode {
    return Intl.message(
      'Never share a sign-in code, even with someone claiming to be a friend. Verify with them another way.',
      name: 'neverShareASigninCode',
      desc: '',
      args: [],
    );
  }

  /// `School Robotics Club`
  String get schoolRoboticsClub {
    return Intl.message(
      'School Robotics Club',
      name: 'schoolRoboticsClub',
      desc: '',
      args: [],
    );
  }

  /// `Reminder: robotics club meets in Room 12 at 3:30 today. Ask Ms. Lee if you need directions.`
  String get reminderRoboticsClubMeetsIn {
    return Intl.message(
      'Reminder: robotics club meets in Room 12 at 3:30 today. Ask Ms. Lee if you need directions.',
      name: 'reminderRoboticsClubMeetsIn',
      desc: '',
      args: [],
    );
  }

  /// `This routine reminder gives clear details and does not ask you to click, pay, or share private information.`
  String get thisRoutineReminderGivesClear {
    return Intl.message(
      'This routine reminder gives clear details and does not ask you to click, pay, or share private information.',
      name: 'thisRoutineReminderGivesClear',
      desc: '',
      args: [],
    );
  }

  /// `This is an expected message from a known contact with no suspicious request or link.`
  String get thisIsAnExpectedMessage {
    return Intl.message(
      'This is an expected message from a known contact with no suspicious request or link.',
      name: 'thisIsAnExpectedMessage',
      desc: '',
      args: [],
    );
  }

  /// `Small delivery fees from random numbers are classic card scams. Check your parcel tracking inside the official courier app instead.`
  String get smallDeliveryFeesFromRandom {
    return Intl.message(
      'Small delivery fees from random numbers are classic card scams. Check your parcel tracking inside the official courier app instead.',
      name: 'smallDeliveryFeesFromRandom',
      desc: '',
      args: [],
    );
  }

  /// `PartTime Jobs MY`
  String get parttimeJobsMy {
    return Intl.message(
      'PartTime Jobs MY',
      name: 'parttimeJobsMy',
      desc: '',
      args: [],
    );
  }

  /// `Easy remote task paying RM250 a day! Reply YES and deposit RM50 to unlock VIP tasks.`
  String get easyRemoteTaskPayingRm250 {
    return Intl.message(
      'Easy remote task paying RM250 a day! Reply YES and deposit RM50 to unlock VIP tasks.',
      name: 'easyRemoteTaskPayingRm250',
      desc: '',
      args: [],
    );
  }

  /// `Real jobs do not ask you to pay a deposit to unlock tasks. Treat upfront payment requests as a scam.`
  String get realJobsDoNotAsk {
    return Intl.message(
      'Real jobs do not ask you to pay a deposit to unlock tasks. Treat upfront payment requests as a scam.',
      name: 'realJobsDoNotAsk',
      desc: '',
      args: [],
    );
  }

  /// `Campus Library`
  String get campusLibrary {
    return Intl.message(
      'Campus Library',
      name: 'campusLibrary',
      desc: '',
      args: [],
    );
  }

  /// `Your borrowed book is due on Friday. You can renew it online through the student portal.`
  String get yourBorrowedBookIsDue {
    return Intl.message(
      'Your borrowed book is due on Friday. You can renew it online through the student portal.',
      name: 'yourBorrowedBookIsDue',
      desc: '',
      args: [],
    );
  }

  /// `This is a normal reminder with no urgent threat, payment request, or suspicious link.`
  String get thisIsANormalReminder {
    return Intl.message(
      'This is a normal reminder with no urgent threat, payment request, or suspicious link.',
      name: 'thisIsANormalReminder',
      desc: '',
      args: [],
    );
  }

  /// `Bro are you still joining futsal at 8 tonight? I can grab a drink for you on the way.`
  String get broAreYouStillJoining {
    return Intl.message(
      'Bro are you still joining futsal at 8 tonight? I can grab a drink for you on the way.',
      name: 'broAreYouStillJoining',
      desc: '',
      args: [],
    );
  }

  /// `This is a casual message from a friend about normal plans and does not ask for money, codes, or links.`
  String get thisIsACasualMessage {
    return Intl.message(
      'This is a casual message from a friend about normal plans and does not ask for money, codes, or links.',
      name: 'thisIsACasualMessage',
      desc: '',
      args: [],
    );
  }

  /// `Wallet Rewards`
  String get walletRewards {
    return Intl.message(
      'Wallet Rewards',
      name: 'walletRewards',
      desc: '',
      args: [],
    );
  }

  /// `Fake giveaway links often copy login pages to steal account credentials. Always check official accounts directly.`
  String get fakeGiveawayLinksOftenCopy {
    return Intl.message(
      'Fake giveaway links often copy login pages to steal account credentials. Always check official accounts directly.',
      name: 'fakeGiveawayLinksOftenCopy',
      desc: '',
      args: [],
    );
  }

  /// `Fake sender domains, threats of immediate closure, and HTML login attachments are classic phishing signs. Check your account in the official bank app instead.`
  String get fakeSenderDomainsThreatsOf {
    return Intl.message(
      'Fake sender domains, threats of immediate closure, and HTML login attachments are classic phishing signs. Check your account in the official bank app instead.',
      name: 'fakeSenderDomainsThreatsOf',
      desc: '',
      args: [],
    );
  }

  /// `Real game companies will never ask for your password over email to send rewards. Do not reply or share login details.`
  String get realGameCompaniesWillNever {
    return Intl.message(
      'Real game companies will never ask for your password over email to send rewards. Do not reply or share login details.',
      name: 'realGameCompaniesWillNever',
      desc: '',
      args: [],
    );
  }

  /// `This normal reminder comes from an official school address and suggests an in-person action without asking for links or passwords.`
  String get thisNormalReminderComesFrom {
    return Intl.message(
      'This normal reminder comes from an official school address and suggests an in-person action without asking for links or passwords.',
      name: 'thisNormalReminderComesFrom',
      desc: '',
      args: [],
    );
  }

  /// `This expected notice from a known teacher gives clear event details and does not pressure you to click links or share private info.`
  String get thisExpectedNoticeFromA {
    return Intl.message(
      'This expected notice from a known teacher gives clear event details and does not pressure you to click links or share private info.',
      name: 'thisExpectedNoticeFromA',
      desc: '',
      args: [],
    );
  }

  /// `A short one-hour countdown and threat of losing your photos are meant to make you panic. Check your real storage status directly inside the official app.`
  String get aShortOnehourCountdownAnd {
    return Intl.message(
      'A short one-hour countdown and threat of losing your photos are meant to make you panic. Check your real storage status directly inside the official app.',
      name: 'aShortOnehourCountdownAnd',
      desc: '',
      args: [],
    );
  }

  /// `Real scholarships never ask you to email photos of your IC or bank card details. This is an identity theft scam.`
  String get realScholarshipsNeverAskYou {
    return Intl.message(
      'Real scholarships never ask you to email photos of your IC or bank card details. This is an identity theft scam.',
      name: 'realScholarshipsNeverAskYou',
      desc: '',
      args: [],
    );
  }

  /// `Notice the look-alike domain name and fake penalty threat. Always check subscription billing directly inside the official app or website.`
  String get noticeTheLookalikeDomainName {
    return Intl.message(
      'Notice the look-alike domain name and fake penalty threat. Always check subscription billing directly inside the official app or website.',
      name: 'noticeTheLookalikeDomainName',
      desc: '',
      args: [],
    );
  }

  /// `This is a normal message from a classmate about ongoing group work with no suspicious attachments, urgency, or login requests.`
  String get thisIsANormalMessage {
    return Intl.message(
      'This is a normal message from a classmate about ongoing group work with no suspicious attachments, urgency, or login requests.',
      name: 'thisIsANormalMessage',
      desc: '',
      args: [],
    );
  }

  /// `This confirmation matches an expected event registration and asks for nothing sensitive online.`
  String get thisConfirmationMatchesAnExpected {
    return Intl.message(
      'This confirmation matches an expected event registration and asks for nothing sensitive online.',
      name: 'thisConfirmationMatchesAnExpected',
      desc: '',
      args: [],
    );
  }

  /// `Real IT teams never ask students to run .exe files sent over email to reset passwords. Executable attachments often carry malware.`
  String get realItTeamsNeverAsk {
    return Intl.message(
      'Real IT teams never ask students to run .exe files sent over email to reset passwords. Executable attachments often carry malware.',
      name: 'realItTeamsNeverAsk',
      desc: '',
      args: [],
    );
  }

  /// `Your device is infected! Tap to scan and remove viruses now.`
  String get yourDeviceIsInfectedTap {
    return Intl.message(
      'Your device is infected! Tap to scan and remove viruses now.',
      name: 'yourDeviceIsInfectedTap',
      desc: '',
      args: [],
    );
  }

  /// `A web ad cannot reliably diagnose your device this way. Close it and use security tools you already trust.`
  String get aWebAdCannotReliably {
    return Intl.message(
      'A web ad cannot reliably diagnose your device this way. Close it and use security tools you already trust.',
      name: 'aWebAdCannotReliably',
      desc: '',
      args: [],
    );
  }

  /// `Get unlimited game gems! Install this file to unlock them.`
  String get getUnlimitedGameGemsInstall {
    return Intl.message(
      'Get unlimited game gems! Install this file to unlock them.',
      name: 'getUnlimitedGameGemsInstall',
      desc: '',
      args: [],
    );
  }

  /// `A free-currency offer asking you to install an unknown file may expose your device or account. Use the official store.`
  String get aFreecurrencyOfferAskingYou {
    return Intl.message(
      'A free-currency offer asking you to install an unknown file may expose your device or account. Use the official store.',
      name: 'aFreecurrencyOfferAskingYou',
      desc: '',
      args: [],
    );
  }

  /// `Unrequested prizes that collect personal details are suspicious. Do not enter your address.`
  String get unrequestedPrizesThatCollectPersonal {
    return Intl.message(
      'Unrequested prizes that collect personal details are suspicious. Do not enter your address.',
      name: 'unrequestedPrizesThatCollectPersonal',
      desc: '',
      args: [],
    );
  }

  /// `The promotion points to a known school portal and does not request private information or rush you.`
  String get thePromotionPointsToA {
    return Intl.message(
      'The promotion points to a known school portal and does not request private information or rush you.',
      name: 'thePromotionPointsToA',
      desc: '',
      args: [],
    );
  }

  /// `Real browsers update through their built-in settings menu, never through random website pop-ups asking you to run an .exe file.`
  String get realBrowsersUpdateThroughTheir {
    return Intl.message(
      'Real browsers update through their built-in settings menu, never through random website pop-ups asking you to run an .exe file.',
      name: 'realBrowsersUpdateThroughTheir',
      desc: '',
      args: [],
    );
  }

  /// `Press Allow on the browser notification box above to prove you are not a robot and unlock the video.`
  String get pressAllowOnTheBrowser {
    return Intl.message(
      'Press Allow on the browser notification box above to prove you are not a robot and unlock the video.',
      name: 'pressAllowOnTheBrowser',
      desc: '',
      args: [],
    );
  }

  /// `Human verification checks never ask you to enable browser notifications. Clicking Allow lets shady sites spam fake virus alerts to your screen.`
  String get humanVerificationChecksNeverAsk {
    return Intl.message(
      'Human verification checks never ask you to enable browser notifications. Clicking Allow lets shady sites spam fake virus alerts to your screen.',
      name: 'humanVerificationChecksNeverAsk',
      desc: '',
      args: [],
    );
  }

  /// `Add our free extension to unblock all movies and read and change all your data on every website you visit.`
  String get addOurFreeExtensionTo {
    return Intl.message(
      'Add our free extension to unblock all movies and read and change all your data on every website you visit.',
      name: 'addOurFreeExtensionTo',
      desc: '',
      args: [],
    );
  }

  /// `Shady browser extensions asking to read all website data can spy on your passwords and session cookies.`
  String get shadyBrowserExtensionsAskingTo {
    return Intl.message(
      'Shady browser extensions asking to read all website data can spy on your passwords and session cookies.',
      name: 'shadyBrowserExtensionsAskingTo',
      desc: '',
      args: [],
    );
  }

  /// `We use essential cookies to keep this site running smoothly. Manage your cookie preferences or accept below.`
  String get weUseEssentialCookiesTo {
    return Intl.message(
      'We use essential cookies to keep this site running smoothly. Manage your cookie preferences or accept below.',
      name: 'weUseEssentialCookiesTo',
      desc: '',
      args: [],
    );
  }

  /// `This is a standard cookie notice on a normal site and does not ask you to download files or enter passwords.`
  String get thisIsAStandardCookie {
    return Intl.message(
      'This is a standard cookie notice on a normal site and does not ask you to download files or enter passwords.',
      name: 'thisIsAStandardCookie',
      desc: '',
      args: [],
    );
  }

  /// `New Feature: Dark theme is now available in your display settings. Try it anytime from the top menu.`
  String get newFeatureDarkThemeIs {
    return Intl.message(
      'New Feature: Dark theme is now available in your display settings. Try it anytime from the top menu.',
      name: 'newFeatureDarkThemeIs',
      desc: '',
      args: [],
    );
  }

  /// `This is a normal in-app feature tip pointing to your own menu settings without external downloads or urgent threats.`
  String get thisIsANormalInapp {
    return Intl.message(
      'This is a normal in-app feature tip pointing to your own menu settings without external downloads or urgent threats.',
      name: 'thisIsANormalInapp',
      desc: '',
      args: [],
    );
  }

  /// `To: You`
  String get toYou {
    return Intl.message('To: You', name: 'toYou', desc: '', args: []);
  }

  /// `Not quite`
  String get notQuite {
    return Intl.message('Not quite', name: 'notQuite', desc: '', args: []);
  }

  /// `Here is how you did:`
  String get hereIsHowYouDid {
    return Intl.message(
      'Here is how you did:',
      name: 'hereIsHowYouDid',
      desc: '',
      args: [],
    );
  }

  /// `Trustworthy items`
  String get trustworthyItems {
    return Intl.message(
      'Trustworthy items',
      name: 'trustworthyItems',
      desc: '',
      args: [],
    );
  }

  /// `Items needing caution`
  String get itemsNeedingCaution {
    return Intl.message(
      'Items needing caution',
      name: 'itemsNeedingCaution',
      desc: '',
      args: [],
    );
  }

  /// `UNBLOCK SOURCE IP`
  String get unblockSourceIp {
    return Intl.message(
      'UNBLOCK SOURCE IP',
      name: 'unblockSourceIp',
      desc: '',
      args: [],
    );
  }

  /// `BLOCK SOURCE IP`
  String get blockSourceIp {
    return Intl.message(
      'BLOCK SOURCE IP',
      name: 'blockSourceIp',
      desc: '',
      args: [],
    );
  }

  /// `Tier 1: less dangerous activity, such as scanning or reconnaissance.`
  String get tier1LessDangerousActivity {
    return Intl.message(
      'Tier 1: less dangerous activity, such as scanning or reconnaissance.',
      name: 'tier1LessDangerousActivity',
      desc: '',
      args: [],
    );
  }

  /// `Tier 2: suspicious activity that may involve scams or social engineering.`
  String get tier2SuspiciousActivityThat {
    return Intl.message(
      'Tier 2: suspicious activity that may involve scams or social engineering.',
      name: 'tier2SuspiciousActivityThat',
      desc: '',
      args: [],
    );
  }

  /// `Tier 3: high-risk attack activity that may need urgent attention.`
  String get tier3HighriskAttackActivity {
    return Intl.message(
      'Tier 3: high-risk attack activity that may need urgent attention.',
      name: 'tier3HighriskAttackActivity',
      desc: '',
      args: [],
    );
  }

  /// `A summary of alerts from the same recurring attack activity.`
  String get aSummaryOfAlertsFrom {
    return Intl.message(
      'A summary of alerts from the same recurring attack activity.',
      name: 'aSummaryOfAlertsFrom',
      desc: '',
      args: [],
    );
  }

  /// `An explanation of the detected threat.`
  String get anExplanationOfTheDetected {
    return Intl.message(
      'An explanation of the detected threat.',
      name: 'anExplanationOfTheDetected',
      desc: '',
      args: [],
    );
  }

  /// `Recommended steps to respond safely.`
  String get recommendedStepsToRespondSafely {
    return Intl.message(
      'Recommended steps to respond safely.',
      name: 'recommendedStepsToRespondSafely',
      desc: '',
      args: [],
    );
  }

  /// `The recorded path and connection details for this event.`
  String get theRecordedPathAndConnection {
    return Intl.message(
      'The recorded path and connection details for this event.',
      name: 'theRecordedPathAndConnection',
      desc: '',
      args: [],
    );
  }

  /// `The raw fields recorded with this alert.`
  String get theRawFieldsRecordedWith {
    return Intl.message(
      'The raw fields recorded with this alert.',
      name: 'theRawFieldsRecordedWith',
      desc: '',
      args: [],
    );
  }

  /// `Answer a short question to learn about this threat.`
  String get answerAShortQuestionTo {
    return Intl.message(
      'Answer a short question to learn about this threat.',
      name: 'answerAShortQuestionTo',
      desc: '',
      args: [],
    );
  }

  /// `Reconnaissance Scan`
  String get reconnaissanceScan {
    return Intl.message(
      'Reconnaissance Scan',
      name: 'reconnaissanceScan',
      desc: '',
      args: [],
    );
  }

  /// `Text-Based Scam Detected`
  String get textbasedScamDetected {
    return Intl.message(
      'Text-Based Scam Detected',
      name: 'textbasedScamDetected',
      desc: '',
      args: [],
    );
  }

  /// `Critical Attack (SYN Flood)`
  String get criticalAttackSynFlood {
    return Intl.message(
      'Critical Attack (SYN Flood)',
      name: 'criticalAttackSynFlood',
      desc: '',
      args: [],
    );
  }

  /// `Close threat details.`
  String get closeThreatDetails {
    return Intl.message(
      'Close threat details.',
      name: 'closeThreatDetails',
      desc: '',
      args: [],
    );
  }

  /// `Tap to expand or collapse this section.`
  String get tapToExpandOrCollapse {
    return Intl.message(
      'Tap to expand or collapse this section.',
      name: 'tapToExpandOrCollapse',
      desc: '',
      args: [],
    );
  }

  /// `Steps that can help reduce risk from this type of threat.`
  String get stepsThatCanHelpReduce {
    return Intl.message(
      'Steps that can help reduce risk from this type of threat.',
      name: 'stepsThatCanHelpReduce',
      desc: '',
      args: [],
    );
  }

  /// `Only block a source when you understand the impact and are confident it is unwanted.`
  String get onlyBlockASourceWhen {
    return Intl.message(
      'Only block a source when you understand the impact and are confident it is unwanted.',
      name: 'onlyBlockASourceWhen',
      desc: '',
      args: [],
    );
  }

  /// `TOTAL HIT COUNT`
  String get totalHitCount {
    return Intl.message(
      'TOTAL HIT COUNT',
      name: 'totalHitCount',
      desc: '',
      args: [],
    );
  }

  /// `When the first alert in this repeated attack was detected.`
  String get whenTheFirstAlertIn {
    return Intl.message(
      'When the first alert in this repeated attack was detected.',
      name: 'whenTheFirstAlertIn',
      desc: '',
      args: [],
    );
  }

  /// `When the most recent alert in this repeated attack was detected.`
  String get whenTheMostRecentAlert {
    return Intl.message(
      'When the most recent alert in this repeated attack was detected.',
      name: 'whenTheMostRecentAlert',
      desc: '',
      args: [],
    );
  }

  /// `Start time of this grouped attack activity.`
  String get startTimeOfThisGrouped {
    return Intl.message(
      'Start time of this grouped attack activity.',
      name: 'startTimeOfThisGrouped',
      desc: '',
      args: [],
    );
  }

  /// `End time of the latest activity in this group.`
  String get endTimeOfTheLatest {
    return Intl.message(
      'End time of the latest activity in this group.',
      name: 'endTimeOfTheLatest',
      desc: '',
      args: [],
    );
  }

  /// `DATA COMPLETE`
  String get dataComplete {
    return Intl.message(
      'DATA COMPLETE',
      name: 'dataComplete',
      desc: '',
      args: [],
    );
  }

  /// `DATA INCOMPLETE`
  String get dataIncomplete {
    return Intl.message(
      'DATA INCOMPLETE',
      name: 'dataIncomplete',
      desc: '',
      args: [],
    );
  }

  /// `Current logging and source-IP blocking state.`
  String get currentLoggingAndSourceipBlocking {
    return Intl.message(
      'Current logging and source-IP blocking state.',
      name: 'currentLoggingAndSourceipBlocking',
      desc: '',
      args: [],
    );
  }

  /// `This threat was detected and recorded.`
  String get thisThreatWasDetectedAnd {
    return Intl.message(
      'This threat was detected and recorded.',
      name: 'thisThreatWasDetectedAnd',
      desc: '',
      args: [],
    );
  }

  /// `Traffic from this source IP is blocked.`
  String get trafficFromThisSourceIp {
    return Intl.message(
      'Traffic from this source IP is blocked.',
      name: 'trafficFromThisSourceIp',
      desc: '',
      args: [],
    );
  }

  /// `Traffic from this source IP is not blocked.`
  String get trafficFromThisSourceIp2 {
    return Intl.message(
      'Traffic from this source IP is not blocked.',
      name: 'trafficFromThisSourceIp2',
      desc: '',
      args: [],
    );
  }

  /// `All alert fields have recorded values.`
  String get allAlertFieldsHaveRecorded {
    return Intl.message(
      'All alert fields have recorded values.',
      name: 'allAlertFieldsHaveRecorded',
      desc: '',
      args: [],
    );
  }

  /// `Protocol used for this network connection: `
  String get protocolUsedForThisNetwork {
    return Intl.message(
      'Protocol used for this network connection: ',
      name: 'protocolUsedForThisNetwork',
      desc: '',
      args: [],
    );
  }

  /// `The IP address that initiated the connection.`
  String get theIpAddressThatInitiated {
    return Intl.message(
      'The IP address that initiated the connection.',
      name: 'theIpAddressThatInitiated',
      desc: '',
      args: [],
    );
  }

  /// `The local IP address that received the connection.`
  String get theLocalIpAddressThat {
    return Intl.message(
      'The local IP address that received the connection.',
      name: 'theLocalIpAddressThat',
      desc: '',
      args: [],
    );
  }

  /// `Port number used by this network endpoint.`
  String get portNumberUsedByThis {
    return Intl.message(
      'Port number used by this network endpoint.',
      name: 'portNumberUsedByThis',
      desc: '',
      args: [],
    );
  }

  /// `Source IP`
  String get sourceIp {
    return Intl.message('Source IP', name: 'sourceIp', desc: '', args: []);
  }

  /// `Destination IP`
  String get destinationIp {
    return Intl.message(
      'Destination IP',
      name: 'destinationIp',
      desc: '',
      args: [],
    );
  }

  /// `Source port`
  String get sourcePort {
    return Intl.message('Source port', name: 'sourcePort', desc: '', args: []);
  }

  /// `Destination port`
  String get destinationPort {
    return Intl.message(
      'Destination port',
      name: 'destinationPort',
      desc: '',
      args: [],
    );
  }

  /// `Read the question, then tap the answer you think is safest.`
  String get readTheQuestionThenTap {
    return Intl.message(
      'Read the question, then tap the answer you think is safest.',
      name: 'readTheQuestionThenTap',
      desc: '',
      args: [],
    );
  }

  /// `Tap to choose this answer.`
  String get tapToChooseThisAnswer {
    return Intl.message(
      'Tap to choose this answer.',
      name: 'tapToChooseThisAnswer',
      desc: '',
      args: [],
    );
  }

  /// `Spot devices being discovered on a network`
  String get spotDevicesBeingDiscoveredOn {
    return Intl.message(
      'Spot devices being discovered on a network',
      name: 'spotDevicesBeingDiscoveredOn',
      desc: '',
      args: [],
    );
  }

  /// `Device scanning looks for active devices on a network. It can be normal admin work, but an unexpected scan may be someone mapping who is connected.`
  String get deviceScanningLooksForActive {
    return Intl.message(
      'Device scanning looks for active devices on a network. It can be normal admin work, but an unexpected scan may be someone mapping who is connected.',
      name: 'deviceScanningLooksForActive',
      desc: '',
      args: [],
    );
  }

  /// `Find active phones, laptops, and smart gadgets on the network`
  String get findActivePhonesLaptopsAnd {
    return Intl.message(
      'Find active phones, laptops, and smart gadgets on the network',
      name: 'findActivePhonesLaptopsAnd',
      desc: '',
      args: [],
    );
  }

  /// `Spot devices that share files or info publicly`
  String get spotDevicesThatShareFiles {
    return Intl.message(
      'Spot devices that share files or info publicly',
      name: 'spotDevicesThatShareFiles',
      desc: '',
      args: [],
    );
  }

  /// `Pick out easy targets for a follow-up attack`
  String get pickOutEasyTargetsFor {
    return Intl.message(
      'Pick out easy targets for a follow-up attack',
      name: 'pickOutEasyTargetsFor',
      desc: '',
      args: [],
    );
  }

  /// `Send quick discovery pings across the local network`
  String get sendQuickDiscoveryPingsAcross {
    return Intl.message(
      'Send quick discovery pings across the local network',
      name: 'sendQuickDiscoveryPingsAcross',
      desc: '',
      args: [],
    );
  }

  /// `Record which devices send a reply`
  String get recordWhichDevicesSendA {
    return Intl.message(
      'Record which devices send a reply',
      name: 'recordWhichDevicesSendA',
      desc: '',
      args: [],
    );
  }

  /// `Build a map of every online device`
  String get buildAMapOfEvery {
    return Intl.message(
      'Build a map of every online device',
      name: 'buildAMapOfEvery',
      desc: '',
      args: [],
    );
  }

  /// `Repeated discovery or ping attempts in alerts`
  String get repeatedDiscoveryOrPingAttempts {
    return Intl.message(
      'Repeated discovery or ping attempts in alerts',
      name: 'repeatedDiscoveryOrPingAttempts',
      desc: '',
      args: [],
    );
  }

  /// `Several local device addresses show up at once`
  String get severalLocalDeviceAddressesShow {
    return Intl.message(
      'Several local device addresses show up at once',
      name: 'severalLocalDeviceAddressesShow',
      desc: '',
      args: [],
    );
  }

  /// `Unfamiliar devices appear on your router list`
  String get unfamiliarDevicesAppearOnYour {
    return Intl.message(
      'Unfamiliar devices appear on your router list',
      name: 'unfamiliarDevicesAppearOnYour',
      desc: '',
      args: [],
    );
  }

  /// `Tell the network owner or administrator`
  String get tellTheNetworkOwnerOr {
    return Intl.message(
      'Tell the network owner or administrator',
      name: 'tellTheNetworkOwnerOr',
      desc: '',
      args: [],
    );
  }

  /// `Review which devices are connected to your Wi-Fi`
  String get reviewWhichDevicesAreConnected {
    return Intl.message(
      'Review which devices are connected to your Wi-Fi',
      name: 'reviewWhichDevicesAreConnected',
      desc: '',
      args: [],
    );
  }

  /// `Turn off file and device sharing you do not need`
  String get turnOffFileAndDevice {
    return Intl.message(
      'Turn off file and device sharing you do not need',
      name: 'turnOffFileAndDevice',
      desc: '',
      args: [],
    );
  }

  /// `Change your Wi-Fi password if an unknown device is on it`
  String get changeYourWifiPasswordIf {
    return Intl.message(
      'Change your Wi-Fi password if an unknown device is on it',
      name: 'changeYourWifiPasswordIf',
      desc: '',
      args: [],
    );
  }

  /// `Keep your router and devices updated`
  String get keepYourRouterAndDevices {
    return Intl.message(
      'Keep your router and devices updated',
      name: 'keepYourRouterAndDevices',
      desc: '',
      args: [],
    );
  }

  /// `Turn on your device firewall`
  String get turnOnYourDeviceFirewall {
    return Intl.message(
      'Turn on your device firewall',
      name: 'turnOnYourDeviceFirewall',
      desc: '',
      args: [],
    );
  }

  /// `Turn off device discovery on public Wi-Fi`
  String get turnOffDeviceDiscoveryOn {
    return Intl.message(
      'Turn off device discovery on public Wi-Fi',
      name: 'turnOffDeviceDiscoveryOn',
      desc: '',
      args: [],
    );
  }

  /// `Use a strong Wi-Fi password`
  String get useAStrongWifiPassword {
    return Intl.message(
      'Use a strong Wi-Fi password',
      name: 'useAStrongWifiPassword',
      desc: '',
      args: [],
    );
  }

  /// `Check which network services are exposed`
  String get checkWhichNetworkServicesAre {
    return Intl.message(
      'Check which network services are exposed',
      name: 'checkWhichNetworkServicesAre',
      desc: '',
      args: [],
    );
  }

  /// `Port scanning checks which network doors are open on a device. It can be an authorized admin check, or someone hunting for exposed apps to break into.`
  String get portScanningChecksWhichNetwork {
    return Intl.message(
      'Port scanning checks which network doors are open on a device. It can be an authorized admin check, or someone hunting for exposed apps to break into.',
      name: 'portScanningChecksWhichNetwork',
      desc: '',
      args: [],
    );
  }

  /// `Find apps and services accepting outside connections`
  String get findAppsAndServicesAccepting {
    return Intl.message(
      'Find apps and services accepting outside connections',
      name: 'findAppsAndServicesAccepting',
      desc: '',
      args: [],
    );
  }

  /// `Spot outdated or poorly protected services`
  String get spotOutdatedOrPoorlyProtected {
    return Intl.message(
      'Spot outdated or poorly protected services',
      name: 'spotOutdatedOrPoorlyProtected',
      desc: '',
      args: [],
    );
  }

  /// `Pick the easiest entry point to target next`
  String get pickTheEasiestEntryPoint {
    return Intl.message(
      'Pick the easiest entry point to target next',
      name: 'pickTheEasiestEntryPoint',
      desc: '',
      args: [],
    );
  }

  /// `Send test packets to many network ports`
  String get sendTestPacketsToMany {
    return Intl.message(
      'Send test packets to many network ports',
      name: 'sendTestPacketsToMany',
      desc: '',
      args: [],
    );
  }

  /// `Check which ports reply as open or closed`
  String get checkWhichPortsReplyAs {
    return Intl.message(
      'Check which ports reply as open or closed',
      name: 'checkWhichPortsReplyAs',
      desc: '',
      args: [],
    );
  }

  /// `List every active service found on the device`
  String get listEveryActiveServiceFound {
    return Intl.message(
      'List every active service found on the device',
      name: 'listEveryActiveServiceFound',
      desc: '',
      args: [],
    );
  }

  /// `Use that list to plan a deeper attack`
  String get useThatListToPlan {
    return Intl.message(
      'Use that list to plan a deeper attack',
      name: 'useThatListToPlan',
      desc: '',
      args: [],
    );
  }

  /// `One source probes many ports on your device`
  String get oneSourceProbesManyPorts {
    return Intl.message(
      'One source probes many ports on your device',
      name: 'oneSourceProbesManyPorts',
      desc: '',
      args: [],
    );
  }

  /// `A burst of connection attempts appears in network logs`
  String get aBurstOfConnectionAttempts {
    return Intl.message(
      'A burst of connection attempts appears in network logs',
      name: 'aBurstOfConnectionAttempts',
      desc: '',
      args: [],
    );
  }

  /// `An alert records several service checks close together`
  String get anAlertRecordsSeveralService {
    return Intl.message(
      'An alert records several service checks close together',
      name: 'anAlertRecordsSeveralService',
      desc: '',
      args: [],
    );
  }

  /// `Ask a network administrator to review the alert`
  String get askANetworkAdministratorTo {
    return Intl.message(
      'Ask a network administrator to review the alert',
      name: 'askANetworkAdministratorTo',
      desc: '',
      args: [],
    );
  }

  /// `Close or turn off services you do not use`
  String get closeOrTurnOffServices {
    return Intl.message(
      'Close or turn off services you do not use',
      name: 'closeOrTurnOffServices',
      desc: '',
      args: [],
    );
  }

  /// `Update affected apps and operating systems`
  String get updateAffectedAppsAndOperating {
    return Intl.message(
      'Update affected apps and operating systems',
      name: 'updateAffectedAppsAndOperating',
      desc: '',
      args: [],
    );
  }

  /// `Check if the scan was an approved security test`
  String get checkIfTheScanWas {
    return Intl.message(
      'Check if the scan was an approved security test',
      name: 'checkIfTheScanWas',
      desc: '',
      args: [],
    );
  }

  /// `Disable unused network services`
  String get disableUnusedNetworkServices {
    return Intl.message(
      'Disable unused network services',
      name: 'disableUnusedNetworkServices',
      desc: '',
      args: [],
    );
  }

  /// `Keep software and devices patched`
  String get keepSoftwareAndDevicesPatched {
    return Intl.message(
      'Keep software and devices patched',
      name: 'keepSoftwareAndDevicesPatched',
      desc: '',
      args: [],
    );
  }

  /// `Use a firewall to block unwanted probes`
  String get useAFirewallToBlock {
    return Intl.message(
      'Use a firewall to block unwanted probes',
      name: 'useAFirewallToBlock',
      desc: '',
      args: [],
    );
  }

  /// `Avoid exposing admin ports to the public internet`
  String get avoidExposingAdminPortsTo {
    return Intl.message(
      'Avoid exposing admin ports to the public internet',
      name: 'avoidExposingAdminPortsTo',
      desc: '',
      args: [],
    );
  }

  /// `Turn off UPnP on your home router if you do not need it`
  String get turnOffUpnpOnYour {
    return Intl.message(
      'Turn off UPnP on your home router if you do not need it',
      name: 'turnOffUpnpOnYour',
      desc: '',
      args: [],
    );
  }

  /// `Identify exact software and OS versions`
  String get identifyExactSoftwareAndOs {
    return Intl.message(
      'Identify exact software and OS versions',
      name: 'identifyExactSoftwareAndOs',
      desc: '',
      args: [],
    );
  }

  /// `Service fingerprinting goes one step past port scanning by checking the exact app names and version numbers running on your device.`
  String get serviceFingerprintingGoesOneStep {
    return Intl.message(
      'Service fingerprinting goes one step past port scanning by checking the exact app names and version numbers running on your device.',
      name: 'serviceFingerprintingGoesOneStep',
      desc: '',
      args: [],
    );
  }

  /// `Find out your exact operating system and app versions`
  String get findOutYourExactOperating {
    return Intl.message(
      'Find out your exact operating system and app versions',
      name: 'findOutYourExactOperating',
      desc: '',
      args: [],
    );
  }

  /// `Match your software against public lists of known bugs`
  String get matchYourSoftwareAgainstPublic {
    return Intl.message(
      'Match your software against public lists of known bugs',
      name: 'matchYourSoftwareAgainstPublic',
      desc: '',
      args: [],
    );
  }

  /// `Connect to an open port on your device`
  String get connectToAnOpenPort {
    return Intl.message(
      'Connect to an open port on your device',
      name: 'connectToAnOpenPort',
      desc: '',
      args: [],
    );
  }

  /// `Read the welcome banner or default response`
  String get readTheWelcomeBannerOr {
    return Intl.message(
      'Read the welcome banner or default response',
      name: 'readTheWelcomeBannerOr',
      desc: '',
      args: [],
    );
  }

  /// `Compare clues to identify the exact software version`
  String get compareCluesToIdentifyThe {
    return Intl.message(
      'Compare clues to identify the exact software version',
      name: 'compareCluesToIdentifyThe',
      desc: '',
      args: [],
    );
  }

  /// `Search online for unpatched flaws in that version`
  String get searchOnlineForUnpatchedFlaws {
    return Intl.message(
      'Search online for unpatched flaws in that version',
      name: 'searchOnlineForUnpatchedFlaws',
      desc: '',
      args: [],
    );
  }

  /// `Unusual probes right after a port scan alert`
  String get unusualProbesRightAfterA {
    return Intl.message(
      'Unusual probes right after a port scan alert',
      name: 'unusualProbesRightAfterA',
      desc: '',
      args: [],
    );
  }

  /// `Repeated banner requests from an unknown IP`
  String get repeatedBannerRequestsFromAn {
    return Intl.message(
      'Repeated banner requests from an unknown IP',
      name: 'repeatedBannerRequestsFromAn',
      desc: '',
      args: [],
    );
  }

  /// `Connection attempts using odd or malformed packets`
  String get connectionAttemptsUsingOddOr {
    return Intl.message(
      'Connection attempts using odd or malformed packets',
      name: 'connectionAttemptsUsingOddOr',
      desc: '',
      args: [],
    );
  }

  /// `Update any outdated software flagged in alerts`
  String get updateAnyOutdatedSoftwareFlagged {
    return Intl.message(
      'Update any outdated software flagged in alerts',
      name: 'updateAnyOutdatedSoftwareFlagged',
      desc: '',
      args: [],
    );
  }

  /// `Turn off unnecessary background services`
  String get turnOffUnnecessaryBackgroundServices {
    return Intl.message(
      'Turn off unnecessary background services',
      name: 'turnOffUnnecessaryBackgroundServices',
      desc: '',
      args: [],
    );
  }

  /// `Block the scanning IP on your firewall`
  String get blockTheScanningIpOn {
    return Intl.message(
      'Block the scanning IP on your firewall',
      name: 'blockTheScanningIpOn',
      desc: '',
      args: [],
    );
  }

  /// `Turn on automatic updates for your apps and OS`
  String get turnOnAutomaticUpdatesFor {
    return Intl.message(
      'Turn on automatic updates for your apps and OS',
      name: 'turnOnAutomaticUpdatesFor',
      desc: '',
      args: [],
    );
  }

  /// `Uninstall old software you no longer use`
  String get uninstallOldSoftwareYouNo {
    return Intl.message(
      'Uninstall old software you no longer use',
      name: 'uninstallOldSoftwareYouNo',
      desc: '',
      args: [],
    );
  }

  /// `Keep firewall stealth mode enabled on untrusted Wi-Fi`
  String get keepFirewallStealthModeEnabled {
    return Intl.message(
      'Keep firewall stealth mode enabled on untrusted Wi-Fi',
      name: 'keepFirewallStealthModeEnabled',
      desc: '',
      args: [],
    );
  }

  /// `Spy on unencrypted traffic over shared Wi-Fi`
  String get spyOnUnencryptedTrafficOver {
    return Intl.message(
      'Spy on unencrypted traffic over shared Wi-Fi',
      name: 'spyOnUnencryptedTrafficOver',
      desc: '',
      args: [],
    );
  }

  /// `Public Wi-Fi sniffing happens when someone on the same open cafe, mall, or airport network captures data flying between your device and the router.`
  String get publicWifiSniffingHappensWhen {
    return Intl.message(
      'Public Wi-Fi sniffing happens when someone on the same open cafe, mall, or airport network captures data flying between your device and the router.',
      name: 'publicWifiSniffingHappensWhen',
      desc: '',
      args: [],
    );
  }

  /// `See which websites and apps you are visiting`
  String get seeWhichWebsitesAndApps {
    return Intl.message(
      'See which websites and apps you are visiting',
      name: 'seeWhichWebsitesAndApps',
      desc: '',
      args: [],
    );
  }

  /// `Grab passwords or card details sent without encryption`
  String get grabPasswordsOrCardDetails {
    return Intl.message(
      'Grab passwords or card details sent without encryption',
      name: 'grabPasswordsOrCardDetails',
      desc: '',
      args: [],
    );
  }

  /// `Steal session cookies to hijack active accounts`
  String get stealSessionCookiesToHijack {
    return Intl.message(
      'Steal session cookies to hijack active accounts',
      name: 'stealSessionCookiesToHijack',
      desc: '',
      args: [],
    );
  }

  /// `Join a free or poorly secured public Wi-Fi hotspot`
  String get joinAFreeOrPoorly {
    return Intl.message(
      'Join a free or poorly secured public Wi-Fi hotspot',
      name: 'joinAFreeOrPoorly',
      desc: '',
      args: [],
    );
  }

  /// `Run a capture tool to listen to nearby wireless traffic`
  String get runACaptureToolTo {
    return Intl.message(
      'Run a capture tool to listen to nearby wireless traffic',
      name: 'runACaptureToolTo',
      desc: '',
      args: [],
    );
  }

  /// `Filter out unencrypted HTTP requests and logins`
  String get filterOutUnencryptedHttpRequests {
    return Intl.message(
      'Filter out unencrypted HTTP requests and logins',
      name: 'filterOutUnencryptedHttpRequests',
      desc: '',
      args: [],
    );
  }

  /// `Save any exposed passwords or account tokens`
  String get saveAnyExposedPasswordsOr {
    return Intl.message(
      'Save any exposed passwords or account tokens',
      name: 'saveAnyExposedPasswordsOr',
      desc: '',
      args: [],
    );
  }

  /// `Browser warnings about unsafe or invalid certificates`
  String get browserWarningsAboutUnsafeOr {
    return Intl.message(
      'Browser warnings about unsafe or invalid certificates',
      name: 'browserWarningsAboutUnsafeOr',
      desc: '',
      args: [],
    );
  }

  /// `Websites loading over HTTP instead of HTTPS`
  String get websitesLoadingOverHttpInstead {
    return Intl.message(
      'Websites loading over HTTP instead of HTTPS',
      name: 'websitesLoadingOverHttpInstead',
      desc: '',
      args: [],
    );
  }

  /// `Two Wi-Fi networks with nearly identical names`
  String get twoWifiNetworksWithNearly {
    return Intl.message(
      'Two Wi-Fi networks with nearly identical names',
      name: 'twoWifiNetworksWithNearly',
      desc: '',
      args: [],
    );
  }

  /// `Unexpected login prompts on captive portal pages`
  String get unexpectedLoginPromptsOnCaptive {
    return Intl.message(
      'Unexpected login prompts on captive portal pages',
      name: 'unexpectedLoginPromptsOnCaptive',
      desc: '',
      args: [],
    );
  }

  /// `Disconnect from the public Wi-Fi immediately`
  String get disconnectFromThePublicWifi {
    return Intl.message(
      'Disconnect from the public Wi-Fi immediately',
      name: 'disconnectFromThePublicWifi',
      desc: '',
      args: [],
    );
  }

  /// `Switch to your mobile data hotspot instead`
  String get switchToYourMobileData {
    return Intl.message(
      'Switch to your mobile data hotspot instead',
      name: 'switchToYourMobileData',
      desc: '',
      args: [],
    );
  }

  /// `Change passwords for any accounts opened on that network`
  String get changePasswordsForAnyAccounts {
    return Intl.message(
      'Change passwords for any accounts opened on that network',
      name: 'changePasswordsForAnyAccounts',
      desc: '',
      args: [],
    );
  }

  /// `Log out of active sessions from your account settings`
  String get logOutOfActiveSessions {
    return Intl.message(
      'Log out of active sessions from your account settings',
      name: 'logOutOfActiveSessions',
      desc: '',
      args: [],
    );
  }

  /// `Use mobile data for banking, shopping, and sensitive logins`
  String get useMobileDataForBanking {
    return Intl.message(
      'Use mobile data for banking, shopping, and sensitive logins',
      name: 'useMobileDataForBanking',
      desc: '',
      args: [],
    );
  }

  /// `Turn off auto-connect for open Wi-Fi networks`
  String get turnOffAutoconnectForOpen {
    return Intl.message(
      'Turn off auto-connect for open Wi-Fi networks',
      name: 'turnOffAutoconnectForOpen',
      desc: '',
      args: [],
    );
  }

  /// `Only enter info on websites using HTTPS`
  String get onlyEnterInfoOnWebsites {
    return Intl.message(
      'Only enter info on websites using HTTPS',
      name: 'onlyEnterInfoOnWebsites',
      desc: '',
      args: [],
    );
  }

  /// `Use a trusted VPN when working on public Wi-Fi`
  String get useATrustedVpnWhen {
    return Intl.message(
      'Use a trusted VPN when working on public Wi-Fi',
      name: 'useATrustedVpnWhen',
      desc: '',
      args: [],
    );
  }

  /// `Forget public Wi-Fi networks after leaving`
  String get forgetPublicWifiNetworksAfter {
    return Intl.message(
      'Forget public Wi-Fi networks after leaving',
      name: 'forgetPublicWifiNetworksAfter',
      desc: '',
      args: [],
    );
  }

  /// `Gather personal clues from public social posts`
  String get gatherPersonalCluesFromPublic {
    return Intl.message(
      'Gather personal clues from public social posts',
      name: 'gatherPersonalCluesFromPublic',
      desc: '',
      args: [],
    );
  }

  /// `Oversharing happens when public posts, bios, and photos reveal personal facts that attackers collect to guess passwords or craft believable scams.`
  String get oversharingHappensWhenPublicPosts {
    return Intl.message(
      'Oversharing happens when public posts, bios, and photos reveal personal facts that attackers collect to guess passwords or craft believable scams.',
      name: 'oversharingHappensWhenPublicPosts',
      desc: '',
      args: [],
    );
  }

  /// `Find answers to common password reset questions`
  String get findAnswersToCommonPassword {
    return Intl.message(
      'Find answers to common password reset questions',
      name: 'findAnswersToCommonPassword',
      desc: '',
      args: [],
    );
  }

  /// `Learn your school, workplace, or daily routine`
  String get learnYourSchoolWorkplaceOr {
    return Intl.message(
      'Learn your school, workplace, or daily routine',
      name: 'learnYourSchoolWorkplaceOr',
      desc: '',
      args: [],
    );
  }

  /// `Spot friends and family names to impersonate`
  String get spotFriendsAndFamilyNames {
    return Intl.message(
      'Spot friends and family names to impersonate',
      name: 'spotFriendsAndFamilyNames',
      desc: '',
      args: [],
    );
  }

  /// `Collect details that make scam messages look real`
  String get collectDetailsThatMakeScam {
    return Intl.message(
      'Collect details that make scam messages look real',
      name: 'collectDetailsThatMakeScam',
      desc: '',
      args: [],
    );
  }

  /// `Search your public social media profiles and tagged photos`
  String get searchYourPublicSocialMedia {
    return Intl.message(
      'Search your public social media profiles and tagged photos',
      name: 'searchYourPublicSocialMedia',
      desc: '',
      args: [],
    );
  }

  /// `Note birthdates, pet names, and school or work badges`
  String get noteBirthdatesPetNamesAnd {
    return Intl.message(
      'Note birthdates, pet names, and school or work badges',
      name: 'noteBirthdatesPetNamesAnd',
      desc: '',
      args: [],
    );
  }

  /// `Use those personal details in targeted scam messages`
  String get useThosePersonalDetailsIn {
    return Intl.message(
      'Use those personal details in targeted scam messages',
      name: 'useThosePersonalDetailsIn',
      desc: '',
      args: [],
    );
  }

  /// `Scam messages that mention your real school, city, or friends`
  String get scamMessagesThatMentionYour {
    return Intl.message(
      'Scam messages that mention your real school, city, or friends',
      name: 'scamMessagesThatMentionYour',
      desc: '',
      args: [],
    );
  }

  /// `Password reset emails you never requested`
  String get passwordResetEmailsYouNever {
    return Intl.message(
      'Password reset emails you never requested',
      name: 'passwordResetEmailsYouNever',
      desc: '',
      args: [],
    );
  }

  /// `Fake accounts copying your profile photo and bio`
  String get fakeAccountsCopyingYourProfile {
    return Intl.message(
      'Fake accounts copying your profile photo and bio',
      name: 'fakeAccountsCopyingYourProfile',
      desc: '',
      args: [],
    );
  }

  /// `Switch your social media accounts to private`
  String get switchYourSocialMediaAccounts {
    return Intl.message(
      'Switch your social media accounts to private',
      name: 'switchYourSocialMediaAccounts',
      desc: '',
      args: [],
    );
  }

  /// `Remove sensitive info like birthdays and phone numbers from bios`
  String get removeSensitiveInfoLikeBirthdays {
    return Intl.message(
      'Remove sensitive info like birthdays and phone numbers from bios',
      name: 'removeSensitiveInfoLikeBirthdays',
      desc: '',
      args: [],
    );
  }

  /// `Update passwords that use pet names or birth years`
  String get updatePasswordsThatUsePet {
    return Intl.message(
      'Update passwords that use pet names or birth years',
      name: 'updatePasswordsThatUsePet',
      desc: '',
      args: [],
    );
  }

  /// `Report any fake accounts impersonating you`
  String get reportAnyFakeAccountsImpersonating {
    return Intl.message(
      'Report any fake accounts impersonating you',
      name: 'reportAnyFakeAccountsImpersonating',
      desc: '',
      args: [],
    );
  }

  /// `Never post photos of ID cards, boarding passes, or parcel labels`
  String get neverPostPhotosOfId {
    return Intl.message(
      'Never post photos of ID cards, boarding passes, or parcel labels',
      name: 'neverPostPhotosOfId',
      desc: '',
      args: [],
    );
  }

  /// `Turn off live location sharing on public posts`
  String get turnOffLiveLocationSharing {
    return Intl.message(
      'Turn off live location sharing on public posts',
      name: 'turnOffLiveLocationSharing',
      desc: '',
      args: [],
    );
  }

  /// `Review who can see your friends list and tagged photos`
  String get reviewWhoCanSeeYour {
    return Intl.message(
      'Review who can see your friends list and tagged photos',
      name: 'reviewWhoCanSeeYour',
      desc: '',
      args: [],
    );
  }

  /// `Follow the clues before you tap a link`
  String get followTheCluesBeforeYou {
    return Intl.message(
      'Follow the clues before you tap a link',
      name: 'followTheCluesBeforeYou',
      desc: '',
      args: [],
    );
  }

  /// `A phishing link leads to a fake website pretending to be a trusted company, hoping you will sign in or type private information.`
  String get aPhishingLinkLeadsTo {
    return Intl.message(
      'A phishing link leads to a fake website pretending to be a trusted company, hoping you will sign in or type private information.',
      name: 'aPhishingLinkLeadsTo',
      desc: '',
      args: [],
    );
  }

  /// `Your password or one-time sign-in code`
  String get yourPasswordOrOnetimeSignin {
    return Intl.message(
      'Your password or one-time sign-in code',
      name: 'yourPasswordOrOnetimeSignin',
      desc: '',
      args: [],
    );
  }

  /// `Bank card details or personal info`
  String get bankCardDetailsOrPersonal {
    return Intl.message(
      'Bank card details or personal info',
      name: 'bankCardDetailsOrPersonal',
      desc: '',
      args: [],
    );
  }

  /// `Access to an account they can take over`
  String get accessToAnAccountThey {
    return Intl.message(
      'Access to an account they can take over',
      name: 'accessToAnAccountThey',
      desc: '',
      args: [],
    );
  }

  /// `Pretend to be a familiar bank, game, or social app`
  String get pretendToBeAFamiliar {
    return Intl.message(
      'Pretend to be a familiar bank, game, or social app',
      name: 'pretendToBeAFamiliar',
      desc: '',
      args: [],
    );
  }

  /// `Send a link with an urgent warning or free reward`
  String get sendALinkWithAn {
    return Intl.message(
      'Send a link with an urgent warning or free reward',
      name: 'sendALinkWithAn',
      desc: '',
      args: [],
    );
  }

  /// `Show a fake login or payment page that looks real`
  String get showAFakeLoginOr {
    return Intl.message(
      'Show a fake login or payment page that looks real',
      name: 'showAFakeLoginOr',
      desc: '',
      args: [],
    );
  }

  /// `Steal whatever details you type into the form`
  String get stealWhateverDetailsYouType {
    return Intl.message(
      'Steal whatever details you type into the form',
      name: 'stealWhateverDetailsYouType',
      desc: '',
      args: [],
    );
  }

  /// `Look-alike web addresses with tiny spelling changes`
  String get lookalikeWebAddressesWithTiny {
    return Intl.message(
      'Look-alike web addresses with tiny spelling changes',
      name: 'lookalikeWebAddressesWithTiny',
      desc: '',
      args: [],
    );
  }

  /// `Shortened links or unexpected attachments`
  String get shortenedLinksOrUnexpectedAttachments {
    return Intl.message(
      'Shortened links or unexpected attachments',
      name: 'shortenedLinksOrUnexpectedAttachments',
      desc: '',
      args: [],
    );
  }

  /// `A page asking for details the real service never requests`
  String get aPageAskingForDetails {
    return Intl.message(
      'A page asking for details the real service never requests',
      name: 'aPageAskingForDetails',
      desc: '',
      args: [],
    );
  }

  /// `Close the page right away without typing anything`
  String get closeThePageRightAway {
    return Intl.message(
      'Close the page right away without typing anything',
      name: 'closeThePageRightAway',
      desc: '',
      args: [],
    );
  }

  /// `Change your password on the official app if you entered it`
  String get changeYourPasswordOnThe {
    return Intl.message(
      'Change your password on the official app if you entered it',
      name: 'changeYourPasswordOnThe',
      desc: '',
      args: [],
    );
  }

  /// `Turn on multi-factor authentication on that account`
  String get turnOnMultifactorAuthenticationOn {
    return Intl.message(
      'Turn on multi-factor authentication on that account',
      name: 'turnOnMultifactorAuthenticationOn',
      desc: '',
      args: [],
    );
  }

  /// `Contact your bank right away if you entered card details`
  String get contactYourBankRightAway {
    return Intl.message(
      'Contact your bank right away if you entered card details',
      name: 'contactYourBankRightAway',
      desc: '',
      args: [],
    );
  }

  /// `Open the official app or use a saved bookmark instead`
  String get openTheOfficialAppOr {
    return Intl.message(
      'Open the official app or use a saved bookmark instead',
      name: 'openTheOfficialAppOr',
      desc: '',
      args: [],
    );
  }

  /// `Check the full web address before logging in`
  String get checkTheFullWebAddress {
    return Intl.message(
      'Check the full web address before logging in',
      name: 'checkTheFullWebAddress',
      desc: '',
      args: [],
    );
  }

  /// `Never enter one-time sign-in codes on a linked page`
  String get neverEnterOnetimeSigninCodes {
    return Intl.message(
      'Never enter one-time sign-in codes on a linked page',
      name: 'neverEnterOnetimeSigninCodes',
      desc: '',
      args: [],
    );
  }

  /// `Pause and double-check unexpected warnings before clicking`
  String get pauseAndDoublecheckUnexpectedWarnings {
    return Intl.message(
      'Pause and double-check unexpected warnings before clicking',
      name: 'pauseAndDoublecheckUnexpectedWarnings',
      desc: '',
      args: [],
    );
  }

  /// `Catch the pressure tactics in suspicious texts`
  String get catchThePressureTacticsIn {
    return Intl.message(
      'Catch the pressure tactics in suspicious texts',
      name: 'catchThePressureTacticsIn',
      desc: '',
      args: [],
    );
  }

  /// `A text scam uses SMS or chat apps to fake a delivery notice, bank alert, or prize and pressure you into acting fast.`
  String get aTextScamUsesSms {
    return Intl.message(
      'A text scam uses SMS or chat apps to fake a delivery notice, bank alert, or prize and pressure you into acting fast.',
      name: 'aTextScamUsesSms',
      desc: '',
      args: [],
    );
  }

  /// `Passwords or SMS verification codes`
  String get passwordsOrSmsVerificationCodes {
    return Intl.message(
      'Passwords or SMS verification codes',
      name: 'passwordsOrSmsVerificationCodes',
      desc: '',
      args: [],
    );
  }

  /// `Small fee payments that capture your card info`
  String get smallFeePaymentsThatCapture {
    return Intl.message(
      'Small fee payments that capture your card info',
      name: 'smallFeePaymentsThatCapture',
      desc: '',
      args: [],
    );
  }

  /// `A quick reply to mark your number as active`
  String get aQuickReplyToMark {
    return Intl.message(
      'A quick reply to mark your number as active',
      name: 'aQuickReplyToMark',
      desc: '',
      args: [],
    );
  }

  /// `Pretend to be a courier, bank, or government office`
  String get pretendToBeACourier {
    return Intl.message(
      'Pretend to be a courier, bank, or government office',
      name: 'pretendToBeACourier',
      desc: '',
      args: [],
    );
  }

  /// `Create panic with an account lock, fine, or missed parcel`
  String get createPanicWithAnAccount {
    return Intl.message(
      'Create panic with an account lock, fine, or missed parcel',
      name: 'createPanicWithAnAccount',
      desc: '',
      args: [],
    );
  }

  /// `Push you to tap a link or send a verification code`
  String get pushYouToTapA {
    return Intl.message(
      'Push you to tap a link or send a verification code',
      name: 'pushYouToTapA',
      desc: '',
      args: [],
    );
  }

  /// `Keep messaging you so you do not stop to think`
  String get keepMessagingYouSoYou {
    return Intl.message(
      'Keep messaging you so you do not stop to think',
      name: 'keepMessagingYouSoYou',
      desc: '',
      args: [],
    );
  }

  /// `Urgent threats, surprise fees, or free prize claims`
  String get urgentThreatsSurpriseFeesOr {
    return Intl.message(
      'Urgent threats, surprise fees, or free prize claims',
      name: 'urgentThreatsSurpriseFeesOr',
      desc: '',
      args: [],
    );
  }

  /// `Messages sent from a random personal mobile number`
  String get messagesSentFromARandom {
    return Intl.message(
      'Messages sent from a random personal mobile number',
      name: 'messagesSentFromARandom',
      desc: '',
      args: [],
    );
  }

  /// `Requests for passwords or six-digit OTP codes`
  String get requestsForPasswordsOrSixdigit {
    return Intl.message(
      'Requests for passwords or six-digit OTP codes',
      name: 'requestsForPasswordsOrSixdigit',
      desc: '',
      args: [],
    );
  }

  /// `Links that do not match the real company website`
  String get linksThatDoNotMatch {
    return Intl.message(
      'Links that do not match the real company website',
      name: 'linksThatDoNotMatch',
      desc: '',
      args: [],
    );
  }

  /// `Stop replying and do not tap any links`
  String get stopReplyingAndDoNot {
    return Intl.message(
      'Stop replying and do not tap any links',
      name: 'stopReplyingAndDoNot',
      desc: '',
      args: [],
    );
  }

  /// `Change your password in the official app if you shared it`
  String get changeYourPasswordInThe {
    return Intl.message(
      'Change your password in the official app if you shared it',
      name: 'changeYourPasswordInThe',
      desc: '',
      args: [],
    );
  }

  /// `Call your bank to freeze your card if you paid`
  String get callYourBankToFreeze {
    return Intl.message(
      'Call your bank to freeze your card if you paid',
      name: 'callYourBankToFreeze',
      desc: '',
      args: [],
    );
  }

  /// `Block and report the sender inside the messaging app`
  String get blockAndReportTheSender {
    return Intl.message(
      'Block and report the sender inside the messaging app',
      name: 'blockAndReportTheSender',
      desc: '',
      args: [],
    );
  }

  /// `Check delivery or bank updates inside their official apps`
  String get checkDeliveryOrBankUpdates {
    return Intl.message(
      'Check delivery or bank updates inside their official apps',
      name: 'checkDeliveryOrBankUpdates',
      desc: '',
      args: [],
    );
  }

  /// `Never share passwords or verification codes over chat`
  String get neverSharePasswordsOrVerification {
    return Intl.message(
      'Never share passwords or verification codes over chat',
      name: 'neverSharePasswordsOrVerification',
      desc: '',
      args: [],
    );
  }

  /// `Block and delete suspicious texts right away`
  String get blockAndDeleteSuspiciousTexts {
    return Intl.message(
      'Block and delete suspicious texts right away',
      name: 'blockAndDeleteSuspiciousTexts',
      desc: '',
      args: [],
    );
  }

  /// `Spot risky app files sent outside app stores`
  String get spotRiskyAppFilesSent {
    return Intl.message(
      'Spot risky app files sent outside app stores',
      name: 'spotRiskyAppFilesSent',
      desc: '',
      args: [],
    );
  }

  /// `A fake app download tricks you into installing an unverified app file, often an APK sent over chat, that hides spyware inside.`
  String get aFakeAppDownloadTricks {
    return Intl.message(
      'A fake app download tricks you into installing an unverified app file, often an APK sent over chat, that hides spyware inside.',
      name: 'aFakeAppDownloadTricks',
      desc: '',
      args: [],
    );
  }

  /// `Permission to read your incoming SMS and OTP codes`
  String get permissionToReadYourIncoming {
    return Intl.message(
      'Permission to read your incoming SMS and OTP codes',
      name: 'permissionToReadYourIncoming',
      desc: '',
      args: [],
    );
  }

  /// `Access to your contacts, photos, and notifications`
  String get accessToYourContactsPhotos {
    return Intl.message(
      'Access to your contacts, photos, and notifications',
      name: 'accessToYourContactsPhotos',
      desc: '',
      args: [],
    );
  }

  /// `Control over your device to drain banking or e-wallet apps`
  String get controlOverYourDeviceTo {
    return Intl.message(
      'Control over your device to drain banking or e-wallet apps',
      name: 'controlOverYourDeviceTo',
      desc: '',
      args: [],
    );
  }

  /// `Send a fake wedding invite, parcel app, or game mod file`
  String get sendAFakeWeddingInvite {
    return Intl.message(
      'Send a fake wedding invite, parcel app, or game mod file',
      name: 'sendAFakeWeddingInvite',
      desc: '',
      args: [],
    );
  }

  /// `Ask you to allow installs from unknown sources`
  String get askYouToAllowInstalls {
    return Intl.message(
      'Ask you to allow installs from unknown sources',
      name: 'askYouToAllowInstalls',
      desc: '',
      args: [],
    );
  }

  /// `Run silently in the background after installation`
  String get runSilentlyInTheBackground {
    return Intl.message(
      'Run silently in the background after installation',
      name: 'runSilentlyInTheBackground',
      desc: '',
      args: [],
    );
  }

  /// `Forward your banking OTP messages straight to scammers`
  String get forwardYourBankingOtpMessages {
    return Intl.message(
      'Forward your banking OTP messages straight to scammers',
      name: 'forwardYourBankingOtpMessages',
      desc: '',
      args: [],
    );
  }

  /// `Someone sends an APK or installer file in a chat app`
  String get someoneSendsAnApkOr {
    return Intl.message(
      'Someone sends an APK or installer file in a chat app',
      name: 'someoneSendsAnApkOr',
      desc: '',
      args: [],
    );
  }

  /// `Your phone warns that the app source is untrusted`
  String get yourPhoneWarnsThatThe {
    return Intl.message(
      'Your phone warns that the app source is untrusted',
      name: 'yourPhoneWarnsThatThe',
      desc: '',
      args: [],
    );
  }

  /// `The app asks for SMS or accessibility permissions it does not need`
  String get theAppAsksForSms {
    return Intl.message(
      'The app asks for SMS or accessibility permissions it does not need',
      name: 'theAppAsksForSms',
      desc: '',
      args: [],
    );
  }

  /// `Your phone heats up, lags, or drains battery suddenly`
  String get yourPhoneHeatsUpLags {
    return Intl.message(
      'Your phone heats up, lags, or drains battery suddenly',
      name: 'yourPhoneHeatsUpLags',
      desc: '',
      args: [],
    );
  }

  /// `Turn on Airplane Mode or disconnect Wi-Fi and mobile data`
  String get turnOnAirplaneModeOr {
    return Intl.message(
      'Turn on Airplane Mode or disconnect Wi-Fi and mobile data',
      name: 'turnOnAirplaneModeOr',
      desc: '',
      args: [],
    );
  }

  /// `Uninstall the suspicious app immediately from Settings`
  String get uninstallTheSuspiciousAppImmediately {
    return Intl.message(
      'Uninstall the suspicious app immediately from Settings',
      name: 'uninstallTheSuspiciousAppImmediately',
      desc: '',
      args: [],
    );
  }

  /// `Call your bank or e-wallet provider from another phone to freeze accounts`
  String get callYourBankOrEwallet {
    return Intl.message(
      'Call your bank or e-wallet provider from another phone to freeze accounts',
      name: 'callYourBankOrEwallet',
      desc: '',
      args: [],
    );
  }

  /// `Reset your device if the app refuses to uninstall`
  String get resetYourDeviceIfThe {
    return Intl.message(
      'Reset your device if the app refuses to uninstall',
      name: 'resetYourDeviceIfThe',
      desc: '',
      args: [],
    );
  }

  /// `Only download apps from Google Play Store or Apple App Store`
  String get onlyDownloadAppsFromGoogle {
    return Intl.message(
      'Only download apps from Google Play Store or Apple App Store',
      name: 'onlyDownloadAppsFromGoogle',
      desc: '',
      args: [],
    );
  }

  /// `Never install APK files sent through WhatsApp or Telegram`
  String get neverInstallApkFilesSent {
    return Intl.message(
      'Never install APK files sent through WhatsApp or Telegram',
      name: 'neverInstallApkFilesSent',
      desc: '',
      args: [],
    );
  }

  /// `Keep Install Unknown Apps turned off in phone settings`
  String get keepInstallUnknownAppsTurned {
    return Intl.message(
      'Keep Install Unknown Apps turned off in phone settings',
      name: 'keepInstallUnknownAppsTurned',
      desc: '',
      args: [],
    );
  }

  /// `Check app permissions before tapping Allow`
  String get checkAppPermissionsBeforeTapping {
    return Intl.message(
      'Check app permissions before tapping Allow',
      name: 'checkAppPermissionsBeforeTapping',
      desc: '',
      args: [],
    );
  }

  /// `Check where a QR code leads before scanning`
  String get checkWhereAQrCode {
    return Intl.message(
      'Check where a QR code leads before scanning',
      name: 'checkWhereAQrCode',
      desc: '',
      args: [],
    );
  }

  /// `A QR code scam hides a phishing or fake payment link inside a QR code sticker, poster, or image so you cannot see the web address first.`
  String get aQrCodeScamHides {
    return Intl.message(
      'A QR code scam hides a phishing or fake payment link inside a QR code sticker, poster, or image so you cannot see the web address first.',
      name: 'aQrCodeScamHides',
      desc: '',
      args: [],
    );
  }

  /// `Your e-wallet or banking login details`
  String get yourEwalletOrBankingLogin {
    return Intl.message(
      'Your e-wallet or banking login details',
      name: 'yourEwalletOrBankingLogin',
      desc: '',
      args: [],
    );
  }

  /// `Card payments sent to a scammer account`
  String get cardPaymentsSentToA {
    return Intl.message(
      'Card payments sent to a scammer account',
      name: 'cardPaymentsSentToA',
      desc: '',
      args: [],
    );
  }

  /// `Permission to link your messaging account to their device`
  String get permissionToLinkYourMessaging {
    return Intl.message(
      'Permission to link your messaging account to their device',
      name: 'permissionToLinkYourMessaging',
      desc: '',
      args: [],
    );
  }

  /// `Paste fake QR stickers over real parking or payment codes`
  String get pasteFakeQrStickersOver {
    return Intl.message(
      'Paste fake QR stickers over real parking or payment codes',
      name: 'pasteFakeQrStickersOver',
      desc: '',
      args: [],
    );
  }

  /// `Send QR codes in emails or chats claiming you won a reward`
  String get sendQrCodesInEmails {
    return Intl.message(
      'Send QR codes in emails or chats claiming you won a reward',
      name: 'sendQrCodesInEmails',
      desc: '',
      args: [],
    );
  }

  /// `Direct your browser to a fake login or checkout page`
  String get directYourBrowserToA {
    return Intl.message(
      'Direct your browser to a fake login or checkout page',
      name: 'directYourBrowserToA',
      desc: '',
      args: [],
    );
  }

  /// `A QR sticker pasted unevenly on top of an original sign`
  String get aQrStickerPastedUnevenly {
    return Intl.message(
      'A QR sticker pasted unevenly on top of an original sign',
      name: 'aQrStickerPastedUnevenly',
      desc: '',
      args: [],
    );
  }

  /// `The preview link looks strange or misspelled after scanning`
  String get thePreviewLinkLooksStrange {
    return Intl.message(
      'The preview link looks strange or misspelled after scanning',
      name: 'thePreviewLinkLooksStrange',
      desc: '',
      args: [],
    );
  }

  /// `A QR code asks you to log in just to view a menu or flyer`
  String get aQrCodeAsksYou {
    return Intl.message(
      'A QR code asks you to log in just to view a menu or flyer',
      name: 'aQrCodeAsksYou',
      desc: '',
      args: [],
    );
  }

  /// `Close the webpage immediately without logging in or paying`
  String get closeTheWebpageImmediatelyWithout {
    return Intl.message(
      'Close the webpage immediately without logging in or paying',
      name: 'closeTheWebpageImmediatelyWithout',
      desc: '',
      args: [],
    );
  }

  /// `Change your password if you entered account details`
  String get changeYourPasswordIfYou {
    return Intl.message(
      'Change your password if you entered account details',
      name: 'changeYourPasswordIfYou',
      desc: '',
      args: [],
    );
  }

  /// `Tell the shop staff or building owner about fake stickers`
  String get tellTheShopStaffOr {
    return Intl.message(
      'Tell the shop staff or building owner about fake stickers',
      name: 'tellTheShopStaffOr',
      desc: '',
      args: [],
    );
  }

  /// `Preview the URL shown by your camera before tapping to open`
  String get previewTheUrlShownBy {
    return Intl.message(
      'Preview the URL shown by your camera before tapping to open',
      name: 'previewTheUrlShownBy',
      desc: '',
      args: [],
    );
  }

  /// `Check if a public QR code is a sticker placed over another sign`
  String get checkIfAPublicQr {
    return Intl.message(
      'Check if a public QR code is a sticker placed over another sign',
      name: 'checkIfAPublicQr',
      desc: '',
      args: [],
    );
  }

  /// `Avoid scanning QR codes sent in unexpected emails or DMs`
  String get avoidScanningQrCodesSent {
    return Intl.message(
      'Avoid scanning QR codes sent in unexpected emails or DMs',
      name: 'avoidScanningQrCodesSent',
      desc: '',
      args: [],
    );
  }

  /// `Use official merchant apps for payments whenever possible`
  String get useOfficialMerchantAppsFor {
    return Intl.message(
      'Use official merchant apps for payments whenever possible',
      name: 'useOfficialMerchantAppsFor',
      desc: '',
      args: [],
    );
  }

  /// `Verify when a friend asks for money or codes`
  String get verifyWhenAFriendAsks {
    return Intl.message(
      'Verify when a friend asks for money or codes',
      name: 'verifyWhenAFriendAsks',
      desc: '',
      args: [],
    );
  }

  /// `Account impersonation happens when scammers copy a friend or creator profile, or hijack their real account, to ask you for cash or login codes.`
  String get accountImpersonationHappensWhenScammer {
    return Intl.message(
      'Account impersonation happens when scammers copy a friend or creator profile, or hijack their real account, to ask you for cash or login codes.',
      name: 'accountImpersonationHappensWhenScammer',
      desc: '',
      args: [],
    );
  }

  /// `Quick money transfers sent out of trust`
  String get quickMoneyTransfersSentOut {
    return Intl.message(
      'Quick money transfers sent out of trust',
      name: 'quickMoneyTransfersSentOut',
      desc: '',
      args: [],
    );
  }

  /// `Your six-digit verification code to hijack your account next`
  String get yourSixdigitVerificationCodeTo {
    return Intl.message(
      'Your six-digit verification code to hijack your account next',
      name: 'yourSixdigitVerificationCodeTo',
      desc: '',
      args: [],
    );
  }

  /// `Votes or logins on a fake contest link`
  String get votesOrLoginsOnA {
    return Intl.message(
      'Votes or logins on a fake contest link',
      name: 'votesOrLoginsOnA',
      desc: '',
      args: [],
    );
  }

  /// `Clone a friend profile photo and username or take over their login`
  String get cloneAFriendProfilePhoto {
    return Intl.message(
      'Clone a friend profile photo and username or take over their login',
      name: 'cloneAFriendProfilePhoto',
      desc: '',
      args: [],
    );
  }

  /// `Message you with an urgent excuse like a lost wallet or emergency`
  String get messageYouWithAnUrgent {
    return Intl.message(
      'Message you with an urgent excuse like a lost wallet or emergency',
      name: 'messageYouWithAnUrgent',
      desc: '',
      args: [],
    );
  }

  /// `Ask you to transfer money or forward an SMS code they sent by mistake`
  String get askYouToTransferMoney {
    return Intl.message(
      'Ask you to transfer money or forward an SMS code they sent by mistake',
      name: 'askYouToTransferMoney',
      desc: '',
      args: [],
    );
  }

  /// `A friend suddenly asks for money or a verification code over text`
  String get aFriendSuddenlyAsksFor {
    return Intl.message(
      'A friend suddenly asks for money or a verification code over text',
      name: 'aFriendSuddenlyAsksFor',
      desc: '',
      args: [],
    );
  }

  /// `The account has a slightly altered username or few recent posts`
  String get theAccountHasASlightly {
    return Intl.message(
      'The account has a slightly altered username or few recent posts',
      name: 'theAccountHasASlightly',
      desc: '',
      args: [],
    );
  }

  /// `They refuse to answer a quick voice call and push you to hurry`
  String get theyRefuseToAnswerA {
    return Intl.message(
      'They refuse to answer a quick voice call and push you to hurry',
      name: 'theyRefuseToAnswerA',
      desc: '',
      args: [],
    );
  }

  /// `Stop messaging the suspicious account immediately`
  String get stopMessagingTheSuspiciousAccount {
    return Intl.message(
      'Stop messaging the suspicious account immediately',
      name: 'stopMessagingTheSuspiciousAccount',
      desc: '',
      args: [],
    );
  }

  /// `Call your friend on their real phone number to warn them`
  String get callYourFriendOnTheir {
    return Intl.message(
      'Call your friend on their real phone number to warn them',
      name: 'callYourFriendOnTheir',
      desc: '',
      args: [],
    );
  }

  /// `Report the fake or hacked profile to the social platform`
  String get reportTheFakeOrHacked {
    return Intl.message(
      'Report the fake or hacked profile to the social platform',
      name: 'reportTheFakeOrHacked',
      desc: '',
      args: [],
    );
  }

  /// `Change your password right away if you shared any login code`
  String get changeYourPasswordRightAway {
    return Intl.message(
      'Change your password right away if you shared any login code',
      name: 'changeYourPasswordRightAway',
      desc: '',
      args: [],
    );
  }

  /// `Always call or voice-verify before sending money to a friend`
  String get alwaysCallOrVoiceverifyBefore {
    return Intl.message(
      'Always call or voice-verify before sending money to a friend',
      name: 'alwaysCallOrVoiceverifyBefore',
      desc: '',
      args: [],
    );
  }

  /// `Never share six-digit verification codes with anyone, even close friends`
  String get neverShareSixdigitVerificationCodes {
    return Intl.message(
      'Never share six-digit verification codes with anyone, even close friends',
      name: 'neverShareSixdigitVerificationCodes',
      desc: '',
      args: [],
    );
  }

  /// `Turn on multi-factor authentication on all social and chat apps`
  String get turnOnMultifactorAuthenticationOn2 {
    return Intl.message(
      'Turn on multi-factor authentication on all social and chat apps',
      name: 'turnOnMultifactorAuthenticationOn2',
      desc: '',
      args: [],
    );
  }

  /// `Recognize traffic floods that disrupt a service`
  String get recognizeTrafficFloodsThatDisrupt {
    return Intl.message(
      'Recognize traffic floods that disrupt a service',
      name: 'recognizeTrafficFloodsThatDisrupt',
      desc: '',
      args: [],
    );
  }

  /// `A denial-of-service (DoS) attack overwhelms a device or online service with fake traffic, making it slow or unavailable for real users.`
  String get aDenialofserviceDosAttackOverwhelms {
    return Intl.message(
      'A denial-of-service (DoS) attack overwhelms a device or online service with fake traffic, making it slow or unavailable for real users.',
      name: 'aDenialofserviceDosAttackOverwhelms',
      desc: '',
      args: [],
    );
  }

  /// `Knock a game server, website, or Wi-Fi network offline`
  String get knockAGameServerWebsite {
    return Intl.message(
      'Knock a game server, website, or Wi-Fi network offline',
      name: 'knockAGameServerWebsite',
      desc: '',
      args: [],
    );
  }

  /// `Interrupt normal access for regular users`
  String get interruptNormalAccessForRegular {
    return Intl.message(
      'Interrupt normal access for regular users',
      name: 'interruptNormalAccessForRegular',
      desc: '',
      args: [],
    );
  }

  /// `Cause frustrating lag and delays during peak use`
  String get causeFrustratingLagAndDelays {
    return Intl.message(
      'Cause frustrating lag and delays during peak use',
      name: 'causeFrustratingLagAndDelays',
      desc: '',
      args: [],
    );
  }

  /// `Send a massive burst of fake traffic or requests`
  String get sendAMassiveBurstOf {
    return Intl.message(
      'Send a massive burst of fake traffic or requests',
      name: 'sendAMassiveBurstOf',
      desc: '',
      args: [],
    );
  }

  /// `Overload the target bandwidth or connection queue`
  String get overloadTheTargetBandwidthOr {
    return Intl.message(
      'Overload the target bandwidth or connection queue',
      name: 'overloadTheTargetBandwidthOr',
      desc: '',
      args: [],
    );
  }

  /// `Use many infected devices at once in a DDoS flood`
  String get useManyInfectedDevicesAt {
    return Intl.message(
      'Use many infected devices at once in a DDoS flood',
      name: 'useManyInfectedDevicesAt',
      desc: '',
      args: [],
    );
  }

  /// `Sudden extreme lag or total service outage`
  String get suddenExtremeLagOrTotal {
    return Intl.message(
      'Sudden extreme lag or total service outage',
      name: 'suddenExtremeLagOrTotal',
      desc: '',
      args: [],
    );
  }

  /// `Unusually high incoming traffic alerts at the same time`
  String get unusuallyHighIncomingTrafficAlerts {
    return Intl.message(
      'Unusually high incoming traffic alerts at the same time',
      name: 'unusuallyHighIncomingTrafficAlerts',
      desc: '',
      args: [],
    );
  }

  /// `Multiple users report the same service crashing together`
  String get multipleUsersReportTheSame {
    return Intl.message(
      'Multiple users report the same service crashing together',
      name: 'multipleUsersReportTheSame',
      desc: '',
      args: [],
    );
  }

  /// `Tell the service provider or network administrator`
  String get tellTheServiceProviderOr {
    return Intl.message(
      'Tell the service provider or network administrator',
      name: 'tellTheServiceProviderOr',
      desc: '',
      args: [],
    );
  }

  /// `Save the alert details and note when the slowdown started`
  String get saveTheAlertDetailsAnd {
    return Intl.message(
      'Save the alert details and note when the slowdown started',
      name: 'saveTheAlertDetailsAnd',
      desc: '',
      args: [],
    );
  }

  /// `Restart your router if a home IP flood is targeting your connection`
  String get restartYourRouterIfA {
    return Intl.message(
      'Restart your router if a home IP flood is targeting your connection',
      name: 'restartYourRouterIfA',
      desc: '',
      args: [],
    );
  }

  /// `Wait for provider updates instead of spamming refresh`
  String get waitForProviderUpdatesInstead {
    return Intl.message(
      'Wait for provider updates instead of spamming refresh',
      name: 'waitForProviderUpdatesInstead',
      desc: '',
      args: [],
    );
  }

  /// `Keep your router firmware and devices updated`
  String get keepYourRouterFirmwareAnd {
    return Intl.message(
      'Keep your router firmware and devices updated',
      name: 'keepYourRouterFirmwareAnd',
      desc: '',
      args: [],
    );
  }

  /// `Avoid clicking shady links that log your home IP address`
  String get avoidClickingShadyLinksThat {
    return Intl.message(
      'Avoid clicking shady links that log your home IP address',
      name: 'avoidClickingShadyLinksThat',
      desc: '',
      args: [],
    );
  }

  /// `Use traffic filtering or DDoS protection for hosted servers`
  String get useTrafficFilteringOrDdos {
    return Intl.message(
      'Use traffic filtering or DDoS protection for hosted servers',
      name: 'useTrafficFilteringOrDdos',
      desc: '',
      args: [],
    );
  }

  /// `Spot repeated attempts to get into an account`
  String get spotRepeatedAttemptsToGet {
    return Intl.message(
      'Spot repeated attempts to get into an account',
      name: 'spotRepeatedAttemptsToGet',
      desc: '',
      args: [],
    );
  }

  /// `A password-guessing attack uses automated tools to try thousands of passwords until one unlocks your account.`
  String get aPasswordguessingAttackUsesAutomated {
    return Intl.message(
      'A password-guessing attack uses automated tools to try thousands of passwords until one unlocks your account.',
      name: 'aPasswordguessingAttackUsesAutomated',
      desc: '',
      args: [],
    );
  }

  /// `Full access to your account and private messages`
  String get fullAccessToYourAccount {
    return Intl.message(
      'Full access to your account and private messages',
      name: 'fullAccessToYourAccount',
      desc: '',
      args: [],
    );
  }

  /// `Saved payment cards, game items, or rewards`
  String get savedPaymentCardsGameItems {
    return Intl.message(
      'Saved payment cards, game items, or rewards',
      name: 'savedPaymentCardsGameItems',
      desc: '',
      args: [],
    );
  }

  /// `A way to impersonate you and scam your friends`
  String get aWayToImpersonateYou {
    return Intl.message(
      'A way to impersonate you and scam your friends',
      name: 'aWayToImpersonateYou',
      desc: '',
      args: [],
    );
  }

  /// `Run automated scripts to test common passwords rapidly`
  String get runAutomatedScriptsToTest {
    return Intl.message(
      'Run automated scripts to test common passwords rapidly',
      name: 'runAutomatedScriptsToTest',
      desc: '',
      args: [],
    );
  }

  /// `Target accounts without login attempt limits`
  String get targetAccountsWithoutLoginAttempt {
    return Intl.message(
      'Target accounts without login attempt limits',
      name: 'targetAccountsWithoutLoginAttempt',
      desc: '',
      args: [],
    );
  }

  /// `Log in and change recovery emails once a guess works`
  String get logInAndChangeRecovery {
    return Intl.message(
      'Log in and change recovery emails once a guess works',
      name: 'logInAndChangeRecovery',
      desc: '',
      args: [],
    );
  }

  /// `Repeated failed sign-in alerts in your email`
  String get repeatedFailedSigninAlertsIn {
    return Intl.message(
      'Repeated failed sign-in alerts in your email',
      name: 'repeatedFailedSigninAlertsIn',
      desc: '',
      args: [],
    );
  }

  /// `Account lockouts that you did not cause`
  String get accountLockoutsThatYouDid {
    return Intl.message(
      'Account lockouts that you did not cause',
      name: 'accountLockoutsThatYouDid',
      desc: '',
      args: [],
    );
  }

  /// `Login approval prompts popping up while you are asleep`
  String get loginApprovalPromptsPoppingUp {
    return Intl.message(
      'Login approval prompts popping up while you are asleep',
      name: 'loginApprovalPromptsPoppingUp',
      desc: '',
      args: [],
    );
  }

  /// `Sign-in notices from a strange city or device`
  String get signinNoticesFromAStrange {
    return Intl.message(
      'Sign-in notices from a strange city or device',
      name: 'signinNoticesFromAStrange',
      desc: '',
      args: [],
    );
  }

  /// `Change your password immediately in the official app`
  String get changeYourPasswordImmediatelyIn {
    return Intl.message(
      'Change your password immediately in the official app',
      name: 'changeYourPasswordImmediatelyIn',
      desc: '',
      args: [],
    );
  }

  /// `Log out of all active devices from security settings`
  String get logOutOfAllActive {
    return Intl.message(
      'Log out of all active devices from security settings',
      name: 'logOutOfAllActive',
      desc: '',
      args: [],
    );
  }

  /// `Turn on multi-factor authentication right away`
  String get turnOnMultifactorAuthenticationRight {
    return Intl.message(
      'Turn on multi-factor authentication right away',
      name: 'turnOnMultifactorAuthenticationRight',
      desc: '',
      args: [],
    );
  }

  /// `Check that your recovery email and phone number are still yours`
  String get checkThatYourRecoveryEmail {
    return Intl.message(
      'Check that your recovery email and phone number are still yours',
      name: 'checkThatYourRecoveryEmail',
      desc: '',
      args: [],
    );
  }

  /// `Use long passphrases instead of short common words`
  String get useLongPassphrasesInsteadOf {
    return Intl.message(
      'Use long passphrases instead of short common words',
      name: 'useLongPassphrasesInsteadOf',
      desc: '',
      args: [],
    );
  }

  /// `Never use birthdays, pet names, or simple number patterns`
  String get neverUseBirthdaysPetNames {
    return Intl.message(
      'Never use birthdays, pet names, or simple number patterns',
      name: 'neverUseBirthdaysPetNames',
      desc: '',
      args: [],
    );
  }

  /// `Turn on multi-factor sign-in and never share login codes`
  String get turnOnMultifactorSigninAnd {
    return Intl.message(
      'Turn on multi-factor sign-in and never share login codes',
      name: 'turnOnMultifactorSigninAnd',
      desc: '',
      args: [],
    );
  }

  /// `Store unique passwords in a trusted password manager`
  String get storeUniquePasswordsInA {
    return Intl.message(
      'Store unique passwords in a trusted password manager',
      name: 'storeUniquePasswordsInA',
      desc: '',
      args: [],
    );
  }

  /// `Stop bots reusing leaked passwords on your accounts`
  String get stopBotsReusingLeakedPasswords {
    return Intl.message(
      'Stop bots reusing leaked passwords on your accounts',
      name: 'stopBotsReusingLeakedPasswords',
      desc: '',
      args: [],
    );
  }

  /// `Credential stuffing happens when attackers take usernames and passwords leaked from one hacked website and test them across your other apps.`
  String get credentialStuffingHappensWhenAttackers {
    return Intl.message(
      'Credential stuffing happens when attackers take usernames and passwords leaked from one hacked website and test them across your other apps.',
      name: 'credentialStuffingHappensWhenAttackers',
      desc: '',
      args: [],
    );
  }

  /// `Break into high-value accounts like email, banking, or gaming`
  String get breakIntoHighvalueAccountsLike {
    return Intl.message(
      'Break into high-value accounts like email, banking, or gaming',
      name: 'breakIntoHighvalueAccountsLike',
      desc: '',
      args: [],
    );
  }

  /// `Take over multiple accounts owned by the same person`
  String get takeOverMultipleAccountsOwned {
    return Intl.message(
      'Take over multiple accounts owned by the same person',
      name: 'takeOverMultipleAccountsOwned',
      desc: '',
      args: [],
    );
  }

  /// `Sell working account logins online`
  String get sellWorkingAccountLoginsOnline {
    return Intl.message(
      'Sell working account logins online',
      name: 'sellWorkingAccountLoginsOnline',
      desc: '',
      args: [],
    );
  }

  /// `Download leaked password lists from past data breaches`
  String get downloadLeakedPasswordListsFrom {
    return Intl.message(
      'Download leaked password lists from past data breaches',
      name: 'downloadLeakedPasswordListsFrom',
      desc: '',
      args: [],
    );
  }

  /// `Use bots to test those exact email and password pairs everywhere`
  String get useBotsToTestThose {
    return Intl.message(
      'Use bots to test those exact email and password pairs everywhere',
      name: 'useBotsToTestThose',
      desc: '',
      args: [],
    );
  }

  /// `Lock you out as soon as a reused password works`
  String get lockYouOutAsSoon {
    return Intl.message(
      'Lock you out as soon as a reused password works',
      name: 'lockYouOutAsSoon',
      desc: '',
      args: [],
    );
  }

  /// `A data breach alert warning your email was exposed`
  String get aDataBreachAlertWarning {
    return Intl.message(
      'A data breach alert warning your email was exposed',
      name: 'aDataBreachAlertWarning',
      desc: '',
      args: [],
    );
  }

  /// `Unexpected logins on an old account you rarely open`
  String get unexpectedLoginsOnAnOld {
    return Intl.message(
      'Unexpected logins on an old account you rarely open',
      name: 'unexpectedLoginsOnAnOld',
      desc: '',
      args: [],
    );
  }

  /// `Password reset emails arriving for several apps at once`
  String get passwordResetEmailsArrivingFor {
    return Intl.message(
      'Password reset emails arriving for several apps at once',
      name: 'passwordResetEmailsArrivingFor',
      desc: '',
      args: [],
    );
  }

  /// `Change the password on every account that used that same password`
  String get changeThePasswordOnEvery {
    return Intl.message(
      'Change the password on every account that used that same password',
      name: 'changeThePasswordOnEvery',
      desc: '',
      args: [],
    );
  }

  /// `Start with your main email and banking accounts first`
  String get startWithYourMainEmail {
    return Intl.message(
      'Start with your main email and banking accounts first',
      name: 'startWithYourMainEmail',
      desc: '',
      args: [],
    );
  }

  /// `Enable multi-factor authentication on all important apps`
  String get enableMultifactorAuthenticationOnAll {
    return Intl.message(
      'Enable multi-factor authentication on all important apps',
      name: 'enableMultifactorAuthenticationOnAll',
      desc: '',
      args: [],
    );
  }

  /// `Sign out all unknown sessions in account settings`
  String get signOutAllUnknownSessions {
    return Intl.message(
      'Sign out all unknown sessions in account settings',
      name: 'signOutAllUnknownSessions',
      desc: '',
      args: [],
    );
  }

  /// `Never reuse the same password across two different websites`
  String get neverReuseTheSamePassword {
    return Intl.message(
      'Never reuse the same password across two different websites',
      name: 'neverReuseTheSamePassword',
      desc: '',
      args: [],
    );
  }

  /// `Use a password manager to generate random passwords`
  String get useAPasswordManagerTo {
    return Intl.message(
      'Use a password manager to generate random passwords',
      name: 'useAPasswordManagerTo',
      desc: '',
      args: [],
    );
  }

  /// `Check breach notification alerts when a site you use gets hacked`
  String get checkBreachNotificationAlertsWhen {
    return Intl.message(
      'Check breach notification alerts when a site you use gets hacked',
      name: 'checkBreachNotificationAlertsWhen',
      desc: '',
      args: [],
    );
  }

  /// `Detect harmful programs hiding on your device`
  String get detectHarmfulProgramsHidingOn {
    return Intl.message(
      'Detect harmful programs hiding on your device',
      name: 'detectHarmfulProgramsHidingOn',
      desc: '',
      args: [],
    );
  }

  /// `Malware is harmful software that sneaks onto your phone or laptop through cracked apps, fake updates, or shady downloads to spy or steal data.`
  String get malwareIsHarmfulSoftwareThat {
    return Intl.message(
      'Malware is harmful software that sneaks onto your phone or laptop through cracked apps, fake updates, or shady downloads to spy or steal data.',
      name: 'malwareIsHarmfulSoftwareThat',
      desc: '',
      args: [],
    );
  }

  /// `Saved browser passwords and session cookies`
  String get savedBrowserPasswordsAndSession {
    return Intl.message(
      'Saved browser passwords and session cookies',
      name: 'savedBrowserPasswordsAndSession',
      desc: '',
      args: [],
    );
  }

  /// `Control over your camera, microphone, or screen`
  String get controlOverYourCameraMicrophone {
    return Intl.message(
      'Control over your camera, microphone, or screen',
      name: 'controlOverYourCameraMicrophone',
      desc: '',
      args: [],
    );
  }

  /// `Use of your device to attack others or mine crypto`
  String get useOfYourDeviceTo {
    return Intl.message(
      'Use of your device to attack others or mine crypto',
      name: 'useOfYourDeviceTo',
      desc: '',
      args: [],
    );
  }

  /// `Hide inside pirated games, cracked software, or fake browser updates`
  String get hideInsidePiratedGamesCracked {
    return Intl.message(
      'Hide inside pirated games, cracked software, or fake browser updates',
      name: 'hideInsidePiratedGamesCracked',
      desc: '',
      args: [],
    );
  }

  /// `Install silently in the background when you run the file`
  String get installSilentlyInTheBackground {
    return Intl.message(
      'Install silently in the background when you run the file',
      name: 'installSilentlyInTheBackground',
      desc: '',
      args: [],
    );
  }

  /// `Record keystrokes or steal saved account tokens`
  String get recordKeystrokesOrStealSaved {
    return Intl.message(
      'Record keystrokes or steal saved account tokens',
      name: 'recordKeystrokesOrStealSaved',
      desc: '',
      args: [],
    );
  }

  /// `Spread to connected USB drives or contacts`
  String get spreadToConnectedUsbDrives {
    return Intl.message(
      'Spread to connected USB drives or contacts',
      name: 'spreadToConnectedUsbDrives',
      desc: '',
      args: [],
    );
  }

  /// `Sudden device lag, overheating, or fast battery drain`
  String get suddenDeviceLagOverheatingOr {
    return Intl.message(
      'Sudden device lag, overheating, or fast battery drain',
      name: 'suddenDeviceLagOverheatingOr',
      desc: '',
      args: [],
    );
  }

  /// `Strange pop-up ads or browser homepage changes`
  String get strangePopupAdsOrBrowser {
    return Intl.message(
      'Strange pop-up ads or browser homepage changes',
      name: 'strangePopupAdsOrBrowser',
      desc: '',
      args: [],
    );
  }

  /// `Unknown apps or background processes you never installed`
  String get unknownAppsOrBackgroundProcesses {
    return Intl.message(
      'Unknown apps or background processes you never installed',
      name: 'unknownAppsOrBackgroundProcesses',
      desc: '',
      args: [],
    );
  }

  /// `Antivirus alerts or security tools turning off by themselves`
  String get antivirusAlertsOrSecurityTools {
    return Intl.message(
      'Antivirus alerts or security tools turning off by themselves',
      name: 'antivirusAlertsOrSecurityTools',
      desc: '',
      args: [],
    );
  }

  /// `Disconnect your device from Wi-Fi and mobile data`
  String get disconnectYourDeviceFromWifi {
    return Intl.message(
      'Disconnect your device from Wi-Fi and mobile data',
      name: 'disconnectYourDeviceFromWifi',
      desc: '',
      args: [],
    );
  }

  /// `Run a full security scan with trusted antivirus software`
  String get runAFullSecurityScan {
    return Intl.message(
      'Run a full security scan with trusted antivirus software',
      name: 'runAFullSecurityScan',
      desc: '',
      args: [],
    );
  }

  /// `Uninstall suspicious apps and remove unknown browser extensions`
  String get uninstallSuspiciousAppsAndRemove {
    return Intl.message(
      'Uninstall suspicious apps and remove unknown browser extensions',
      name: 'uninstallSuspiciousAppsAndRemove',
      desc: '',
      args: [],
    );
  }

  /// `Change your main passwords using a separate clean device`
  String get changeYourMainPasswordsUsing {
    return Intl.message(
      'Change your main passwords using a separate clean device',
      name: 'changeYourMainPasswordsUsing',
      desc: '',
      args: [],
    );
  }

  /// `Avoid pirated games, cracked software, and cheat tools`
  String get avoidPiratedGamesCrackedSoftware {
    return Intl.message(
      'Avoid pirated games, cracked software, and cheat tools',
      name: 'avoidPiratedGamesCrackedSoftware',
      desc: '',
      args: [],
    );
  }

  /// `Only download apps and updates from official stores`
  String get onlyDownloadAppsAndUpdates {
    return Intl.message(
      'Only download apps and updates from official stores',
      name: 'onlyDownloadAppsAndUpdates',
      desc: '',
      args: [],
    );
  }

  /// `Keep your operating system and browser updated`
  String get keepYourOperatingSystemAnd {
    return Intl.message(
      'Keep your operating system and browser updated',
      name: 'keepYourOperatingSystemAnd',
      desc: '',
      args: [],
    );
  }

  /// `Scan downloaded files before opening them`
  String get scanDownloadedFilesBeforeOpening {
    return Intl.message(
      'Scan downloaded files before opening them',
      name: 'scanDownloadedFilesBeforeOpening',
      desc: '',
      args: [],
    );
  }

  /// `Protect your files from being locked for ransom`
  String get protectYourFilesFromBeing {
    return Intl.message(
      'Protect your files from being locked for ransom',
      name: 'protectYourFilesFromBeing',
      desc: '',
      args: [],
    );
  }

  /// `Ransomware is a severe type of malware that scrambles your personal photos, school assignments, and files, demanding money to unlock them.`
  String get ransomwareIsASevereType {
    return Intl.message(
      'Ransomware is a severe type of malware that scrambles your personal photos, school assignments, and files, demanding money to unlock them.',
      name: 'ransomwareIsASevereType',
      desc: '',
      args: [],
    );
  }

  /// `Payment in cryptocurrency or gift cards to unlock your files`
  String get paymentInCryptocurrencyOrGift {
    return Intl.message(
      'Payment in cryptocurrency or gift cards to unlock your files',
      name: 'paymentInCryptocurrencyOrGift',
      desc: '',
      args: [],
    );
  }

  /// `Pressure you into paying fast with a countdown timer`
  String get pressureYouIntoPayingFast {
    return Intl.message(
      'Pressure you into paying fast with a countdown timer',
      name: 'pressureYouIntoPayingFast',
      desc: '',
      args: [],
    );
  }

  /// `Copy sensitive files before locking them to threaten leaks`
  String get copySensitiveFilesBeforeLocking {
    return Intl.message(
      'Copy sensitive files before locking them to threaten leaks',
      name: 'copySensitiveFilesBeforeLocking',
      desc: '',
      args: [],
    );
  }

  /// `Sneak in through a malicious email attachment or fake download`
  String get sneakInThroughAMalicious {
    return Intl.message(
      'Sneak in through a malicious email attachment or fake download',
      name: 'sneakInThroughAMalicious',
      desc: '',
      args: [],
    );
  }

  /// `Quietly encrypt files across your device and connected drives`
  String get quietlyEncryptFilesAcrossYour {
    return Intl.message(
      'Quietly encrypt files across your device and connected drives',
      name: 'quietlyEncryptFilesAcrossYour',
      desc: '',
      args: [],
    );
  }

  /// `Display a ransom note demanding payment for the decryption key`
  String get displayARansomNoteDemanding {
    return Intl.message(
      'Display a ransom note demanding payment for the decryption key',
      name: 'displayARansomNoteDemanding',
      desc: '',
      args: [],
    );
  }

  /// `Photos and documents suddenly refuse to open`
  String get photosAndDocumentsSuddenlyRefuse {
    return Intl.message(
      'Photos and documents suddenly refuse to open',
      name: 'photosAndDocumentsSuddenlyRefuse',
      desc: '',
      args: [],
    );
  }

  /// `File names end with strange new extensions you do not recognize`
  String get fileNamesEndWithStrange {
    return Intl.message(
      'File names end with strange new extensions you do not recognize',
      name: 'fileNamesEndWithStrange',
      desc: '',
      args: [],
    );
  }

  /// `A ransom note file appears on your desktop or folders`
  String get aRansomNoteFileAppears {
    return Intl.message(
      'A ransom note file appears on your desktop or folders',
      name: 'aRansomNoteFileAppears',
      desc: '',
      args: [],
    );
  }

  /// `Disconnect from Wi-Fi and unplug external USB drives right away`
  String get disconnectFromWifiAndUnplug {
    return Intl.message(
      'Disconnect from Wi-Fi and unplug external USB drives right away',
      name: 'disconnectFromWifiAndUnplug',
      desc: '',
      args: [],
    );
  }

  /// `Do not pay the ransom since payment rarely guarantees your files back`
  String get doNotPayTheRansom {
    return Intl.message(
      'Do not pay the ransom since payment rarely guarantees your files back',
      name: 'doNotPayTheRansom',
      desc: '',
      args: [],
    );
  }

  /// `Take a photo of the ransom screen and report it to a trusted adult or IT support`
  String get takeAPhotoOfThe {
    return Intl.message(
      'Take a photo of the ransom screen and report it to a trusted adult or IT support',
      name: 'takeAPhotoOfThe',
      desc: '',
      args: [],
    );
  }

  /// `Wipe the infected device and restore files from a clean offline backup`
  String get wipeTheInfectedDeviceAnd {
    return Intl.message(
      'Wipe the infected device and restore files from a clean offline backup',
      name: 'wipeTheInfectedDeviceAnd',
      desc: '',
      args: [],
    );
  }

  /// `Back up important school work and photos to cloud or external storage`
  String get backUpImportantSchoolWork {
    return Intl.message(
      'Back up important school work and photos to cloud or external storage',
      name: 'backUpImportantSchoolWork',
      desc: '',
      args: [],
    );
  }

  /// `Keep one backup disconnected so malware cannot reach it`
  String get keepOneBackupDisconnectedSo {
    return Intl.message(
      'Keep one backup disconnected so malware cannot reach it',
      name: 'keepOneBackupDisconnectedSo',
      desc: '',
      args: [],
    );
  }

  /// `Never open unexpected zip or executable attachments`
  String get neverOpenUnexpectedZipOr {
    return Intl.message(
      'Never open unexpected zip or executable attachments',
      name: 'neverOpenUnexpectedZipOr',
      desc: '',
      args: [],
    );
  }

  /// `Keep your operating system and security patches up to date`
  String get keepYourOperatingSystemAnd2 {
    return Intl.message(
      'Keep your operating system and security patches up to date',
      name: 'keepYourOperatingSystemAnd2',
      desc: '',
      args: [],
    );
  }

  /// `All tiers`
  String get allTiers {
    return Intl.message('All tiers', name: 'allTiers', desc: '', args: []);
  }

  /// `Some lessons cover the current project examples. Snort can also generate alerts from other configured rules. Tier names and responses are determined by the active rules and project configuration.`
  String get someLessonsCoverTheCurrent {
    return Intl.message(
      'Some lessons cover the current project examples. Snort can also generate alerts from other configured rules. Tier names and responses are determined by the active rules and project configuration.',
      name: 'someLessonsCoverTheCurrent',
      desc: '',
      args: [],
    );
  }

  /// `Tier assignment is a project learning guide; follow the tier shown by the actual alert.`
  String get tierAssignmentIsAProject {
    return Intl.message(
      'Tier assignment is a project learning guide; follow the tier shown by the actual alert.',
      name: 'tierAssignmentIsAProject',
      desc: '',
      args: [],
    );
  }

  /// `Saving progress...`
  String get savingProgress {
    return Intl.message(
      'Saving progress...',
      name: 'savingProgress',
      desc: '',
      args: [],
    );
  }

  /// `Mark as Learned`
  String get markAsLearned {
    return Intl.message(
      'Mark as Learned',
      name: 'markAsLearned',
      desc: '',
      args: [],
    );
  }

  /// `Saved to library!`
  String get savedToLibrary {
    return Intl.message(
      'Saved to library!',
      name: 'savedToLibrary',
      desc: '',
      args: [],
    );
  }

  /// `Ready to review!`
  String get readyToReview {
    return Intl.message(
      'Ready to review!',
      name: 'readyToReview',
      desc: '',
      args: [],
    );
  }

  /// `NOT LEARNED`
  String get notLearned {
    return Intl.message('NOT LEARNED', name: 'notLearned', desc: '', args: []);
  }

  /// `Lower-severity activity to notice and monitor.`
  String get lowerseverityActivityToNoticeAnd {
    return Intl.message(
      'Lower-severity activity to notice and monitor.',
      name: 'lowerseverityActivityToNoticeAnd',
      desc: '',
      args: [],
    );
  }

  /// `Suspicious activity that deserves careful attention.`
  String get suspiciousActivityThatDeservesCareful {
    return Intl.message(
      'Suspicious activity that deserves careful attention.',
      name: 'suspiciousActivityThatDeservesCareful',
      desc: '',
      args: [],
    );
  }

  /// `High impact activity needing immediate response.`
  String get highImpactActivityNeedingImmediate {
    return Intl.message(
      'High impact activity needing immediate response.',
      name: 'highImpactActivityNeedingImmediate',
      desc: '',
      args: [],
    );
  }

  /// `Explore common threat examples and safe responses.`
  String get exploreCommonThreatExamplesAnd {
    return Intl.message(
      'Explore common threat examples and safe responses.',
      name: 'exploreCommonThreatExamplesAnd',
      desc: '',
      args: [],
    );
  }

  /// `Saved daily task progress is invalid.`
  String get savedDailyTaskProgressIs {
    return Intl.message(
      'Saved daily task progress is invalid.',
      name: 'savedDailyTaskProgressIs',
      desc: '',
      args: [],
    );
  }

  /// `Daily task progress could not be saved.`
  String get dailyTaskProgressCouldNot {
    return Intl.message(
      'Daily task progress could not be saved.',
      name: 'dailyTaskProgressCouldNot',
      desc: '',
      args: [],
    );
  }

  /// `Saved experience progress is invalid.`
  String get savedExperienceProgressIsInvalid {
    return Intl.message(
      'Saved experience progress is invalid.',
      name: 'savedExperienceProgressIsInvalid',
      desc: '',
      args: [],
    );
  }

  /// `Must not be empty.`
  String get mustNotBeEmpty {
    return Intl.message(
      'Must not be empty.',
      name: 'mustNotBeEmpty',
      desc: '',
      args: [],
    );
  }

  /// `Must be greater than zero.`
  String get mustBeGreaterThanZero {
    return Intl.message(
      'Must be greater than zero.',
      name: 'mustBeGreaterThanZero',
      desc: '',
      args: [],
    );
  }

  /// `Experience progress could not be saved.`
  String get experienceProgressCouldNotBe {
    return Intl.message(
      'Experience progress could not be saved.',
      name: 'experienceProgressCouldNotBe',
      desc: '',
      args: [],
    );
  }

  /// `DefaultFirebaseOptions have not been configured for linux - `
  String get defaultfirebaseoptionsHaveNotBeenConfi {
    return Intl.message(
      'DefaultFirebaseOptions have not been configured for linux - ',
      name: 'defaultfirebaseoptionsHaveNotBeenConfi',
      desc: '',
      args: [],
    );
  }

  /// `DefaultFirebaseOptions are not supported for this platform.`
  String get defaultfirebaseoptionsAreNotSupportedF {
    return Intl.message(
      'DefaultFirebaseOptions are not supported for this platform.',
      name: 'defaultfirebaseoptionsAreNotSupportedF',
      desc: '',
      args: [],
    );
  }

  /// `Digital Rookie`
  String get digitalRookie {
    return Intl.message(
      'Digital Rookie',
      name: 'digitalRookie',
      desc: '',
      args: [],
    );
  }

  /// `You are starting to recognize common online threats. `
  String get youAreStartingToRecognize {
    return Intl.message(
      'You are starting to recognize common online threats. ',
      name: 'youAreStartingToRecognize',
      desc: '',
      args: [],
    );
  }

  /// `Practice checking details before you act.`
  String get practiceCheckingDetailsBeforeYou {
    return Intl.message(
      'Practice checking details before you act.',
      name: 'practiceCheckingDetailsBeforeYou',
      desc: '',
      args: [],
    );
  }

  /// `Cyber Scout`
  String get cyberScout {
    return Intl.message('Cyber Scout', name: 'cyberScout', desc: '', args: []);
  }

  /// `You can spot familiar warning signs and are learning `
  String get youCanSpotFamiliarWarning {
    return Intl.message(
      'You can spot familiar warning signs and are learning ',
      name: 'youCanSpotFamiliarWarning',
      desc: '',
      args: [],
    );
  }

  /// `Threat Hunter`
  String get threatHunter {
    return Intl.message(
      'Threat Hunter',
      name: 'threatHunter',
      desc: '',
      args: [],
    );
  }

  /// `You identify many threats and use evidence to make `
  String get youIdentifyManyThreatsAnd {
    return Intl.message(
      'You identify many threats and use evidence to make ',
      name: 'youIdentifyManyThreatsAnd',
      desc: '',
      args: [],
    );
  }

  /// `Firewall Guardian`
  String get firewallGuardian {
    return Intl.message(
      'Firewall Guardian',
      name: 'firewallGuardian',
      desc: '',
      args: [],
    );
  }

  /// `You recognize online risks and choose protective `
  String get youRecognizeOnlineRisksAnd {
    return Intl.message(
      'You recognize online risks and choose protective ',
      name: 'youRecognizeOnlineRisksAnd',
      desc: '',
      args: [],
    );
  }

  /// `Shadow Sentinel`
  String get shadowSentinel {
    return Intl.message(
      'Shadow Sentinel',
      name: 'shadowSentinel',
      desc: '',
      args: [],
    );
  }

  /// `You consistently notice subtle threats and make `
  String get youConsistentlyNoticeSubtleThreats {
    return Intl.message(
      'You consistently notice subtle threats and make ',
      name: 'youConsistentlyNoticeSubtleThreats',
      desc: '',
      args: [],
    );
  }

  /// `Apex Master`
  String get apexMaster {
    return Intl.message('Apex Master', name: 'apexMaster', desc: '', args: []);
  }

  /// `Apex Cyber Master`
  String get apexCyberMaster {
    return Intl.message(
      'Apex Cyber Master',
      name: 'apexCyberMaster',
      desc: '',
      args: [],
    );
  }

  /// `You show exceptional threat awareness and reliably `
  String get youShowExceptionalThreatAwareness {
    return Intl.message(
      'You show exceptional threat awareness and reliably ',
      name: 'youShowExceptionalThreatAwareness',
      desc: '',
      args: [],
    );
  }

  /// `Saved knowledge assessment progress is invalid.`
  String get savedKnowledgeAssessmentProgressIs {
    return Intl.message(
      'Saved knowledge assessment progress is invalid.',
      name: 'savedKnowledgeAssessmentProgressIs',
      desc: '',
      args: [],
    );
  }

  /// `Saved threat library progress is invalid.`
  String get savedThreatLibraryProgressIs {
    return Intl.message(
      'Saved threat library progress is invalid.',
      name: 'savedThreatLibraryProgressIs',
      desc: '',
      args: [],
    );
  }

  /// `Threat library progress could not be saved.`
  String get threatLibraryProgressCouldNot {
    return Intl.message(
      'Threat library progress could not be saved.',
      name: 'threatLibraryProgressCouldNot',
      desc: '',
      args: [],
    );
  }

  /// `Knowledge assessment progress could not be saved.`
  String get knowledgeAssessmentProgressCouldNot {
    return Intl.message(
      'Knowledge assessment progress could not be saved.',
      name: 'knowledgeAssessmentProgressCouldNot',
      desc: '',
      args: [],
    );
  }

  /// `Notification permission is denied. Enable notifications in device settings, then try again.`
  String get notificationPermissionIsDeniedEnable {
    return Intl.message(
      'Notification permission is denied. Enable notifications in device settings, then try again.',
      name: 'notificationPermissionIsDeniedEnable',
      desc: '',
      args: [],
    );
  }

  /// `Could not save the notification preference.`
  String get couldNotSaveTheNotification {
    return Intl.message(
      'Could not save the notification preference.',
      name: 'couldNotSaveTheNotification',
      desc: '',
      args: [],
    );
  }

  /// `The swipe game answer was not saved.`
  String get theSwipeGameAnswerWas {
    return Intl.message(
      'The swipe game answer was not saved.',
      name: 'theSwipeGameAnswerWas',
      desc: '',
      args: [],
    );
  }

  /// `A quiz question must have a valid correct answer.`
  String get aQuizQuestionMustHave {
    return Intl.message(
      'A quiz question must have a valid correct answer.',
      name: 'aQuizQuestionMustHave',
      desc: '',
      args: [],
    );
  }

  /// `The alert detected activity looking for devices that respond on the network. This can help someone map what is connected, so treat it as an early heads-up rather than proof of a breach.`
  String get theAlertDetectedActivityLooking {
    return Intl.message(
      'The alert detected activity looking for devices that respond on the network. This can help someone map what is connected, so treat it as an early heads-up rather than proof of a breach.',
      name: 'theAlertDetectedActivityLooking',
      desc: '',
      args: [],
    );
  }

  /// `Keep device and router software updated`
  String get keepDeviceAndRouterSoftware {
    return Intl.message(
      'Keep device and router software updated',
      name: 'keepDeviceAndRouterSoftware',
      desc: '',
      args: [],
    );
  }

  /// `Turn off sharing on public Wi-Fi`
  String get turnOffSharingOnPublic {
    return Intl.message(
      'Turn off sharing on public Wi-Fi',
      name: 'turnOffSharingOnPublic',
      desc: '',
      args: [],
    );
  }

  /// `Ask the network owner to review repeated scans`
  String get askTheNetworkOwnerTo {
    return Intl.message(
      'Ask the network owner to review repeated scans',
      name: 'askTheNetworkOwnerTo',
      desc: '',
      args: [],
    );
  }

  /// `The alert detected checks for open network ports, which can reveal services running on a device. It is usually early reconnaissance which is worth checking, even if no entry happened yet.`
  String get theAlertDetectedChecksFor {
    return Intl.message(
      'The alert detected checks for open network ports, which can reveal services running on a device. It is usually early reconnaissance which is worth checking, even if no entry happened yet.',
      name: 'theAlertDetectedChecksFor',
      desc: '',
      args: [],
    );
  }

  /// `Turn off services you do not use`
  String get turnOffServicesYouDo {
    return Intl.message(
      'Turn off services you do not use',
      name: 'turnOffServicesYouDo',
      desc: '',
      args: [],
    );
  }

  /// `Keep apps and devices updated`
  String get keepAppsAndDevicesUpdated {
    return Intl.message(
      'Keep apps and devices updated',
      name: 'keepAppsAndDevicesUpdated',
      desc: '',
      args: [],
    );
  }

  /// `Ask the network admin to review unknown scans`
  String get askTheNetworkAdminTo {
    return Intl.message(
      'Ask the network admin to review unknown scans',
      name: 'askTheNetworkAdminTo',
      desc: '',
      args: [],
    );
  }

  /// `The alert matched a link pattern linked to phishing. A fake page may copy a trusted site to grab passwords, card details, or personal info, so treat the link as risky until verified.`
  String get theAlertMatchedALink {
    return Intl.message(
      'The alert matched a link pattern linked to phishing. A fake page may copy a trusted site to grab passwords, card details, or personal info, so treat the link as risky until verified.',
      name: 'theAlertMatchedALink',
      desc: '',
      args: [],
    );
  }

  /// `Do not open or revisit the link`
  String get doNotOpenOrRevisit {
    return Intl.message(
      'Do not open or revisit the link',
      name: 'doNotOpenOrRevisit',
      desc: '',
      args: [],
    );
  }

  /// `Use the official app or a saved bookmark`
  String get useTheOfficialAppOr {
    return Intl.message(
      'Use the official app or a saved bookmark',
      name: 'useTheOfficialAppOr',
      desc: '',
      args: [],
    );
  }

  /// `Change your password and turn on MFA if entered`
  String get changeYourPasswordAndTurn {
    return Intl.message(
      'Change your password and turn on MFA if entered',
      name: 'changeYourPasswordAndTurn',
      desc: '',
      args: [],
    );
  }

  /// `The alert matched a message pattern linked to SMS or chat scams. Messages may fake a bank or delivery alert to rush you into paying or sharing a code, so double-check before acting.`
  String get theAlertMatchedAMessage {
    return Intl.message(
      'The alert matched a message pattern linked to SMS or chat scams. Messages may fake a bank or delivery alert to rush you into paying or sharing a code, so double-check before acting.',
      name: 'theAlertMatchedAMessage',
      desc: '',
      args: [],
    );
  }

  /// `Do not reply, pay, or share a verification code`
  String get doNotReplyPayOr {
    return Intl.message(
      'Do not reply, pay, or share a verification code',
      name: 'doNotReplyPayOr',
      desc: '',
      args: [],
    );
  }

  /// `Check through the official app or website`
  String get checkThroughTheOfficialApp {
    return Intl.message(
      'Check through the official app or website',
      name: 'checkThroughTheOfficialApp',
      desc: '',
      args: [],
    );
  }

  /// `Report and delete the suspicious message`
  String get reportAndDeleteTheSuspicious {
    return Intl.message(
      'Report and delete the suspicious message',
      name: 'reportAndDeleteTheSuspicious',
      desc: '',
      args: [],
    );
  }

  /// `The alert detected a burst of traffic that can slow down or knock offline a device or service. It targets availability rather than your personal files, though unusual spikes still deserve a look.`
  String get theAlertDetectedABurst {
    return Intl.message(
      'The alert detected a burst of traffic that can slow down or knock offline a device or service. It targets availability rather than your personal files, though unusual spikes still deserve a look.',
      name: 'theAlertDetectedABurst',
      desc: '',
      args: [],
    );
  }

  /// `Alert the network or service admin`
  String get alertTheNetworkOrService {
    return Intl.message(
      'Alert the network or service admin',
      name: 'alertTheNetworkOrService',
      desc: '',
      args: [],
    );
  }

  /// `Save the alert details for review`
  String get saveTheAlertDetailsFor {
    return Intl.message(
      'Save the alert details for review',
      name: 'saveTheAlertDetailsFor',
      desc: '',
      args: [],
    );
  }

  /// `Do not send traffic back to the source`
  String get doNotSendTrafficBack {
    return Intl.message(
      'Do not send traffic back to the source',
      name: 'doNotSendTrafficBack',
      desc: '',
      args: [],
    );
  }

  /// `The alert detected repeated attempts to guess a login password. Weak or reused passwords are the main risk here, so check your account activity and lock down sign-ins.`
  String get theAlertDetectedRepeatedAttempts {
    return Intl.message(
      'The alert detected repeated attempts to guess a login password. Weak or reused passwords are the main risk here, so check your account activity and lock down sign-ins.',
      name: 'theAlertDetectedRepeatedAttempts',
      desc: '',
      args: [],
    );
  }

  /// `Use a long, unique password`
  String get useALongUniquePassword {
    return Intl.message(
      'Use a long, unique password',
      name: 'useALongUniquePassword',
      desc: '',
      args: [],
    );
  }

  /// `Turn on multi-factor authentication`
  String get turnOnMultifactorAuthentication {
    return Intl.message(
      'Turn on multi-factor authentication',
      name: 'turnOnMultifactorAuthentication',
      desc: '',
      args: [],
    );
  }

  /// `Change your password if sign-ins look unfamiliar`
  String get changeYourPasswordIfSignins {
    return Intl.message(
      'Change your password if sign-ins look unfamiliar',
      name: 'changeYourPasswordIfSignins',
      desc: '',
      args: [],
    );
  }

  /// `Check the event details`
  String get checkTheEventDetails {
    return Intl.message(
      'Check the event details',
      name: 'checkTheEventDetails',
      desc: '',
      args: [],
    );
  }

  /// `Keep your device and apps updated`
  String get keepYourDeviceAndApps {
    return Intl.message(
      'Keep your device and apps updated',
      name: 'keepYourDeviceAndApps',
      desc: '',
      args: [],
    );
  }

  /// `Ask the network admin if anything looks off`
  String get askTheNetworkAdminIf {
    return Intl.message(
      'Ask the network admin if anything looks off',
      name: 'askTheNetworkAdminIf',
      desc: '',
      args: [],
    );
  }

  /// `Someone on the network is checking which devices are active and which ports are open. This early step helps attackers find weak spots before launching a real attack.`
  String get someoneOnTheNetworkIs {
    return Intl.message(
      'Someone on the network is checking which devices are active and which ports are open. This early step helps attackers find weak spots before launching a real attack.',
      name: 'someoneOnTheNetworkIs',
      desc: '',
      args: [],
    );
  }

  /// `What is the main goal of an attacker running a port scan on your device?`
  String get whatIsTheMainGoal {
    return Intl.message(
      'What is the main goal of an attacker running a port scan on your device?',
      name: 'whatIsTheMainGoal',
      desc: '',
      args: [],
    );
  }

  /// `To steal all your photos right away`
  String get toStealAllYourPhotos {
    return Intl.message(
      'To steal all your photos right away',
      name: 'toStealAllYourPhotos',
      desc: '',
      args: [],
    );
  }

  /// `To find open services and weak spots`
  String get toFindOpenServicesAnd {
    return Intl.message(
      'To find open services and weak spots',
      name: 'toFindOpenServicesAnd',
      desc: '',
      args: [],
    );
  }

  /// `To speed up your Wi-Fi connection`
  String get toSpeedUpYourWifi {
    return Intl.message(
      'To speed up your Wi-Fi connection',
      name: 'toSpeedUpYourWifi',
      desc: '',
      args: [],
    );
  }

  /// `A port scan checks which services are listening so the attacker can look for known bugs to exploit later.`
  String get aPortScanChecksWhich {
    return Intl.message(
      'A port scan checks which services are listening so the attacker can look for known bugs to exploit later.',
      name: 'aPortScanChecksWhich',
      desc: '',
      args: [],
    );
  }

  /// `What happens during a device scan on a local Wi-Fi network?`
  String get whatHappensDuringADevice {
    return Intl.message(
      'What happens during a device scan on a local Wi-Fi network?',
      name: 'whatHappensDuringADevice',
      desc: '',
      args: [],
    );
  }

  /// `Your screen brightness drops on its own`
  String get yourScreenBrightnessDropsOn {
    return Intl.message(
      'Your screen brightness drops on its own',
      name: 'yourScreenBrightnessDropsOn',
      desc: '',
      args: [],
    );
  }

  /// `Your browser history gets wiped clean`
  String get yourBrowserHistoryGetsWiped {
    return Intl.message(
      'Your browser history gets wiped clean',
      name: 'yourBrowserHistoryGetsWiped',
      desc: '',
      args: [],
    );
  }

  /// `A tool checks which devices are online`
  String get aToolChecksWhichDevices {
    return Intl.message(
      'A tool checks which devices are online',
      name: 'aToolChecksWhichDevices',
      desc: '',
      args: [],
    );
  }

  /// `Device scanning sends quick pings across the network to list every phone, laptop, or smart gadget currently connected.`
  String get deviceScanningSendsQuickPings {
    return Intl.message(
      'Device scanning sends quick pings across the network to list every phone, laptop, or smart gadget currently connected.',
      name: 'deviceScanningSendsQuickPings',
      desc: '',
      args: [],
    );
  }

  /// `Why can leaving UPnP turned on in your home router be risky?`
  String get whyCanLeavingUpnpTurned {
    return Intl.message(
      'Why can leaving UPnP turned on in your home router be risky?',
      name: 'whyCanLeavingUpnpTurned',
      desc: '',
      args: [],
    );
  }

  /// `It can open internal ports to the internet`
  String get itCanOpenInternalPorts {
    return Intl.message(
      'It can open internal ports to the internet',
      name: 'itCanOpenInternalPorts',
      desc: '',
      args: [],
    );
  }

  /// `It blocks all streaming apps from loading`
  String get itBlocksAllStreamingApps {
    return Intl.message(
      'It blocks all streaming apps from loading',
      name: 'itBlocksAllStreamingApps',
      desc: '',
      args: [],
    );
  }

  /// `It resets your Wi-Fi password every hour`
  String get itResetsYourWifiPassword {
    return Intl.message(
      'It resets your Wi-Fi password every hour',
      name: 'itResetsYourWifiPassword',
      desc: '',
      args: [],
    );
  }

  /// `Universal Plug and Play lets apps open router ports automatically, which can accidentally expose home devices to outsiders.`
  String get universalPlugAndPlayLets {
    return Intl.message(
      'Universal Plug and Play lets apps open router ports automatically, which can accidentally expose home devices to outsiders.',
      name: 'universalPlugAndPlayLets',
      desc: '',
      args: [],
    );
  }

  /// `How does turning on firewall stealth mode protect your laptop?`
  String get howDoesTurningOnFirewall {
    return Intl.message(
      'How does turning on firewall stealth mode protect your laptop?',
      name: 'howDoesTurningOnFirewall',
      desc: '',
      args: [],
    );
  }

  /// `It hides your files inside a zip folder`
  String get itHidesYourFilesInside {
    return Intl.message(
      'It hides your files inside a zip folder',
      name: 'itHidesYourFilesInside',
      desc: '',
      args: [],
    );
  }

  /// `It ignores scan probes without replying`
  String get itIgnoresScanProbesWithout {
    return Intl.message(
      'It ignores scan probes without replying',
      name: 'itIgnoresScanProbesWithout',
      desc: '',
      args: [],
    );
  }

  /// `It turns off Bluetooth when you walk away`
  String get itTurnsOffBluetoothWhen {
    return Intl.message(
      'It turns off Bluetooth when you walk away',
      name: 'itTurnsOffBluetoothWhen',
      desc: '',
      args: [],
    );
  }

  /// `When your firewall drops scan requests silently, scanners cannot tell if your device is online.`
  String get whenYourFirewallDropsScan {
    return Intl.message(
      'When your firewall drops scan requests silently, scanners cannot tell if your device is online.',
      name: 'whenYourFirewallDropsScan',
      desc: '',
      args: [],
    );
  }

  /// `Which well-known tool do security testers use to map networks and scan ports?`
  String get whichWellknownToolDoSecurity {
    return Intl.message(
      'Which well-known tool do security testers use to map networks and scan ports?',
      name: 'whichWellknownToolDoSecurity',
      desc: '',
      args: [],
    );
  }

  /// `VLC Media Player`
  String get vlcMediaPlayer {
    return Intl.message(
      'VLC Media Player',
      name: 'vlcMediaPlayer',
      desc: '',
      args: [],
    );
  }

  /// `Nmap is a standard network scanner used by defenders to check exposed ports and by attackers to map targets.`
  String get nmapIsAStandardNetwork {
    return Intl.message(
      'Nmap is a standard network scanner used by defenders to check exposed ports and by attackers to map targets.',
      name: 'nmapIsAStandardNetwork',
      desc: '',
      args: [],
    );
  }

  /// `What does it mean if a port on your computer shows up as Open?`
  String get whatDoesItMeanIf {
    return Intl.message(
      'What does it mean if a port on your computer shows up as Open?',
      name: 'whatDoesItMeanIf',
      desc: '',
      args: [],
    );
  }

  /// `An app is actively listening for connections`
  String get anAppIsActivelyListening {
    return Intl.message(
      'An app is actively listening for connections',
      name: 'anAppIsActivelyListening',
      desc: '',
      args: [],
    );
  }

  /// `Your antivirus software has been deleted`
  String get yourAntivirusSoftwareHasBeen {
    return Intl.message(
      'Your antivirus software has been deleted',
      name: 'yourAntivirusSoftwareHasBeen',
      desc: '',
      args: [],
    );
  }

  /// `Your device is disconnected from the router`
  String get yourDeviceIsDisconnectedFrom {
    return Intl.message(
      'Your device is disconnected from the router',
      name: 'yourDeviceIsDisconnectedFrom',
      desc: '',
      args: [],
    );
  }

  /// `An open port accepts incoming traffic for a specific app or service, so that app needs to stay updated.`
  String get anOpenPortAcceptsIncoming {
    return Intl.message(
      'An open port accepts incoming traffic for a specific app or service, so that app needs to stay updated.',
      name: 'anOpenPortAcceptsIncoming',
      desc: '',
      args: [],
    );
  }

  /// `Why do attackers use banner grabbing after finding an open port?`
  String get whyDoAttackersUseBanner {
    return Intl.message(
      'Why do attackers use banner grabbing after finding an open port?',
      name: 'whyDoAttackersUseBanner',
      desc: '',
      args: [],
    );
  }

  /// `To change your desktop wallpaper`
  String get toChangeYourDesktopWallpaper {
    return Intl.message(
      'To change your desktop wallpaper',
      name: 'toChangeYourDesktopWallpaper',
      desc: '',
      args: [],
    );
  }

  /// `To check the app name and version`
  String get toCheckTheAppName {
    return Intl.message(
      'To check the app name and version',
      name: 'toCheckTheAppName',
      desc: '',
      args: [],
    );
  }

  /// `To block your keyboard from typing`
  String get toBlockYourKeyboardFrom {
    return Intl.message(
      'To block your keyboard from typing',
      name: 'toBlockYourKeyboardFrom',
      desc: '',
      args: [],
    );
  }

  /// `Knowing the exact software version lets an attacker search for unpatched security flaws in that version.`
  String get knowingTheExactSoftwareVersion {
    return Intl.message(
      'Knowing the exact software version lets an attacker search for unpatched security flaws in that version.',
      name: 'knowingTheExactSoftwareVersion',
      desc: '',
      args: [],
    );
  }

  /// `What is the smartest way to stay safe when using cafe or mall Wi-Fi?`
  String get whatIsTheSmartestWay {
    return Intl.message(
      'What is the smartest way to stay safe when using cafe or mall Wi-Fi?',
      name: 'whatIsTheSmartestWay',
      desc: '',
      args: [],
    );
  }

  /// `Rename your phone to your full real name`
  String get renameYourPhoneToYour {
    return Intl.message(
      'Rename your phone to your full real name',
      name: 'renameYourPhoneToYour',
      desc: '',
      args: [],
    );
  }

  /// `Turn off your screen lock for faster access`
  String get turnOffYourScreenLock {
    return Intl.message(
      'Turn off your screen lock for faster access',
      name: 'turnOffYourScreenLock',
      desc: '',
      args: [],
    );
  }

  /// `Turn off file sharing and network discovery`
  String get turnOffFileSharingAnd {
    return Intl.message(
      'Turn off file sharing and network discovery',
      name: 'turnOffFileSharingAnd',
      desc: '',
      args: [],
    );
  }

  /// `Disabling file sharing stops other people on the same public Wi-Fi from browsing your shared folders or probing your device.`
  String get disablingFileSharingStopsOther {
    return Intl.message(
      'Disabling file sharing stops other people on the same public Wi-Fi from browsing your shared folders or probing your device.',
      name: 'disablingFileSharingStopsOther',
      desc: '',
      args: [],
    );
  }

  /// `How should you secure remote access ports like SSH or Remote Desktop?`
  String get howShouldYouSecureRemote {
    return Intl.message(
      'How should you secure remote access ports like SSH or Remote Desktop?',
      name: 'howShouldYouSecureRemote',
      desc: '',
      args: [],
    );
  }

  /// `Use strong keys or MFA and close if unused`
  String get useStrongKeysOrMfa {
    return Intl.message(
      'Use strong keys or MFA and close if unused',
      name: 'useStrongKeysOrMfa',
      desc: '',
      args: [],
    );
  }

  /// `Leave default passwords so you never forget`
  String get leaveDefaultPasswordsSoYou {
    return Intl.message(
      'Leave default passwords so you never forget',
      name: 'leaveDefaultPasswordsSoYou',
      desc: '',
      args: [],
    );
  }

  /// `Share the login port in public group chats`
  String get shareTheLoginPortIn {
    return Intl.message(
      'Share the login port in public group chats',
      name: 'shareTheLoginPortIn',
      desc: '',
      args: [],
    );
  }

  /// `Bots constantly scan default remote ports, so turning them off when unused or locking them with MFA stops easy break-ins.`
  String get botsConstantlyScanDefaultRemote {
    return Intl.message(
      'Bots constantly scan default remote ports, so turning them off when unused or locking them with MFA stops easy break-ins.',
      name: 'botsConstantlyScanDefaultRemote',
      desc: '',
      args: [],
    );
  }

  /// `What is the best first step when your alert app flags a port scan?`
  String get whatIsTheBestFirst {
    return Intl.message(
      'What is the best first step when your alert app flags a port scan?',
      name: 'whatIsTheBestFirst',
      desc: '',
      args: [],
    );
  }

  /// `Throw away your phone and buy a new one`
  String get throwAwayYourPhoneAnd {
    return Intl.message(
      'Throw away your phone and buy a new one',
      name: 'throwAwayYourPhoneAnd',
      desc: '',
      args: [],
    );
  }

  /// `Check the alert details and update your apps`
  String get checkTheAlertDetailsAnd {
    return Intl.message(
      'Check the alert details and update your apps',
      name: 'checkTheAlertDetailsAnd',
      desc: '',
      args: [],
    );
  }

  /// `Send attack traffic back at the sender IP`
  String get sendAttackTrafficBackAt {
    return Intl.message(
      'Send attack traffic back at the sender IP',
      name: 'sendAttackTrafficBackAt',
      desc: '',
      args: [],
    );
  }

  /// `A scan is an early warning rather than a confirmed hack, so reviewing the alert and keeping software patched is the right move.`
  String get aScanIsAnEarly {
    return Intl.message(
      'A scan is an early warning rather than a confirmed hack, so reviewing the alert and keeping software patched is the right move.',
      name: 'aScanIsAnEarly',
      desc: '',
      args: [],
    );
  }

  /// `Suspicious links or scam message patterns were spotted. Attackers often fake urgent alerts from banks, delivery apps, or friends to steal logins and money.`
  String get suspiciousLinksOrScamMessage {
    return Intl.message(
      'Suspicious links or scam message patterns were spotted. Attackers often fake urgent alerts from banks, delivery apps, or friends to steal logins and money.',
      name: 'suspiciousLinksOrScamMessage',
      desc: '',
      args: [],
    );
  }

  /// `You get an SMS saying your bank account is locked with a link to fix it. What should you do?`
  String get youGetAnSmsSaying {
    return Intl.message(
      'You get an SMS saying your bank account is locked with a link to fix it. What should you do?',
      name: 'youGetAnSmsSaying',
      desc: '',
      args: [],
    );
  }

  /// `Open the link quickly to unlock it`
  String get openTheLinkQuicklyTo {
    return Intl.message(
      'Open the link quickly to unlock it',
      name: 'openTheLinkQuicklyTo',
      desc: '',
      args: [],
    );
  }

  /// `Forward the link to a friend to test`
  String get forwardTheLinkToA {
    return Intl.message(
      'Forward the link to a friend to test',
      name: 'forwardTheLinkToA',
      desc: '',
      args: [],
    );
  }

  /// `Ignore the link and check the official app`
  String get ignoreTheLinkAndCheck {
    return Intl.message(
      'Ignore the link and check the official app',
      name: 'ignoreTheLinkAndCheck',
      desc: '',
      args: [],
    );
  }

  /// `Real banks do not ask you to unlock accounts through random SMS links. Always open the official app directly.`
  String get realBanksDoNotAsk {
    return Intl.message(
      'Real banks do not ask you to unlock accounts through random SMS links. Always open the official app directly.',
      name: 'realBanksDoNotAsk',
      desc: '',
      args: [],
    );
  }

  /// `How do fake phishing websites trick people into thinking they are real?`
  String get howDoFakePhishingWebsites {
    return Intl.message(
      'How do fake phishing websites trick people into thinking they are real?',
      name: 'howDoFakePhishingWebsites',
      desc: '',
      args: [],
    );
  }

  /// `They use look-alike domain names with tiny typos`
  String get theyUseLookalikeDomainNames {
    return Intl.message(
      'They use look-alike domain names with tiny typos',
      name: 'theyUseLookalikeDomainNames',
      desc: '',
      args: [],
    );
  }

  /// `They only load on older desktop computers`
  String get theyOnlyLoadOnOlder {
    return Intl.message(
      'They only load on older desktop computers',
      name: 'theyOnlyLoadOnOlder',
      desc: '',
      args: [],
    );
  }

  /// `They use bright colors on every login button`
  String get theyUseBrightColorsOn {
    return Intl.message(
      'They use bright colors on every login button',
      name: 'theyUseBrightColorsOn',
      desc: '',
      args: [],
    );
  }

  /// `Scammers register domains like paypa1.com or Maybank-secure.net that look real at a quick glance.`
  String get scammersRegisterDomainsLikePaypa1com {
    return Intl.message(
      'Scammers register domains like paypa1.com or Maybank-secure.net that look real at a quick glance.',
      name: 'scammersRegisterDomainsLikePaypa1com',
      desc: '',
      args: [],
    );
  }

  /// `Why do scam messages always sound super urgent, like acting within 10 minutes?`
  String get whyDoScamMessagesAlways {
    return Intl.message(
      'Why do scam messages always sound super urgent, like acting within 10 minutes?',
      name: 'whyDoScamMessagesAlways',
      desc: '',
      args: [],
    );
  }

  /// `To help you save mobile data on replies`
  String get toHelpYouSaveMobile {
    return Intl.message(
      'To help you save mobile data on replies',
      name: 'toHelpYouSaveMobile',
      desc: '',
      args: [],
    );
  }

  /// `To make you panic and click without thinking`
  String get toMakeYouPanicAnd {
    return Intl.message(
      'To make you panic and click without thinking',
      name: 'toMakeYouPanicAnd',
      desc: '',
      args: [],
    );
  }

  /// `To show their customer service is fast`
  String get toShowTheirCustomerService {
    return Intl.message(
      'To show their customer service is fast',
      name: 'toShowTheirCustomerService',
      desc: '',
      args: [],
    );
  }

  /// `Urgency pushes you to act on emotion before you notice spelling mistakes or fake sender numbers.`
  String get urgencyPushesYouToAct {
    return Intl.message(
      'Urgency pushes you to act on emotion before you notice spelling mistakes or fake sender numbers.',
      name: 'urgencyPushesYouToAct',
      desc: '',
      args: [],
    );
  }

  /// `You already typed your card details into a fake delivery link. What is your first move?`
  String get youAlreadyTypedYourCard {
    return Intl.message(
      'You already typed your card details into a fake delivery link. What is your first move?',
      name: 'youAlreadyTypedYourCard',
      desc: '',
      args: [],
    );
  }

  /// `Close the browser tab and hope for the best`
  String get closeTheBrowserTabAnd {
    return Intl.message(
      'Close the browser tab and hope for the best',
      name: 'closeTheBrowserTabAnd',
      desc: '',
      args: [],
    );
  }

  /// `Wait until tomorrow to check your balance`
  String get waitUntilTomorrowToCheck {
    return Intl.message(
      'Wait until tomorrow to check your balance',
      name: 'waitUntilTomorrowToCheck',
      desc: '',
      args: [],
    );
  }

  /// `Call your bank right away to freeze the card`
  String get callYourBankRightAway {
    return Intl.message(
      'Call your bank right away to freeze the card',
      name: 'callYourBankRightAway',
      desc: '',
      args: [],
    );
  }

  /// `Scammers use stolen card info within minutes, so freezing your card immediately stops unauthorized charges.`
  String get scammersUseStolenCardInfo {
    return Intl.message(
      'Scammers use stolen card info within minutes, so freezing your card immediately stops unauthorized charges.',
      name: 'scammersUseStolenCardInfo',
      desc: '',
      args: [],
    );
  }

  /// `Does the padlock icon or HTTPS in a website link mean the site is safe to trust?`
  String get doesThePadlockIconOr {
    return Intl.message(
      'Does the padlock icon or HTTPS in a website link mean the site is safe to trust?',
      name: 'doesThePadlockIconOr',
      desc: '',
      args: [],
    );
  }

  /// `No, it only means the connection is encrypted`
  String get noItOnlyMeansThe {
    return Intl.message(
      'No, it only means the connection is encrypted',
      name: 'noItOnlyMeansThe',
      desc: '',
      args: [],
    );
  }

  /// `Yes, only verified businesses can get HTTPS`
  String get yesOnlyVerifiedBusinessesCan {
    return Intl.message(
      'Yes, only verified businesses can get HTTPS',
      name: 'yesOnlyVerifiedBusinessesCan',
      desc: '',
      args: [],
    );
  }

  /// `Yes, browsers block all scams on HTTPS sites`
  String get yesBrowsersBlockAllScams {
    return Intl.message(
      'Yes, browsers block all scams on HTTPS sites',
      name: 'yesBrowsersBlockAllScams',
      desc: '',
      args: [],
    );
  }

  /// `HTTPS keeps traffic private in transit, but scammers can easily get free SSL certificates for fake sites too.`
  String get httpsKeepsTrafficPrivateIn {
    return Intl.message(
      'HTTPS keeps traffic private in transit, but scammers can easily get free SSL certificates for fake sites too.',
      name: 'httpsKeepsTrafficPrivateIn',
      desc: '',
      args: [],
    );
  }

  /// `A text asks for a tiny RM1 fee via a link to redeliver your parcel. What is the real trap?`
  String get aTextAsksForA {
    return Intl.message(
      'A text asks for a tiny RM1 fee via a link to redeliver your parcel. What is the real trap?',
      name: 'aTextAsksForA',
      desc: '',
      args: [],
    );
  }

  /// `A normal courier fuel surcharge`
  String get aNormalCourierFuelSurcharge {
    return Intl.message(
      'A normal courier fuel surcharge',
      name: 'aNormalCourierFuelSurcharge',
      desc: '',
      args: [],
    );
  }

  /// `Stealing your full card number and CVV code`
  String get stealingYourFullCardNumber {
    return Intl.message(
      'Stealing your full card number and CVV code',
      name: 'stealingYourFullCardNumber',
      desc: '',
      args: [],
    );
  }

  /// `A harmless glitch in the delivery system`
  String get aHarmlessGlitchInThe {
    return Intl.message(
      'A harmless glitch in the delivery system',
      name: 'aHarmlessGlitchInThe',
      desc: '',
      args: [],
    );
  }

  /// `Once you enter your card details for the small fee, scammers use that card info to drain much larger amounts.`
  String get onceYouEnterYourCard {
    return Intl.message(
      'Once you enter your card details for the small fee, scammers use that card info to drain much larger amounts.',
      name: 'onceYouEnterYourCard',
      desc: '',
      args: [],
    );
  }

  /// `What does the word Smishing mean in cybersecurity?`
  String get whatDoesTheWordSmishing {
    return Intl.message(
      'What does the word Smishing mean in cybersecurity?',
      name: 'whatDoesTheWordSmishing',
      desc: '',
      args: [],
    );
  }

  /// `Scanning open ports on a home router`
  String get scanningOpenPortsOnA {
    return Intl.message(
      'Scanning open ports on a home router',
      name: 'scanningOpenPortsOnA',
      desc: '',
      args: [],
    );
  }

  /// `Cracking Wi-Fi passwords with brute force`
  String get crackingWifiPasswordsWithBrute {
    return Intl.message(
      'Cracking Wi-Fi passwords with brute force',
      name: 'crackingWifiPasswordsWithBrute',
      desc: '',
      args: [],
    );
  }

  /// `Phishing attacks sent through SMS text messages`
  String get phishingAttacksSentThroughSms {
    return Intl.message(
      'Phishing attacks sent through SMS text messages',
      name: 'phishingAttacksSentThroughSms',
      desc: '',
      args: [],
    );
  }

  /// `Smishing combines SMS and phishing, targeting victims through text messages instead of emails.`
  String get smishingCombinesSmsAndPhishing {
    return Intl.message(
      'Smishing combines SMS and phishing, targeting victims through text messages instead of emails.',
      name: 'smishingCombinesSmsAndPhishing',
      desc: '',
      args: [],
    );
  }

  /// `Why is installing an APK file sent through WhatsApp or Telegram so dangerous?`
  String get whyIsInstallingAnApk {
    return Intl.message(
      'Why is installing an APK file sent through WhatsApp or Telegram so dangerous?',
      name: 'whyIsInstallingAnApk',
      desc: '',
      args: [],
    );
  }

  /// `It can hide spyware that reads your OTP codes`
  String get itCanHideSpywareThat {
    return Intl.message(
      'It can hide spyware that reads your OTP codes',
      name: 'itCanHideSpywareThat',
      desc: '',
      args: [],
    );
  }

  /// `It automatically deletes all your phone photos`
  String get itAutomaticallyDeletesAllYour {
    return Intl.message(
      'It automatically deletes all your phone photos',
      name: 'itAutomaticallyDeletesAllYour',
      desc: '',
      args: [],
    );
  }

  /// `It permanently breaks your phone charging port`
  String get itPermanentlyBreaksYourPhone {
    return Intl.message(
      'It permanently breaks your phone charging port',
      name: 'itPermanentlyBreaksYourPhone',
      desc: '',
      args: [],
    );
  }

  /// `Fake APK installers bypass app store safety checks and often steal SMS one-time passwords in the background.`
  String get fakeApkInstallersBypassApp {
    return Intl.message(
      'Fake APK installers bypass app store safety checks and often steal SMS one-time passwords in the background.',
      name: 'fakeApkInstallersBypassApp',
      desc: '',
      args: [],
    );
  }

  /// `How does turning on Multi-Factor Authentication help if you fall for a password phishing site?`
  String get howDoesTurningOnMultifactor {
    return Intl.message(
      'How does turning on Multi-Factor Authentication help if you fall for a password phishing site?',
      name: 'howDoesTurningOnMultifactor',
      desc: '',
      args: [],
    );
  }

  /// `It lets you log in without typing a password`
  String get itLetsYouLogIn {
    return Intl.message(
      'It lets you log in without typing a password',
      name: 'itLetsYouLogIn',
      desc: '',
      args: [],
    );
  }

  /// `It blocks login without your second verification step`
  String get itBlocksLoginWithoutYour {
    return Intl.message(
      'It blocks login without your second verification step',
      name: 'itBlocksLoginWithoutYour',
      desc: '',
      args: [],
    );
  }

  /// `It automatically deletes the scammer website`
  String get itAutomaticallyDeletesTheScammer {
    return Intl.message(
      'It automatically deletes the scammer website',
      name: 'itAutomaticallyDeletesTheScammer',
      desc: '',
      args: [],
    );
  }

  /// `Even if scammers steal your password, they still cannot get in without your phone approval or authenticator code.`
  String get evenIfScammersStealYour {
    return Intl.message(
      'Even if scammers steal your password, they still cannot get in without your phone approval or authenticator code.',
      name: 'evenIfScammersStealYour',
      desc: '',
      args: [],
    );
  }

  /// `A friend messages you on Instagram asking to borrow money urgently. How should you verify?`
  String get aFriendMessagesYouOn {
    return Intl.message(
      'A friend messages you on Instagram asking to borrow money urgently. How should you verify?',
      name: 'aFriendMessagesYouOn',
      desc: '',
      args: [],
    );
  }

  /// `Transfer the money first and ask later`
  String get transferTheMoneyFirstAnd {
    return Intl.message(
      'Transfer the money first and ask later',
      name: 'transferTheMoneyFirstAnd',
      desc: '',
      args: [],
    );
  }

  /// `Reply on Instagram asking if they are real`
  String get replyOnInstagramAskingIf {
    return Intl.message(
      'Reply on Instagram asking if they are real',
      name: 'replyOnInstagramAskingIf',
      desc: '',
      args: [],
    );
  }

  /// `Call or voice note them on another app first`
  String get callOrVoiceNoteThem {
    return Intl.message(
      'Call or voice note them on another app first',
      name: 'callOrVoiceNoteThem',
      desc: '',
      args: [],
    );
  }

  /// `Hacked social accounts are often used to message friends for cash, so calling them directly confirms their identity.`
  String get hackedSocialAccountsAreOften {
    return Intl.message(
      'Hacked social accounts are often used to message friends for cash, so calling them directly confirms their identity.',
      name: 'hackedSocialAccountsAreOften',
      desc: '',
      args: [],
    );
  }

  /// `High-volume flood traffic or repeated login guesses were detected. These active attacks try to knock services offline or break into user accounts.`
  String get highvolumeFloodTrafficOrRepeated {
    return Intl.message(
      'High-volume flood traffic or repeated login guesses were detected. These active attacks try to knock services offline or break into user accounts.',
      name: 'highvolumeFloodTrafficOrRepeated',
      desc: '',
      args: [],
    );
  }

  /// `What is the main goal of a Denial of Service (DoS) attack?`
  String get whatIsTheMainGoal2 {
    return Intl.message(
      'What is the main goal of a Denial of Service (DoS) attack?',
      name: 'whatIsTheMainGoal2',
      desc: '',
      args: [],
    );
  }

  /// `To overload a system so real users cannot access it`
  String get toOverloadASystemSo {
    return Intl.message(
      'To overload a system so real users cannot access it',
      name: 'toOverloadASystemSo',
      desc: '',
      args: [],
    );
  }

  /// `To quietly copy your private chat history`
  String get toQuietlyCopyYourPrivate {
    return Intl.message(
      'To quietly copy your private chat history',
      name: 'toQuietlyCopyYourPrivate',
      desc: '',
      args: [],
    );
  }

  /// `To change your screen wallpaper without asking`
  String get toChangeYourScreenWallpaper {
    return Intl.message(
      'To change your screen wallpaper without asking',
      name: 'toChangeYourScreenWallpaper',
      desc: '',
      args: [],
    );
  }

  /// `A DoS attack floods a device or server with fake traffic until it slows down or crashes for normal users.`
  String get aDosAttackFloodsA {
    return Intl.message(
      'A DoS attack floods a device or server with fake traffic until it slows down or crashes for normal users.',
      name: 'aDosAttackFloodsA',
      desc: '',
      args: [],
    );
  }

  /// `How does a TCP SYN Flood jam up a server or device?`
  String get howDoesATcpSyn {
    return Intl.message(
      'How does a TCP SYN Flood jam up a server or device?',
      name: 'howDoesATcpSyn',
      desc: '',
      args: [],
    );
  }

  /// `It sends huge video files over Bluetooth`
  String get itSendsHugeVideoFiles {
    return Intl.message(
      'It sends huge video files over Bluetooth',
      name: 'itSendsHugeVideoFiles',
      desc: '',
      args: [],
    );
  }

  /// `It starts connections but never finishes them`
  String get itStartsConnectionsButNever {
    return Intl.message(
      'It starts connections but never finishes them',
      name: 'itStartsConnectionsButNever',
      desc: '',
      args: [],
    );
  }

  /// `It deletes all saved Wi-Fi passwords`
  String get itDeletesAllSavedWifi {
    return Intl.message(
      'It deletes all saved Wi-Fi passwords',
      name: 'itDeletesAllSavedWifi',
      desc: '',
      args: [],
    );
  }

  /// `By leaving thousands of half-open connections waiting, the target runs out of memory for real connections.`
  String get byLeavingThousandsOfHalfopen {
    return Intl.message(
      'By leaving thousands of half-open connections waiting, the target runs out of memory for real connections.',
      name: 'byLeavingThousandsOfHalfopen',
      desc: '',
      args: [],
    );
  }

  /// `What makes a DDoS attack harder to block than a basic DoS attack?`
  String get whatMakesADdosAttack {
    return Intl.message(
      'What makes a DDoS attack harder to block than a basic DoS attack?',
      name: 'whatMakesADdosAttack',
      desc: '',
      args: [],
    );
  }

  /// `It only happens when your phone screen is off`
  String get itOnlyHappensWhenYour {
    return Intl.message(
      'It only happens when your phone screen is off',
      name: 'itOnlyHappensWhenYour',
      desc: '',
      args: [],
    );
  }

  /// `It requires no internet connection to work`
  String get itRequiresNoInternetConnection {
    return Intl.message(
      'It requires no internet connection to work',
      name: 'itRequiresNoInternetConnection',
      desc: '',
      args: [],
    );
  }

  /// `It comes from thousands of hacked devices at once`
  String get itComesFromThousandsOf {
    return Intl.message(
      'It comes from thousands of hacked devices at once',
      name: 'itComesFromThousandsOf',
      desc: '',
      args: [],
    );
  }

  /// `Distributed DoS uses a botnet of many infected devices, so blocking just one IP address will not stop the flood.`
  String get distributedDosUsesABotnet {
    return Intl.message(
      'Distributed DoS uses a botnet of many infected devices, so blocking just one IP address will not stop the flood.',
      name: 'distributedDosUsesABotnet',
      desc: '',
      args: [],
    );
  }

  /// `Which part of the CIA security triad does a DoS attack break?`
  String get whichPartOfTheCia {
    return Intl.message(
      'Which part of the CIA security triad does a DoS attack break?',
      name: 'whichPartOfTheCia',
      desc: '',
      args: [],
    );
  }

  /// `DoS targets Availability by stopping authorized users from reaching apps, websites, or network services.`
  String get dosTargetsAvailabilityByStopping {
    return Intl.message(
      'DoS targets Availability by stopping authorized users from reaching apps, websites, or network services.',
      name: 'dosTargetsAvailabilityByStopping',
      desc: '',
      args: [],
    );
  }

  /// `How does rate limiting protect a login page or server from floods?`
  String get howDoesRateLimitingProtect {
    return Intl.message(
      'How does rate limiting protect a login page or server from floods?',
      name: 'howDoesRateLimitingProtect',
      desc: '',
      args: [],
    );
  }

  /// `It turns off the router every five minutes`
  String get itTurnsOffTheRouter {
    return Intl.message(
      'It turns off the router every five minutes',
      name: 'itTurnsOffTheRouter',
      desc: '',
      args: [],
    );
  }

  /// `It caps how many requests one IP can send per second`
  String get itCapsHowManyRequests {
    return Intl.message(
      'It caps how many requests one IP can send per second',
      name: 'itCapsHowManyRequests',
      desc: '',
      args: [],
    );
  }

  /// `It lowers your monitor brightness during peak hours`
  String get itLowersYourMonitorBrightness {
    return Intl.message(
      'It lowers your monitor brightness during peak hours',
      name: 'itLowersYourMonitorBrightness',
      desc: '',
      args: [],
    );
  }

  /// `Rate limiting slows down or blocks bursts of repeated requests while letting normal human traffic through.`
  String get rateLimitingSlowsDownOr {
    return Intl.message(
      'Rate limiting slows down or blocks bursts of repeated requests while letting normal human traffic through.',
      name: 'rateLimitingSlowsDownOr',
      desc: '',
      args: [],
    );
  }

  /// `What is a brute-force password attack?`
  String get whatIsABruteforcePassword {
    return Intl.message(
      'What is a brute-force password attack?',
      name: 'whatIsABruteforcePassword',
      desc: '',
      args: [],
    );
  }

  /// `Tricking a user into sharing their OTP code`
  String get trickingAUserIntoSharing {
    return Intl.message(
      'Tricking a user into sharing their OTP code',
      name: 'trickingAUserIntoSharing',
      desc: '',
      args: [],
    );
  }

  /// `Sending a fake parcel delivery link by SMS`
  String get sendingAFakeParcelDelivery {
    return Intl.message(
      'Sending a fake parcel delivery link by SMS',
      name: 'sendingAFakeParcelDelivery',
      desc: '',
      args: [],
    );
  }

  /// `Trying thousands of password combinations automatically`
  String get tryingThousandsOfPasswordCombinations {
    return Intl.message(
      'Trying thousands of password combinations automatically',
      name: 'tryingThousandsOfPasswordCombinations',
      desc: '',
      args: [],
    );
  }

  /// `Attackers use automated scripts to guess passwords rapidly until one matches the account.`
  String get attackersUseAutomatedScriptsTo {
    return Intl.message(
      'Attackers use automated scripts to guess passwords rapidly until one matches the account.',
      name: 'attackersUseAutomatedScriptsTo',
      desc: '',
      args: [],
    );
  }

  /// `Why is reusing the same password across multiple apps so risky?`
  String get whyIsReusingTheSame {
    return Intl.message(
      'Why is reusing the same password across multiple apps so risky?',
      name: 'whyIsReusingTheSame',
      desc: '',
      args: [],
    );
  }

  /// `One site leak lets bots break into your other accounts`
  String get oneSiteLeakLetsBots {
    return Intl.message(
      'One site leak lets bots break into your other accounts',
      name: 'oneSiteLeakLetsBots',
      desc: '',
      args: [],
    );
  }

  /// `Your phone battery drains twice as fast`
  String get yourPhoneBatteryDrainsTwice {
    return Intl.message(
      'Your phone battery drains twice as fast',
      name: 'yourPhoneBatteryDrainsTwice',
      desc: '',
      args: [],
    );
  }

  /// `Apps will log you out every ten minutes`
  String get appsWillLogYouOut {
    return Intl.message(
      'Apps will log you out every ten minutes',
      name: 'appsWillLogYouOut',
      desc: '',
      args: [],
    );
  }

  /// `In credential stuffing attacks, hackers test leaked passwords from one breach on your email, bank, and social accounts.`
  String get inCredentialStuffingAttacksHackers {
    return Intl.message(
      'In credential stuffing attacks, hackers test leaked passwords from one breach on your email, bank, and social accounts.',
      name: 'inCredentialStuffingAttacksHackers',
      desc: '',
      args: [],
    );
  }

  /// `What is the best defense against automated password-guessing attacks?`
  String get whatIsTheBestDefense {
    return Intl.message(
      'What is the best defense against automated password-guessing attacks?',
      name: 'whatIsTheBestDefense',
      desc: '',
      args: [],
    );
  }

  /// `Using your birthday so you never forget it`
  String get usingYourBirthdaySoYou {
    return Intl.message(
      'Using your birthday so you never forget it',
      name: 'usingYourBirthdaySoYou',
      desc: '',
      args: [],
    );
  }

  /// `Using a long unique password with MFA enabled`
  String get usingALongUniquePassword {
    return Intl.message(
      'Using a long unique password with MFA enabled',
      name: 'usingALongUniquePassword',
      desc: '',
      args: [],
    );
  }

  /// `Writing your password inside your social bio`
  String get writingYourPasswordInsideYour {
    return Intl.message(
      'Writing your password inside your social bio',
      name: 'writingYourPasswordInsideYour',
      desc: '',
      args: [],
    );
  }

  /// `A long unique password takes ages to crack, and Multi-Factor Authentication blocks entry even if a password leaks.`
  String get aLongUniquePasswordTakes {
    return Intl.message(
      'A long unique password takes ages to crack, and Multi-Factor Authentication blocks entry even if a password leaks.',
      name: 'aLongUniquePasswordTakes',
      desc: '',
      args: [],
    );
  }

  /// `Why do defense systems use temporary IP bans instead of permanent ones during an attack?`
  String get whyDoDefenseSystemsUse {
    return Intl.message(
      'Why do defense systems use temporary IP bans instead of permanent ones during an attack?',
      name: 'whyDoDefenseSystemsUse',
      desc: '',
      args: [],
    );
  }

  /// `Permanent bans delete your saved browser bookmarks`
  String get permanentBansDeleteYourSaved {
    return Intl.message(
      'Permanent bans delete your saved browser bookmarks',
      name: 'permanentBansDeleteYourSaved',
      desc: '',
      args: [],
    );
  }

  /// `Temporary bans make your Wi-Fi download faster`
  String get temporaryBansMakeYourWifi {
    return Intl.message(
      'Temporary bans make your Wi-Fi download faster',
      name: 'temporaryBansMakeYourWifi',
      desc: '',
      args: [],
    );
  }

  /// `Attackers may fake IPs belonging to innocent users`
  String get attackersMayFakeIpsBelonging {
    return Intl.message(
      'Attackers may fake IPs belonging to innocent users',
      name: 'attackersMayFakeIpsBelonging',
      desc: '',
      args: [],
    );
  }

  /// `Because attackers can spoof source IP addresses, timed bans stop the flood without locking out real users forever.`
  String get becauseAttackersCanSpoofSource {
    return Intl.message(
      'Because attackers can spoof source IP addresses, timed bans stop the flood without locking out real users forever.',
      name: 'becauseAttackersCanSpoofSource',
      desc: '',
      args: [],
    );
  }

  /// `You get multiple login code notifications you did not request. What should you do first?`
  String get youGetMultipleLoginCode {
    return Intl.message(
      'You get multiple login code notifications you did not request. What should you do first?',
      name: 'youGetMultipleLoginCode',
      desc: '',
      args: [],
    );
  }

  /// `Change your account password right away`
  String get changeYourAccountPasswordRight {
    return Intl.message(
      'Change your account password right away',
      name: 'changeYourAccountPasswordRight',
      desc: '',
      args: [],
    );
  }

  /// `Reply STOP to the verification text message`
  String get replyStopToTheVerification {
    return Intl.message(
      'Reply STOP to the verification text message',
      name: 'replyStopToTheVerification',
      desc: '',
      args: [],
    );
  }

  /// `Turn off your phone until the next morning`
  String get turnOffYourPhoneUntil {
    return Intl.message(
      'Turn off your phone until the next morning',
      name: 'turnOffYourPhoneUntil',
      desc: '',
      args: [],
    );
  }

  /// `Unsolicited login alerts mean someone already has your password and is trying to get past your second factor.`
  String get unsolicitedLoginAlertsMeanSomeone {
    return Intl.message(
      'Unsolicited login alerts mean someone already has your password and is trying to get past your second factor.',
      name: 'unsolicitedLoginAlertsMeanSomeone',
      desc: '',
      args: [],
    );
  }

  /// `General Network Security`
  String get generalNetworkSecurity {
    return Intl.message(
      'General Network Security',
      name: 'generalNetworkSecurity',
      desc: '',
      args: [],
    );
  }

  /// `An unusual network event was recorded. Stay alert, check what happened, and keep your device settings locked down.`
  String get anUnusualNetworkEventWas {
    return Intl.message(
      'An unusual network event was recorded. Stay alert, check what happened, and keep your device settings locked down.',
      name: 'anUnusualNetworkEventWas',
      desc: '',
      args: [],
    );
  }

  /// `What is the best first step when your app flags an unusual network alert?`
  String get whatIsTheBestFirst2 {
    return Intl.message(
      'What is the best first step when your app flags an unusual network alert?',
      name: 'whatIsTheBestFirst2',
      desc: '',
      args: [],
    );
  }

  /// `Ignore the warning and keep browsing as normal`
  String get ignoreTheWarningAndKeep {
    return Intl.message(
      'Ignore the warning and keep browsing as normal',
      name: 'ignoreTheWarningAndKeep',
      desc: '',
      args: [],
    );
  }

  /// `Unplug your Wi-Fi router for the whole week`
  String get unplugYourWifiRouterFor {
    return Intl.message(
      'Unplug your Wi-Fi router for the whole week',
      name: 'unplugYourWifiRouterFor',
      desc: '',
      args: [],
    );
  }

  /// `Checking the alert source and keeping your software patched stops most common threats before they spread.`
  String get checkingTheAlertSourceAnd {
    return Intl.message(
      'Checking the alert source and keeping your software patched stops most common threats before they spread.',
      name: 'checkingTheAlertSourceAnd',
      desc: '',
      args: [],
    );
  }

  /// `Why is installing system and app updates right away so important?`
  String get whyIsInstallingSystemAnd {
    return Intl.message(
      'Why is installing system and app updates right away so important?',
      name: 'whyIsInstallingSystemAnd',
      desc: '',
      args: [],
    );
  }

  /// `Updates fix security holes that hackers exploit`
  String get updatesFixSecurityHolesThat {
    return Intl.message(
      'Updates fix security holes that hackers exploit',
      name: 'updatesFixSecurityHolesThat',
      desc: '',
      args: [],
    );
  }

  /// `Updates make your phone screen brighter outside`
  String get updatesMakeYourPhoneScreen {
    return Intl.message(
      'Updates make your phone screen brighter outside',
      name: 'updatesMakeYourPhoneScreen',
      desc: '',
      args: [],
    );
  }

  /// `Updates give you unlimited free mobile data`
  String get updatesGiveYouUnlimitedFree {
    return Intl.message(
      'Updates give you unlimited free mobile data',
      name: 'updatesGiveYouUnlimitedFree',
      desc: '',
      args: [],
    );
  }

  /// `Attackers scan for devices running outdated software because those known bugs are easy to break into.`
  String get attackersScanForDevicesRunning {
    return Intl.message(
      'Attackers scan for devices running outdated software because those known bugs are easy to break into.',
      name: 'attackersScanForDevicesRunning',
      desc: '',
      args: [],
    );
  }

  /// `What should you avoid doing when connected to free public Wi-Fi?`
  String get whatShouldYouAvoidDoing {
    return Intl.message(
      'What should you avoid doing when connected to free public Wi-Fi?',
      name: 'whatShouldYouAvoidDoing',
      desc: '',
      args: [],
    );
  }

  /// `Reading public news sites or checking weather`
  String get readingPublicNewsSitesOr {
    return Intl.message(
      'Reading public news sites or checking weather',
      name: 'readingPublicNewsSitesOr',
      desc: '',
      args: [],
    );
  }

  /// `Logging into bank accounts without a VPN`
  String get loggingIntoBankAccountsWithout {
    return Intl.message(
      'Logging into bank accounts without a VPN',
      name: 'loggingIntoBankAccountsWithout',
      desc: '',
      args: [],
    );
  }

  /// `Keeping your phone screen brightness on low`
  String get keepingYourPhoneScreenBrightness {
    return Intl.message(
      'Keeping your phone screen brightness on low',
      name: 'keepingYourPhoneScreenBrightness',
      desc: '',
      args: [],
    );
  }

  /// `Public Wi-Fi networks can be monitored by strangers, so avoid sensitive logins unless your traffic is protected.`
  String get publicWifiNetworksCanBe {
    return Intl.message(
      'Public Wi-Fi networks can be monitored by strangers, so avoid sensitive logins unless your traffic is protected.',
      name: 'publicWifiNetworksCanBe',
      desc: '',
      args: [],
    );
  }

  /// `Which habit keeps your personal accounts safest from unauthorized logins?`
  String get whichHabitKeepsYourPersonal {
    return Intl.message(
      'Which habit keeps your personal accounts safest from unauthorized logins?',
      name: 'whichHabitKeepsYourPersonal',
      desc: '',
      args: [],
    );
  }

  /// `Using the same short password for faster typing`
  String get usingTheSameShortPassword {
    return Intl.message(
      'Using the same short password for faster typing',
      name: 'usingTheSameShortPassword',
      desc: '',
      args: [],
    );
  }

  /// `Saving your passwords inside a public note app`
  String get savingYourPasswordsInsideA {
    return Intl.message(
      'Saving your passwords inside a public note app',
      name: 'savingYourPasswordsInsideA',
      desc: '',
      args: [],
    );
  }

  /// `Turning on Multi-Factor Authentication everywhere`
  String get turningOnMultifactorAuthenticationEver {
    return Intl.message(
      'Turning on Multi-Factor Authentication everywhere',
      name: 'turningOnMultifactorAuthenticationEver',
      desc: '',
      args: [],
    );
  }

  /// `Multi-Factor Authentication adds a second check like an app prompt or code, blocking hackers even if they guess your password.`
  String get multifactorAuthenticationAddsASecond {
    return Intl.message(
      'Multi-Factor Authentication adds a second check like an app prompt or code, blocking hackers even if they guess your password.',
      name: 'multifactorAuthenticationAddsASecond',
      desc: '',
      args: [],
    );
  }

  /// `What is the safest rule when someone sends an unexpected file or link?`
  String get whatIsTheSafestRule {
    return Intl.message(
      'What is the safest rule when someone sends an unexpected file or link?',
      name: 'whatIsTheSafestRule',
      desc: '',
      args: [],
    );
  }

  /// `Verify who sent it before clicking or downloading`
  String get verifyWhoSentItBefore {
    return Intl.message(
      'Verify who sent it before clicking or downloading',
      name: 'verifyWhoSentItBefore',
      desc: '',
      args: [],
    );
  }

  /// `Open it fast so the sender knows you saw it`
  String get openItFastSoThe {
    return Intl.message(
      'Open it fast so the sender knows you saw it',
      name: 'openItFastSoThe',
      desc: '',
      args: [],
    );
  }

  /// `Forward it to a group chat to see if it works`
  String get forwardItToAGroup {
    return Intl.message(
      'Forward it to a group chat to see if it works',
      name: 'forwardItToAGroup',
      desc: '',
      args: [],
    );
  }

  /// `Even hacked friend accounts can send harmful links, so pausing to verify keeps malware off your device.`
  String get evenHackedFriendAccountsCan {
    return Intl.message(
      'Even hacked friend accounts can send harmful links, so pausing to verify keeps malware off your device.',
      name: 'evenHackedFriendAccountsCan',
      desc: '',
      args: [],
    );
  }

  /// `Home Wi-Fi Router`
  String get homeWifiRouter {
    return Intl.message(
      'Home Wi-Fi Router',
      name: 'homeWifiRouter',
      desc: '',
      args: [],
    );
  }

  /// `A report shows one device checking several network ports.`
  String get aReportShowsOneDevice {
    return Intl.message(
      'A report shows one device checking several network ports.',
      name: 'aReportShowsOneDevice',
      desc: '',
      args: [],
    );
  }

  /// `What does this activity suggest?`
  String get whatDoesThisActivitySuggest {
    return Intl.message(
      'What does this activity suggest?',
      name: 'whatDoesThisActivitySuggest',
      desc: '',
      args: [],
    );
  }

  /// `It may be checking which network services respond.`
  String get itMayBeCheckingWhich {
    return Intl.message(
      'It may be checking which network services respond.',
      name: 'itMayBeCheckingWhich',
      desc: '',
      args: [],
    );
  }

  /// `It may be checking whether a device is online.`
  String get itMayBeCheckingWhether {
    return Intl.message(
      'It may be checking whether a device is online.',
      name: 'itMayBeCheckingWhether',
      desc: '',
      args: [],
    );
  }

  /// `It proves files were stolen from the device.`
  String get itProvesFilesWereStolen {
    return Intl.message(
      'It proves files were stolen from the device.',
      name: 'itProvesFilesWereStolen',
      desc: '',
      args: [],
    );
  }

  /// `A port scan checks open network services, and the alert alone does not prove a device was accessed.`
  String get aPortScanChecksOpen {
    return Intl.message(
      'A port scan checks open network services, and the alert alone does not prove a device was accessed.',
      name: 'aPortScanChecksOpen',
      desc: '',
      args: [],
    );
  }

  /// `Network Monitor`
  String get networkMonitor {
    return Intl.message(
      'Network Monitor',
      name: 'networkMonitor',
      desc: '',
      args: [],
    );
  }

  /// `Many connection attempts target ports your team does not use.`
  String get manyConnectionAttemptsTargetPorts {
    return Intl.message(
      'Many connection attempts target ports your team does not use.',
      name: 'manyConnectionAttemptsTargetPorts',
      desc: '',
      args: [],
    );
  }

  /// `What is a safe response?`
  String get whatIsASafeResponse {
    return Intl.message(
      'What is a safe response?',
      name: 'whatIsASafeResponse',
      desc: '',
      args: [],
    );
  }

  /// `Ask the network administrator to review the alert.`
  String get askTheNetworkAdministratorTo {
    return Intl.message(
      'Ask the network administrator to review the alert.',
      name: 'askTheNetworkAdministratorTo',
      desc: '',
      args: [],
    );
  }

  /// `Save the alert and check if it happens again.`
  String get saveTheAlertAndCheck {
    return Intl.message(
      'Save the alert and check if it happens again.',
      name: 'saveTheAlertAndCheck',
      desc: '',
      args: [],
    );
  }

  /// `Scan the source device back without permission.`
  String get scanTheSourceDeviceBack {
    return Intl.message(
      'Scan the source device back without permission.',
      name: 'scanTheSourceDeviceBack',
      desc: '',
      args: [],
    );
  }

  /// `Let the responsible administrator review unfamiliar network activity using approved tools.`
  String get letTheResponsibleAdministratorReview {
    return Intl.message(
      'Let the responsible administrator review unfamiliar network activity using approved tools.',
      name: 'letTheResponsibleAdministratorReview',
      desc: '',
      args: [],
    );
  }

  /// `School IT Notice`
  String get schoolItNotice {
    return Intl.message(
      'School IT Notice',
      name: 'schoolItNotice',
      desc: '',
      args: [],
    );
  }

  /// `IT says it will check school computers during a planned update.`
  String get itSaysItWillCheck {
    return Intl.message(
      'IT says it will check school computers during a planned update.',
      name: 'itSaysItWillCheck',
      desc: '',
      args: [],
    );
  }

  /// `How should you respond to the scan?`
  String get howShouldYouRespondTo {
    return Intl.message(
      'How should you respond to the scan?',
      name: 'howShouldYouRespondTo',
      desc: '',
      args: [],
    );
  }

  /// `Check that the activity matches the school notice.`
  String get checkThatTheActivityMatches {
    return Intl.message(
      'Check that the activity matches the school notice.',
      name: 'checkThatTheActivityMatches',
      desc: '',
      args: [],
    );
  }

  /// `Ask a teacher if the maintenance is expected.`
  String get askATeacherIfThe {
    return Intl.message(
      'Ask a teacher if the maintenance is expected.',
      name: 'askATeacherIfThe',
      desc: '',
      args: [],
    );
  }

  /// `Try to block or disrupt the school network scan.`
  String get tryToBlockOrDisrupt {
    return Intl.message(
      'Try to block or disrupt the school network scan.',
      name: 'tryToBlockOrDisrupt',
      desc: '',
      args: [],
    );
  }

  /// `Network checks can be routine. Confirm unexpected activity with school staff.`
  String get networkChecksCanBeRoutine {
    return Intl.message(
      'Network checks can be routine. Confirm unexpected activity with school staff.',
      name: 'networkChecksCanBeRoutine',
      desc: '',
      args: [],
    );
  }

  /// `Router Security`
  String get routerSecurity {
    return Intl.message(
      'Router Security',
      name: 'routerSecurity',
      desc: '',
      args: [],
    );
  }

  /// `A service is open on your router, but you do not recognize it.`
  String get aServiceIsOpenOn {
    return Intl.message(
      'A service is open on your router, but you do not recognize it.',
      name: 'aServiceIsOpenOn',
      desc: '',
      args: [],
    );
  }

  /// `What should you do next?`
  String get whatShouldYouDoNext {
    return Intl.message(
      'What should you do next?',
      name: 'whatShouldYouDoNext',
      desc: '',
      args: [],
    );
  }

  /// `Ask the router administrator to identify it.`
  String get askTheRouterAdministratorTo {
    return Intl.message(
      'Ask the router administrator to identify it.',
      name: 'askTheRouterAdministratorTo',
      desc: '',
      args: [],
    );
  }

  /// `Look up the service before changing settings.`
  String get lookUpTheServiceBefore {
    return Intl.message(
      'Look up the service before changing settings.',
      name: 'lookUpTheServiceBefore',
      desc: '',
      args: [],
    );
  }

  /// `Open more ports to see what they do.`
  String get openMorePortsToSee {
    return Intl.message(
      'Open more ports to see what they do.',
      name: 'openMorePortsToSee',
      desc: '',
      args: [],
    );
  }

  /// `Ask someone responsible for the network to check unfamiliar services and disable unneeded ones.`
  String get askSomeoneResponsibleForThe {
    return Intl.message(
      'Ask someone responsible for the network to check unfamiliar services and disable unneeded ones.',
      name: 'askSomeoneResponsibleForThe',
      desc: '',
      args: [],
    );
  }

  /// `Firewall Alert`
  String get firewallAlert {
    return Intl.message(
      'Firewall Alert',
      name: 'firewallAlert',
      desc: '',
      args: [],
    );
  }

  /// `A device tried several unused ports and the firewall logged it.`
  String get aDeviceTriedSeveralUnused {
    return Intl.message(
      'A device tried several unused ports and the firewall logged it.',
      name: 'aDeviceTriedSeveralUnused',
      desc: '',
      args: [],
    );
  }

  /// `What can you conclude from the alert?`
  String get whatCanYouConcludeFrom {
    return Intl.message(
      'What can you conclude from the alert?',
      name: 'whatCanYouConcludeFrom',
      desc: '',
      args: [],
    );
  }

  /// `The attempts were logged for someone to review.`
  String get theAttemptsWereLoggedFor {
    return Intl.message(
      'The attempts were logged for someone to review.',
      name: 'theAttemptsWereLoggedFor',
      desc: '',
      args: [],
    );
  }

  /// `The firewall may have blocked some attempts.`
  String get theFirewallMayHaveBlocked {
    return Intl.message(
      'The firewall may have blocked some attempts.',
      name: 'theFirewallMayHaveBlocked',
      desc: '',
      args: [],
    );
  }

  /// `The device was definitely taken over.`
  String get theDeviceWasDefinitelyTaken {
    return Intl.message(
      'The device was definitely taken over.',
      name: 'theDeviceWasDefinitelyTaken',
      desc: '',
      args: [],
    );
  }

  /// `Logs help people review unusual activity, and they do not prove a device was compromised.`
  String get logsHelpPeopleReviewUnusual {
    return Intl.message(
      'Logs help people review unusual activity, and they do not prove a device was compromised.',
      name: 'logsHelpPeopleReviewUnusual',
      desc: '',
      args: [],
    );
  }

  /// `Home Wi-Fi`
  String get homeWifi {
    return Intl.message('Home Wi-Fi', name: 'homeWifi', desc: '', args: []);
  }

  /// `A new device appears in the list of connected devices.`
  String get aNewDeviceAppearsIn {
    return Intl.message(
      'A new device appears in the list of connected devices.',
      name: 'aNewDeviceAppearsIn',
      desc: '',
      args: [],
    );
  }

  /// `What should you check first?`
  String get whatShouldYouCheckFirst {
    return Intl.message(
      'What should you check first?',
      name: 'whatShouldYouCheckFirst',
      desc: '',
      args: [],
    );
  }

  /// `Ask your household if they recognize the device.`
  String get askYourHouseholdIfThey {
    return Intl.message(
      'Ask your household if they recognize the device.',
      name: 'askYourHouseholdIfThey',
      desc: '',
      args: [],
    );
  }

  /// `Check the device details in your router settings.`
  String get checkTheDeviceDetailsIn {
    return Intl.message(
      'Check the device details in your router settings.',
      name: 'checkTheDeviceDetailsIn',
      desc: '',
      args: [],
    );
  }

  /// `Try to log in to the unfamiliar device.`
  String get tryToLogInTo {
    return Intl.message(
      'Try to log in to the unfamiliar device.',
      name: 'tryToLogInTo',
      desc: '',
      args: [],
    );
  }

  /// `Check your router and ask people who use the network. Do not try to access an unknown device.`
  String get checkYourRouterAndAsk {
    return Intl.message(
      'Check your router and ask people who use the network. Do not try to access an unknown device.',
      name: 'checkYourRouterAndAsk',
      desc: '',
      args: [],
    );
  }

  /// `Cafe Public Wi-Fi`
  String get cafePublicWifi {
    return Intl.message(
      'Cafe Public Wi-Fi',
      name: 'cafePublicWifi',
      desc: '',
      args: [],
    );
  }

  /// `You connect to free cafe Wi-Fi and notice local device pings.`
  String get youConnectToFreeCafe {
    return Intl.message(
      'You connect to free cafe Wi-Fi and notice local device pings.',
      name: 'youConnectToFreeCafe',
      desc: '',
      args: [],
    );
  }

  /// `What is the safest setting to check?`
  String get whatIsTheSafestSetting {
    return Intl.message(
      'What is the safest setting to check?',
      name: 'whatIsTheSafestSetting',
      desc: '',
      args: [],
    );
  }

  /// `Turn off file sharing and network discovery.`
  String get turnOffFileSharingAnd2 {
    return Intl.message(
      'Turn off file sharing and network discovery.',
      name: 'turnOffFileSharingAnd2',
      desc: '',
      args: [],
    );
  }

  /// `Keep browsing only on HTTPS websites.`
  String get keepBrowsingOnlyOnHttps {
    return Intl.message(
      'Keep browsing only on HTTPS websites.',
      name: 'keepBrowsingOnlyOnHttps',
      desc: '',
      args: [],
    );
  }

  /// `Enable public folder sharing for everyone.`
  String get enablePublicFolderSharingFor {
    return Intl.message(
      'Enable public folder sharing for everyone.',
      name: 'enablePublicFolderSharingFor',
      desc: '',
      args: [],
    );
  }

  /// `Disabling file sharing and discovery keeps strangers on public Wi-Fi from finding your device.`
  String get disablingFileSharingAndDiscovery {
    return Intl.message(
      'Disabling file sharing and discovery keeps strangers on public Wi-Fi from finding your device.',
      name: 'disablingFileSharingAndDiscovery',
      desc: '',
      args: [],
    );
  }

  /// `Google Home App`
  String get googleHomeApp {
    return Intl.message(
      'Google Home App',
      name: 'googleHomeApp',
      desc: '',
      args: [],
    );
  }

  /// `Your Wi-Fi app reports a device you do not recognize.`
  String get yourWifiAppReportsA {
    return Intl.message(
      'Your Wi-Fi app reports a device you do not recognize.',
      name: 'yourWifiAppReportsA',
      desc: '',
      args: [],
    );
  }

  /// `What is a safe next step?`
  String get whatIsASafeNext {
    return Intl.message(
      'What is a safe next step?',
      name: 'whatIsASafeNext',
      desc: '',
      args: [],
    );
  }

  /// `Review the router list and ask for help if needed.`
  String get reviewTheRouterListAnd {
    return Intl.message(
      'Review the router list and ask for help if needed.',
      name: 'reviewTheRouterListAnd',
      desc: '',
      args: [],
    );
  }

  /// `Restart the router and check the list again.`
  String get restartTheRouterAndCheck {
    return Intl.message(
      'Restart the router and check the list again.',
      name: 'restartTheRouterAndCheck',
      desc: '',
      args: [],
    );
  }

  /// `Connect to the device to inspect its files.`
  String get connectToTheDeviceTo {
    return Intl.message(
      'Connect to the device to inspect its files.',
      name: 'connectToTheDeviceTo',
      desc: '',
      args: [],
    );
  }

  /// `Use your router controls or ask its administrator rather than accessing an unknown device.`
  String get useYourRouterControlsOr {
    return Intl.message(
      'Use your router controls or ask its administrator rather than accessing an unknown device.',
      name: 'useYourRouterControlsOr',
      desc: '',
      args: [],
    );
  }

  /// `Campus Wi-Fi Monitor`
  String get campusWifiMonitor {
    return Intl.message(
      'Campus Wi-Fi Monitor',
      name: 'campusWifiMonitor',
      desc: '',
      args: [],
    );
  }

  /// `A scan pinged nearby laptops in the student lounge.`
  String get aScanPingedNearbyLaptops {
    return Intl.message(
      'A scan pinged nearby laptops in the student lounge.',
      name: 'aScanPingedNearbyLaptops',
      desc: '',
      args: [],
    );
  }

  /// `What does this activity mainly reveal?`
  String get whatDoesThisActivityMainly {
    return Intl.message(
      'What does this activity mainly reveal?',
      name: 'whatDoesThisActivityMainly',
      desc: '',
      args: [],
    );
  }

  /// `Which devices are active on the local network.`
  String get whichDevicesAreActiveOn {
    return Intl.message(
      'Which devices are active on the local network.',
      name: 'whichDevicesAreActiveOn',
      desc: '',
      args: [],
    );
  }

  /// `Which router channel has the strongest signal.`
  String get whichRouterChannelHasThe {
    return Intl.message(
      'Which router channel has the strongest signal.',
      name: 'whichRouterChannelHasThe',
      desc: '',
      args: [],
    );
  }

  /// `All saved passwords stored on those laptops.`
  String get allSavedPasswordsStoredOn {
    return Intl.message(
      'All saved passwords stored on those laptops.',
      name: 'allSavedPasswordsStoredOn',
      desc: '',
      args: [],
    );
  }

  /// `A device scan maps which devices are online on the network, not the private files inside them.`
  String get aDeviceScanMapsWhich {
    return Intl.message(
      'A device scan maps which devices are online on the network, not the private files inside them.',
      name: 'aDeviceScanMapsWhich',
      desc: '',
      args: [],
    );
  }

  /// `Unknown Number`
  String get unknownNumber2 {
    return Intl.message(
      'Unknown Number',
      name: 'unknownNumber2',
      desc: '',
      args: [],
    );
  }

  /// `Someone says they found your device and asks you to install an app.`
  String get someoneSaysTheyFoundYour {
    return Intl.message(
      'Someone says they found your device and asks you to install an app.',
      name: 'someoneSaysTheyFoundYour',
      desc: '',
      args: [],
    );
  }

  /// `What should you do?`
  String get whatShouldYouDo {
    return Intl.message(
      'What should you do?',
      name: 'whatShouldYouDo',
      desc: '',
      args: [],
    );
  }

  /// `Refuse the app and ask a trusted adult for help.`
  String get refuseTheAppAndAsk {
    return Intl.message(
      'Refuse the app and ask a trusted adult for help.',
      name: 'refuseTheAppAndAsk',
      desc: '',
      args: [],
    );
  }

  /// `Search the app name before deciding what to do.`
  String get searchTheAppNameBefore {
    return Intl.message(
      'Search the app name before deciding what to do.',
      name: 'searchTheAppNameBefore',
      desc: '',
      args: [],
    );
  }

  /// `Install it so they can identify your device.`
  String get installItSoTheyCan {
    return Intl.message(
      'Install it so they can identify your device.',
      name: 'installItSoTheyCan',
      desc: '',
      args: [],
    );
  }

  /// `Text Scam`
  String get textScam {
    return Intl.message('Text Scam', name: 'textScam', desc: '', args: []);
  }

  /// `Your e-wallet account will be frozen today. Verify it here.`
  String get yourEwalletAccountWillBe {
    return Intl.message(
      'Your e-wallet account will be frozen today. Verify it here.',
      name: 'yourEwalletAccountWillBe',
      desc: '',
      args: [],
    );
  }

  /// `What is the safest next step?`
  String get whatIsTheSafestNext {
    return Intl.message(
      'What is the safest next step?',
      name: 'whatIsTheSafestNext',
      desc: '',
      args: [],
    );
  }

  /// `Open your official e-wallet app to check alerts.`
  String get openYourOfficialEwalletApp {
    return Intl.message(
      'Open your official e-wallet app to check alerts.',
      name: 'openYourOfficialEwalletApp',
      desc: '',
      args: [],
    );
  }

  /// `Ask someone you trust to check the message.`
  String get askSomeoneYouTrustTo {
    return Intl.message(
      'Ask someone you trust to check the message.',
      name: 'askSomeoneYouTrustTo',
      desc: '',
      args: [],
    );
  }

  /// `Tap the link and enter your account PIN.`
  String get tapTheLinkAndEnter {
    return Intl.message(
      'Tap the link and enter your account PIN.',
      name: 'tapTheLinkAndEnter',
      desc: '',
      args: [],
    );
  }

  /// `Check through the official app you already use, not a link in an unexpected text.`
  String get checkThroughTheOfficialApp2 {
    return Intl.message(
      'Check through the official app you already use, not a link in an unexpected text.',
      name: 'checkThroughTheOfficialApp2',
      desc: '',
      args: [],
    );
  }

  /// `Shopee Rewards`
  String get shopeeRewards {
    return Intl.message(
      'Shopee Rewards',
      name: 'shopeeRewards',
      desc: '',
      args: [],
    );
  }

  /// `You won a new phone. Pay a fee today to claim your prize.`
  String get youWonANewPhone {
    return Intl.message(
      'You won a new phone. Pay a fee today to claim your prize.',
      name: 'youWonANewPhone',
      desc: '',
      args: [],
    );
  }

  /// `How should you check this offer?`
  String get howShouldYouCheckThis {
    return Intl.message(
      'How should you check this offer?',
      name: 'howShouldYouCheckThis',
      desc: '',
      args: [],
    );
  }

  /// `Search for the prize offer before replying.`
  String get searchForThePrizeOffer {
    return Intl.message(
      'Search for the prize offer before replying.',
      name: 'searchForThePrizeOffer',
      desc: '',
      args: [],
    );
  }

  /// `Pay the fee so your prize is not cancelled.`
  String get payTheFeeSoYour {
    return Intl.message(
      'Pay the fee so your prize is not cancelled.',
      name: 'payTheFeeSoYour',
      desc: '',
      args: [],
    );
  }

  /// `Unexpected prizes that ask for money or personal details are a warning sign. Check in the official app.`
  String get unexpectedPrizesThatAskFor {
    return Intl.message(
      'Unexpected prizes that ask for money or personal details are a warning sign. Check in the official app.',
      name: 'unexpectedPrizesThatAskFor',
      desc: '',
      args: [],
    );
  }

  /// `Discord Support`
  String get discordSupport {
    return Intl.message(
      'Discord Support',
      name: 'discordSupport',
      desc: '',
      args: [],
    );
  }

  /// `Send us your password by message to keep your profile open.`
  String get sendUsYourPasswordBy {
    return Intl.message(
      'Send us your password by message to keep your profile open.',
      name: 'sendUsYourPasswordBy',
      desc: '',
      args: [],
    );
  }

  /// `What should you do with this message?`
  String get whatShouldYouDoWith {
    return Intl.message(
      'What should you do with this message?',
      name: 'whatShouldYouDoWith',
      desc: '',
      args: [],
    );
  }

  /// `Ignore it and check security in Discord.`
  String get ignoreItAndCheckSecurity {
    return Intl.message(
      'Ignore it and check security in Discord.',
      name: 'ignoreItAndCheckSecurity',
      desc: '',
      args: [],
    );
  }

  /// `Ask the sender to prove they work for Discord.`
  String get askTheSenderToProve {
    return Intl.message(
      'Ask the sender to prove they work for Discord.',
      name: 'askTheSenderToProve',
      desc: '',
      args: [],
    );
  }

  /// `Send your password to protect the profile.`
  String get sendYourPasswordToProtect {
    return Intl.message(
      'Send your password to protect the profile.',
      name: 'sendYourPasswordToProtect',
      desc: '',
      args: [],
    );
  }

  /// `Do not send passwords in messages. Open the official app yourself to review account security.`
  String get doNotSendPasswordsIn {
    return Intl.message(
      'Do not send passwords in messages. Open the official app yourself to review account security.',
      name: 'doNotSendPasswordsIn',
      desc: '',
      args: [],
    );
  }

  /// `DHL Delivery`
  String get dhlDelivery {
    return Intl.message(
      'DHL Delivery',
      name: 'dhlDelivery',
      desc: '',
      args: [],
    );
  }

  /// `Your parcel is waiting. Pay a small redelivery fee using this link.`
  String get yourParcelIsWaitingPay {
    return Intl.message(
      'Your parcel is waiting. Pay a small redelivery fee using this link.',
      name: 'yourParcelIsWaitingPay',
      desc: '',
      args: [],
    );
  }

  /// `Where should you check the delivery?`
  String get whereShouldYouCheckThe {
    return Intl.message(
      'Where should you check the delivery?',
      name: 'whereShouldYouCheckThe',
      desc: '',
      args: [],
    );
  }

  /// `Ask the sender if they shipped a parcel to you.`
  String get askTheSenderIfThey {
    return Intl.message(
      'Ask the sender if they shipped a parcel to you.',
      name: 'askTheSenderIfThey',
      desc: '',
      args: [],
    );
  }

  /// `Pay through the text link to release the parcel.`
  String get payThroughTheTextLink {
    return Intl.message(
      'Pay through the text link to release the parcel.',
      name: 'payThroughTheTextLink',
      desc: '',
      args: [],
    );
  }

  /// `Check a delivery using the courier app or website that you open yourself.`
  String get checkADeliveryUsingThe {
    return Intl.message(
      'Check a delivery using the courier app or website that you open yourself.',
      name: 'checkADeliveryUsingThe',
      desc: '',
      args: [],
    );
  }

  /// `Google Play Support`
  String get googlePlaySupport {
    return Intl.message(
      'Google Play Support',
      name: 'googlePlaySupport',
      desc: '',
      args: [],
    );
  }

  /// `Reply with the code we sent you to stop account closure.`
  String get replyWithTheCodeWe {
    return Intl.message(
      'Reply with the code we sent you to stop account closure.',
      name: 'replyWithTheCodeWe',
      desc: '',
      args: [],
    );
  }

  /// `What is the safest response?`
  String get whatIsTheSafestResponse {
    return Intl.message(
      'What is the safest response?',
      name: 'whatIsTheSafestResponse',
      desc: '',
      args: [],
    );
  }

  /// `Keep the code private and check Google Play.`
  String get keepTheCodePrivateAnd {
    return Intl.message(
      'Keep the code private and check Google Play.',
      name: 'keepTheCodePrivateAnd',
      desc: '',
      args: [],
    );
  }

  /// `Ask a trusted adult before replying to them.`
  String get askATrustedAdultBefore {
    return Intl.message(
      'Ask a trusted adult before replying to them.',
      name: 'askATrustedAdultBefore',
      desc: '',
      args: [],
    );
  }

  /// `Share the code to keep your account open.`
  String get shareTheCodeToKeep {
    return Intl.message(
      'Share the code to keep your account open.',
      name: 'shareTheCodeToKeep',
      desc: '',
      args: [],
    );
  }

  /// `One-time codes are for you only. Never share them with someone who contacts you.`
  String get onetimeCodesAreForYou {
    return Intl.message(
      'One-time codes are for you only. Never share them with someone who contacts you.',
      name: 'onetimeCodesAreForYou',
      desc: '',
      args: [],
    );
  }

  /// `Phishing Scam`
  String get phishingScam {
    return Intl.message(
      'Phishing Scam',
      name: 'phishingScam',
      desc: '',
      args: [],
    );
  }

  /// `Instagram Security`
  String get instagramSecurity {
    return Intl.message(
      'Instagram Security',
      name: 'instagramSecurity',
      desc: '',
      args: [],
    );
  }

  /// `We noticed a new login. Sign in here to secure your account.`
  String get weNoticedANewLogin {
    return Intl.message(
      'We noticed a new login. Sign in here to secure your account.',
      name: 'weNoticedANewLogin',
      desc: '',
      args: [],
    );
  }

  /// `How can you check if the alert is real?`
  String get howCanYouCheckIf {
    return Intl.message(
      'How can you check if the alert is real?',
      name: 'howCanYouCheckIf',
      desc: '',
      args: [],
    );
  }

  /// `Open Instagram and check its security notices.`
  String get openInstagramAndCheckIts {
    return Intl.message(
      'Open Instagram and check its security notices.',
      name: 'openInstagramAndCheckIts',
      desc: '',
      args: [],
    );
  }

  /// `Read the link carefully without opening it.`
  String get readTheLinkCarefullyWithout {
    return Intl.message(
      'Read the link carefully without opening it.',
      name: 'readTheLinkCarefullyWithout',
      desc: '',
      args: [],
    );
  }

  /// `Sign in through the link in the message.`
  String get signInThroughTheLink {
    return Intl.message(
      'Sign in through the link in the message.',
      name: 'signInThroughTheLink',
      desc: '',
      args: [],
    );
  }

  /// `Open the service yourself instead of signing in through an unexpected message link.`
  String get openTheServiceYourselfInstead {
    return Intl.message(
      'Open the service yourself instead of signing in through an unexpected message link.',
      name: 'openTheServiceYourselfInstead',
      desc: '',
      args: [],
    );
  }

  /// `Google Drive`
  String get googleDrive {
    return Intl.message(
      'Google Drive',
      name: 'googleDrive',
      desc: '',
      args: [],
    );
  }

  /// `A classmate shared a file. Sign in here to read it now.`
  String get aClassmateSharedAFile {
    return Intl.message(
      'A classmate shared a file. Sign in here to read it now.',
      name: 'aClassmateSharedAFile',
      desc: '',
      args: [],
    );
  }

  /// `What should you do before signing in?`
  String get whatShouldYouDoBefore {
    return Intl.message(
      'What should you do before signing in?',
      name: 'whatShouldYouDoBefore',
      desc: '',
      args: [],
    );
  }

  /// `Confirm with your classmate another way.`
  String get confirmWithYourClassmateAnother {
    return Intl.message(
      'Confirm with your classmate another way.',
      name: 'confirmWithYourClassmateAnother',
      desc: '',
      args: [],
    );
  }

  /// `Check whether you expected a file from them.`
  String get checkWhetherYouExpectedA {
    return Intl.message(
      'Check whether you expected a file from them.',
      name: 'checkWhetherYouExpectedA',
      desc: '',
      args: [],
    );
  }

  /// `Enter your Google password on that page.`
  String get enterYourGooglePasswordOn {
    return Intl.message(
      'Enter your Google password on that page.',
      name: 'enterYourGooglePasswordOn',
      desc: '',
      args: [],
    );
  }

  /// `A familiar name can be copied. Confirm unexpected files with the person who sent them.`
  String get aFamiliarNameCanBe {
    return Intl.message(
      'A familiar name can be copied. Confirm unexpected files with the person who sent them.',
      name: 'aFamiliarNameCanBe',
      desc: '',
      args: [],
    );
  }

  /// `Google Cloud Storage`
  String get googleCloudStorage {
    return Intl.message(
      'Google Cloud Storage',
      name: 'googleCloudStorage',
      desc: '',
      args: [],
    );
  }

  /// `Your files will be deleted unless you verify through this link.`
  String get yourFilesWillBeDeleted {
    return Intl.message(
      'Your files will be deleted unless you verify through this link.',
      name: 'yourFilesWillBeDeleted',
      desc: '',
      args: [],
    );
  }

  /// `How can you check this warning safely?`
  String get howCanYouCheckThis {
    return Intl.message(
      'How can you check this warning safely?',
      name: 'howCanYouCheckThis',
      desc: '',
      args: [],
    );
  }

  /// `Open Google Drive directly and check storage.`
  String get openGoogleDriveDirectlyAnd {
    return Intl.message(
      'Open Google Drive directly and check storage.',
      name: 'openGoogleDriveDirectlyAnd',
      desc: '',
      args: [],
    );
  }

  /// `Wait and ask someone to review the warning.`
  String get waitAndAskSomeoneTo {
    return Intl.message(
      'Wait and ask someone to review the warning.',
      name: 'waitAndAskSomeoneTo',
      desc: '',
      args: [],
    );
  }

  /// `Use the link and enter your Google password.`
  String get useTheLinkAndEnter {
    return Intl.message(
      'Use the link and enter your Google password.',
      name: 'useTheLinkAndEnter',
      desc: '',
      args: [],
    );
  }

  /// `Check storage warnings in the service you open directly, not through a pressured link.`
  String get checkStorageWarningsInThe {
    return Intl.message(
      'Check storage warnings in the service you open directly, not through a pressured link.',
      name: 'checkStorageWarningsInThe',
      desc: '',
      args: [],
    );
  }

  /// `Maybank Alert`
  String get maybankAlert {
    return Intl.message(
      'Maybank Alert',
      name: 'maybankAlert',
      desc: '',
      args: [],
    );
  }

  /// `Unusual payment detected. Sign in here to cancel it.`
  String get unusualPaymentDetectedSignIn {
    return Intl.message(
      'Unusual payment detected. Sign in here to cancel it.',
      name: 'unusualPaymentDetectedSignIn',
      desc: '',
      args: [],
    );
  }

  /// `What is the safest way to check?`
  String get whatIsTheSafestWay {
    return Intl.message(
      'What is the safest way to check?',
      name: 'whatIsTheSafestWay',
      desc: '',
      args: [],
    );
  }

  /// `Open the Maybank app and review transactions.`
  String get openTheMaybankAppAnd {
    return Intl.message(
      'Open the Maybank app and review transactions.',
      name: 'openTheMaybankAppAnd',
      desc: '',
      args: [],
    );
  }

  /// `Call the number on your bank card for help.`
  String get callTheNumberOnYour {
    return Intl.message(
      'Call the number on your bank card for help.',
      name: 'callTheNumberOnYour',
      desc: '',
      args: [],
    );
  }

  /// `Sign in using the message link to cancel it.`
  String get signInUsingTheMessage {
    return Intl.message(
      'Sign in using the message link to cancel it.',
      name: 'signInUsingTheMessage',
      desc: '',
      args: [],
    );
  }

  /// `Google Account`
  String get googleAccount {
    return Intl.message(
      'Google Account',
      name: 'googleAccount',
      desc: '',
      args: [],
    );
  }

  /// `Your storage payment failed. Update your card using this link.`
  String get yourStoragePaymentFailedUpdate {
    return Intl.message(
      'Your storage payment failed. Update your card using this link.',
      name: 'yourStoragePaymentFailedUpdate',
      desc: '',
      args: [],
    );
  }

  /// `Which action is safest?`
  String get whichActionIsSafest {
    return Intl.message(
      'Which action is safest?',
      name: 'whichActionIsSafest',
      desc: '',
      args: [],
    );
  }

  /// `Check billing in your Google account directly.`
  String get checkBillingInYourGoogle {
    return Intl.message(
      'Check billing in your Google account directly.',
      name: 'checkBillingInYourGoogle',
      desc: '',
      args: [],
    );
  }

  /// `Ask a family member if the notice looks real.`
  String get askAFamilyMemberIf {
    return Intl.message(
      'Ask a family member if the notice looks real.',
      name: 'askAFamilyMemberIf',
      desc: '',
      args: [],
    );
  }

  /// `Enter your card details through the link.`
  String get enterYourCardDetailsThrough {
    return Intl.message(
      'Enter your card details through the link.',
      name: 'enterYourCardDetailsThrough',
      desc: '',
      args: [],
    );
  }

  /// `Open your Google account yourself to check payment notices before changing billing details.`
  String get openYourGoogleAccountYourself {
    return Intl.message(
      'Open your Google account yourself to check payment notices before changing billing details.',
      name: 'openYourGoogleAccountYourself',
      desc: '',
      args: [],
    );
  }

  /// `Password Attack`
  String get passwordAttack {
    return Intl.message(
      'Password Attack',
      name: 'passwordAttack',
      desc: '',
      args: [],
    );
  }

  /// `You see several sign-in attempts that you did not make.`
  String get youSeeSeveralSigninAttempts {
    return Intl.message(
      'You see several sign-in attempts that you did not make.',
      name: 'youSeeSeveralSigninAttempts',
      desc: '',
      args: [],
    );
  }

  /// `What should you do first?`
  String get whatShouldYouDoFirst {
    return Intl.message(
      'What should you do first?',
      name: 'whatShouldYouDoFirst',
      desc: '',
      args: [],
    );
  }

  /// `Change your password in Google settings.`
  String get changeYourPasswordInGoogle {
    return Intl.message(
      'Change your password in Google settings.',
      name: 'changeYourPasswordInGoogle',
      desc: '',
      args: [],
    );
  }

  /// `Review recent sign-ins and tell a trusted adult.`
  String get reviewRecentSigninsAndTell {
    return Intl.message(
      'Review recent sign-ins and tell a trusted adult.',
      name: 'reviewRecentSigninsAndTell',
      desc: '',
      args: [],
    );
  }

  /// `Ignore it because the sign-ins failed.`
  String get ignoreItBecauseTheSignins {
    return Intl.message(
      'Ignore it because the sign-ins failed.',
      name: 'ignoreItBecauseTheSignins',
      desc: '',
      args: [],
    );
  }

  /// `Use a new, unique password and check your account activity after unexpected sign-in attempts.`
  String get useANewUniquePassword {
    return Intl.message(
      'Use a new, unique password and check your account activity after unexpected sign-in attempts.',
      name: 'useANewUniquePassword',
      desc: '',
      args: [],
    );
  }

  /// `Instagram Login`
  String get instagramLogin {
    return Intl.message(
      'Instagram Login',
      name: 'instagramLogin',
      desc: '',
      args: [],
    );
  }

  /// `A login code arrives, but you are not trying to sign in.`
  String get aLoginCodeArrivesBut {
    return Intl.message(
      'A login code arrives, but you are not trying to sign in.',
      name: 'aLoginCodeArrivesBut',
      desc: '',
      args: [],
    );
  }

  /// `What should you do with the code?`
  String get whatShouldYouDoWith2 {
    return Intl.message(
      'What should you do with the code?',
      name: 'whatShouldYouDoWith2',
      desc: '',
      args: [],
    );
  }

  /// `Keep it private and check Instagram security.`
  String get keepItPrivateAndCheck {
    return Intl.message(
      'Keep it private and check Instagram security.',
      name: 'keepItPrivateAndCheck',
      desc: '',
      args: [],
    );
  }

  /// `Wait and see if another login notice arrives.`
  String get waitAndSeeIfAnother {
    return Intl.message(
      'Wait and see if another login notice arrives.',
      name: 'waitAndSeeIfAnother',
      desc: '',
      args: [],
    );
  }

  /// `Send it to anyone asking you to verify.`
  String get sendItToAnyoneAsking {
    return Intl.message(
      'Send it to anyone asking you to verify.',
      name: 'sendItToAnyoneAsking',
      desc: '',
      args: [],
    );
  }

  /// `Keep login codes private. Someone asking for the code may be trying to access your account.`
  String get keepLoginCodesPrivateSomeone {
    return Intl.message(
      'Keep login codes private. Someone asking for the code may be trying to access your account.',
      name: 'keepLoginCodesPrivateSomeone',
      desc: '',
      args: [],
    );
  }

  /// `Gmail Security`
  String get gmailSecurity {
    return Intl.message(
      'Gmail Security',
      name: 'gmailSecurity',
      desc: '',
      args: [],
    );
  }

  /// `You receive a password reset email you did not request.`
  String get youReceiveAPasswordReset {
    return Intl.message(
      'You receive a password reset email you did not request.',
      name: 'youReceiveAPasswordReset',
      desc: '',
      args: [],
    );
  }

  /// `What is a sensible next step?`
  String get whatIsASensibleNext {
    return Intl.message(
      'What is a sensible next step?',
      name: 'whatIsASensibleNext',
      desc: '',
      args: [],
    );
  }

  /// `Open Google directly and review account security.`
  String get openGoogleDirectlyAndReview {
    return Intl.message(
      'Open Google directly and review account security.',
      name: 'openGoogleDirectlyAndReview',
      desc: '',
      args: [],
    );
  }

  /// `Delete it and check your inbox again later.`
  String get deleteItAndCheckYour {
    return Intl.message(
      'Delete it and check your inbox again later.',
      name: 'deleteItAndCheckYour',
      desc: '',
      args: [],
    );
  }

  /// `Approve the reset to find out who asked.`
  String get approveTheResetToFind {
    return Intl.message(
      'Approve the reset to find out who asked.',
      name: 'approveTheResetToFind',
      desc: '',
      args: [],
    );
  }

  /// `Visit the account directly and use its security settings rather than links in an unexpected email.`
  String get visitTheAccountDirectlyAnd {
    return Intl.message(
      'Visit the account directly and use its security settings rather than links in an unexpected email.',
      name: 'visitTheAccountDirectlyAnd',
      desc: '',
      args: [],
    );
  }

  /// `Account Settings`
  String get accountSettings {
    return Intl.message(
      'Account Settings',
      name: 'accountSettings',
      desc: '',
      args: [],
    );
  }

  /// `You use the same password for email, games, and shopping.`
  String get youUseTheSamePassword {
    return Intl.message(
      'You use the same password for email, games, and shopping.',
      name: 'youUseTheSamePassword',
      desc: '',
      args: [],
    );
  }

  /// `How can you better protect your accounts?`
  String get howCanYouBetterProtect {
    return Intl.message(
      'How can you better protect your accounts?',
      name: 'howCanYouBetterProtect',
      desc: '',
      args: [],
    );
  }

  /// `Use a different password for every account.`
  String get useADifferentPasswordFor {
    return Intl.message(
      'Use a different password for every account.',
      name: 'useADifferentPasswordFor',
      desc: '',
      args: [],
    );
  }

  /// `Change the shared password every few months.`
  String get changeTheSharedPasswordEvery {
    return Intl.message(
      'Change the shared password every few months.',
      name: 'changeTheSharedPasswordEvery',
      desc: '',
      args: [],
    );
  }

  /// `Keep it because it is long and hard to guess.`
  String get keepItBecauseItIs {
    return Intl.message(
      'Keep it because it is long and hard to guess.',
      name: 'keepItBecauseItIs',
      desc: '',
      args: [],
    );
  }

  /// `Unique passwords stop one exposed account from putting your other accounts at risk.`
  String get uniquePasswordsStopOneExposed {
    return Intl.message(
      'Unique passwords stop one exposed account from putting your other accounts at risk.',
      name: 'uniquePasswordsStopOneExposed',
      desc: '',
      args: [],
    );
  }

  /// `Microsoft Account`
  String get microsoftAccount {
    return Intl.message(
      'Microsoft Account',
      name: 'microsoftAccount',
      desc: '',
      args: [],
    );
  }

  /// `A caller asks you to read out a one-time sign-in code.`
  String get aCallerAsksYouTo {
    return Intl.message(
      'A caller asks you to read out a one-time sign-in code.',
      name: 'aCallerAsksYouTo',
      desc: '',
      args: [],
    );
  }

  /// `Keep it private and contact support directly.`
  String get keepItPrivateAndContact {
    return Intl.message(
      'Keep it private and contact support directly.',
      name: 'keepItPrivateAndContact',
      desc: '',
      args: [],
    );
  }

  /// `Ask who they are before sharing anything.`
  String get askWhoTheyAreBefore {
    return Intl.message(
      'Ask who they are before sharing anything.',
      name: 'askWhoTheyAreBefore',
      desc: '',
      args: [],
    );
  }

  /// `Read the code so they can secure your account.`
  String get readTheCodeSoThey {
    return Intl.message(
      'Read the code so they can secure your account.',
      name: 'readTheCodeSoThey',
      desc: '',
      args: [],
    );
  }

  /// `A one-time code can let someone sign in as you. Do not share it with callers.`
  String get aOnetimeCodeCanLet {
    return Intl.message(
      'A one-time code can let someone sign in as you. Do not share it with callers.',
      name: 'aOnetimeCodeCanLet',
      desc: '',
      args: [],
    );
  }

  /// `Google Cloud Status`
  String get googleCloudStatus {
    return Intl.message(
      'Google Cloud Status',
      name: 'googleCloudStatus',
      desc: '',
      args: [],
    );
  }

  /// `A website is slow and its status page reports an outage.`
  String get aWebsiteIsSlowAnd {
    return Intl.message(
      'A website is slow and its status page reports an outage.',
      name: 'aWebsiteIsSlowAnd',
      desc: '',
      args: [],
    );
  }

  /// `What should you do while it is unavailable?`
  String get whatShouldYouDoWhile {
    return Intl.message(
      'What should you do while it is unavailable?',
      name: 'whatShouldYouDoWhile',
      desc: '',
      args: [],
    );
  }

  /// `Try again later when the service is available.`
  String get tryAgainLaterWhenThe {
    return Intl.message(
      'Try again later when the service is available.',
      name: 'tryAgainLaterWhenThe',
      desc: '',
      args: [],
    );
  }

  /// `Send extra requests to test the website.`
  String get sendExtraRequestsToTest {
    return Intl.message(
      'Send extra requests to test the website.',
      name: 'sendExtraRequestsToTest',
      desc: '',
      args: [],
    );
  }

  /// `Use official updates and do not send extra traffic during a service disruption.`
  String get useOfficialUpdatesAndDo {
    return Intl.message(
      'Use official updates and do not send extra traffic during a service disruption.',
      name: 'useOfficialUpdatesAndDo',
      desc: '',
      args: [],
    );
  }

  /// `A service receives a sudden, unusually large amount of traffic.`
  String get aServiceReceivesASudden {
    return Intl.message(
      'A service receives a sudden, unusually large amount of traffic.',
      name: 'aServiceReceivesASudden',
      desc: '',
      args: [],
    );
  }

  /// `What might this alert mean?`
  String get whatMightThisAlertMean {
    return Intl.message(
      'What might this alert mean?',
      name: 'whatMightThisAlertMean',
      desc: '',
      args: [],
    );
  }

  /// `The traffic may knock the service offline.`
  String get theTrafficMayKnockThe {
    return Intl.message(
      'The traffic may knock the service offline.',
      name: 'theTrafficMayKnockThe',
      desc: '',
      args: [],
    );
  }

  /// `The service may be slower than usual.`
  String get theServiceMayBeSlower {
    return Intl.message(
      'The service may be slower than usual.',
      name: 'theServiceMayBeSlower',
      desc: '',
      args: [],
    );
  }

  /// `It proves someone stole account passwords.`
  String get itProvesSomeoneStoleAccount {
    return Intl.message(
      'It proves someone stole account passwords.',
      name: 'itProvesSomeoneStoleAccount',
      desc: '',
      args: [],
    );
  }

  /// `A denial-of-service alert is about service availability, and it does not by itself prove data theft.`
  String get aDenialofserviceAlertIsAbout {
    return Intl.message(
      'A denial-of-service alert is about service availability, and it does not by itself prove data theft.',
      name: 'aDenialofserviceAlertIsAbout',
      desc: '',
      args: [],
    );
  }

  /// `School IT`
  String get schoolIt {
    return Intl.message('School IT', name: 'schoolIt', desc: '', args: []);
  }

  /// `The school website is unavailable during a reported outage.`
  String get theSchoolWebsiteIsUnavailable {
    return Intl.message(
      'The school website is unavailable during a reported outage.',
      name: 'theSchoolWebsiteIsUnavailable',
      desc: '',
      args: [],
    );
  }

  /// `What is the safest choice?`
  String get whatIsTheSafestChoice {
    return Intl.message(
      'What is the safest choice?',
      name: 'whatIsTheSafestChoice',
      desc: '',
      args: [],
    );
  }

  /// `Tell school IT that the website is unavailable.`
  String get tellSchoolItThatThe {
    return Intl.message(
      'Tell school IT that the website is unavailable.',
      name: 'tellSchoolItThatThe',
      desc: '',
      args: [],
    );
  }

  /// `Keep refreshing the page to bring it back.`
  String get keepRefreshingThePageTo {
    return Intl.message(
      'Keep refreshing the page to bring it back.',
      name: 'keepRefreshingThePageTo',
      desc: '',
      args: [],
    );
  }

  /// `Website Support`
  String get websiteSupport {
    return Intl.message(
      'Website Support',
      name: 'websiteSupport',
      desc: '',
      args: [],
    );
  }

  /// `A public site is slow while its provider investigates an incident.`
  String get aPublicSiteIsSlow {
    return Intl.message(
      'A public site is slow while its provider investigates an incident.',
      name: 'aPublicSiteIsSlow',
      desc: '',
      args: [],
    );
  }

  /// `What should a visitor do?`
  String get whatShouldAVisitorDo {
    return Intl.message(
      'What should a visitor do?',
      name: 'whatShouldAVisitorDo',
      desc: '',
      args: [],
    );
  }

  /// `Use an approved alternative and check updates.`
  String get useAnApprovedAlternativeAnd {
    return Intl.message(
      'Use an approved alternative and check updates.',
      name: 'useAnApprovedAlternativeAnd',
      desc: '',
      args: [],
    );
  }

  /// `Wait a while, then try the site again.`
  String get waitAWhileThenTry {
    return Intl.message(
      'Wait a while, then try the site again.',
      name: 'waitAWhileThenTry',
      desc: '',
      args: [],
    );
  }

  /// `Use a copycat site asking for your password.`
  String get useACopycatSiteAsking {
    return Intl.message(
      'Use a copycat site asking for your password.',
      name: 'useACopycatSiteAsking',
      desc: '',
      args: [],
    );
  }

  /// `Use trusted alternatives and avoid unofficial sites during an outage.`
  String get useTrustedAlternativesAndAvoid {
    return Intl.message(
      'Use trusted alternatives and avoid unofficial sites during an outage.',
      name: 'useTrustedAlternativesAndAvoid',
      desc: '',
      args: [],
    );
  }

  /// `IT Incident Team`
  String get itIncidentTeam {
    return Intl.message(
      'IT Incident Team',
      name: 'itIncidentTeam',
      desc: '',
      args: [],
    );
  }

  /// `Your team notices a sudden traffic spike affecting a service.`
  String get yourTeamNoticesASudden {
    return Intl.message(
      'Your team notices a sudden traffic spike affecting a service.',
      name: 'yourTeamNoticesASudden',
      desc: '',
      args: [],
    );
  }

  /// `What should the team do first?`
  String get whatShouldTheTeamDo {
    return Intl.message(
      'What should the team do first?',
      name: 'whatShouldTheTeamDo',
      desc: '',
      args: [],
    );
  }

  /// `Follow the incident plan and review monitoring.`
  String get followTheIncidentPlanAnd {
    return Intl.message(
      'Follow the incident plan and review monitoring.',
      name: 'followTheIncidentPlanAnd',
      desc: '',
      args: [],
    );
  }

  /// `Tell the team and keep the relevant logs.`
  String get tellTheTeamAndKeep {
    return Intl.message(
      'Tell the team and keep the relevant logs.',
      name: 'tellTheTeamAndKeep',
      desc: '',
      args: [],
    );
  }

  /// `Delete the logs and send more test traffic.`
  String get deleteTheLogsAndSend {
    return Intl.message(
      'Delete the logs and send more test traffic.',
      name: 'deleteTheLogsAndSend',
      desc: '',
      args: [],
    );
  }

  /// `Use the approved incident plan and keep logs so the event can be reviewed.`
  String get useTheApprovedIncidentPlan {
    return Intl.message(
      'Use the approved incident plan and keep logs so the event can be reviewed.',
      name: 'useTheApprovedIncidentPlan',
      desc: '',
      args: [],
    );
  }

  /// `The IT team says it is checking which school devices are online during the announced maintenance window.`
  String get theItTeamSaysIt {
    return Intl.message(
      'The IT team says it is checking which school devices are online during the announced maintenance window.',
      name: 'theItTeamSaysIt',
      desc: '',
      args: [],
    );
  }

  /// `This check is expected and comes from the identified IT team during a scheduled window. Device discovery is not automatically harmful.`
  String get thisCheckIsExpectedAnd {
    return Intl.message(
      'This check is expected and comes from the identified IT team during a scheduled window. Device discovery is not automatically harmful.',
      name: 'thisCheckIsExpectedAnd',
      desc: '',
      args: [],
    );
  }

  /// `If unsure, confirm the maintenance notice with school IT.`
  String get ifUnsureConfirmTheMaintenance {
    return Intl.message(
      'If unsure, confirm the maintenance notice with school IT.',
      name: 'ifUnsureConfirmTheMaintenance',
      desc: '',
      args: [],
    );
  }

  /// `An unfamiliar device is checking many connection points on your home router.`
  String get anUnfamiliarDeviceIsChecking {
    return Intl.message(
      'An unfamiliar device is checking many connection points on your home router.',
      name: 'anUnfamiliarDeviceIsChecking',
      desc: '',
      args: [],
    );
  }

  /// `Unexpected port checks can be reconnaissance: they look for services that may be exposed. A scan does not prove that the device got in.`
  String get unexpectedPortChecksCanBe {
    return Intl.message(
      'Unexpected port checks can be reconnaissance: they look for services that may be exposed. A scan does not prove that the device got in.',
      name: 'unexpectedPortChecksCanBe',
      desc: '',
      args: [],
    );
  }

  /// `Keep the router updated and ask the network owner to review it.`
  String get keepTheRouterUpdatedAnd {
    return Intl.message(
      'Keep the router updated and ask the network owner to review it.',
      name: 'keepTheRouterUpdatedAnd',
      desc: '',
      args: [],
    );
  }

  /// `The urgent threat and unexpected sign-in link are warning signs. A fake page could try to collect your password.`
  String get theUrgentThreatAndUnexpected {
    return Intl.message(
      'The urgent threat and unexpected sign-in link are warning signs. A fake page could try to collect your password.',
      name: 'theUrgentThreatAndUnexpected',
      desc: '',
      args: [],
    );
  }

  /// `Do not open the link. Check your account in the official app.`
  String get doNotOpenTheLink2 {
    return Intl.message(
      'Do not open the link. Check your account in the official app.',
      name: 'doNotOpenTheLink2',
      desc: '',
      args: [],
    );
  }

  /// `Your assignment feedback is ready. Open the school portal app you normally use to view it.`
  String get yourAssignmentFeedbackIsReady {
    return Intl.message(
      'Your assignment feedback is ready. Open the school portal app you normally use to view it.',
      name: 'yourAssignmentFeedbackIsReady',
      desc: '',
      args: [],
    );
  }

  /// `This notice does not demand payment or private codes, and it directs you to an app you already use instead of an unknown link.`
  String get thisNoticeDoesNotDemand {
    return Intl.message(
      'This notice does not demand payment or private codes, and it directs you to an app you already use instead of an unknown link.',
      name: 'thisNoticeDoesNotDemand',
      desc: '',
      args: [],
    );
  }

  /// `Open the portal yourself and check that the notice appears there.`
  String get openThePortalYourselfAnd {
    return Intl.message(
      'Open the portal yourself and check that the notice appears there.',
      name: 'openThePortalYourselfAnd',
      desc: '',
      args: [],
    );
  }

  /// `A service is receiving an unusual burst of requests and is becoming difficult to reach.`
  String get aServiceIsReceivingAn {
    return Intl.message(
      'A service is receiving an unusual burst of requests and is becoming difficult to reach.',
      name: 'aServiceIsReceivingAn',
      desc: '',
      args: [],
    );
  }

  /// `A large traffic burst may make a service slow or unavailable. It is an availability issue; this alert alone does not mean data was stolen.`
  String get aLargeTrafficBurstMay {
    return Intl.message(
      'A large traffic burst may make a service slow or unavailable. It is an availability issue; this alert alone does not mean data was stolen.',
      name: 'aLargeTrafficBurstMay',
      desc: '',
      args: [],
    );
  }

  /// `Tell the service owner and avoid repeatedly refreshing the page.`
  String get tellTheServiceOwnerAnd {
    return Intl.message(
      'Tell the service owner and avoid repeatedly refreshing the page.',
      name: 'tellTheServiceOwnerAnd',
      desc: '',
      args: [],
    );
  }

  /// `There were repeated failed sign-in attempts that you did not make.`
  String get thereWereRepeatedFailedSignin {
    return Intl.message(
      'There were repeated failed sign-in attempts that you did not make.',
      name: 'thereWereRepeatedFailedSignin',
      desc: '',
      args: [],
    );
  }

  /// `Repeated failed attempts may be someone trying to guess a password. It does not confirm they signed in, but it is worth protecting the account.`
  String get repeatedFailedAttemptsMayBe {
    return Intl.message(
      'Repeated failed attempts may be someone trying to guess a password. It does not confirm they signed in, but it is worth protecting the account.',
      name: 'repeatedFailedAttemptsMayBe',
      desc: '',
      args: [],
    );
  }

  /// `Use a unique password, enable MFA, and review recent sign-ins.`
  String get useAUniquePasswordEnable {
    return Intl.message(
      'Use a unique password, enable MFA, and review recent sign-ins.',
      name: 'useAUniquePasswordEnable',
      desc: '',
      args: [],
    );
  }

  /// `Analyze suspicious messages and links`
  String get analyzeSuspiciousMessagesAndLinks {
    return Intl.message(
      'Analyze suspicious messages and links',
      name: 'analyzeSuspiciousMessagesAndLinks',
      desc: '',
      args: [],
    );
  }

  /// `RESULT`
  String get result {
    return Intl.message('RESULT', name: 'result', desc: '', args: []);
  }

  /// `SUSPICIOUS MESSAGE ANALYSIS`
  String get suspiciousMessageAnalysis {
    return Intl.message(
      'SUSPICIOUS MESSAGE ANALYSIS',
      name: 'suspiciousMessageAnalysis',
      desc: '',
      args: [],
    );
  }

  /// `MESSAGE CONTENT`
  String get messageContent2 {
    return Intl.message(
      'MESSAGE CONTENT',
      name: 'messageContent2',
      desc: '',
      args: [],
    );
  }

  /// `ASSESSMENT RESULT`
  String get assessmentResult {
    return Intl.message(
      'ASSESSMENT RESULT',
      name: 'assessmentResult',
      desc: '',
      args: [],
    );
  }

  /// `SCAN ENGINE`
  String get scanEngine2 {
    return Intl.message('SCAN ENGINE', name: 'scanEngine2', desc: '', args: []);
  }

  /// `{unlocked} of {total} badges unlocked`
  String badgesUnlocked(Object unlocked, Object total) {
    return Intl.message(
      '$unlocked of $total badges unlocked',
      name: 'badgesUnlocked',
      desc: '',
      args: [unlocked, total],
    );
  }

  /// `{minutes}m left`
  String minutesLeft(Object minutes) {
    return Intl.message(
      '${minutes}m left',
      name: 'minutesLeft',
      desc: '',
      args: [minutes],
    );
  }

  /// `{hours}h {minutes}m left`
  String hoursMinutesLeft(Object hours, Object minutes) {
    return Intl.message(
      '${hours}h ${minutes}m left',
      name: 'hoursMinutesLeft',
      desc: '',
      args: [hours, minutes],
    );
  }

  /// `Both tasks done · +500 XP earned`
  String get bothTasksDoneXpEarned {
    return Intl.message(
      'Both tasks done · +500 XP earned',
      name: 'bothTasksDoneXpEarned',
      desc: '',
      args: [],
    );
  }

  /// `Both tasks done · bonus ready to claim`
  String get bothTasksDoneBonusReady {
    return Intl.message(
      'Both tasks done · bonus ready to claim',
      name: 'bothTasksDoneBonusReady',
      desc: '',
      args: [],
    );
  }

  /// `{completed} / 2 Completed · Finish both for +500 XP`
  String completedTasksFinishBoth(Object completed) {
    return Intl.message(
      '$completed / 2 Completed · Finish both for +500 XP',
      name: 'completedTasksFinishBoth',
      desc: '',
      args: [completed],
    );
  }

  /// `Could not load daily progress: {error}`
  String couldNotLoadDailyProgress(Object error) {
    return Intl.message(
      'Could not load daily progress: $error',
      name: 'couldNotLoadDailyProgress',
      desc: '',
      args: [error],
    );
  }

  /// `CURRENT`
  String get rankStatusCurrent {
    return Intl.message(
      'CURRENT',
      name: 'rankStatusCurrent',
      desc: '',
      args: [],
    );
  }

  /// `COMPLETED`
  String get rankStatusCompleted {
    return Intl.message(
      'COMPLETED',
      name: 'rankStatusCompleted',
      desc: '',
      args: [],
    );
  }

  /// `LOCKED`
  String get rankStatusLocked {
    return Intl.message('LOCKED', name: 'rankStatusLocked', desc: '', args: []);
  }

  /// `Unable to load analytics: {error}`
  String unableToLoadAnalytics(Object error) {
    return Intl.message(
      'Unable to load analytics: $error',
      name: 'unableToLoadAnalytics',
      desc: '',
      args: [error],
    );
  }

  /// `Unable to load swipe game analytics: {error}`
  String unableToLoadSwipeAnalytics(Object error) {
    return Intl.message(
      'Unable to load swipe game analytics: $error',
      name: 'unableToLoadSwipeAnalytics',
      desc: '',
      args: [error],
    );
  }

  /// `Unable to refresh analytics: {error}`
  String unableToRefreshAnalytics(Object error) {
    return Intl.message(
      'Unable to refresh analytics: $error',
      name: 'unableToRefreshAnalytics',
      desc: '',
      args: [error],
    );
  }

  /// `Live overview of {count} recorded alerts and your skills.`
  String liveAnalyticsOverview(Object count) {
    return Intl.message(
      'Live overview of $count recorded alerts and your skills.',
      name: 'liveAnalyticsOverview',
      desc: '',
      args: [count],
    );
  }

  /// `{count} total`
  String totalAlerts(Object count) {
    return Intl.message(
      '$count total',
      name: 'totalAlerts',
      desc: '',
      args: [count],
    );
  }

  /// `Tier {tier}`
  String tierLabel(Object tier) {
    return Intl.message(
      'Tier $tier',
      name: 'tierLabel',
      desc: '',
      args: [tier],
    );
  }

  /// `Blocked`
  String get blocked {
    return Intl.message('Blocked', name: 'blocked', desc: '', args: []);
  }

  /// `Unblocked`
  String get unblocked {
    return Intl.message('Unblocked', name: 'unblocked', desc: '', args: []);
  }

  /// `Correct!`
  String get correct {
    return Intl.message('Correct!', name: 'correct', desc: '', args: []);
  }

  /// `Incorrect`
  String get incorrect {
    return Intl.message('Incorrect', name: 'incorrect', desc: '', args: []);
  }

  /// `{correct} of {total} swipes`
  String swipeCount(Object correct, Object total) {
    return Intl.message(
      '$correct of $total swipes',
      name: 'swipeCount',
      desc: '',
      args: [correct, total],
    );
  }

  /// `{share}% of answers`
  String shareOfAnswers(Object share) {
    return Intl.message(
      '$share% of answers',
      name: 'shareOfAnswers',
      desc: '',
      args: [share],
    );
  }

  /// `{count} total events`
  String totalEvents(Object count) {
    return Intl.message(
      '$count total events',
      name: 'totalEvents',
      desc: '',
      args: [count],
    );
  }

  /// `Peak: {count}`
  String peakCount(Object count) {
    return Intl.message(
      'Peak: $count',
      name: 'peakCount',
      desc: '',
      args: [count],
    );
  }

  /// `Other`
  String get other {
    return Intl.message('Other', name: 'other', desc: '', args: []);
  }

  /// `Others`
  String get others {
    return Intl.message('Others', name: 'others', desc: '', args: []);
  }

  /// `Jan`
  String get januaryShort {
    return Intl.message('Jan', name: 'januaryShort', desc: '', args: []);
  }

  /// `Feb`
  String get februaryShort {
    return Intl.message('Feb', name: 'februaryShort', desc: '', args: []);
  }

  /// `Mar`
  String get marchShort {
    return Intl.message('Mar', name: 'marchShort', desc: '', args: []);
  }

  /// `Apr`
  String get aprilShort {
    return Intl.message('Apr', name: 'aprilShort', desc: '', args: []);
  }

  /// `May`
  String get mayShort {
    return Intl.message('May', name: 'mayShort', desc: '', args: []);
  }

  /// `Jun`
  String get juneShort {
    return Intl.message('Jun', name: 'juneShort', desc: '', args: []);
  }

  /// `Jul`
  String get julyShort {
    return Intl.message('Jul', name: 'julyShort', desc: '', args: []);
  }

  /// `Aug`
  String get augustShort {
    return Intl.message('Aug', name: 'augustShort', desc: '', args: []);
  }

  /// `Sep`
  String get septemberShort {
    return Intl.message('Sep', name: 'septemberShort', desc: '', args: []);
  }

  /// `Oct`
  String get octoberShort {
    return Intl.message('Oct', name: 'octoberShort', desc: '', args: []);
  }

  /// `Nov`
  String get novemberShort {
    return Intl.message('Nov', name: 'novemberShort', desc: '', args: []);
  }

  /// `Dec`
  String get decemberShort {
    return Intl.message('Dec', name: 'decemberShort', desc: '', args: []);
  }

  /// `Mon`
  String get mondayShort {
    return Intl.message('Mon', name: 'mondayShort', desc: '', args: []);
  }

  /// `Wed`
  String get wednesdayShort {
    return Intl.message('Wed', name: 'wednesdayShort', desc: '', args: []);
  }

  /// `Fri`
  String get fridayShort {
    return Intl.message('Fri', name: 'fridayShort', desc: '', args: []);
  }

  /// `Sun`
  String get sundayShort {
    return Intl.message('Sun', name: 'sundayShort', desc: '', args: []);
  }

  /// `{month} {day}: {count}`
  String activityOnDate(Object month, Object day, Object count) {
    return Intl.message(
      '$month $day: $count',
      name: 'activityOnDate',
      desc: '',
      args: [month, day, count],
    );
  }

  /// `{month} {day}, {year}`
  String peakOnDate(Object month, Object day, Object year) {
    return Intl.message(
      '$month $day, $year',
      name: 'peakOnDate',
      desc: '',
      args: [month, day, year],
    );
  }

  /// `Device & Port Scanning`
  String get devicePortScanningCategory {
    return Intl.message(
      'Device & Port Scanning',
      name: 'devicePortScanningCategory',
      desc: '',
      args: [],
    );
  }

  /// `Phishing Links & Text Scams`
  String get phishingLinksTextScamsCategory {
    return Intl.message(
      'Phishing Links & Text Scams',
      name: 'phishingLinksTextScamsCategory',
      desc: '',
      args: [],
    );
  }

  /// `DoS & Password Guessing Attacks`
  String get dosPasswordAttacksCategory {
    return Intl.message(
      'DoS & Password Guessing Attacks',
      name: 'dosPasswordAttacksCategory',
      desc: '',
      args: [],
    );
  }

  /// `Availability`
  String get availability {
    return Intl.message(
      'Availability',
      name: 'availability',
      desc: '',
      args: [],
    );
  }

  /// `Confidentiality`
  String get confidentiality {
    return Intl.message(
      'Confidentiality',
      name: 'confidentiality',
      desc: '',
      args: [],
    );
  }

  /// `Integrity`
  String get integrity {
    return Intl.message('Integrity', name: 'integrity', desc: '', args: []);
  }

  /// `Never install apps at a stranger's request. Ask a trusted adult or device administrator instead.`
  String get neverInstallAppsAtStrangersRequest {
    return Intl.message(
      'Never install apps at a stranger\'s request. Ask a trusted adult or device administrator instead.',
      name: 'neverInstallAppsAtStrangersRequest',
      desc: '',
      args: [],
    );
  }

  /// `Check the offer inside Shopee's official app.`
  String get checkShopeeOfficialAppOffer {
    return Intl.message(
      'Check the offer inside Shopee\'s official app.',
      name: 'checkShopeeOfficialAppOffer',
      desc: '',
      args: [],
    );
  }

  /// `Use the tracking details in DHL's official app.`
  String get useDhlOfficialAppTracking {
    return Intl.message(
      'Use the tracking details in DHL\'s official app.',
      name: 'useDhlOfficialAppTracking',
      desc: '',
      args: [],
    );
  }

  /// `Use your bank's official app or the number on your card to check unexpected payment alerts.`
  String get useBankOfficialAppOrCardNumber {
    return Intl.message(
      'Use your bank\'s official app or the number on your card to check unexpected payment alerts.',
      name: 'useBankOfficialAppOrCardNumber',
      desc: '',
      args: [],
    );
  }

  /// `Follow the provider's status updates and wait.`
  String get followProviderStatusUpdatesAndWait {
    return Intl.message(
      'Follow the provider\'s status updates and wait.',
      name: 'followProviderStatusUpdatesAndWait',
      desc: '',
      args: [],
    );
  }

  /// `Wait for the school's update before trying again.`
  String get waitForSchoolUpdateBeforeRetry {
    return Intl.message(
      'Wait for the school\'s update before trying again.',
      name: 'waitForSchoolUpdateBeforeRetry',
      desc: '',
      args: [],
    );
  }

  /// `Repeatedly refreshing can add traffic. Wait for the service owner's update.`
  String get repeatedRefreshingAddsTraffic {
    return Intl.message(
      'Repeatedly refreshing can add traffic. Wait for the service owner\'s update.',
      name: 'repeatedRefreshingAddsTraffic',
      desc: '',
      args: [],
    );
  }

  /// `Campus IT · Scheduled maintenance`
  String get campusItScheduledMaintenance {
    return Intl.message(
      'Campus IT · Scheduled maintenance',
      name: 'campusItScheduledMaintenance',
      desc: '',
      args: [],
    );
  }

  /// `Unknown device · Network activity`
  String get unknownDeviceNetworkActivity {
    return Intl.message(
      'Unknown device · Network activity',
      name: 'unknownDeviceNetworkActivity',
      desc: '',
      args: [],
    );
  }

  /// `Cloud Storage · Unexpected message`
  String get cloudStorageUnexpectedMessage {
    return Intl.message(
      'Cloud Storage · Unexpected message',
      name: 'cloudStorageUnexpectedMessage',
      desc: '',
      args: [],
    );
  }

  /// `School portal · Expected notice`
  String get schoolPortalExpectedNotice {
    return Intl.message(
      'School portal · Expected notice',
      name: 'schoolPortalExpectedNotice',
      desc: '',
      args: [],
    );
  }

  /// `Network monitor · Service disruption`
  String get networkMonitorServiceDisruption {
    return Intl.message(
      'Network monitor · Service disruption',
      name: 'networkMonitorServiceDisruption',
      desc: '',
      args: [],
    );
  }

  /// `Account security · Sign-in alert`
  String get accountSecuritySigninAlert {
    return Intl.message(
      'Account security · Sign-in alert',
      name: 'accountSecuritySigninAlert',
      desc: '',
      args: [],
    );
  }

  /// `“Your files will be deleted today. Sign in here immediately to keep them.”`
  String get cloudFilesDeletedMessage {
    return Intl.message(
      '“Your files will be deleted today. Sign in here immediately to keep them.”',
      name: 'cloudFilesDeletedMessage',
      desc: '',
      args: [],
    );
  }

  /// `The app logged an unusual network pattern that may need a quick check. It is a clue to inspect, not automatic proof of an attack—stay alert and verify what happened.`
  String get appUnusualNetworkPattern {
    return Intl.message(
      'The app logged an unusual network pattern that may need a quick check. It is a clue to inspect, not automatic proof of an attack—stay alert and verify what happened.',
      name: 'appUnusualNetworkPattern',
      desc: '',
      args: [],
    );
  }

  /// `You won a RM500 gift card! Claim your prize in 10 minutes: [link]`
  String get rm500GiftCardPrize {
    return Intl.message(
      'You won a RM500 gift card! Claim your prize in 10 minutes: [link]',
      name: 'rm500GiftCardPrize',
      desc: '',
      args: [],
    );
  }

  /// `I'm picking you up at the usual gate after practice. Call me if plans change.`
  String get mumPickupMessage {
    return Intl.message(
      'I\'m picking you up at the usual gate after practice. Call me if plans change.',
      name: 'mumPickupMessage',
      desc: '',
      args: [],
    );
  }

  /// `Parcel delivery failed due to RM1.50 address fee. Pay here before 6 PM or item returns: [link]`
  String get parcelDeliveryFeeMessage {
    return Intl.message(
      'Parcel delivery failed due to RM1.50 address fee. Pay here before 6 PM or item returns: [link]',
      name: 'parcelDeliveryFeeMessage',
      desc: '',
      args: [],
    );
  }

  /// `Congrats! You are selected for a free gaming console. Log in with your account here: [link]`
  String get gamingConsolePrizeMessage {
    return Intl.message(
      'Congrats! You are selected for a free gaming console. Log in with your account here: [link]',
      name: 'gamingConsolePrizeMessage',
      desc: '',
      args: [],
    );
  }

  /// `Dear Customer,\n\nYour online banking access will be suspended today due to unusual login activity. Open the attached HTML form and enter your password to keep your account active.\n\nRegards,\nAccount Security Team`
  String get bankSuspensionMessage {
    return Intl.message(
      'Dear Customer,\n\nYour online banking access will be suspended today due to unusual login activity. Open the attached HTML form and enter your password to keep your account active.\n\nRegards,\nAccount Security Team',
      name: 'bankSuspensionMessage',
      desc: '',
      args: [],
    );
  }

  /// `Hey Gamer,\n\nCongrats! You were randomly picked for 5,000 free game credits. Reply to this email with your username and password within 2 hours so we can top up your account.\n\nCheers,\nPlayer Rewards Team`
  String get gameCreditsMessage {
    return Intl.message(
      'Hey Gamer,\n\nCongrats! You were randomly picked for 5,000 free game credits. Reply to this email with your username and password within 2 hours so we can top up your account.\n\nCheers,\nPlayer Rewards Team',
      name: 'gameCreditsMessage',
      desc: '',
      args: [],
    );
  }

  /// `Hi,\n\nJust a quick reminder that your borrowed book is due next Wednesday. You can renew it at the main library counter before the due date.\n\nBest regards,\nCampus Library Desk`
  String get libraryReminderMessage {
    return Intl.message(
      'Hi,\n\nJust a quick reminder that your borrowed book is due next Wednesday. You can renew it at the main library counter before the due date.\n\nBest regards,\nCampus Library Desk',
      name: 'libraryReminderMessage',
      desc: '',
      args: [],
    );
  }

  /// `Hi everyone,\n\nThe science exhibition starts this Friday at 9:00 AM in the main hall. Please bring your printed poster by 8:30 AM to set up your booth.\n\nSee you there,\nMs. Lee`
  String get scienceExhibitionMessage {
    return Intl.message(
      'Hi everyone,\n\nThe science exhibition starts this Friday at 9:00 AM in the main hall. Please bring your printed poster by 8:30 AM to set up your booth.\n\nSee you there,\nMs. Lee',
      name: 'scienceExhibitionMessage',
      desc: '',
      args: [],
    );
  }

  /// `Warning,\n\nYour cloud storage is 100% full. Log in using the attached verification link within 1 hour or all your synced photos and files will be permanently deleted.\n\nThanks,\nCloud Storage Support`
  String get cloudStorageWarningMessage {
    return Intl.message(
      'Warning,\n\nYour cloud storage is 100% full. Log in using the attached verification link within 1 hour or all your synced photos and files will be permanently deleted.\n\nThanks,\nCloud Storage Support',
      name: 'cloudStorageWarningMessage',
      desc: '',
      args: [],
    );
  }

  /// `Hello Student,\n\nYou qualify for a RM1,500 youth education grant! To claim your funds, reply with a clear photo of your IC and your bank card number today.\n\nSincerely,\nStudent Grant Committee`
  String get studentGrantMessage {
    return Intl.message(
      'Hello Student,\n\nYou qualify for a RM1,500 youth education grant! To claim your funds, reply with a clear photo of your IC and your bank card number today.\n\nSincerely,\nStudent Grant Committee',
      name: 'studentGrantMessage',
      desc: '',
      args: [],
    );
  }

  /// `Hi,\n\nYour monthly streaming payment failed and your plan is on hold. Update your credit card details here to avoid a late penalty fee: [link]\n\nSupport Team,\nStreamFlix Billing`
  String get streamingPaymentMessage {
    return Intl.message(
      'Hi,\n\nYour monthly streaming payment failed and your plan is on hold. Update your credit card details here to avoid a late penalty fee: [link]\n\nSupport Team,\nStreamFlix Billing',
      name: 'streamingPaymentMessage',
      desc: '',
      args: [],
    );
  }

  /// `Hey,\n\nI finished my part of the presentation slides for tomorrow. Let me know if the font size looks okay when you review it later.\n\nYour friend,\nThomas`
  String get presentationSlidesMessage {
    return Intl.message(
      'Hey,\n\nI finished my part of the presentation slides for tomorrow. Let me know if the font size looks okay when you review it later.\n\nYour friend,\nThomas',
      name: 'presentationSlidesMessage',
      desc: '',
      args: [],
    );
  }

  /// `Hi there,\n\nThanks for registering for Saturday's Youth Tech Workshop. Show your student ID at the registration desk when you arrive at 10:00 AM.\n\nWarm regards,\nYouth TechFest Organizers`
  String get workshopConfirmationMessage {
    return Intl.message(
      'Hi there,\n\nThanks for registering for Saturday\'s Youth Tech Workshop. Show your student ID at the registration desk when you arrive at 10:00 AM.\n\nWarm regards,\nYouth TechFest Organizers',
      name: 'workshopConfirmationMessage',
      desc: '',
      args: [],
    );
  }

  /// `Urgent Notice,\n\nAll students must download and run the attached Password_Reset_Tool.exe file before midnight to keep campus Wi-Fi access.\n\nIT Department,\nCampus Helpdesk`
  String get passwordResetToolMessage {
    return Intl.message(
      'Urgent Notice,\n\nAll students must download and run the attached Password_Reset_Tool.exe file before midnight to keep campus Wi-Fi access.\n\nIT Department,\nCampus Helpdesk',
      name: 'passwordResetToolMessage',
      desc: '',
      args: [],
    );
  }

  /// `You are today's lucky visitor. Enter your home address to claim a new tablet.`
  String get tabletPrizeMessage {
    return Intl.message(
      'You are today\'s lucky visitor. Enter your home address to claim a new tablet.',
      name: 'tabletPrizeMessage',
      desc: '',
      args: [],
    );
  }

  /// `Sponsored: Free coding workshop for students. See the schedule on your school's learning portal.`
  String get codingWorkshopMessage {
    return Intl.message(
      'Sponsored: Free coding workshop for students. See the schedule on your school\'s learning portal.',
      name: 'codingWorkshopMessage',
      desc: '',
      args: [],
    );
  }

  /// `Sponsored: Save 20% on notebooks in the official school supplies store. Offer ends Sunday.`
  String get notebookSaleMessage {
    return Intl.message(
      'Sponsored: Save 20% on notebooks in the official school supplies store. Offer ends Sunday.',
      name: 'notebookSaleMessage',
      desc: '',
      args: [],
    );
  }

  /// `This is a normal sale notice from a recognizable store. If unsure, open the store's official site yourself.`
  String get normalSaleExplanation {
    return Intl.message(
      'This is a normal sale notice from a recognizable store. If unsure, open the store\'s official site yourself.',
      name: 'normalSaleExplanation',
      desc: '',
      args: [],
    );
  }

  /// `Critical Browser Update Required! Download Update_Patch.exe now or your browser will stop working.`
  String get browserUpdateMessage {
    return Intl.message(
      'Critical Browser Update Required! Download Update_Patch.exe now or your browser will stop working.',
      name: 'browserUpdateMessage',
      desc: '',
      args: [],
    );
  }

  /// `Your game is complete, but daily task progress could not be saved: {error}`
  String dailyProgressSaveFailed(Object error) {
    return Intl.message(
      'Your game is complete, but daily task progress could not be saved: $error',
      name: 'dailyProgressSaveFailed',
      desc: '',
      args: [error],
    );
  }

  /// `From: {sender}`
  String emailFrom(Object sender) {
    return Intl.message(
      'From: $sender',
      name: 'emailFrom',
      desc: '',
      args: [sender],
    );
  }

  /// `Reply`
  String get reply {
    return Intl.message('Reply', name: 'reply', desc: '', args: []);
  }

  /// `Forward`
  String get forward {
    return Intl.message('Forward', name: 'forward', desc: '', args: []);
  }

  /// `Could not save your answer or XP: {error}`
  String answerSaveFailed(Object error) {
    return Intl.message(
      'Could not save your answer or XP: $error',
      name: 'answerSaveFailed',
      desc: '',
      args: [error],
    );
  }

  /// `Saving…`
  String get savingAnswer {
    return Intl.message('Saving…', name: 'savingAnswer', desc: '', args: []);
  }

  /// `Replay today's set`
  String get replayTodaysSet {
    return Intl.message(
      'Replay today\'s set',
      name: 'replayTodaysSet',
      desc: '',
      args: [],
    );
  }

  /// `Well done! You completed today's {count} scenarios.`
  String gameCompleteSummary(Object count) {
    return Intl.message(
      'Well done! You completed today\'s $count scenarios.',
      name: 'gameCompleteSummary',
      desc: '',
      args: [count],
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
