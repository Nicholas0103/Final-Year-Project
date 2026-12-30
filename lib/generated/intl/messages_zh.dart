// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a zh locale. All the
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
  String get localeName => 'zh';

  static String m0(month, day, count) => "${month}${day}日：${count}";

  static String m1(error) => "无法保存你的答案或 XP：${error}";

  static String m2(unlocked, total) => "已解锁 ${unlocked} / ${total} 枚徽章";

  static String m3(current, total) => "第 ${current} / ${total} 张卡片";

  static String m4(error) => "无法保存你的答案或 XP，请重试。(${error})";

  static String m5(error) => "无法加载今天的挑战：${error}";

  static String m6(error) => "无法保存挑战进度，请重试。(${error})";

  static String m7(error) => "无法保存复习徽章进度，请重试。(${error})";

  static String m8(completed) => "已完成 ${completed} / 2 · 完成两项即可获得 +500 XP";

  static String m9(correct, total) => "你一共答对了 ${correct} / ${total} 题。";

  static String m10(error) => "无法加载每日进度：${error}";

  static String m11(error) => "游戏已完成，但无法保存每日任务进度：${error}";

  static String m12(sender) => "发件人：${sender}";

  static String m13(level) => "等级 ${level} · 上限 100%";

  static String m14(level) => "等级 ${level} / 100";

  static String m15(level, percentage) =>
      "等级 ${level} = ${percentage}%（上限：100%）";

  static String m16(count) => "做得好！你已完成今天的 ${count} 个场景。";

  static String m17(hours, minutes) => "剩余 ${hours} 小时 ${minutes} 分钟";

  static String m18(learned, total) => "已学 ${learned} / ${total} 节";

  static String m19(count) => "实时概览：共 ${count} 条已记录警报及你的技能。";

  static String m20(maxLength) => "信息长度不能超过 ${maxLength} 个字符。";

  static String m21(minutes) => "剩余 ${minutes} 分钟";

  static String m22(count) => "，${count} 题部分正确";

  static String m23(count) => "峰值：${count}";

  static String m24(month, day, year) => "${year}年${month}${day}日";

  static String m25(current, total) => "第 ${current} / ${total} 题";

  static String m26(current, total) => "${current} / ${total}";

  static String m27(share) => "占回答的 ${share}%";

  static String m28(correct, partial, total) =>
      "答对 ${correct}${partial} / ${total} 题";

  static String m29(correct, total) => "答对 ${correct} / ${total} 题";

  static String m30(correct, total) => "${correct} / ${total} 次滑动";

  static String m31(tier) => "等级 ${tier}";

  static String m32(count) => "共 ${count} 条";

  static String m33(count) => "共 ${count} 个事件";

  static String m34(action) => "试试这样做：${action}";

  static String m35(error) => "无法加载分析：${error}";

  static String m36(error) => "无法加载滑动游戏分析：${error}";

  static String m37(error) => "无法刷新分析：${error}";

  static String m38(points) => "获得 ${points} XP";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "aBankShouldNeverAsk": MessageLookupByLibrary.simpleMessage(
      "银行绝不会要求你在信息中发送一次性验证码",
    ),
    "aBankShouldNeverAsk2": MessageLookupByLibrary.simpleMessage(
      "银行绝不会通过信息索要你的 PIN 码，请使用官方应用或官方号码联系银行。",
    ),
    "aBurstOfConnectionAttempts": MessageLookupByLibrary.simpleMessage(
      "网络日志中出现突发的连接尝试",
    ),
    "aCallerAsksYouTo": MessageLookupByLibrary.simpleMessage(
      "来电者要求你念出一次性登录验证码。",
    ),
    "aClassmateSharedAFile": MessageLookupByLibrary.simpleMessage(
      "一位同学分享了文件，请立即在此登录查看。",
    ),
    "aDataBreachAlertWarning": MessageLookupByLibrary.simpleMessage(
      "收到数据泄露警报，提示你的邮箱已暴露",
    ),
    "aDenialofserviceAlertIsAbout": MessageLookupByLibrary.simpleMessage(
      "拒绝服务警报关乎服务可用性，仅凭它本身并不能证明发生了数据窃取。",
    ),
    "aDenialofserviceDosAttackOverwhelms": MessageLookupByLibrary.simpleMessage(
      "拒绝服务（DoS）攻击会用虚假流量淹没设备或在线服务，使其变慢或对真实用户不可用。",
    ),
    "aDeviceScanMapsWhich": MessageLookupByLibrary.simpleMessage(
      "设备扫描只会摸清网络中哪些设备在线，不会获取里面的私密文件。",
    ),
    "aDeviceTriedSeveralUnused": MessageLookupByLibrary.simpleMessage(
      "某设备尝试访问多个未使用的端口，防火墙已记录。",
    ),
    "aDosAttackFloodsA": MessageLookupByLibrary.simpleMessage(
      "DoS 攻击会用虚假流量淹没设备或服务器，直到它变慢或对正常用户崩溃。",
    ),
    "aFakeAppDownloadTricks": MessageLookupByLibrary.simpleMessage(
      "虚假应用下载会诱导你安装未经验证的安装文件（常见为聊天中发送的 APK），其中暗藏间谍软件。",
    ),
    "aFamiliarNameCanBe": MessageLookupByLibrary.simpleMessage(
      "熟悉的名字可能会被冒用，收到意外文件时请向发送者本人确认。",
    ),
    "aFamiliarVoiceCanBe": MessageLookupByLibrary.simpleMessage(
      "熟悉的声音可以被克隆，仅凭声音不能证明身份",
    ),
    "aForwardedScreenshotClaimsEvery": MessageLookupByLibrary.simpleMessage(
      "转发的截图声称每位马来西亚公民今天都能领取 RM1,000，",
    ),
    "aFreecurrencyOfferAskingYou": MessageLookupByLibrary.simpleMessage(
      "要求安装未知文件的免费游戏币优惠可能会危及你的设备或账号，请使用官方应用商店。",
    ),
    "aFriendMessagesYouOn": MessageLookupByLibrary.simpleMessage(
      "朋友在 Instagram 上给你发消息急借钱，你该如何核实？",
    ),
    "aFriendSuddenlyAsksFor": MessageLookupByLibrary.simpleMessage(
      "朋友突然通过信息要钱或索要验证码",
    ),
    "aHarmlessGlitchInThe": MessageLookupByLibrary.simpleMessage("派送系统中无害的小故障"),
    "aKeywordMatchAloneDoes": MessageLookupByLibrary.simpleMessage(
      "仅凭关键词匹配并不能证明某条信息一定是诈骗。",
    ),
    "aLargeTrafficBurstMay": MessageLookupByLibrary.simpleMessage(
      "大规模突发流量可能导致服务变慢或不可用，这属于可用性问题，仅凭此警报并不意味着数据已被窃取。",
    ),
    "aLoginCodeArrivesBut": MessageLookupByLibrary.simpleMessage(
      "收到了登录验证码，但你并没有尝试登录。",
    ),
    "aLongUniquePasswordTakes": MessageLookupByLibrary.simpleMessage(
      "长且唯一的密码极难破解，而多因素身份验证即便在密码泄露时也能阻止登录。",
    ),
    "aNewDeviceAppearsIn": MessageLookupByLibrary.simpleMessage(
      "已连接设备列表中出现了一台新设备。",
    ),
    "aNormalCourierFuelSurcharge": MessageLookupByLibrary.simpleMessage(
      "正常的快递燃油附加费",
    ),
    "aOnetimeCodeCanLet": MessageLookupByLibrary.simpleMessage(
      "一次性验证码可能让他人冒充你登录，切勿念给来电者。",
    ),
    "aPageAskingForDetails": MessageLookupByLibrary.simpleMessage(
      "索要正规服务绝不会要求填写的信息的页面",
    ),
    "aPasswordguessingAttackUsesAutomated":
        MessageLookupByLibrary.simpleMessage(
          "密码猜测攻击使用自动化工具尝试成千上万个密码，直到猜中并打开你的账号。",
        ),
    "aPhishingLinkLeadsTo": MessageLookupByLibrary.simpleMessage(
      "钓鱼链接会将你导向冒充可信公司的虚假网站，试图诱导你登录或输入隐私信息。",
    ),
    "aPortScanChecksOpen": MessageLookupByLibrary.simpleMessage(
      "端口扫描用于检查开放的网络服务，仅凭该警报并不能证明设备已被访问。",
    ),
    "aPortScanChecksWhich": MessageLookupByLibrary.simpleMessage(
      "端口扫描会检查哪些服务正在监听，以便攻击者后续寻找已知漏洞加以利用。",
    ),
    "aPracticeAnswerIsNot": MessageLookupByLibrary.simpleMessage(
      "练习答案不代表绝对结论，请通过其他可信渠道核实。",
    ),
    "aPublicSiteIsSlow": MessageLookupByLibrary.simpleMessage(
      "某公开网站在服务商排查事故期间访问缓慢。",
    ),
    "aQrCodeAsksYou": MessageLookupByLibrary.simpleMessage(
      "仅仅为了看菜单或传单就要求登录的二维码",
    ),
    "aQrCodeScamHides": MessageLookupByLibrary.simpleMessage(
      "二维码诈骗将钓鱼链接或虚假收款链接藏在二维码贴纸、海报或图片中，让你无法提前看到网址。",
    ),
    "aQrStickerPastedUnevenly": MessageLookupByLibrary.simpleMessage(
      "贴在原有标识上且歪斜不平整的二维码贴纸",
    ),
    "aQuickReplyToMark": MessageLookupByLibrary.simpleMessage(
      "用于标记你的号码处于活跃状态的快速回复",
    ),
    "aQuizQuestionMustHave": MessageLookupByLibrary.simpleMessage(
      "测验题必须具备有效的正确答案。",
    ),
    "aRansomNoteFileAppears": MessageLookupByLibrary.simpleMessage(
      "桌面或文件夹中出现勒索提示文件",
    ),
    "aReportShowsOneDevice": MessageLookupByLibrary.simpleMessage(
      "报告显示有一台设备正在探测多个网络端口。",
    ),
    "aRoutineMessageInA": MessageLookupByLibrary.simpleMessage("已知渠道中的常规信息"),
    "aScanIsAnEarly": MessageLookupByLibrary.simpleMessage(
      "扫描属于早期预警而非确认遭黑客入侵，因此查看警报并及时修补软件才是正确做法。",
    ),
    "aScanPingedNearbyLaptops": MessageLookupByLibrary.simpleMessage(
      "一次扫描对学生休息区附近的笔记本电脑发起了 ping。",
    ),
    "aServiceIsOpenOn": MessageLookupByLibrary.simpleMessage(
      "你的路由器上开放了一项服务，但你不认识它。",
    ),
    "aServiceIsReceivingAn": MessageLookupByLibrary.simpleMessage(
      "某项服务正收到异常密集的请求，变得难以访问。",
    ),
    "aServiceReceivesASudden": MessageLookupByLibrary.simpleMessage(
      "某项服务突然收到异常庞大的流量。",
    ),
    "aSharenowDemandIsNot": MessageLookupByLibrary.simpleMessage(
      "要求“立刻转发”并不能证明该说法属实",
    ),
    "aShortOnehourCountdownAnd": MessageLookupByLibrary.simpleMessage(
      "短短一小时的倒计时和丢失照片的威胁是为了让你慌乱，请直接在官方应用内查看真实存储空间状态。",
    ),
    "aSummaryOfAlertsFrom": MessageLookupByLibrary.simpleMessage(
      "同一重复攻击活动的警报摘要。",
    ),
    "aTextAsksForA": MessageLookupByLibrary.simpleMessage(
      "一条短信要求通过链接支付 RM1 小额费用来重新派送包裹，真正的陷阱是什么？",
    ),
    "aTextScamUsesSms": MessageLookupByLibrary.simpleMessage(
      "短信诈骗利用短信或聊天应用伪造快递通知、银行警报或中奖信息，催促你尽快行动。",
    ),
    "aThisWillDirectlyDamage": MessageLookupByLibrary.simpleMessage(
      "A. 这会直接损坏电脑的 GPU 硬件",
    ),
    "aToolChecksWhichDevices": MessageLookupByLibrary.simpleMessage(
      "工具会检查哪些设备在线",
    ),
    "aVoiceNoteThatSounds": MessageLookupByLibrary.simpleMessage(
      "一段听起来像你表亲的语音留言说他们被困住了，",
    ),
    "aWayToImpersonateYou": MessageLookupByLibrary.simpleMessage(
      "冒充你的身份去诈骗好友的途径",
    ),
    "aWebAdCannotReliably": MessageLookupByLibrary.simpleMessage(
      "网页广告无法以此方式可靠诊断你的设备，请关闭该广告并使用你信任的安全工具。",
    ),
    "aWebsiteIsSlowAnd": MessageLookupByLibrary.simpleMessage(
      "某网站访问缓慢，其状态页报告出现服务中断。",
    ),
    "accessToAnAccountThey": MessageLookupByLibrary.simpleMessage(
      "可被接管控制的账号权限",
    ),
    "accessToYourContactsPhotos": MessageLookupByLibrary.simpleMessage(
      "访问你的通讯录、照片和通知的权限",
    ),
    "accountImpersonation": MessageLookupByLibrary.simpleMessage("账号冒充"),
    "accountImpersonationHappensWhenScammer":
        MessageLookupByLibrary.simpleMessage(
          "当骗子复制朋友或创作者的资料，或盗用其真实账号来向你要钱或索要登录验证码时，就会发生账号冒充。",
        ),
    "accountLockoutsThatYouDid": MessageLookupByLibrary.simpleMessage(
      "并非由你触发的账号锁定",
    ),
    "accountSecuritySigninAlert": MessageLookupByLibrary.simpleMessage(
      "账户安全 · 登录提醒",
    ),
    "accountSettings": MessageLookupByLibrary.simpleMessage("账号设置"),
    "accuracy": MessageLookupByLibrary.simpleMessage("准确率"),
    "activityCalendar": MessageLookupByLibrary.simpleMessage("活动日历"),
    "activityOnDate": m0,
    "addOurFreeExtensionTo": MessageLookupByLibrary.simpleMessage(
      "添加我们的免费扩展程序以解锁所有电影，并读取和修改你访问的每个网站上的所有数据。",
    ),
    "aggregated": MessageLookupByLibrary.simpleMessage("已聚合"),
    "aiAssessmentTooltip": MessageLookupByLibrary.simpleMessage(
      "由 Google Gemini AI 实时评估。",
    ),
    "aiLangsungAtauMenganalisisMesej": MessageLookupByLibrary.simpleMessage(
      "AI 模型或分析真实信息。请勿输入 ",
    ),
    "aiPowered": MessageLookupByLibrary.simpleMessage("AI 驱动"),
    "aiResponseContainedAnInvalid": MessageLookupByLibrary.simpleMessage(
      "AI 响应包含无效列表。",
    ),
    "aiResponseDidNotContain": MessageLookupByLibrary.simpleMessage(
      "AI 响应中不包含 JSON。",
    ),
    "aiResponseHadAnInvalid": MessageLookupByLibrary.simpleMessage(
      "AI 响应中的风险等级无效。",
    ),
    "aiResponseOmittedRequiredGuidance": MessageLookupByLibrary.simpleMessage(
      "AI 响应缺少必要的指引。",
    ),
    "aiResponseWasNotA": MessageLookupByLibrary.simpleMessage(
      "AI 响应不是 JSON 对象。",
    ),
    "aiUnavailableFallbackNotice": MessageLookupByLibrary.simpleMessage(
      "AI 暂时无法响应（例如无网络连接或请求超时）。以下结果采用本地规则分析，可能会漏掉部分诈骗。",
    ),
    "alertArchivist": MessageLookupByLibrary.simpleMessage("警报档案员"),
    "alertNotifications": MessageLookupByLibrary.simpleMessage("警报通知"),
    "alertNotificationsAreTurnedOff": MessageLookupByLibrary.simpleMessage(
      "此设备上的警报通知已关闭。",
    ),
    "alertNotificationsAreTurnedOff2": MessageLookupByLibrary.simpleMessage(
      "警报通知已关闭。",
    ),
    "alertOutcomes": MessageLookupByLibrary.simpleMessage("警报处理结果"),
    "alertTheNetworkOrService": MessageLookupByLibrary.simpleMessage(
      "通知网络或服务管理员",
    ),
    "alertWatcher": MessageLookupByLibrary.simpleMessage("警报观察员"),
    "alerts": MessageLookupByLibrary.simpleMessage("条警报"),
    "alertsCaptured": MessageLookupByLibrary.simpleMessage("已捕获警报"),
    "alertsGroupedByTheDay": MessageLookupByLibrary.simpleMessage(
      "按记录日期分组的警报数量",
    ),
    "alertsOverTime": MessageLookupByLibrary.simpleMessage("警报趋势"),
    "allAlertFieldsHaveRecorded": MessageLookupByLibrary.simpleMessage(
      "所有警报字段均已记录数值。",
    ),
    "allQuietNewAlertsWill": MessageLookupByLibrary.simpleMessage(
      "目前一切平静。新警报将显示在这里。",
    ),
    "allRanks": MessageLookupByLibrary.simpleMessage("全部段位"),
    "allRanks2": MessageLookupByLibrary.simpleMessage("全部段位"),
    "allSavedPasswordsStoredOn": MessageLookupByLibrary.simpleMessage(
      "这些笔记本电脑中保存的所有密码。",
    ),
    "allTiers": MessageLookupByLibrary.simpleMessage("全部级别"),
    "alwaysCallOrVoiceverifyBefore": MessageLookupByLibrary.simpleMessage(
      "给朋友转账前务必打电话或通过语音核实身份",
    ),
    "anAlertRecordsSeveralService": MessageLookupByLibrary.simpleMessage(
      "警报记录到短时间内发生多次服务探测",
    ),
    "anAppIsActivelyListening": MessageLookupByLibrary.simpleMessage(
      "某个应用正在积极监听连接",
    ),
    "anExplanationOfTheDetected": MessageLookupByLibrary.simpleMessage(
      "对已检测威胁的说明。",
    ),
    "anOpenPortAcceptsIncoming": MessageLookupByLibrary.simpleMessage(
      "开放端口会接收特定应用或服务的传入流量，因此该应用需要保持更新。",
    ),
    "anUnfamiliarDeviceIsChecking": MessageLookupByLibrary.simpleMessage(
      "一台陌生设备正在检查你家用路由器的多个连接点。",
    ),
    "anUnusualNetworkEventWas": MessageLookupByLibrary.simpleMessage(
      "记录到一条异常网络事件。请保持警惕，查看发生了什么，并确保设备设置安全稳固。",
    ),
    "anUpfrontFeeIsRequested": MessageLookupByLibrary.simpleMessage(
      "通过非正规支付渠道要求预付费用",
    ),
    "anUrgentRequestForMoney": MessageLookupByLibrary.simpleMessage(
      "紧急索要钱款且劝阻你打电话",
    ),
    "analysisNotice": MessageLookupByLibrary.simpleMessage("分析提示"),
    "analyzeMessage": MessageLookupByLibrary.simpleMessage("分析信息"),
    "analyzeSuspiciousMessagesAndLinks": MessageLookupByLibrary.simpleMessage(
      "分析可疑信息与链接",
    ),
    "analyzing": MessageLookupByLibrary.simpleMessage("正在分析..."),
    "ancamanSegeraDanPautanYang": MessageLookupByLibrary.simpleMessage(
      "紧急威胁与陌生链接",
    ),
    "anggapDakwaanItuBelumDisahkan": MessageLookupByLibrary.simpleMessage(
      "请将该说法视为未经核实，而非直接认定为真或假。",
    ),
    "answer100QuickTests": MessageLookupByLibrary.simpleMessage(
      "完成 100 次快速测试。",
    ),
    "answer100SwipeSafetyScenarios": MessageLookupByLibrary.simpleMessage(
      "正确回答 100 个滑动安全场景。",
    ),
    "answer10QuickTests": MessageLookupByLibrary.simpleMessage("完成 10 次快速测试。"),
    "answer10SwipeSafetyScenarios": MessageLookupByLibrary.simpleMessage(
      "正确回答 10 个滑动安全场景。",
    ),
    "answer200SwipeSafetyScenarios": MessageLookupByLibrary.simpleMessage(
      "正确回答 200 个滑动安全场景。",
    ),
    "answer25QuickTests": MessageLookupByLibrary.simpleMessage("完成 25 次快速测试。"),
    "answer30SwipeSafetyScenarios": MessageLookupByLibrary.simpleMessage(
      "正确回答 30 个滑动安全场景。",
    ),
    "answer500QuickTests": MessageLookupByLibrary.simpleMessage(
      "完成 500 次快速测试。",
    ),
    "answer50QuickTests": MessageLookupByLibrary.simpleMessage("完成 50 次快速测试。"),
    "answer50SwipeSafetyScenarios": MessageLookupByLibrary.simpleMessage(
      "正确回答 50 个滑动安全场景。",
    ),
    "answer5QuickTests": MessageLookupByLibrary.simpleMessage("完成 5 次快速测试。"),
    "answerAShortQuestionTo": MessageLookupByLibrary.simpleMessage(
      "回答一道简短问题以了解该威胁。",
    ),
    "answerSaveFailed": m1,
    "answerYourFirstQuickTest": MessageLookupByLibrary.simpleMessage(
      "完成你的首次快速测试。",
    ),
    "antivirusAlertsOrSecurityTools": MessageLookupByLibrary.simpleMessage(
      "杀毒软件报警或安全工具自行关闭",
    ),
    "apakahTindakanAndaTerhadapMesej": MessageLookupByLibrary.simpleMessage(
      "你会如何处理这条信息？",
    ),
    "apexCyberMaster": MessageLookupByLibrary.simpleMessage("巅峰网络大师"),
    "apexMaster": MessageLookupByLibrary.simpleMessage("巅峰大师"),
    "appLanguage": MessageLookupByLibrary.simpleMessage("应用语言"),
    "appUnusualNetworkPattern": MessageLookupByLibrary.simpleMessage(
      "应用记录到可能需要快速检查的异常网络模式。这只是需要调查的线索，并不自动证明发生了攻击，请保持警惕并核实具体情况。",
    ),
    "apply": MessageLookupByLibrary.simpleMessage("应用"),
    "approveTheResetToFind": MessageLookupByLibrary.simpleMessage(
      "批准重置看看是谁申请的。",
    ),
    "appsWillLogYouOut": MessageLookupByLibrary.simpleMessage("应用每十分钟把你登出一次"),
    "april": MessageLookupByLibrary.simpleMessage("四月"),
    "aprilShort": MessageLookupByLibrary.simpleMessage("4月"),
    "askAFamilyMemberIf": MessageLookupByLibrary.simpleMessage(
      "问问家人这条通知看起来是否真实。",
    ),
    "askANetworkAdministratorTo": MessageLookupByLibrary.simpleMessage(
      "请网络管理员核查该警报",
    ),
    "askATeacherIfThe": MessageLookupByLibrary.simpleMessage(
      "向老师确认此次维护是否属于预期安排。",
    ),
    "askATrustedAdultBefore": MessageLookupByLibrary.simpleMessage(
      "回复对方前先咨询可信长辈。",
    ),
    "askSomeoneResponsibleForThe": MessageLookupByLibrary.simpleMessage(
      "请网络负责人检查陌生服务并停用不需要的服务。",
    ),
    "askSomeoneYouTrustTo": MessageLookupByLibrary.simpleMessage(
      "请信任的人帮忙看看这条信息。",
    ),
    "askTheNetworkAdminIf": MessageLookupByLibrary.simpleMessage(
      "若发现异常，请向网络管理员确认",
    ),
    "askTheNetworkAdminTo": MessageLookupByLibrary.simpleMessage(
      "请网络管理员核查未知扫描",
    ),
    "askTheNetworkAdministratorTo": MessageLookupByLibrary.simpleMessage(
      "请网络管理员核查该警报。",
    ),
    "askTheNetworkOwnerTo": MessageLookupByLibrary.simpleMessage(
      "请网络所有者检查重复扫描",
    ),
    "askTheRouterAdministratorTo": MessageLookupByLibrary.simpleMessage(
      "请路由器管理员辨别该服务。",
    ),
    "askTheSenderIfThey": MessageLookupByLibrary.simpleMessage(
      "问问寄件人是否给你寄了包裹。",
    ),
    "askTheSenderToProve": MessageLookupByLibrary.simpleMessage(
      "要求对方证明自己是 Discord 员工。",
    ),
    "askWhoTheyAreBefore": MessageLookupByLibrary.simpleMessage(
      "透露任何信息前先问对方是谁。",
    ),
    "askYouToAllowInstalls": MessageLookupByLibrary.simpleMessage(
      "要求你允许安装来自未知来源的应用",
    ),
    "askYouToTransferMoney": MessageLookupByLibrary.simpleMessage(
      "要求你转账，或转发他们声称“发错”的短信验证码",
    ),
    "askYourHouseholdIfThey": MessageLookupByLibrary.simpleMessage(
      "问问家里人是否认识这台设备。",
    ),
    "assessmentResult": MessageLookupByLibrary.simpleMessage("评估结果"),
    "attackersMayFakeIpsBelonging": MessageLookupByLibrary.simpleMessage(
      "攻击者可能伪造属于无辜用户的 IP",
    ),
    "attackersScanForDevicesRunning": MessageLookupByLibrary.simpleMessage(
      "攻击者会扫描运行过时软件的设备，因为已知漏洞更容易被攻破。",
    ),
    "attackersSendALargeNumber": MessageLookupByLibrary.simpleMessage(
      "攻击者会向你的公网或本地 IP 地址发送大量 ICMP 回显请求数据包。如果设备作出回应，攻击者就能确认该 IP 处于活跃状态，进而开展端口扫描或漏洞利用。",
    ),
    "attackersUseAutomatedScriptsTo": MessageLookupByLibrary.simpleMessage(
      "攻击者使用自动化脚本快速猜测密码，直到猜中账号密码。",
    ),
    "august": MessageLookupByLibrary.simpleMessage("八月"),
    "augustShort": MessageLookupByLibrary.simpleMessage("8月"),
    "automatedChecksCanMissContext": MessageLookupByLibrary.simpleMessage(
      "自动检查可能遗漏上下文、身份冒充或新型话术。",
    ),
    "availability": MessageLookupByLibrary.simpleMessage("可用性"),
    "avoidClickingShadyLinksThat": MessageLookupByLibrary.simpleMessage(
      "避免点击会记录你家庭 IP 地址的可疑链接",
    ),
    "avoidExposingAdminPortsTo": MessageLookupByLibrary.simpleMessage(
      "避免将管理端口暴露在公网上",
    ),
    "avoidPiratedGamesCrackedSoftware": MessageLookupByLibrary.simpleMessage(
      "远离盗版游戏、破解软件和作弊工具",
    ),
    "avoidScanningQrCodesSent": MessageLookupByLibrary.simpleMessage(
      "避免扫描意外收到的邮件或私信中的二维码",
    ),
    "avoidTheShortenedLinkVisit": MessageLookupByLibrary.simpleMessage(
      "避免点击短链接，请直接访问官方网站。",
    ),
    "bItExposesTheHost": MessageLookupByLibrary.simpleMessage(
      "B. 这会将主机暴露为在线状态，使其更容易遭受 DDoS 或进一步扫描",
    ),
    "back": MessageLookupByLibrary.simpleMessage("返回"),
    "backUpImportantSchoolWork": MessageLookupByLibrary.simpleMessage(
      "将重要学业资料和照片备份到云端或外部存储",
    ),
    "badgesUnlocked": m2,
    "bahasaMelayu": MessageLookupByLibrary.simpleMessage("Bahasa Melayu"),
    "bankAktivitiLuarBiasaDikesan": MessageLookupByLibrary.simpleMessage(
      "银行：检测到异常活动。请立即前往以下地址验证你的账户：",
    ),
    "bankCardDetailsOrPersonal": MessageLookupByLibrary.simpleMessage(
      "银行卡信息或个人资料",
    ),
    "bankSupport": MessageLookupByLibrary.simpleMessage("银行客服"),
    "bankSuspensionMessage": MessageLookupByLibrary.simpleMessage(
      "尊敬的客户：\n\n由于检测到异常登录活动，你的网上银行服务将在今天暂停。请打开附带的 HTML 表格并输入密码，以保持账户有效。\n\n此致，\n账户安全团队",
    ),
    "bankTidakSepatutnyaMemintaKod": MessageLookupByLibrary.simpleMessage(
      "银行绝不会要求你在信息中发送一次性验证码",
    ),
    "bankUnusualActivityDetectedVerify": MessageLookupByLibrary.simpleMessage(
      "银行：检测到异常活动。请立即前往以下地址验证你的账户：",
    ),
    "bayarYuranPendaftaranRm80Melalui": MessageLookupByLibrary.simpleMessage(
      "今天通过电子钱包支付 RM80 注册费以 ",
    ),
    "bayaranPendahuluanDimintaMelaluiSalura":
        MessageLookupByLibrary.simpleMessage("通过非正规支付渠道要求预付费用"),
    "becauseAttackersCanSpoofSource": MessageLookupByLibrary.simpleMessage(
      "因为攻击者可以伪造源 IP 地址，限时封锁既能遏制流量洪水，又不会把真实用户永远锁在外面。",
    ),
    "berlatihSemula": MessageLookupByLibrary.simpleMessage("再次练习"),
    "blockAnIpAddressFor": MessageLookupByLibrary.simpleMessage("首次封锁 IP 地址。"),
    "blockAndDeleteSuspiciousTexts": MessageLookupByLibrary.simpleMessage(
      "立即拉黑并删除可疑短信",
    ),
    "blockAndReportTheSender": MessageLookupByLibrary.simpleMessage(
      "在聊天应用中拉黑并举报发件人",
    ),
    "blockSourceIp": MessageLookupByLibrary.simpleMessage("封锁源 IP"),
    "blockTheScanningIpOn": MessageLookupByLibrary.simpleMessage(
      "在防火墙上封锁执行扫描的 IP",
    ),
    "blocked": MessageLookupByLibrary.simpleMessage("已拦截"),
    "blockedByFirewall": MessageLookupByLibrary.simpleMessage("已被防火墙拦截"),
    "blockedTier3ThreatsDo": MessageLookupByLibrary.simpleMessage(
      "已被拦截的第 3 级威胁不会降低你的分数。",
    ),
    "blockingStatusUnavailable": MessageLookupByLibrary.simpleMessage(
      "拦截状态不可用",
    ),
    "bothTasksDoneBonusReady": MessageLookupByLibrary.simpleMessage(
      "两项任务已完成 · 奖励可领取",
    ),
    "bothTasksDoneXpEarned": MessageLookupByLibrary.simpleMessage(
      "两项任务已完成 · 获得 +500 XP",
    ),
    "botsConstantlyScanDefaultRemote": MessageLookupByLibrary.simpleMessage(
      "机器人会不断扫描默认远程端口，因此闲置时关闭或用 MFA 锁定能阻止轻易入侵。",
    ),
    "breakIntoHighvalueAccountsLike": MessageLookupByLibrary.simpleMessage(
      "攻破邮箱、网银或游戏等高价值账号",
    ),
    "breakdown": MessageLookupByLibrary.simpleMessage("明细"),
    "broAreYouStillJoining": MessageLookupByLibrary.simpleMessage(
      "兄弟，今晚 8 点还去踢室内足球吗？路上我可以顺便帮你带杯饮料。",
    ),
    "browserUpdateMessage": MessageLookupByLibrary.simpleMessage(
      "需要紧急浏览器更新！请立即下载 Update_Patch.exe，否则浏览器将停止运行。",
    ),
    "browserWarningsAboutUnsafeOr": MessageLookupByLibrary.simpleMessage(
      "浏览器提示证书不安全或无效",
    ),
    "buildAMapOfEvery": MessageLookupByLibrary.simpleMessage("绘制每台在线设备的分布图"),
    "buildYourScoreToUnlock": MessageLookupByLibrary.simpleMessage(
      "提升分数以解锁下一段位。",
    ),
    "buildYourSkillsToSpot": MessageLookupByLibrary.simpleMessage(
      "提升辨别网络威胁与诈骗的能力。",
    ),
    "byLeavingThousandsOfHalfopen": MessageLookupByLibrary.simpleMessage(
      "通过留下成千上万个等待中的半开连接，耗尽目标处理真实连接的内存。",
    ),
    "cItWillAutomaticallyLeak": MessageLookupByLibrary.simpleMessage(
      "C. 这会自动泄露手机银行密码",
    ),
    "cafePublicWifi": MessageLookupByLibrary.simpleMessage("咖啡馆公共 Wi-Fi"),
    "callOrVoiceNoteThem": MessageLookupByLibrary.simpleMessage(
      "先换其他应用打电话或发语音核实",
    ),
    "callTheNumberOnYour": MessageLookupByLibrary.simpleMessage(
      "拨打银行卡背面的电话寻求帮助。",
    ),
    "callYourBankOrEwallet": MessageLookupByLibrary.simpleMessage(
      "用另一部手机联系银行或电子钱包客服冻结账户",
    ),
    "callYourBankRightAway": MessageLookupByLibrary.simpleMessage("立即致电银行冻结卡片"),
    "callYourBankToFreeze": MessageLookupByLibrary.simpleMessage(
      "如果已付款，请致电银行冻结卡片",
    ),
    "callYourFriendOnTheir": MessageLookupByLibrary.simpleMessage(
      "拨打朋友真实的手机号码提醒他们",
    ),
    "campusItScheduledMaintenance": MessageLookupByLibrary.simpleMessage(
      "校园 IT · 计划维护",
    ),
    "campusLibrary": MessageLookupByLibrary.simpleMessage("校园图书馆"),
    "campusWifiMonitor": MessageLookupByLibrary.simpleMessage("校园 Wi-Fi 监控器"),
    "cancel": MessageLookupByLibrary.simpleMessage("取消"),
    "cardPaymentsSentToA": MessageLookupByLibrary.simpleMessage("转入骗子账户的刷卡付款"),
    "cardProgress": m3,
    "catchThePressureTacticsIn": MessageLookupByLibrary.simpleMessage(
      "识破可疑短信中的施压话术",
    ),
    "categoryAttack": MessageLookupByLibrary.simpleMessage("攻击"),
    "categoryScam": MessageLookupByLibrary.simpleMessage("诈骗"),
    "categoryScanning": MessageLookupByLibrary.simpleMessage("扫描"),
    "categoryThreat": MessageLookupByLibrary.simpleMessage("威胁"),
    "causeFrustratingLagAndDelays": MessageLookupByLibrary.simpleMessage(
      "在高峰时段造成严重的卡顿与延迟",
    ),
    "challengeAnswerSaveFailed": m4,
    "challengeLoadFailed": m5,
    "challengeProgressSaveFailed": m6,
    "challengeReviewBadgeSaveFailed": m7,
    "challengeReviewIdentifyFailed": MessageLookupByLibrary.simpleMessage(
      "无法识别本次复习，请重新开始。",
    ),
    "changeLanguageToBahasaMelayu": MessageLookupByLibrary.simpleMessage(
      "切换为马来文",
    ),
    "changeLanguageToEnglish": MessageLookupByLibrary.simpleMessage("切换为英文"),
    "changePasswordsForAnyAccounts": MessageLookupByLibrary.simpleMessage(
      "修改曾在该网络上登录过的账号密码",
    ),
    "changeThePasswordOnEvery": MessageLookupByLibrary.simpleMessage(
      "修改所有使用过该相同密码的账号密码",
    ),
    "changeTheSharedPasswordEvery": MessageLookupByLibrary.simpleMessage(
      "每隔几个月更换一次共用密码。",
    ),
    "changeYourAccountPasswordRight": MessageLookupByLibrary.simpleMessage(
      "立即修改账号密码",
    ),
    "changeYourMainPasswordsUsing": MessageLookupByLibrary.simpleMessage(
      "使用另一台干净的设备修改主力账号密码",
    ),
    "changeYourPasswordAndTurn": MessageLookupByLibrary.simpleMessage(
      "若已输入密码，请修改密码并开启 MFA",
    ),
    "changeYourPasswordIfSignins": MessageLookupByLibrary.simpleMessage(
      "若发现陌生登录，请修改密码",
    ),
    "changeYourPasswordIfYou": MessageLookupByLibrary.simpleMessage(
      "如果已输入账号信息，请立即修改密码",
    ),
    "changeYourPasswordImmediatelyIn": MessageLookupByLibrary.simpleMessage(
      "立即在官方应用中修改密码",
    ),
    "changeYourPasswordInGoogle": MessageLookupByLibrary.simpleMessage(
      "在 Google 设置中修改密码。",
    ),
    "changeYourPasswordInThe": MessageLookupByLibrary.simpleMessage(
      "如果已透露密码，请立即在官方应用中修改",
    ),
    "changeYourPasswordOnThe": MessageLookupByLibrary.simpleMessage(
      "如果已输入密码，请立即在官方应用中修改",
    ),
    "changeYourPasswordRightAway": MessageLookupByLibrary.simpleMessage(
      "如果已透露任何登录验证码，请立即修改密码",
    ),
    "changeYourWifiPasswordIf": MessageLookupByLibrary.simpleMessage(
      "如果发现未知设备接入，请更改 Wi-Fi 密码",
    ),
    "checkADeliveryUsingThe": MessageLookupByLibrary.simpleMessage(
      "使用你自己打开的快递应用或官网查询派送。",
    ),
    "checkAppPermissionsBeforeTapping": MessageLookupByLibrary.simpleMessage(
      "点击“允许”前先检查应用权限",
    ),
    "checkBillingInYourGoogle": MessageLookupByLibrary.simpleMessage(
      "直接在你的 Google 账号中查看账单。",
    ),
    "checkBreachNotificationAlertsWhen": MessageLookupByLibrary.simpleMessage(
      "当你使用的网站遭入侵时，留意泄露通知警报",
    ),
    "checkConnectionAndTryAgain": MessageLookupByLibrary.simpleMessage(
      "请检查网络连接后重试。",
    ),
    "checkDeliveryOrBankUpdates": MessageLookupByLibrary.simpleMessage(
      "在官方应用内查看物流或银行通知",
    ),
    "checkIfAPublicQr": MessageLookupByLibrary.simpleMessage(
      "留意公共场所的二维码是否为贴在原标识上的贴纸",
    ),
    "checkIfTheScanWas": MessageLookupByLibrary.simpleMessage(
      "确认该扫描是否为获批的安全测试",
    ),
    "checkRelevantOfficialSourcesBefore": MessageLookupByLibrary.simpleMessage(
      "转发前请先核查相关官方渠道。",
    ),
    "checkShopeeOfficialAppOffer": MessageLookupByLibrary.simpleMessage(
      "请在 Shopee 官方应用中核实该优惠。",
    ),
    "checkStorageWarningsInThe": MessageLookupByLibrary.simpleMessage(
      "在你直接打开的服务中查看存储空间警告，不要通过施压链接进入。",
    ),
    "checkThatTheActivityMatches": MessageLookupByLibrary.simpleMessage(
      "核对活动是否与学校通知一致。",
    ),
    "checkThatYourRecoveryEmail": MessageLookupByLibrary.simpleMessage(
      "确认恢复邮箱和手机号仍归你所有",
    ),
    "checkTheAlertDetailsAnd": MessageLookupByLibrary.simpleMessage(
      "查看警报详情并更新应用",
    ),
    "checkTheDeviceDetailsIn": MessageLookupByLibrary.simpleMessage(
      "在路由器设置中查看该设备详情。",
    ),
    "checkTheEventDetails": MessageLookupByLibrary.simpleMessage("查看事件详情"),
    "checkTheFullWebAddress": MessageLookupByLibrary.simpleMessage(
      "登录前核对完整的网址",
    ),
    "checkThroughTheOfficialApp": MessageLookupByLibrary.simpleMessage(
      "通过官方应用或官方网站核实",
    ),
    "checkThroughTheOfficialApp2": MessageLookupByLibrary.simpleMessage(
      "通过你平时使用的官方应用核实，而不是点开意外短信中的链接。",
    ),
    "checkWhereAQrCode": MessageLookupByLibrary.simpleMessage("扫码前先确认二维码指向何处"),
    "checkWhetherYouExpectedA": MessageLookupByLibrary.simpleMessage(
      "确认你是否原本就等对方发文件。",
    ),
    "checkWhichNetworkServicesAre": MessageLookupByLibrary.simpleMessage(
      "检查哪些网络服务处于暴露状态",
    ),
    "checkWhichPortsReplyAs": MessageLookupByLibrary.simpleMessage(
      "查看哪些端口返回开放或关闭状态",
    ),
    "checkYourConnectionThenTry": MessageLookupByLibrary.simpleMessage(
      "请检查网络连接后重试。",
    ),
    "checkYourRouterAndAsk": MessageLookupByLibrary.simpleMessage(
      "查看路由器并询问使用该网络的人，切勿尝试访问未知设备。",
    ),
    "checking": MessageLookupByLibrary.simpleMessage("正在检查..."),
    "checkingFirewallStatus": MessageLookupByLibrary.simpleMessage(
      "正在检查防火墙状态…",
    ),
    "checkingTheAlertSourceAnd": MessageLookupByLibrary.simpleMessage(
      "检查警报来源并及时修补软件，能在大多数常见威胁扩散前将其阻止。",
    ),
    "checkingYourAnswer": MessageLookupByLibrary.simpleMessage("正在检查你的答案…"),
    "chinese": MessageLookupByLibrary.simpleMessage("中文"),
    "chooseATier": MessageLookupByLibrary.simpleMessage("选择级别"),
    "chooseAppLanguage": MessageLookupByLibrary.simpleMessage("选择你偏好的应用语言。"),
    "chooseDate": MessageLookupByLibrary.simpleMessage("选择日期"),
    "chooseWhetherNetawareCanSend": MessageLookupByLibrary.simpleMessage(
      "选择是否允许 NetAware 向此设备发送警报通知。",
    ),
    "clear": MessageLookupByLibrary.simpleMessage("清空"),
    "clearAlerts": MessageLookupByLibrary.simpleMessage("清除警报"),
    "cloneAFriendProfilePhoto": MessageLookupByLibrary.simpleMessage(
      "克隆朋友的头像和用户名，或接管其登录账号",
    ),
    "close": MessageLookupByLibrary.simpleMessage("关闭"),
    "closeGame": MessageLookupByLibrary.simpleMessage("关闭游戏"),
    "closeOrTurnOffServices": MessageLookupByLibrary.simpleMessage(
      "关闭或停用不使用的服务",
    ),
    "closeTheBrowserTabAnd": MessageLookupByLibrary.simpleMessage(
      "关掉浏览器标签页并祈祷没事",
    ),
    "closeThePageRightAway": MessageLookupByLibrary.simpleMessage(
      "立即关闭该页面，不要输入任何内容",
    ),
    "closeTheRankList": MessageLookupByLibrary.simpleMessage("关闭段位列表。"),
    "closeTheWebpageImmediatelyWithout": MessageLookupByLibrary.simpleMessage(
      "立即关闭网页，不要登录或付款",
    ),
    "closeThreatDetails": MessageLookupByLibrary.simpleMessage("关闭威胁详情。"),
    "cloudFilesDeletedMessage": MessageLookupByLibrary.simpleMessage(
      "“你的文件将在今天被删除，请立即登录此处以保留它们。”",
    ),
    "cloudStorageUnexpectedMessage": MessageLookupByLibrary.simpleMessage(
      "云存储 · 意外消息",
    ),
    "cloudStorageWarningMessage": MessageLookupByLibrary.simpleMessage(
      "警告：\n\n你的云存储已满 100%。请在 1 小时内使用附带的验证链接登录，否则所有同步照片和文件将被永久删除。\n\n谢谢，\n云存储支持团队",
    ),
    "codingWorkshopMessage": MessageLookupByLibrary.simpleMessage(
      "赞助：面向学生的免费编程工作坊。请在学校学习门户查看日程。",
    ),
    "collectDetailsThatMakeScam": MessageLookupByLibrary.simpleMessage(
      "收集让诈骗信息显得真实的细节",
    ),
    "compareCluesToIdentifyThe": MessageLookupByLibrary.simpleMessage(
      "比对线索以确定确切的软件版本",
    ),
    "complete100BlockOrUnblock": MessageLookupByLibrary.simpleMessage(
      "完成 100 次封锁或解除封锁操作。",
    ),
    "complete10BlockOrUnblock": MessageLookupByLibrary.simpleMessage(
      "完成 10 次封锁或解除封锁操作。",
    ),
    "complete200BlockOrUnblock": MessageLookupByLibrary.simpleMessage(
      "完成 200 次封锁或解除封锁操作。",
    ),
    "complete500BlockOrUnblock": MessageLookupByLibrary.simpleMessage(
      "完成 500 次封锁或解除封锁操作。",
    ),
    "complete50BlockOrUnblock": MessageLookupByLibrary.simpleMessage(
      "完成 50 次封锁或解除封锁操作。",
    ),
    "completedTasksFinishBoth": m8,
    "completedToday": MessageLookupByLibrary.simpleMessage("今日已完成"),
    "confidentiality": MessageLookupByLibrary.simpleMessage("机密性"),
    "confirmWithYourClassmateAnother": MessageLookupByLibrary.simpleMessage(
      "通过其他方式向同学确认。",
    ),
    "connectToAnOpenPort": MessageLookupByLibrary.simpleMessage("连接到你设备上的开放端口"),
    "connectToTheDeviceTo": MessageLookupByLibrary.simpleMessage(
      "连接到该设备以检查其文件。",
    ),
    "connectionAttemptsUsingOddOr": MessageLookupByLibrary.simpleMessage(
      "使用奇特或格式异常数据包的连接尝试",
    ),
    "contactYourBankRightAway": MessageLookupByLibrary.simpleMessage(
      "如果已输入银行卡信息，请立即联系银行",
    ),
    "controlOverYourCameraMicrophone": MessageLookupByLibrary.simpleMessage(
      "对你的摄像头、麦克风或屏幕的控制权",
    ),
    "controlOverYourDeviceTo": MessageLookupByLibrary.simpleMessage(
      "控制设备以转走银行或电子钱包资金的权限",
    ),
    "copySensitiveFilesBeforeLocking": MessageLookupByLibrary.simpleMessage(
      "在加密锁定前复制敏感文件以威胁泄露",
    ),
    "correct": MessageLookupByLibrary.simpleMessage("正确！"),
    "correctAndIncorrectResponsesAcross": MessageLookupByLibrary.simpleMessage(
      "所有回合中的正确与错误作答分布",
    ),
    "correctAnswer": MessageLookupByLibrary.simpleMessage("回答正确"),
    "correctAnswersSummary": m9,
    "couldNotIdentifyThisReview": MessageLookupByLibrary.simpleMessage(
      "无法识别此次复习记录，请重新开始。",
    ),
    "couldNotLoadDailyProgress": m10,
    "couldNotLoadYourKnowledge": MessageLookupByLibrary.simpleMessage(
      "无法加载你的知识进度状态。",
    ),
    "couldNotLoadYourLesson": MessageLookupByLibrary.simpleMessage(
      "无法加载你的课程进度。",
    ),
    "couldNotSaveLanguage": MessageLookupByLibrary.simpleMessage(
      "无法保存语言偏好设置，请重试。",
    ),
    "couldNotSaveTheNotification": MessageLookupByLibrary.simpleMessage(
      "无法保存通知偏好设置。",
    ),
    "couldNotUpdateNotifications": MessageLookupByLibrary.simpleMessage(
      "无法更新通知设置",
    ),
    "crackingWifiPasswordsWithBrute": MessageLookupByLibrary.simpleMessage(
      "使用暴力破解 Wi-Fi 密码",
    ),
    "createPanicWithAnAccount": MessageLookupByLibrary.simpleMessage(
      "用账号冻结、罚款或漏收包裹制造恐慌",
    ),
    "credentialStuffing": MessageLookupByLibrary.simpleMessage("撞库攻击"),
    "credentialStuffingHappensWhenAttackers":
        MessageLookupByLibrary.simpleMessage(
          "撞库攻击是指攻击者拿走某个被黑网站泄露的用户名和密码，去测试你的其他应用。",
        ),
    "criticalAttackSynFlood": MessageLookupByLibrary.simpleMessage(
      "严重攻击（SYN 洪水攻击）",
    ),
    "cubaPertimbangkanSemula": MessageLookupByLibrary.simpleMessage("再重新考虑一下"),
    "curiousMind": MessageLookupByLibrary.simpleMessage("好奇探索者"),
    "currentBlockStatusOfRecorded": MessageLookupByLibrary.simpleMessage(
      "已记录警报的当前拦截状态",
    ),
    "currentLoggingAndSourceipBlocking": MessageLookupByLibrary.simpleMessage(
      "当前的日志记录与源 IP 封锁状态。",
    ),
    "currentRank": MessageLookupByLibrary.simpleMessage("当前段位"),
    "cyberScholar": MessageLookupByLibrary.simpleMessage("网络安全学者"),
    "cyberScout": MessageLookupByLibrary.simpleMessage("网络侦察兵"),
    "cyberSentinel": MessageLookupByLibrary.simpleMessage("网络哨兵"),
    "cybersecurityAntiscamKnowledgeCard": MessageLookupByLibrary.simpleMessage(
      "网络安全与反诈骗知识卡",
    ),
    "dailyActivityAcrossAllRecorded": MessageLookupByLibrary.simpleMessage(
      "全部已记录警报的每日活跃度",
    ),
    "dailyAlertsOverThePast": MessageLookupByLibrary.simpleMessage(
      "过去 12 周的每日警报数",
    ),
    "dailyDecisionSpotCompleted": MessageLookupByLibrary.simpleMessage(
      "太棒了！你已完成今天的决策判断挑战。明天再来挑战三道新题目吧。",
    ),
    "dailyProgressSaveFailed": m11,
    "dailyTaskProgressCouldNot": MessageLookupByLibrary.simpleMessage(
      "无法保存每日任务进度。",
    ),
    "dailyTasks": MessageLookupByLibrary.simpleMessage("每日任务"),
    "dataComplete": MessageLookupByLibrary.simpleMessage("数据完整"),
    "dataIncomplete": MessageLookupByLibrary.simpleMessage("数据不完整"),
    "day": MessageLookupByLibrary.simpleMessage("日期"),
    "december": MessageLookupByLibrary.simpleMessage("十二月"),
    "decemberShort": MessageLookupByLibrary.simpleMessage("12月"),
    "decisionSpotChallenge": MessageLookupByLibrary.simpleMessage("决策判断挑战"),
    "decisionSpotCompleteMessage": MessageLookupByLibrary.simpleMessage(
      "做得好！你已完成今天的决策判断挑战。明天回来挑战三道新题。",
    ),
    "decisionSpotExpert": MessageLookupByLibrary.simpleMessage("决策判断专家"),
    "decisionSpotGrandmaster": MessageLookupByLibrary.simpleMessage("决策判断宗师"),
    "decisionSpotLegend": MessageLookupByLibrary.simpleMessage("决策判断传奇"),
    "decisionSpotMaster": MessageLookupByLibrary.simpleMessage("决策判断大师"),
    "decisionSpotRegular": MessageLookupByLibrary.simpleMessage("决策判断常客"),
    "decisionSpotStarter": MessageLookupByLibrary.simpleMessage("决策判断新手"),
    "defaultfirebaseoptionsAreNotSupportedF":
        MessageLookupByLibrary.simpleMessage("此平台不支持 DefaultFirebaseOptions。"),
    "defaultfirebaseoptionsHaveNotBeenConfi":
        MessageLookupByLibrary.simpleMessage(
          "尚未为 Linux 配置 DefaultFirebaseOptions - ",
        ),
    "deleteItAndCheckYour": MessageLookupByLibrary.simpleMessage(
      "删除邮件，稍后再检查收件箱。",
    ),
    "deleteTheLogsAndSend": MessageLookupByLibrary.simpleMessage(
      "删除日志并发送更多测试流量。",
    ),
    "desakanUntukBerkongsiBukanBukti": MessageLookupByLibrary.simpleMessage(
      "要求“立刻转发”并不能证明该说法属实",
    ),
    "destinationIp": MessageLookupByLibrary.simpleMessage("目标 IP"),
    "destinationPort": MessageLookupByLibrary.simpleMessage("目标端口"),
    "detectHarmfulProgramsHidingOn": MessageLookupByLibrary.simpleMessage(
      "检测隐藏在设备中的有害程序",
    ),
    "devicePortScanningCategory": MessageLookupByLibrary.simpleMessage(
      "设备与端口扫描",
    ),
    "deviceScanning": MessageLookupByLibrary.simpleMessage("设备扫描"),
    "deviceScanning2": MessageLookupByLibrary.simpleMessage("设备扫描"),
    "deviceScanningLooksForActive": MessageLookupByLibrary.simpleMessage(
      "设备扫描用于查找网络上的活跃设备。这可能是正常的管理员操作，但未经预期的扫描可能意味着有人正在摸清在线连接情况。",
    ),
    "deviceScanningSendsQuickPings": MessageLookupByLibrary.simpleMessage(
      "设备扫描会在网络中发送快速 ping，列出当前连接的每部手机、笔记本电脑或智能设备。",
    ),
    "dhlDelivery": MessageLookupByLibrary.simpleMessage("DHL 派送"),
    "digitalRookie": MessageLookupByLibrary.simpleMessage("数字新手"),
    "directYourBrowserToA": MessageLookupByLibrary.simpleMessage(
      "将浏览器引导至虚假登录或结账页面",
    ),
    "disableUnusedNetworkServices": MessageLookupByLibrary.simpleMessage(
      "禁用未使用的网络服务",
    ),
    "disablingFileSharingAndDiscovery": MessageLookupByLibrary.simpleMessage(
      "关闭文件共享和网络发现可防止公共 Wi-Fi 上的陌生人发现你的设备。",
    ),
    "disablingFileSharingStopsOther": MessageLookupByLibrary.simpleMessage(
      "关闭文件共享可防止同一公共 Wi-Fi 中的其他人浏览你的共享文件夹或探测你的设备。",
    ),
    "disconnectFromThePublicWifi": MessageLookupByLibrary.simpleMessage(
      "立即断开公共 Wi-Fi 连接",
    ),
    "disconnectFromWifiAndUnplug": MessageLookupByLibrary.simpleMessage(
      "立即断开 Wi-Fi 并拔除外部 U 盘",
    ),
    "disconnectYourDeviceFromWifi": MessageLookupByLibrary.simpleMessage(
      "断开设备与 Wi-Fi 和移动数据的连接",
    ),
    "discordSupport": MessageLookupByLibrary.simpleMessage("Discord 客服"),
    "dismiss": MessageLookupByLibrary.simpleMessage("关闭"),
    "displayARansomNoteDemanding": MessageLookupByLibrary.simpleMessage(
      "显示勒索提示，要求付费换取解密密钥",
    ),
    "distributedDosUsesABotnet": MessageLookupByLibrary.simpleMessage(
      "分布式 DoS 利用大量受感染设备组成的僵尸网络，因此只封锁单个 IP 无法阻止流量洪水。",
    ),
    "doNotOpenOrRevisit": MessageLookupByLibrary.simpleMessage("切勿打开或再次访问该链接"),
    "doNotOpenTheLink": MessageLookupByLibrary.simpleMessage(
      "请勿打开链接或分享验证码，请通过以下渠道查看你的账户：",
    ),
    "doNotOpenTheLink2": MessageLookupByLibrary.simpleMessage(
      "切勿打开该链接，请在官方应用中查看你的账号。",
    ),
    "doNotPayTheRansom": MessageLookupByLibrary.simpleMessage(
      "切勿支付赎金，付费也极少能保证恢复文件",
    ),
    "doNotPayVerifyThe": MessageLookupByLibrary.simpleMessage(
      "请勿付款。请通过其官方网站上的联系方式核实雇主身份：",
    ),
    "doNotReplyPayOr": MessageLookupByLibrary.simpleMessage("切勿回复、付款或分享验证码"),
    "doNotSendPasswordsIn": MessageLookupByLibrary.simpleMessage(
      "切勿在信息中发送密码，请自行打开官方应用检查账号安全。",
    ),
    "doNotSendTrafficBack": MessageLookupByLibrary.simpleMessage("切勿向来源地址回发流量"),
    "doNotShareSensitiveDetailsInResponse":
        MessageLookupByLibrary.simpleMessage(
          "请勿在回复信息时透露 OTP/TAC 验证码、密码或银行账户详情。",
        ),
    "doesThePadlockIconOr": MessageLookupByLibrary.simpleMessage(
      "网站链接中的小锁图标或 HTTPS 是否意味着该网站完全可信安全？",
    ),
    "dosAttack": MessageLookupByLibrary.simpleMessage("DoS 攻击"),
    "dosAttack2": MessageLookupByLibrary.simpleMessage("DoS 攻击"),
    "dosPasswordAttacksCategory": MessageLookupByLibrary.simpleMessage(
      "DoS 与密码猜测攻击",
    ),
    "dosTargetsAvailabilityByStopping": MessageLookupByLibrary.simpleMessage(
      "DoS 通过阻止授权用户访问应用、网站或网络服务来破坏“可用性（Availability）”。",
    ),
    "downloadLeakedPasswordListsFrom": MessageLookupByLibrary.simpleMessage(
      "从以往的数据泄露事件中下载泄露密码库",
    ),
    "eachTierAsAShare": MessageLookupByLibrary.simpleMessage("各级别在全部已记录警报中的占比"),
    "earn500xp": MessageLookupByLibrary.simpleMessage("赚取 500 XP"),
    "earnBadgesAsYouGrow": MessageLookupByLibrary.simpleMessage(
      "随着威胁安全知识的增长解锁徽章。",
    ),
    "earnedBadges": MessageLookupByLibrary.simpleMessage("已获徽章"),
    "easyRemoteTaskPayingRm250": MessageLookupByLibrary.simpleMessage(
      "轻松居家任务，日赚 RM250！回复 YES 并存入 RM50 即可解锁 VIP 任务。",
    ),
    "emailFrom": m12,
    "enableMultifactorAuthenticationOnAll":
        MessageLookupByLibrary.simpleMessage("在所有重要应用中开启多因素身份验证"),
    "enablePublicFolderSharingFor": MessageLookupByLibrary.simpleMessage(
      "向所有人开启公共文件夹共享。",
    ),
    "endTimeOfTheLatest": MessageLookupByLibrary.simpleMessage(
      "此分组中最新活动的结束时间。",
    ),
    "english": MessageLookupByLibrary.simpleMessage("English"),
    "enterMessageToAnalyze": MessageLookupByLibrary.simpleMessage("请输入要分析的信息。"),
    "enterYourCardDetailsThrough": MessageLookupByLibrary.simpleMessage(
      "通过链接输入银行卡信息。",
    ),
    "enterYourGooglePasswordOn": MessageLookupByLibrary.simpleMessage(
      "在该页面输入你的 Google 密码。",
    ),
    "evenHackedFriendAccountsCan": MessageLookupByLibrary.simpleMessage(
      "即便被盗的朋友账号也可能发送有害链接，停下来核实能避免恶意软件进入设备。",
    ),
    "evenIfScammersStealYour": MessageLookupByLibrary.simpleMessage(
      "即便骗子偷走了你的密码，没有手机确认或验证器代码也依然无法登录。",
    ),
    "experienceLevel": MessageLookupByLibrary.simpleMessage("经验等级"),
    "experienceLevelCapped": m13,
    "experienceLevelOf100": m14,
    "experienceLevelTooltip": m15,
    "experienceProgressCouldNotBe": MessageLookupByLibrary.simpleMessage(
      "无法保存经验进度。",
    ),
    "exploreCommonThreatExamplesAnd": MessageLookupByLibrary.simpleMessage(
      "探索常见威胁示例与安全应对方法。",
    ),
    "fakeAccountsCopyingYourProfile": MessageLookupByLibrary.simpleMessage(
      "出现复制你头像和简介的假账号",
    ),
    "fakeApkInstallersBypassApp": MessageLookupByLibrary.simpleMessage(
      "虚假 APK 安装包绕过了应用商店的安全检查，常在后台窃取短信一次性密码。",
    ),
    "fakeAppDownload": MessageLookupByLibrary.simpleMessage("虚假应用下载"),
    "fakeGiveawayLinksOftenCopy": MessageLookupByLibrary.simpleMessage(
      "虚假抽奖链接常会仿冒登录页面以窃取账号凭证，请务必直接查看官方账号。",
    ),
    "fakeSenderDomainsThreatsOf": MessageLookupByLibrary.simpleMessage(
      "伪造发件人域名、威胁立即停用以及 HTML 登录附件都是典型的钓鱼特征，请改在官方银行应用中查看账户。",
    ),
    "february": MessageLookupByLibrary.simpleMessage("二月"),
    "februaryShort": MessageLookupByLibrary.simpleMessage("2月"),
    "fileNamesEndWithStrange": MessageLookupByLibrary.simpleMessage(
      "文件名末尾出现陌生的可疑后缀名",
    ),
    "filterOutUnencryptedHttpRequests": MessageLookupByLibrary.simpleMessage(
      "筛选出未加密的 HTTP 请求与登录信息",
    ),
    "filterThreatLogs": MessageLookupByLibrary.simpleMessage("筛选威胁日志"),
    "filters": MessageLookupByLibrary.simpleMessage("筛选条件"),
    "findActivePhonesLaptopsAnd": MessageLookupByLibrary.simpleMessage(
      "查找网络中活跃的手机、笔记本电脑和智能设备",
    ),
    "findAnswersToCommonPassword": MessageLookupByLibrary.simpleMessage(
      "寻找常见密码重置问题的答案",
    ),
    "findAppsAndServicesAccepting": MessageLookupByLibrary.simpleMessage(
      "查找接受外部连接的应用和服务",
    ),
    "findOutYourExactOperating": MessageLookupByLibrary.simpleMessage(
      "查明你的确切操作系统与应用版本",
    ),
    "finishLearning": MessageLookupByLibrary.simpleMessage("完成学习"),
    "finishReview": MessageLookupByLibrary.simpleMessage("完成复习"),
    "finishTheDailyDecisionSpot": MessageLookupByLibrary.simpleMessage(
      "完成每日决策判断挑战 1 次。",
    ),
    "finishTheDailyDecisionSpot2": MessageLookupByLibrary.simpleMessage(
      "完成每日决策判断挑战 5 次。",
    ),
    "finishTheDailyDecisionSpot3": MessageLookupByLibrary.simpleMessage(
      "完成每日决策判断挑战 10 次。",
    ),
    "finishTheDailyDecisionSpot4": MessageLookupByLibrary.simpleMessage(
      "完成每日决策判断挑战 50 次。",
    ),
    "finishTheDailyDecisionSpot5": MessageLookupByLibrary.simpleMessage(
      "完成每日决策判断挑战 100 次。",
    ),
    "finishTheDailyDecisionSpot6": MessageLookupByLibrary.simpleMessage(
      "完成每日决策判断挑战 500 次。",
    ),
    "finishTodaysChallenge": MessageLookupByLibrary.simpleMessage("完成今天的挑战"),
    "firewallAlert": MessageLookupByLibrary.simpleMessage("防火墙警报"),
    "firewallGuardian": MessageLookupByLibrary.simpleMessage("防火墙卫士"),
    "firstLine": MessageLookupByLibrary.simpleMessage("第一道防线"),
    "firstSignals": MessageLookupByLibrary.simpleMessage("初始信号"),
    "fiveEqualPartsOfYour": MessageLookupByLibrary.simpleMessage("段位由五个等分部分组成"),
    "followProviderStatusUpdatesAndWait": MessageLookupByLibrary.simpleMessage(
      "请关注服务商的状态更新并等待。",
    ),
    "followTheCluesBeforeYou": MessageLookupByLibrary.simpleMessage(
      "点击链接前先留意蛛丝马迹",
    ),
    "followTheIncidentPlanAnd": MessageLookupByLibrary.simpleMessage(
      "按照应急预案处理并查看监控。",
    ),
    "forRiskSignalAnalysisAnd": MessageLookupByLibrary.simpleMessage(
      "仅用于风险信号分析与安全意识提示。不保证绝对安全、不扫描文件病毒，也不验证网址安全性。",
    ),
    "forgetPublicWifiNetworksAfter": MessageLookupByLibrary.simpleMessage(
      "离开后忘记该公共 Wi-Fi 网络",
    ),
    "forward": MessageLookupByLibrary.simpleMessage("转发"),
    "forwardItToAGroup": MessageLookupByLibrary.simpleMessage("转发到群聊看看能不能打开"),
    "forwardTheLinkToA": MessageLookupByLibrary.simpleMessage("把链接转发给朋友测测看"),
    "forwardYourBankingOtpMessages": MessageLookupByLibrary.simpleMessage(
      "将你的银行 OTP 短信直接转发给骗子",
    ),
    "fridayShort": MessageLookupByLibrary.simpleMessage("周五"),
    "fullAccessToYourAccount": MessageLookupByLibrary.simpleMessage(
      "完全访问你的账号和私密消息",
    ),
    "fypThreatAlertPlatform": MessageLookupByLibrary.simpleMessage(
      "FYP 威胁警报平台",
    ),
    "gajiLuarBiasaTinggiDan": MessageLookupByLibrary.simpleMessage(
      "薪资高得反常且催促尽快行动",
    ),
    "gameCompleteSummary": m16,
    "gameCreditsMessage": MessageLookupByLibrary.simpleMessage(
      "游戏玩家你好：\n\n恭喜！你已随机获得 5,000 免费游戏币。请在 2 小时内回复此邮件并提供用户名和密码，以便我们为你充值。\n\n谢谢，\n玩家奖励团队",
    ),
    "gamingConsolePrizeMessage": MessageLookupByLibrary.simpleMessage(
      "恭喜！你被选中获得免费游戏机。请在此使用你的账号登录：[链接]",
    ),
    "gatherPersonalCluesFromPublic": MessageLookupByLibrary.simpleMessage(
      "从公开社交动态中收集个人线索",
    ),
    "generalNetworkSecurity": MessageLookupByLibrary.simpleMessage("常规网络安全"),
    "getUnlimitedGameGemsInstall": MessageLookupByLibrary.simpleMessage(
      "获取无限游戏宝石！安装此文件即可解锁。",
    ),
    "gettingStarted": MessageLookupByLibrary.simpleMessage("初次起步"),
    "gmailSecurity": MessageLookupByLibrary.simpleMessage("Gmail 安全中心"),
    "goodCall": MessageLookupByLibrary.simpleMessage("判断正确！"),
    "googleAccount": MessageLookupByLibrary.simpleMessage("Google 账号"),
    "googleCloudStatus": MessageLookupByLibrary.simpleMessage(
      "Google Cloud 状态",
    ),
    "googleCloudStorage": MessageLookupByLibrary.simpleMessage("Google 云存储"),
    "googleDrive": MessageLookupByLibrary.simpleMessage("Google 云端硬盘"),
    "googleHomeApp": MessageLookupByLibrary.simpleMessage("Google Home 应用"),
    "googlePlaySupport": MessageLookupByLibrary.simpleMessage("Google Play 客服"),
    "grabPasswordsOrCardDetails": MessageLookupByLibrary.simpleMessage(
      "窃取未加密传输的密码或银行卡信息",
    ),
    "guardianElite": MessageLookupByLibrary.simpleMessage("精英守护者"),
    "guruAndaMenulisDalamKumpulan": MessageLookupByLibrary.simpleMessage(
      "你的老师在平时常用的班级群里写道：",
    ),
    "hackedSocialAccountsAreOften": MessageLookupByLibrary.simpleMessage(
      "被盗的社交账号常被用来向好友借钱，因此直接联系对方才能确认身份。",
    ),
    "hereIsHowYouDid": MessageLookupByLibrary.simpleMessage("你的表现如下："),
    "hereIsTheSaferRead": MessageLookupByLibrary.simpleMessage("更安全的解读如下"),
    "heyILostMyPhone": MessageLookupByLibrary.simpleMessage(
      "嗨，我手机丢了。你能把刚收到的六位数登录验证码发给我吗？",
    ),
    "hideInsidePiratedGamesCracked": MessageLookupByLibrary.simpleMessage(
      "藏身于盗版游戏、破解软件或虚假浏览器更新中",
    ),
    "highImpactActivityNeedingImmediate": MessageLookupByLibrary.simpleMessage(
      "影响重大、需立即响应的活动。",
    ),
    "highestRank": MessageLookupByLibrary.simpleMessage("最高段位"),
    "highvolumeFloodTrafficOrRepeated": MessageLookupByLibrary.simpleMessage(
      "检测到大量洪水流量或反复尝试登录。这类主动攻击试图让服务离线或攻破用户账号。",
    ),
    "homeWifi": MessageLookupByLibrary.simpleMessage("家庭 Wi-Fi"),
    "homeWifiRouter": MessageLookupByLibrary.simpleMessage("家用 Wi-Fi 路由器"),
    "hoursMinutesLeft": m17,
    "howCanIAvoidIt": MessageLookupByLibrary.simpleMessage("如何避免？"),
    "howCanYouBetterProtect": MessageLookupByLibrary.simpleMessage(
      "如何更好地保护你的账号？",
    ),
    "howCanYouCheckIf": MessageLookupByLibrary.simpleMessage("如何判断这条提醒是否真实？"),
    "howCanYouCheckThis": MessageLookupByLibrary.simpleMessage("如何安全地核实这条警告？"),
    "howDoFakePhishingWebsites": MessageLookupByLibrary.simpleMessage(
      "虚假钓鱼网站是如何让人误以为是真的？",
    ),
    "howDoesATcpSyn": MessageLookupByLibrary.simpleMessage(
      "TCP SYN 洪水攻击是如何塞爆服务器或设备的？",
    ),
    "howDoesRateLimitingProtect": MessageLookupByLibrary.simpleMessage(
      "速率限制（Rate Limiting）如何保护登录页或服务器免受洪水攻击？",
    ),
    "howDoesTurningOnFirewall": MessageLookupByLibrary.simpleMessage(
      "开启防火墙隐身模式如何保护你的笔记本电脑？",
    ),
    "howDoesTurningOnMultifactor": MessageLookupByLibrary.simpleMessage(
      "如果误入密码钓鱼网站，开启多因素身份验证有何帮助？",
    ),
    "howLongTheRepeatedAttack": MessageLookupByLibrary.simpleMessage(
      "此次重复攻击活动持续了多长时间。",
    ),
    "howShouldYouCheckThis": MessageLookupByLibrary.simpleMessage(
      "你该如何核实这项优惠？",
    ),
    "howShouldYouRespondTo": MessageLookupByLibrary.simpleMessage(
      "你该如何应对此次扫描？",
    ),
    "howShouldYouSecureRemote": MessageLookupByLibrary.simpleMessage(
      "应如何保护 SSH 或远程桌面等远程访问端口？",
    ),
    "howThisPlatformHelps": MessageLookupByLibrary.simpleMessage("这个平台如何帮助你"),
    "howToRecognizeIt": MessageLookupByLibrary.simpleMessage("如何识别？"),
    "httpsKeepsTrafficPrivateIn": MessageLookupByLibrary.simpleMessage(
      "HTTPS 仅保证传输过程中的流量私密性，但骗子也能轻易为假网站申请免费 SSL 证书。",
    ),
    "humanVerificationChecksNeverAsk": MessageLookupByLibrary.simpleMessage(
      "人机验证绝不会要求你开启浏览器通知。点击“允许”会让不良网站向你的屏幕推送虚假病毒警报。",
    ),
    "identifyExactSoftwareAndOs": MessageLookupByLibrary.simpleMessage(
      "识别确切的软件与操作系统版本",
    ),
    "ifUnsureConfirmTheMaintenance": MessageLookupByLibrary.simpleMessage(
      "如不确定，请向学校 IT 核实维护通知。",
    ),
    "ifYourPersonalComputerOr": MessageLookupByLibrary.simpleMessage(
      "如果你的个人电脑或服务器在公网上持续回应 ping 探测，主要的安全风险是什么？",
    ),
    "ignoreItAndCheckSecurity": MessageLookupByLibrary.simpleMessage(
      "忽略该信息，并在 Discord 内检查安全设置。",
    ),
    "ignoreItBecauseTheSignins": MessageLookupByLibrary.simpleMessage(
      "因为登录失败了所以忽略不管。",
    ),
    "ignoreTheLinkAndCheck": MessageLookupByLibrary.simpleMessage(
      "忽略该链接，直接打开官方应用查看",
    ),
    "ignoreTheWarningAndKeep": MessageLookupByLibrary.simpleMessage(
      "忽略警告并照常浏览",
    ),
    "in12Weeks": MessageLookupByLibrary.simpleMessage("过去 12 周"),
    "inCredentialStuffingAttacksHackers": MessageLookupByLibrary.simpleMessage(
      "在撞库攻击中，黑客会将某次泄露的密码拿去测试你的邮箱、银行和社交账号。",
    ),
    "inThisApp": MessageLookupByLibrary.simpleMessage("在本应用中"),
    "incorrect": MessageLookupByLibrary.simpleMessage("不正确"),
    "incorrectAnswer": MessageLookupByLibrary.simpleMessage("回答错误"),
    "instagramLogin": MessageLookupByLibrary.simpleMessage("Instagram 登录"),
    "instagramSecurity": MessageLookupByLibrary.simpleMessage("Instagram 安全中心"),
    "installItSoTheyCan": MessageLookupByLibrary.simpleMessage(
      "安装它以便对方识别你的设备。",
    ),
    "installSilentlyInTheBackground": MessageLookupByLibrary.simpleMessage(
      "在你运行文件时在后台静默安装",
    ),
    "integrity": MessageLookupByLibrary.simpleMessage("完整性"),
    "interruptNormalAccessForRegular": MessageLookupByLibrary.simpleMessage(
      "中断常规用户的正常访问",
    ),
    "ipsBlocked": MessageLookupByLibrary.simpleMessage("IPS 已拦截"),
    "ipsBlocked2": MessageLookupByLibrary.simpleMessage("IPS 已拦截"),
    "ipsResponse": MessageLookupByLibrary.simpleMessage("IPS 响应"),
    "itAutomaticallyDeletesAllYour": MessageLookupByLibrary.simpleMessage(
      "它会自动删除手机里所有照片",
    ),
    "itAutomaticallyDeletesTheScammer": MessageLookupByLibrary.simpleMessage(
      "自动删除诈骗网站",
    ),
    "itBlocksAllStreamingApps": MessageLookupByLibrary.simpleMessage(
      "它会阻止所有流媒体应用加载",
    ),
    "itBlocksLoginWithoutYour": MessageLookupByLibrary.simpleMessage(
      "没有第二步验证就阻止登录",
    ),
    "itCanHideSpywareThat": MessageLookupByLibrary.simpleMessage(
      "其中可能藏有读取你 OTP 验证码的间谍软件",
    ),
    "itCanOpenInternalPorts": MessageLookupByLibrary.simpleMessage(
      "它可能将内部端口暴露到公网",
    ),
    "itCapsHowManyRequests": MessageLookupByLibrary.simpleMessage(
      "限制单个 IP 每秒可发送的请求上限",
    ),
    "itComesFromThousandsOf": MessageLookupByLibrary.simpleMessage(
      "流量同时来自成千上万台被黑设备",
    ),
    "itContainsAPrizeLottery": MessageLookupByLibrary.simpleMessage(
      "该信息包含奖品、抽奖或异常优厚的工作诱饵。",
    ),
    "itDeletesAllSavedWifi": MessageLookupByLibrary.simpleMessage(
      "删除所有已保存的 Wi-Fi 密码",
    ),
    "itHidesYourFilesInside": MessageLookupByLibrary.simpleMessage(
      "它将文件藏进 zip 压缩包里",
    ),
    "itIgnoresScanProbesWithout": MessageLookupByLibrary.simpleMessage(
      "它静默忽略扫描探测而不作回应",
    ),
    "itIncidentTeam": MessageLookupByLibrary.simpleMessage("IT 应急团队"),
    "itIncludesAShortenedLink": MessageLookupByLibrary.simpleMessage(
      "该信息包含隐藏真实去向的短链接。",
    ),
    "itLetsYouLogIn": MessageLookupByLibrary.simpleMessage("让你无需输入密码即可登录"),
    "itLowersYourMonitorBrightness": MessageLookupByLibrary.simpleMessage(
      "在高峰时段降低显示器亮度",
    ),
    "itMayBeCheckingWhether": MessageLookupByLibrary.simpleMessage(
      "它可能在检查某台设备是否在线。",
    ),
    "itMayBeCheckingWhich": MessageLookupByLibrary.simpleMessage(
      "它可能在检查哪些网络服务会响应。",
    ),
    "itOnlyHappensWhenYour": MessageLookupByLibrary.simpleMessage("只在手机息屏时发生"),
    "itPermanentlyBreaksYourPhone": MessageLookupByLibrary.simpleMessage(
      "它会永久损坏手机充电口",
    ),
    "itProvesFilesWereStolen": MessageLookupByLibrary.simpleMessage(
      "这证明设备中的文件已被窃取。",
    ),
    "itProvesSomeoneStoleAccount": MessageLookupByLibrary.simpleMessage(
      "这证明有人窃取了账号密码。",
    ),
    "itRefersToAnOtp": MessageLookupByLibrary.simpleMessage(
      "该信息涉及 OTP、TAC 或验证码。",
    ),
    "itRequiresNoInternetConnection": MessageLookupByLibrary.simpleMessage(
      "无需网络连接即可运作",
    ),
    "itResetsYourWifiPassword": MessageLookupByLibrary.simpleMessage(
      "它会每小时重置一次 Wi-Fi 密码",
    ),
    "itSaysItWillCheck": MessageLookupByLibrary.simpleMessage(
      "IT 部门表示将在计划更新期间检查学校电脑。",
    ),
    "itSendsHugeVideoFiles": MessageLookupByLibrary.simpleMessage(
      "通过蓝牙发送超大型视频文件",
    ),
    "itStartsConnectionsButNever": MessageLookupByLibrary.simpleMessage(
      "发起连接但始终不完成握手",
    ),
    "itTurnsOffBluetoothWhen": MessageLookupByLibrary.simpleMessage(
      "当你离开时自动关闭蓝牙",
    ),
    "itTurnsOffTheRouter": MessageLookupByLibrary.simpleMessage("每五分钟关闭一次路由器"),
    "itemsNeedingCaution": MessageLookupByLibrary.simpleMessage("需要注意的项目"),
    "janganBayarSahkanMajikanMelalui": MessageLookupByLibrary.simpleMessage(
      "请勿付款。请通过官方网站上的联系方式核实雇主身份：",
    ),
    "janganBukaPautanAtauKongsi": MessageLookupByLibrary.simpleMessage(
      "请勿打开链接或分享验证码，请通过以下应用查看你的账户：",
    ),
    "january": MessageLookupByLibrary.simpleMessage("一月"),
    "januaryShort": MessageLookupByLibrary.simpleMessage("1月"),
    "jawapanLatihanBukanBuktiSahkan": MessageLookupByLibrary.simpleMessage(
      "练习答案不代表绝对结论，请通过其他可信渠道核实。",
    ),
    "jikaTidakPastiBerhentiSeketika": MessageLookupByLibrary.simpleMessage(
      "不确定时请先停下来，向官方渠道或熟悉的联系人核实。",
    ),
    "joinAFreeOrPoorly": MessageLookupByLibrary.simpleMessage(
      "连接免费或安全防护较弱的公共 Wi-Fi 热点",
    ),
    "july": MessageLookupByLibrary.simpleMessage("七月"),
    "julyShort": MessageLookupByLibrary.simpleMessage("7月"),
    "june": MessageLookupByLibrary.simpleMessage("六月"),
    "juneShort": MessageLookupByLibrary.simpleMessage("6月"),
    "justNow": MessageLookupByLibrary.simpleMessage("刚刚"),
    "keepAppsAndDevicesUpdated": MessageLookupByLibrary.simpleMessage(
      "保持应用和设备更新",
    ),
    "keepBrowsingOnlyOnHttps": MessageLookupByLibrary.simpleMessage(
      "仅在 HTTPS 网站上继续浏览。",
    ),
    "keepDeviceAndRouterSoftware": MessageLookupByLibrary.simpleMessage(
      "保持设备和路由器软件更新",
    ),
    "keepFirewallStealthModeEnabled": MessageLookupByLibrary.simpleMessage(
      "在不受信任的 Wi-Fi 上保持防火墙隐身模式开启",
    ),
    "keepInstallUnknownAppsTurned": MessageLookupByLibrary.simpleMessage(
      "在手机设置中保持“安装未知应用”处于关闭状态",
    ),
    "keepItBecauseItIs": MessageLookupByLibrary.simpleMessage(
      "继续使用，因为它够长且不易猜中。",
    ),
    "keepItPrivateAndCheck": MessageLookupByLibrary.simpleMessage(
      "保密勿外泄，并检查 Instagram 安全设置。",
    ),
    "keepItPrivateAndContact": MessageLookupByLibrary.simpleMessage(
      "保密勿透露，并直接联系官方客服。",
    ),
    "keepLoginCodesPrivateSomeone": MessageLookupByLibrary.simpleMessage(
      "请妥善保管登录验证码，索要验证码的人可能正试图访问你的账号。",
    ),
    "keepMessagingYouSoYou": MessageLookupByLibrary.simpleMessage(
      "持续发信息让你没有时间冷静思考",
    ),
    "keepOneBackupDisconnectedSo": MessageLookupByLibrary.simpleMessage(
      "保留一份处于离线断开状态的备份，防止恶意软件触及",
    ),
    "keepRefreshingThePageTo": MessageLookupByLibrary.simpleMessage(
      "不断刷新页面试图恢复。",
    ),
    "keepSoftwareAndDevicesPatched": MessageLookupByLibrary.simpleMessage(
      "及时为软件和设备安装安全补丁",
    ),
    "keepTheCodePrivateAnd": MessageLookupByLibrary.simpleMessage(
      "妥善保管验证码勿泄露，并在 Google Play 中查看。",
    ),
    "keepTheRouterUpdatedAnd": MessageLookupByLibrary.simpleMessage(
      "保持路由器更新，并请网络所有者核查。",
    ),
    "keepYourDeviceAndApps": MessageLookupByLibrary.simpleMessage(
      "保持设备和应用程序更新",
    ),
    "keepYourOperatingSystemAnd": MessageLookupByLibrary.simpleMessage(
      "保持操作系统和浏览器处于最新状态",
    ),
    "keepYourOperatingSystemAnd2": MessageLookupByLibrary.simpleMessage(
      "保持操作系统和安全补丁及时更新",
    ),
    "keepYourRouterAndDevices": MessageLookupByLibrary.simpleMessage(
      "保持路由器和设备固件及系统更新",
    ),
    "keepYourRouterFirmwareAnd": MessageLookupByLibrary.simpleMessage(
      "保持路由器固件和设备系统更新",
    ),
    "keepingYourPhoneScreenBrightness": MessageLookupByLibrary.simpleMessage(
      "把手机屏幕亮度调低",
    ),
    "kemungkinanSelamat": MessageLookupByLibrary.simpleMessage("大概率安全"),
    "kerjaPelajarDariRumahJana": MessageLookupByLibrary.simpleMessage(
      "居家学生兼职：零经验日赚 RM500。",
    ),
    "knockAGameServerWebsite": MessageLookupByLibrary.simpleMessage(
      "让游戏服务器、网站或 Wi-Fi 网络离线",
    ),
    "knowingTheExactSoftwareVersion": MessageLookupByLibrary.simpleMessage(
      "知道确切的软件版本后，攻击者就能搜索该版本中尚未修补的安全漏洞。",
    ),
    "knowledgeAssessmentProgressCouldNot": MessageLookupByLibrary.simpleMessage(
      "无法保存知识评估进度。",
    ),
    "knowledgeLegend": MessageLookupByLibrary.simpleMessage("知识传奇"),
    "knowledgeSeeker": MessageLookupByLibrary.simpleMessage("求知者"),
    "kongsiSebelumTengahMalam": MessageLookupByLibrary.simpleMessage("午夜前转发！"),
    "latestActivity": MessageLookupByLibrary.simpleMessage("最新动态"),
    "latihanSelesai": MessageLookupByLibrary.simpleMessage("练习完成！"),
    "learnAboutThreatsAndTrack": MessageLookupByLibrary.simpleMessage(
      "了解各类威胁并追踪你的学习进度。",
    ),
    "learnAll6ThreatsGrouped": MessageLookupByLibrary.simpleMessage(
      "按分级学习全部 6 种威胁",
    ),
    "learnDigitalResilience": MessageLookupByLibrary.simpleMessage("学习数字韧性"),
    "learnSafelyInTheLab": MessageLookupByLibrary.simpleMessage("在实验室中安全练习"),
    "learnYourSchoolWorkplaceOr": MessageLookupByLibrary.simpleMessage(
      "了解你的学校、工作场所或日常作息",
    ),
    "learned": MessageLookupByLibrary.simpleMessage("已学习"),
    "leaveDefaultPasswordsSoYou": MessageLookupByLibrary.simpleMessage(
      "保留默认密码以免忘记",
    ),
    "less": MessageLookupByLibrary.simpleMessage("较少"),
    "lessonCountDetail": m18,
    "letTheResponsibleAdministratorReview":
        MessageLookupByLibrary.simpleMessage("由负责的管理员使用获批工具核查陌生的网络活动。"),
    "libraryReminderMessage": MessageLookupByLibrary.simpleMessage(
      "你好：\n\n温馨提醒，你借阅的书要在下周三到期。到期前可到主图书馆柜台续借。\n\n此致，\n校园图书馆服务台",
    ),
    "lihatKeputusan": MessageLookupByLibrary.simpleMessage("查看结果"),
    "likelySafe": MessageLookupByLibrary.simpleMessage("大概率安全"),
    "linksThatDoNotMatch": MessageLookupByLibrary.simpleMessage("与真实公司官网不符的链接"),
    "listEveryActiveServiceFound": MessageLookupByLibrary.simpleMessage(
      "列出设备上发现的每个活跃服务",
    ),
    "liveAnalyticsOverview": m19,
    "localRuleAnalysis": MessageLookupByLibrary.simpleMessage("本地规则分析"),
    "localRulesFallbackTooltip": MessageLookupByLibrary.simpleMessage(
      "Gemini 不可用或请求超时；本次结果由内置本地规则生成。",
    ),
    "lockYouOutAsSoon": MessageLookupByLibrary.simpleMessage(
      "一旦复用密码生效就将你锁在账号外",
    ),
    "logInAndChangeRecovery": MessageLookupByLibrary.simpleMessage(
      "一旦猜中就登录并修改恢复邮箱",
    ),
    "logOutOfActiveSessions": MessageLookupByLibrary.simpleMessage(
      "在账号设置中退出所有活跃会话",
    ),
    "logOutOfAllActive": MessageLookupByLibrary.simpleMessage("在安全设置中退出所有活跃设备"),
    "loggingIntoBankAccountsWithout": MessageLookupByLibrary.simpleMessage(
      "在不使用 VPN 的情况下登录银行账户",
    ),
    "loginApprovalPromptsPoppingUp": MessageLookupByLibrary.simpleMessage(
      "在你睡觉时弹出登录审批提示",
    ),
    "logs": MessageLookupByLibrary.simpleMessage("日志"),
    "logsHelpPeopleReviewUnusual": MessageLookupByLibrary.simpleMessage(
      "日志有助于人员排查异常活动，但不能证明设备已被攻破。",
    ),
    "lookForPressureImpersonationAnd": MessageLookupByLibrary.simpleMessage(
      "留意紧迫感、冒充身份和可疑链接",
    ),
    "lookUpTheServiceBefore": MessageLookupByLibrary.simpleMessage(
      "修改设置前先查询该服务信息。",
    ),
    "lookalikeWebAddressesWithTiny": MessageLookupByLibrary.simpleMessage(
      "仅有细微拼写差异的仿冒网址",
    ),
    "lowerseverityActivityToNoticeAnd": MessageLookupByLibrary.simpleMessage(
      "严重程度较低的活动，需留意并观察。",
    ),
    "lvl": MessageLookupByLibrary.simpleMessage("等级"),
    "maklumatPalsu": MessageLookupByLibrary.simpleMessage("虚假信息"),
    "makmalIsyaratPenipuan": MessageLookupByLibrary.simpleMessage("诈骗信号实验室"),
    "malaysiaBolehMenerimaRm1000Hari": MessageLookupByLibrary.simpleMessage(
      "马来西亚公民今天都能领取 RM1,000。没有日期、来源，",
    ),
    "malwareInfection": MessageLookupByLibrary.simpleMessage("恶意软件感染"),
    "malwareIsHarmfulSoftwareThat": MessageLookupByLibrary.simpleMessage(
      "恶意软件是通过盗版应用、虚假更新或可疑下载潜入手机或电脑的有害程序，用于窃听或窃取数据。",
    ),
    "manyConnectionAttemptsTargetPorts": MessageLookupByLibrary.simpleMessage(
      "大量连接尝试针对的是团队未使用的端口。",
    ),
    "march": MessageLookupByLibrary.simpleMessage("三月"),
    "marchShort": MessageLookupByLibrary.simpleMessage("3月"),
    "markAsLearned": MessageLookupByLibrary.simpleMessage("标记为已学习"),
    "matchYourSoftwareAgainstPublic": MessageLookupByLibrary.simpleMessage(
      "将你的软件版本与公开的已知漏洞清单比对",
    ),
    "maxRank": MessageLookupByLibrary.simpleMessage("最高段位"),
    "may": MessageLookupByLibrary.simpleMessage("五月"),
    "mayShort": MessageLookupByLibrary.simpleMessage("5月"),
    "maybankAlert": MessageLookupByLibrary.simpleMessage("Maybank 提醒"),
    "mesejBiasaDalamSaluranYang": MessageLookupByLibrary.simpleMessage(
      "已知渠道中的常规信息",
    ),
    "mesejIniKelihatanSepertiMakluman": MessageLookupByLibrary.simpleMessage(
      "这看起来像正常的班级通知。如果出现任何 ",
    ),
    "messageCannotBeEmpty": MessageLookupByLibrary.simpleMessage("信息不能为空。"),
    "messageContent": MessageLookupByLibrary.simpleMessage("信息内容"),
    "messageContent2": MessageLookupByLibrary.simpleMessage("信息内容"),
    "messageExceedsMaximumLength": m20,
    "messageLinkOrTextTo": MessageLookupByLibrary.simpleMessage("待评估的信息、链接或文本"),
    "messageYouWithAnUrgent": MessageLookupByLibrary.simpleMessage(
      "以丢钱包或突发急事等紧急借口给你发消息",
    ),
    "messagesSentFromARandom": MessageLookupByLibrary.simpleMessage(
      "由随机个人手机号发来的信息",
    ),
    "microsoftAccount": MessageLookupByLibrary.simpleMessage("Microsoft 账号"),
    "minutesLeft": m21,
    "monFri": MessageLookupByLibrary.simpleMessage("周一 - 周五"),
    "mondayShort": MessageLookupByLibrary.simpleMessage("周一"),
    "month": MessageLookupByLibrary.simpleMessage("月份"),
    "more": MessageLookupByLibrary.simpleMessage("较多"),
    "mostRecentThreat": MessageLookupByLibrary.simpleMessage("最新威胁"),
    "multifactorAuthenticationAddsASecond":
        MessageLookupByLibrary.simpleMessage(
          "多因素身份验证会增加应用提示或验证码等第二重检查，即使黑客猜中密码也能将其拦下。",
        ),
    "multipleUsersReportTheSame": MessageLookupByLibrary.simpleMessage(
      "多名用户同时反馈同一服务崩溃",
    ),
    "mumPickupMessage": MessageLookupByLibrary.simpleMessage(
      "训练结束后我会在常用门口接你。如果计划有变，请给我打电话。",
    ),
    "mustBeGreaterThanZero": MessageLookupByLibrary.simpleMessage("必须大于零。"),
    "mustNotBeEmpty": MessageLookupByLibrary.simpleMessage("不能为空。"),
    "mustProvideOneCategoryFor": MessageLookupByLibrary.simpleMessage(
      "每个场景都必须指定一个类别。",
    ),
    "navAnalytics": MessageLookupByLibrary.simpleMessage("分析"),
    "navBadge": MessageLookupByLibrary.simpleMessage("徽章"),
    "navHome": MessageLookupByLibrary.simpleMessage("首页"),
    "navLearn": MessageLookupByLibrary.simpleMessage("学习"),
    "navigateToPlay": MessageLookupByLibrary.simpleMessage("前往游玩"),
    "netaware": MessageLookupByLibrary.simpleMessage("NetAware"),
    "netawareSystem": MessageLookupByLibrary.simpleMessage("NET-AWARE 系统"),
    "networkChampion": MessageLookupByLibrary.simpleMessage("网络冠军"),
    "networkChecksCanBeRoutine": MessageLookupByLibrary.simpleMessage(
      "网络检查可能是例行操作，如有意外活动请与校方工作人员确认。",
    ),
    "networkJourney": MessageLookupByLibrary.simpleMessage("网络轨迹"),
    "networkMonitor": MessageLookupByLibrary.simpleMessage("网络监控器"),
    "networkMonitorServiceDisruption": MessageLookupByLibrary.simpleMessage(
      "网络监控 · 服务中断",
    ),
    "networkProtector": MessageLookupByLibrary.simpleMessage("网络防护者"),
    "neverEnterOnetimeSigninCodes": MessageLookupByLibrary.simpleMessage(
      "绝不在链接跳转的页面中输入一次性登录验证码",
    ),
    "neverInstallApkFilesSent": MessageLookupByLibrary.simpleMessage(
      "绝不安装通过 WhatsApp 或 Telegram 发来的 APK 文件",
    ),
    "neverInstallAppsAtStrangersRequest": MessageLookupByLibrary.simpleMessage(
      "切勿因陌生人的请求安装应用，请咨询可信的成年人或设备管理员。",
    ),
    "neverOpenUnexpectedZipOr": MessageLookupByLibrary.simpleMessage(
      "绝不打开意外收到的压缩包或可执行附件",
    ),
    "neverPostPhotosOfId": MessageLookupByLibrary.simpleMessage(
      "切勿发布身份证件、登机牌或快递面单照片",
    ),
    "neverReuseTheSamePassword": MessageLookupByLibrary.simpleMessage(
      "绝不在两个不同的网站上复用同一密码",
    ),
    "neverShareASigninCode": MessageLookupByLibrary.simpleMessage(
      "绝不要分享登录验证码，即使是声称是朋友的人也不行，请通过其他方式向对方核实。",
    ),
    "neverSharePasswordsOrVerification": MessageLookupByLibrary.simpleMessage(
      "绝不在聊天中透露密码或验证码",
    ),
    "neverShareSixdigitVerificationCodes": MessageLookupByLibrary.simpleMessage(
      "绝不与任何人分享六位数验证码，即使是挚友也不行",
    ),
    "neverUseBirthdaysPetNames": MessageLookupByLibrary.simpleMessage(
      "切勿使用生日、宠物名或简单数字规律",
    ),
    "newFeatureDarkThemeIs": MessageLookupByLibrary.simpleMessage(
      "新功能：深色主题现已在显示设置中推出，可随时从顶部菜单体验。",
    ),
    "nextCard": MessageLookupByLibrary.simpleMessage("下一张卡片"),
    "nextMonth": MessageLookupByLibrary.simpleMessage("下个月"),
    "nextQuestion": MessageLookupByLibrary.simpleMessage("下一题"),
    "nextScenario": MessageLookupByLibrary.simpleMessage("下一个场景"),
    "niceToSeeYouUser": MessageLookupByLibrary.simpleMessage("很高兴见到你，用户。"),
    "nmapIsAStandardNetwork": MessageLookupByLibrary.simpleMessage(
      "Nmap 是常用的标准网络扫描器，防御方用它排查暴露端口，攻击方用它绘制目标网络。",
    ),
    "noActivityYet": MessageLookupByLibrary.simpleMessage("暂无活动记录"),
    "noAlertsWithTimestampsTo": MessageLookupByLibrary.simpleMessage(
      "没有带时间戳的警报可显示",
    ),
    "noAlertsYetTheSystem": MessageLookupByLibrary.simpleMessage(
      "暂无警报，系统运行安全。",
    ),
    "noCommonScamKeywordsOr": MessageLookupByLibrary.simpleMessage(
      "未检测到常见诈骗关键词或短链接。",
    ),
    "noInternetConnection": MessageLookupByLibrary.simpleMessage("没有网络连接"),
    "noItOnlyMeansThe": MessageLookupByLibrary.simpleMessage("不是，它只表示连接已加密"),
    "noLessonsAvailableContributesZero": MessageLookupByLibrary.simpleMessage(
      "暂无可用课程，因此此部分计为 0%。",
    ),
    "noPressureUnexpectedLinkMoney": MessageLookupByLibrary.simpleMessage(
      "无紧迫感、无意外链接、无转账请求或敏感信息索要",
    ),
    "noRecentThreats": MessageLookupByLibrary.simpleMessage("近期无威胁"),
    "noSourceOrDateIs": MessageLookupByLibrary.simpleMessage("未提供信息来源或日期"),
    "noSwipesYet": MessageLookupByLibrary.simpleMessage("暂无滑动记录"),
    "noThreatLogsMatchThis": MessageLookupByLibrary.simpleMessage(
      "没有符合该日期和筛选条件的威胁日志。",
    ),
    "noThreatTypesAvailable": MessageLookupByLibrary.simpleMessage(
      "没有可用的威胁类型。",
    ),
    "noThreatsInTheLast": MessageLookupByLibrary.simpleMessage("过去 10 分钟内无威胁"),
    "normalSaleExplanation": MessageLookupByLibrary.simpleMessage(
      "这是来自知名商店的正常促销通知。如有疑问，请自行打开商店官方网站。",
    ),
    "notBlocked": MessageLookupByLibrary.simpleMessage("未拦截"),
    "notBlocked2": MessageLookupByLibrary.simpleMessage("未拦截"),
    "notLearned": MessageLookupByLibrary.simpleMessage("未学习"),
    "notPlayedYet": MessageLookupByLibrary.simpleMessage("尚未游玩"),
    "notQuite": MessageLookupByLibrary.simpleMessage("不太准确"),
    "notRecorded": MessageLookupByLibrary.simpleMessage("未记录"),
    "notaSuaraYangKedengaranSeperti": MessageLookupByLibrary.simpleMessage(
      "一段听起来像你表亲的语音留言说他们",
    ),
    "noteBirthdatesPetNamesAnd": MessageLookupByLibrary.simpleMessage(
      "记下生日、宠物名称以及学校或工作徽章",
    ),
    "notebookSaleMessage": MessageLookupByLibrary.simpleMessage(
      "赞助：在官方学校用品商店购买笔记本可享 8 折优惠，周日截止。",
    ),
    "noticeTheLookalikeDomainName": MessageLookupByLibrary.simpleMessage(
      "注意仿冒域名和虚假罚款威胁，请务必直接在官方应用或网站内查看订阅账单。",
    ),
    "notificationPermissionIsDeniedEnable":
        MessageLookupByLibrary.simpleMessage("通知权限已被拒绝，请在设备设置中开启通知后重试。"),
    "notifications": MessageLookupByLibrary.simpleMessage("通知"),
    "notificationsDisabled": MessageLookupByLibrary.simpleMessage("已关闭通知"),
    "notificationsEnabled": MessageLookupByLibrary.simpleMessage("已开启通知"),
    "november": MessageLookupByLibrary.simpleMessage("十一月"),
    "novemberShort": MessageLookupByLibrary.simpleMessage("11月"),
    "october": MessageLookupByLibrary.simpleMessage("十月"),
    "octoberShort": MessageLookupByLibrary.simpleMessage("10月"),
    "offlineContentAvailable": MessageLookupByLibrary.simpleMessage(
      "您已保存的应用内容仍然可用。",
    ),
    "onceYouEnterYourCard": MessageLookupByLibrary.simpleMessage(
      "一旦你为这笔小额费用输入银行卡信息，骗子就会利用这些信息刷走大得多的金额。",
    ),
    "oneSiteLeakLetsBots": MessageLookupByLibrary.simpleMessage(
      "一处网站泄露就会让机器人攻破你的其他账号",
    ),
    "oneSourceProbesManyPorts": MessageLookupByLibrary.simpleMessage(
      "单个来源探测你设备上的大量端口",
    ),
    "onetimeCodesAreForYou": MessageLookupByLibrary.simpleMessage(
      "一次性验证码仅限你自己使用，绝不要发给主动联系你的人。",
    ),
    "onlyBlockASourceWhen": MessageLookupByLibrary.simpleMessage(
      "只有在了解影响且确认其为不受欢迎来源时才封锁。",
    ),
    "onlyDownloadAppsAndUpdates": MessageLookupByLibrary.simpleMessage(
      "仅从官方商店下载应用和更新",
    ),
    "onlyDownloadAppsFromGoogle": MessageLookupByLibrary.simpleMessage(
      "仅从 Google Play 商店或 Apple App Store 下载应用",
    ),
    "onlyEnterInfoOnWebsites": MessageLookupByLibrary.simpleMessage(
      "仅在采用 HTTPS 的网站上输入信息",
    ),
    "openGoogleDirectlyAndReview": MessageLookupByLibrary.simpleMessage(
      "直接打开 Google 并检查账号安全。",
    ),
    "openGoogleDriveDirectlyAnd": MessageLookupByLibrary.simpleMessage(
      "直接打开 Google 云端硬盘并检查存储空间。",
    ),
    "openInstagramAndCheckIts": MessageLookupByLibrary.simpleMessage(
      "打开 Instagram 查看其安全通知。",
    ),
    "openItFastSoThe": MessageLookupByLibrary.simpleMessage("赶快点开让对方知道你看到了"),
    "openMorePortsToSee": MessageLookupByLibrary.simpleMessage(
      "开放更多端口看看有什么反应。",
    ),
    "openTheLinkQuicklyTo": MessageLookupByLibrary.simpleMessage("赶快点开链接解锁"),
    "openTheMaybankAppAnd": MessageLookupByLibrary.simpleMessage(
      "打开 Maybank 应用查看交易记录。",
    ),
    "openTheOfficialAppOr": MessageLookupByLibrary.simpleMessage(
      "改为打开官方应用或使用已保存的书签",
    ),
    "openThePortalYourselfAnd": MessageLookupByLibrary.simpleMessage(
      "自行打开门户网站并确认通知确实显示在那里。",
    ),
    "openTheServiceYourselfInstead": MessageLookupByLibrary.simpleMessage(
      "请自行打开该服务，而不是通过意外信息中的链接登录。",
    ),
    "openYourGoogleAccountYourself": MessageLookupByLibrary.simpleMessage(
      "修改账单信息前，请自行打开 Google 账号查看付款通知。",
    ),
    "openYourOfficialEwalletApp": MessageLookupByLibrary.simpleMessage(
      "打开官方电子钱包应用查看提醒。",
    ),
    "other": MessageLookupByLibrary.simpleMessage("其他"),
    "others": MessageLookupByLibrary.simpleMessage("其他"),
    "overloadTheTargetBandwidthOr": MessageLookupByLibrary.simpleMessage(
      "使目标带宽或连接队列过载",
    ),
    "oversharingHappensWhenPublicPosts": MessageLookupByLibrary.simpleMessage(
      "当公开动态、个人简介和照片透露出个人事实，攻击者收集这些信息来猜测密码或编造逼真骗局时，就会发生过度分享。",
    ),
    "oversharingOnline": MessageLookupByLibrary.simpleMessage("过度分享个人信息"),
    "pancinganData": MessageLookupByLibrary.simpleMessage("网络钓鱼"),
    "parcelDeliveryFeeMessage": MessageLookupByLibrary.simpleMessage(
      "包裹投递因 RM1.50 地址费用失败。请于下午 6 点前在此付款，否则包裹将退回：[链接]",
    ),
    "partialAnswerCount": m22,
    "partlyCorrect": MessageLookupByLibrary.simpleMessage("部分正确"),
    "parttimeJobsMy": MessageLookupByLibrary.simpleMessage("马来西亚兼职招聘"),
    "passwordAttack": MessageLookupByLibrary.simpleMessage("密码攻击"),
    "passwordGuessing": MessageLookupByLibrary.simpleMessage("密码猜测"),
    "passwordGuessingAttack": MessageLookupByLibrary.simpleMessage("密码猜测攻击"),
    "passwordGuessingAttack2": MessageLookupByLibrary.simpleMessage("密码猜测攻击"),
    "passwordResetEmailsArrivingFor": MessageLookupByLibrary.simpleMessage(
      "多个应用同时发来密码重置邮件",
    ),
    "passwordResetEmailsYouNever": MessageLookupByLibrary.simpleMessage(
      "收到从未主动申请的密码重置邮件",
    ),
    "passwordResetToolMessage": MessageLookupByLibrary.simpleMessage(
      "紧急通知：\n\n所有学生必须在午夜前下载并运行附带的 Password_Reset_Tool.exe 文件，以保留校园 Wi-Fi 访问权限。\n\nIT 部门，\n校园帮助台",
    ),
    "passwordguessingActivity": MessageLookupByLibrary.simpleMessage("密码猜测活动"),
    "passwordsOrSmsVerificationCodes": MessageLookupByLibrary.simpleMessage(
      "密码或短信验证码",
    ),
    "paste": MessageLookupByLibrary.simpleMessage("粘贴"),
    "pasteFakeQrStickersOver": MessageLookupByLibrary.simpleMessage(
      "在真实的停车码或收款码上覆盖粘贴假二维码贴纸",
    ),
    "pasteMessageOrLinkTextToReview": MessageLookupByLibrary.simpleMessage(
      "粘贴信息或链接文本以检查风险信号。",
    ),
    "pasteSuspiciousTextHere": MessageLookupByLibrary.simpleMessage(
      "请将可疑的短信、WhatsApp 信息、电子邮件或链接粘贴到这里...",
    ),
    "pasteTheTextHere": MessageLookupByLibrary.simpleMessage("在这里粘贴文本..."),
    "pauseAndDoublecheckUnexpectedWarnings":
        MessageLookupByLibrary.simpleMessage("点击前先停下来仔细核实意外警告"),
    "pauseTheTransferContactYour": MessageLookupByLibrary.simpleMessage(
      "暂缓转账。请直接联系你的表亲或其他家人 ",
    ),
    "pauseVerifyProtectAndReport": MessageLookupByLibrary.simpleMessage(
      "暂停、核实、防护并举报",
    ),
    "payTheFeeSoYour": MessageLookupByLibrary.simpleMessage("支付费用以免奖品被取消。"),
    "payThroughTheTextLink": MessageLookupByLibrary.simpleMessage(
      "通过短信链接付款以放行包裹。",
    ),
    "paymentInCryptocurrencyOrGift": MessageLookupByLibrary.simpleMessage(
      "要求支付加密货币或礼品卡以解锁文件",
    ),
    "peakCount": m23,
    "peakOnDate": m24,
    "penipuanAtauMencurigakan": MessageLookupByLibrary.simpleMessage("诈骗或可疑"),
    "permanentBansDeleteYourSaved": MessageLookupByLibrary.simpleMessage(
      "永久封锁会删除保存的浏览器书签",
    ),
    "permintaanWangSegeraDanDesakan": MessageLookupByLibrary.simpleMessage(
      "紧急索要钱款且劝阻你打电话",
    ),
    "permissionToLinkYourMessaging": MessageLookupByLibrary.simpleMessage(
      "将你的聊天账号关联到对方设备的权限",
    ),
    "permissionToReadYourIncoming": MessageLookupByLibrary.simpleMessage(
      "读取接收到的短信和 OTP 验证码的权限",
    ),
    "phishingAttacksSentThroughSms": MessageLookupByLibrary.simpleMessage(
      "通过 SMS 短信发送的网络钓鱼攻击",
    ),
    "phishingLinksTextScamsCategory": MessageLookupByLibrary.simpleMessage(
      "钓鱼链接与短信诈骗",
    ),
    "phishingScam": MessageLookupByLibrary.simpleMessage("网络钓鱼诈骗"),
    "phishingScamLink": MessageLookupByLibrary.simpleMessage("钓鱼诈骗链接"),
    "phishingScamLink2": MessageLookupByLibrary.simpleMessage("钓鱼诈骗链接"),
    "photosAndDocumentsSuddenlyRefuse": MessageLookupByLibrary.simpleMessage(
      "照片和文档突然无法打开",
    ),
    "pickOutEasyTargetsFor": MessageLookupByLibrary.simpleMessage(
      "挑出便于后续攻击的薄弱目标",
    ),
    "pickTheEasiestEntryPoint": MessageLookupByLibrary.simpleMessage(
      "挑选最容易作为下一步目标的入口",
    ),
    "pie": MessageLookupByLibrary.simpleMessage("饼图"),
    "pilihanYangBaik": MessageLookupByLibrary.simpleMessage("选得好！"),
    "playAgain": MessageLookupByLibrary.simpleMessage("再玩一次"),
    "port": MessageLookupByLibrary.simpleMessage("端口"),
    "portNumberUsedByThis": MessageLookupByLibrary.simpleMessage(
      "此网络端点使用的端口号。",
    ),
    "portScanning": MessageLookupByLibrary.simpleMessage("端口扫描"),
    "portScanning2": MessageLookupByLibrary.simpleMessage("端口扫描"),
    "portScanningChecksWhichNetwork": MessageLookupByLibrary.simpleMessage(
      "端口扫描用于检查设备上哪些网络端口处于开放状态。这可能是获授权的管理员巡检，也可能是有人在寻找可入侵的暴露应用。",
    ),
    "possibleDenialofserviceActivity": MessageLookupByLibrary.simpleMessage(
      "疑似拒绝服务活动",
    ),
    "possiblePhishingLink": MessageLookupByLibrary.simpleMessage("疑似钓鱼链接"),
    "possibleTextbasedScam": MessageLookupByLibrary.simpleMessage("疑似信息诈骗"),
    "practiceAgain": MessageLookupByLibrary.simpleMessage("再次练习"),
    "practiceCheckingDetailsBeforeYou": MessageLookupByLibrary.simpleMessage(
      "行动前多练习核对细节。",
    ),
    "practiceComplete": MessageLookupByLibrary.simpleMessage("练习完成！"),
    "practiceDetectionAndPreventionResponsi":
        MessageLookupByLibrary.simpleMessage("负责任地练习检测与防护"),
    "practiceSimulatorOnlyThisBuild": MessageLookupByLibrary.simpleMessage(
      "仅限练习模拟器：此版本不使用实时 AI ",
    ),
    "practiceSpottingThreatsIn3": MessageLookupByLibrary.simpleMessage(
      "通过 3 道题练习识别威胁",
    ),
    "practiceWithPhishingDeepfakesAnd": MessageLookupByLibrary.simpleMessage(
      "练习识别钓鱼、深度伪造与虚假宣传",
    ),
    "precisionDefender": MessageLookupByLibrary.simpleMessage("精准防御者"),
    "presentationSlidesMessage": MessageLookupByLibrary.simpleMessage(
      "嘿：\n\n我已完成明天演示文稿中我负责的部分。稍后查看时请告诉我字体大小是否合适。\n\n你的朋友，\nThomas",
    ),
    "pressAllowOnTheBrowser": MessageLookupByLibrary.simpleMessage(
      "请点击上方浏览器通知框中的“允许”，证明你不是机器人并解锁视频。",
    ),
    "pressureYouIntoPayingFast": MessageLookupByLibrary.simpleMessage(
      "用倒计时施压逼你尽快付款",
    ),
    "pretendToBeACourier": MessageLookupByLibrary.simpleMessage(
      "冒充快递公司、银行或政府部门",
    ),
    "pretendToBeAFamiliar": MessageLookupByLibrary.simpleMessage(
      "冒充熟悉的银行、游戏或社交应用",
    ),
    "previewTheUrlShownBy": MessageLookupByLibrary.simpleMessage(
      "点击打开前，先查看相机显示的 URL 预览",
    ),
    "previousMonth": MessageLookupByLibrary.simpleMessage("上个月"),
    "protectYourFilesFromBeing": MessageLookupByLibrary.simpleMessage(
      "防止文件被勒索软件加密锁定",
    ),
    "protocolUsedForThisNetwork": MessageLookupByLibrary.simpleMessage(
      "此网络连接使用的协议：",
    ),
    "publicWifiNetworksCanBe": MessageLookupByLibrary.simpleMessage(
      "公共 Wi-Fi 网络可能被陌生人监听，因此在流量受保护前应避免敏感登录。",
    ),
    "publicWifiSniffing": MessageLookupByLibrary.simpleMessage("公共 Wi-Fi 嗅探"),
    "publicWifiSniffingHappensWhen": MessageLookupByLibrary.simpleMessage(
      "当同一咖啡馆、商场或机场开放网络中的他人抓取你的设备与路由器之间传输的数据时，就会发生公共 Wi-Fi 嗅探。",
    ),
    "pushYouToTapA": MessageLookupByLibrary.simpleMessage("催促你点击链接或发送验证码"),
    "qrCodeScam": MessageLookupByLibrary.simpleMessage("二维码诈骗"),
    "questionProgress": m25,
    "quickLearner": MessageLookupByLibrary.simpleMessage("快速学习者"),
    "quickMoneyTransfersSentOut": MessageLookupByLibrary.simpleMessage(
      "出于信任而迅速转出的资金",
    ),
    "quickPractice": MessageLookupByLibrary.simpleMessage("快速练习"),
    "quickSpotProgress": m26,
    "quickTest": MessageLookupByLibrary.simpleMessage("快速测试"),
    "quietlyEncryptFilesAcrossYour": MessageLookupByLibrary.simpleMessage(
      "在后台静默加密你设备和连接存储盘中的文件",
    ),
    "quizWhiz": MessageLookupByLibrary.simpleMessage("问答达人"),
    "rank": MessageLookupByLibrary.simpleMessage("段位"),
    "rankPath": MessageLookupByLibrary.simpleMessage("段位进阶路线"),
    "rankStatusCompleted": MessageLookupByLibrary.simpleMessage("已完成"),
    "rankStatusCurrent": MessageLookupByLibrary.simpleMessage("当前"),
    "rankStatusLocked": MessageLookupByLibrary.simpleMessage("已锁定"),
    "ransomwareIsASevereType": MessageLookupByLibrary.simpleMessage(
      "勒索软件是一种严重的恶意软件，会加密打乱你的个人照片、作业和文件，并索要钱财以解锁。",
    ),
    "ransomwareLockout": MessageLookupByLibrary.simpleMessage("勒索软件锁定"),
    "rateLimitingSlowsDownOr": MessageLookupByLibrary.simpleMessage(
      "速率限制会减缓或拦截突发的重复请求，同时放行正常的真人流量。",
    ),
    "reach1000CapturedAlerts": MessageLookupByLibrary.simpleMessage(
      "累计捕获 1,000 条警报。",
    ),
    "reach100CapturedAlerts": MessageLookupByLibrary.simpleMessage(
      "累计捕获 100 条警报。",
    ),
    "reach10CapturedAlerts": MessageLookupByLibrary.simpleMessage(
      "累计捕获 10 条警报。",
    ),
    "reach500CapturedAlerts": MessageLookupByLibrary.simpleMessage(
      "累计捕获 500 条警报。",
    ),
    "reach50CapturedAlerts": MessageLookupByLibrary.simpleMessage(
      "累计捕获 50 条警报。",
    ),
    "readTheCodeSoThey": MessageLookupByLibrary.simpleMessage(
      "把验证码念出来以便对方保护你的账号。",
    ),
    "readTheLinkCarefullyWithout": MessageLookupByLibrary.simpleMessage(
      "不打开链接，仔细查看链接地址。",
    ),
    "readTheQuestionThenTap": MessageLookupByLibrary.simpleMessage(
      "阅读问题后，点击你认为最安全的答案。",
    ),
    "readTheWelcomeBannerOr": MessageLookupByLibrary.simpleMessage(
      "读取欢迎横幅（Banner）或默认响应",
    ),
    "readingPublicNewsSitesOr": MessageLookupByLibrary.simpleMessage(
      "浏览公开新闻网站或查看天气",
    ),
    "readyToReview": MessageLookupByLibrary.simpleMessage("可以复习了！"),
    "realBanksDoNotAsk": MessageLookupByLibrary.simpleMessage(
      "正规银行不会要求你通过随机短信链接解锁账户，请务必直接打开官方应用。",
    ),
    "realBrowsersUpdateThroughTheir": MessageLookupByLibrary.simpleMessage(
      "正规浏览器会通过内置设置菜单更新，绝不会通过随机网页弹窗要求你运行 .exe 文件。",
    ),
    "realGameCompaniesWillNever": MessageLookupByLibrary.simpleMessage(
      "正规游戏公司绝不会通过电子邮件索要你的密码来发放奖励，请勿回复或透露登录信息。",
    ),
    "realItTeamsNeverAsk": MessageLookupByLibrary.simpleMessage(
      "正规 IT 团队绝不会要求学生运行通过邮件发来的 .exe 文件来重置密码，可执行附件常携带恶意软件。",
    ),
    "realJobsDoNotAsk": MessageLookupByLibrary.simpleMessage(
      "正规工作不会要求你交押金来解锁任务，凡是要求预付款项的都按诈骗处理。",
    ),
    "realScholarshipsNeverAskYou": MessageLookupByLibrary.simpleMessage(
      "正规奖学金绝不会要求你通过邮件发送身份证照片或银行卡信息，这是身份盗窃诈骗。",
    ),
    "recentThreats": MessageLookupByLibrary.simpleMessage("近期威胁"),
    "recognizeSocialengineeringTricksReadSn":
        MessageLookupByLibrary.simpleMessage(
          "识别社会工程学套路、看懂 Snort 警报严重程度，并选择切实可行的措施保护你的账号与设备。",
        ),
    "recognizeTrafficFloodsThatDisrupt": MessageLookupByLibrary.simpleMessage(
      "识别导致服务中断的流量洪水",
    ),
    "recommendedActions": MessageLookupByLibrary.simpleMessage("建议操作"),
    "recommendedActions2": MessageLookupByLibrary.simpleMessage("建议操作"),
    "recommendedStepsToRespondSafely": MessageLookupByLibrary.simpleMessage(
      "安全应对的建议步骤。",
    ),
    "reconnaissanceScan": MessageLookupByLibrary.simpleMessage("侦察扫描"),
    "recordKeystrokesOrStealSaved": MessageLookupByLibrary.simpleMessage(
      "记录按键输入或窃取已保存的账号令牌",
    ),
    "recordWhichDevicesSendA": MessageLookupByLibrary.simpleMessage(
      "记录哪些设备返回了响应",
    ),
    "refuseTheAppAndAsk": MessageLookupByLibrary.simpleMessage(
      "拒绝安装该应用，并向可信长辈求助。",
    ),
    "rememberPauseCheckTheSource": MessageLookupByLibrary.simpleMessage(
      "记住：先停一停，核实来源，再选择安全的下一步。",
    ),
    "reminderRoboticsClubMeetsIn": MessageLookupByLibrary.simpleMessage(
      "提醒：机器人俱乐部今天 3:30 在 12 号教室集合。如果需要路线指引，请询问李老师。",
    ),
    "remoteStudentJobEarnRm500": MessageLookupByLibrary.simpleMessage(
      "居家学生兼职：零经验日赚 RM500。今天通过电子钱包支付 ",
    ),
    "removeSensitiveInfoLikeBirthdays": MessageLookupByLibrary.simpleMessage(
      "从个人简介中移除生日、手机号等敏感信息",
    ),
    "renameYourPhoneToYour": MessageLookupByLibrary.simpleMessage(
      "把手机名称改成你的真实全名",
    ),
    "repeatTodaysQuestions": MessageLookupByLibrary.simpleMessage("重做今日题目"),
    "repeatedAttack": MessageLookupByLibrary.simpleMessage("重复攻击"),
    "repeatedAttackActivity": MessageLookupByLibrary.simpleMessage("重复攻击活动"),
    "repeatedBannerRequestsFromAn": MessageLookupByLibrary.simpleMessage(
      "未知 IP 反复请求横幅信息",
    ),
    "repeatedDiscoveryOrPingAttempts": MessageLookupByLibrary.simpleMessage(
      "警报中出现重复的探测或 ping 尝试",
    ),
    "repeatedFailedAttemptsMayBe": MessageLookupByLibrary.simpleMessage(
      "多次失败尝试可能是有人在尝试猜密码，这不代表对方已登录成功，但账号值得加强保护。",
    ),
    "repeatedFailedSigninAlertsIn": MessageLookupByLibrary.simpleMessage(
      "邮箱中收到多次登录失败警报",
    ),
    "repeatedRefreshingAddsTraffic": MessageLookupByLibrary.simpleMessage(
      "反复刷新会增加流量，请等待服务负责人发布更新。",
    ),
    "replayTheDecisionSpotQuestions": MessageLookupByLibrary.simpleMessage(
      "重玩决策判断题目 1 次。",
    ),
    "replayTheDecisionSpotQuestions2": MessageLookupByLibrary.simpleMessage(
      "重玩决策判断题目 5 次。",
    ),
    "replayTheDecisionSpotQuestions3": MessageLookupByLibrary.simpleMessage(
      "重玩决策判断题目 10 次。",
    ),
    "replayTheDecisionSpotQuestions4": MessageLookupByLibrary.simpleMessage(
      "重玩决策判断题目 50 次。",
    ),
    "replayTheDecisionSpotQuestions5": MessageLookupByLibrary.simpleMessage(
      "重玩决策判断题目 100 次。",
    ),
    "replayTheDecisionSpotQuestions6": MessageLookupByLibrary.simpleMessage(
      "重玩决策判断题目 200 次。",
    ),
    "replayTodaysSet": MessageLookupByLibrary.simpleMessage("重玩今日题组"),
    "reply": MessageLookupByLibrary.simpleMessage("回复"),
    "replyOnInstagramAskingIf": MessageLookupByLibrary.simpleMessage(
      "在 Instagram 上回复问对方是不是本人",
    ),
    "replyStopToTheVerification": MessageLookupByLibrary.simpleMessage(
      "向验证短信回复 STOP",
    ),
    "replyWithTheCodeWe": MessageLookupByLibrary.simpleMessage(
      "回复我们发给你的验证码以阻止账号关闭。",
    ),
    "reportAndDeleteTheSuspicious": MessageLookupByLibrary.simpleMessage(
      "举报并删除可疑信息",
    ),
    "reportAnyFakeAccountsImpersonating": MessageLookupByLibrary.simpleMessage(
      "向平台举报冒充你的假账号",
    ),
    "reportTheFakeOrHacked": MessageLookupByLibrary.simpleMessage(
      "向社交平台举报假账号或被盗账号",
    ),
    "requestsForPasswordsOrSixdigit": MessageLookupByLibrary.simpleMessage(
      "索要密码或六位数 OTP 验证码",
    ),
    "reset": MessageLookupByLibrary.simpleMessage("重置"),
    "resetFilters": MessageLookupByLibrary.simpleMessage("重置筛选"),
    "resetToCurrentMonth": MessageLookupByLibrary.simpleMessage("重置为当前月份"),
    "resetYourDeviceIfThe": MessageLookupByLibrary.simpleMessage(
      "若应用无法卸载，请恢复设备出厂设置",
    ),
    "respondWithoutPanic": MessageLookupByLibrary.simpleMessage("沉着应对不慌乱"),
    "restartTheRouterAndCheck": MessageLookupByLibrary.simpleMessage(
      "重启路由器并再次查看列表。",
    ),
    "restartYourRouterIfA": MessageLookupByLibrary.simpleMessage(
      "如果是针对家庭 IP 的洪水攻击，可重启路由器",
    ),
    "result": MessageLookupByLibrary.simpleMessage("结果"),
    "retry": MessageLookupByLibrary.simpleMessage("重试"),
    "retryBonus": MessageLookupByLibrary.simpleMessage("重试奖励"),
    "retryLoading": MessageLookupByLibrary.simpleMessage("重新加载"),
    "retryXp": MessageLookupByLibrary.simpleMessage("重试保存经验值"),
    "reviewExpert": MessageLookupByLibrary.simpleMessage("复习专家"),
    "reviewLegend": MessageLookupByLibrary.simpleMessage("复习传奇"),
    "reviewMaster": MessageLookupByLibrary.simpleMessage("复习大师"),
    "reviewRecentSigninsAndTell": MessageLookupByLibrary.simpleMessage(
      "查看近期登录记录并告知可信长辈。",
    ),
    "reviewRegular": MessageLookupByLibrary.simpleMessage("复习常客"),
    "reviewStarter": MessageLookupByLibrary.simpleMessage("复习新手"),
    "reviewTheRouterListAnd": MessageLookupByLibrary.simpleMessage(
      "查看路由器设备列表，必要时寻求帮助。",
    ),
    "reviewVeteran": MessageLookupByLibrary.simpleMessage("复习老手"),
    "reviewWhichDevicesAreConnected": MessageLookupByLibrary.simpleMessage(
      "检查哪些设备连接到了你的 Wi-Fi",
    ),
    "reviewWhoCanSeeYour": MessageLookupByLibrary.simpleMessage(
      "检查谁可以看到你的好友列表和被标记的照片",
    ),
    "riskLevel": MessageLookupByLibrary.simpleMessage("风险等级"),
    "rm500GiftCardPrize": MessageLookupByLibrary.simpleMessage(
      "你赢得了 RM500 礼品卡！请在 10 分钟内领取奖品：[链接]",
    ),
    "rm80RegistrationFeeByEwallet": MessageLookupByLibrary.simpleMessage(
      "RM80 注册费即可保留名额。",
    ),
    "roundComplete": MessageLookupByLibrary.simpleMessage("本轮完成！"),
    "roundComplete2": MessageLookupByLibrary.simpleMessage("本轮已完成"),
    "routerSecurity": MessageLookupByLibrary.simpleMessage("路由器安全"),
    "runACaptureToolTo": MessageLookupByLibrary.simpleMessage(
      "运行抓包工具监听附近的无线流量",
    ),
    "runAFullSecurityScan": MessageLookupByLibrary.simpleMessage(
      "使用可信杀毒软件进行全面安全扫描",
    ),
    "runAutomatedScriptsToTest": MessageLookupByLibrary.simpleMessage(
      "运行自动化脚本快速测试常见密码",
    ),
    "runSilentlyInTheBackground": MessageLookupByLibrary.simpleMessage(
      "安装后在后台静默运行",
    ),
    "safe": MessageLookupByLibrary.simpleMessage("安全"),
    "safe2": MessageLookupByLibrary.simpleMessage("安全"),
    "saferMoveOpenTheOfficial": MessageLookupByLibrary.simpleMessage(
      "更安全的做法：自己打开官方应用",
    ),
    "safetyExpert": MessageLookupByLibrary.simpleMessage("安全专家"),
    "satSun": MessageLookupByLibrary.simpleMessage("周六 - 周日"),
    "saveAnyExposedPasswordsOr": MessageLookupByLibrary.simpleMessage(
      "保存任何暴露的密码或账号令牌",
    ),
    "saveTheAlertAndCheck": MessageLookupByLibrary.simpleMessage(
      "保存警报并观察是否再次发生。",
    ),
    "saveTheAlertDetailsAnd": MessageLookupByLibrary.simpleMessage(
      "保存警报详情并记录卡顿开始的时间",
    ),
    "saveTheAlertDetailsFor": MessageLookupByLibrary.simpleMessage(
      "保存警报详情以便排查",
    ),
    "savedBrowserPasswordsAndSession": MessageLookupByLibrary.simpleMessage(
      "浏览器保存的密码和会话 Cookie",
    ),
    "savedDailyTaskProgressIs": MessageLookupByLibrary.simpleMessage(
      "已保存的每日任务进度无效。",
    ),
    "savedExperienceProgressIsInvalid": MessageLookupByLibrary.simpleMessage(
      "已保存的经验进度无效。",
    ),
    "savedKnowledgeAssessmentProgressIs": MessageLookupByLibrary.simpleMessage(
      "已保存的知识评估进度无效。",
    ),
    "savedPaymentCardsGameItems": MessageLookupByLibrary.simpleMessage(
      "已保存的银行卡、游戏道具或奖励",
    ),
    "savedThreatLibraryProgressIs": MessageLookupByLibrary.simpleMessage(
      "已保存的威胁库进度无效。",
    ),
    "savedToLibrary": MessageLookupByLibrary.simpleMessage("已存入知识库！"),
    "savingAnswer": MessageLookupByLibrary.simpleMessage("正在保存…"),
    "savingProgress": MessageLookupByLibrary.simpleMessage("正在保存进度..."),
    "savingXp": MessageLookupByLibrary.simpleMessage("正在保存经验值…"),
    "savingYourPasswordsInsideA": MessageLookupByLibrary.simpleMessage(
      "把密码保存在公开的记事本应用中",
    ),
    "scamMessagesThatMentionYour": MessageLookupByLibrary.simpleMessage(
      "诈骗信息中提到你真实的学校、城市或朋友",
    ),
    "scamOrSuspicious": MessageLookupByLibrary.simpleMessage("诈骗或可疑"),
    "scamResilience": MessageLookupByLibrary.simpleMessage("防诈韧性"),
    "scamSignalLab": MessageLookupByLibrary.simpleMessage("诈骗信号实验室"),
    "scammersRegisterDomainsLikePaypa1com":
        MessageLookupByLibrary.simpleMessage(
          "骗子会注册像 paypa1.com 或 Maybank-secure.net 这样乍看之下很像真的域名。",
        ),
    "scammersUseStolenCardInfo": MessageLookupByLibrary.simpleMessage(
      "骗子会在几分钟内使用被盗卡片信息，因此立即冻结卡片能阻止未经授权的扣款。",
    ),
    "scanDownloadedFilesBeforeOpening": MessageLookupByLibrary.simpleMessage(
      "打开下载的文件前先进行扫描",
    ),
    "scanEngine": MessageLookupByLibrary.simpleMessage("扫描引擎"),
    "scanEngine2": MessageLookupByLibrary.simpleMessage("扫描引擎"),
    "scanEngineTooltip": MessageLookupByLibrary.simpleMessage("用于评估这条信息的引擎。"),
    "scanTheSourceDeviceBack": MessageLookupByLibrary.simpleMessage(
      "未经允许反向扫描来源设备。",
    ),
    "scanningOpenPortsOnA": MessageLookupByLibrary.simpleMessage(
      "扫描家用路由器的开放端口",
    ),
    "schoolIt": MessageLookupByLibrary.simpleMessage("学校 IT"),
    "schoolItNotice": MessageLookupByLibrary.simpleMessage("学校 IT 通知"),
    "schoolPortalExpectedNotice": MessageLookupByLibrary.simpleMessage(
      "学校门户 · 预期通知",
    ),
    "schoolRoboticsClub": MessageLookupByLibrary.simpleMessage("学校机器人俱乐部"),
    "scienceExhibitionMessage": MessageLookupByLibrary.simpleMessage(
      "大家好：\n\n科学展览将于本周五上午 9:00 在主礼堂开始。请在上午 8:30 前携带打印海报到展位布置。\n\n届时见，\n李老师",
    ),
    "scoreCalculation": MessageLookupByLibrary.simpleMessage("分数计算"),
    "searchForThePrizeOffer": MessageLookupByLibrary.simpleMessage(
      "回复前先搜索该中奖优惠信息。",
    ),
    "searchOnlineForUnpatchedFlaws": MessageLookupByLibrary.simpleMessage(
      "在网上搜索该版本中尚未修补的漏洞",
    ),
    "searchTheAppNameBefore": MessageLookupByLibrary.simpleMessage(
      "做决定前先搜索该应用名称。",
    ),
    "searchYourPublicSocialMedia": MessageLookupByLibrary.simpleMessage(
      "检索你的公开社交媒体主页和被标记的照片",
    ),
    "secondChance": MessageLookupByLibrary.simpleMessage("二次机会"),
    "seeMyScore": MessageLookupByLibrary.simpleMessage("查看我的分数"),
    "seeResults": MessageLookupByLibrary.simpleMessage("查看结果"),
    "seeWhichWebsitesAndApps": MessageLookupByLibrary.simpleMessage(
      "查看你正在访问哪些网站和应用",
    ),
    "sellWorkingAccountLoginsOnline": MessageLookupByLibrary.simpleMessage(
      "在网上售卖可用的账号登录凭证",
    ),
    "semakSumberRasmiYangBerkaitan": MessageLookupByLibrary.simpleMessage(
      "转发前请先核查相关官方渠道。",
    ),
    "senarioSeterusnya": MessageLookupByLibrary.simpleMessage("下一个场景"),
    "sendAFakeWeddingInvite": MessageLookupByLibrary.simpleMessage(
      "发送虚假婚礼请柬、快递应用或游戏修改版文件",
    ),
    "sendALinkWithAn": MessageLookupByLibrary.simpleMessage("发送附带紧急警告或免费奖励的链接"),
    "sendAMassiveBurstOf": MessageLookupByLibrary.simpleMessage(
      "发送海量突发的虚假流量或请求",
    ),
    "sendAttackTrafficBackAt": MessageLookupByLibrary.simpleMessage(
      "向来源 IP 发回攻击流量",
    ),
    "sendExtraRequestsToTest": MessageLookupByLibrary.simpleMessage(
      "发送额外请求来测试该网站。",
    ),
    "sendItToAnyoneAsking": MessageLookupByLibrary.simpleMessage(
      "发给任何要求你验证的人。",
    ),
    "sendQrCodesInEmails": MessageLookupByLibrary.simpleMessage(
      "在声称你中奖的邮件或聊天中发送二维码",
    ),
    "sendQuickDiscoveryPingsAcross": MessageLookupByLibrary.simpleMessage(
      "在局域网内发送快速探测 ping",
    ),
    "sendTestPacketsToMany": MessageLookupByLibrary.simpleMessage(
      "向大量网络端口发送测试数据包",
    ),
    "sendUsYourPasswordBy": MessageLookupByLibrary.simpleMessage(
      "请通过信息发送你的密码以保持账号正常。",
    ),
    "sendYourPasswordToProtect": MessageLookupByLibrary.simpleMessage(
      "发送密码以保护账号。",
    ),
    "sendingAFakeParcelDelivery": MessageLookupByLibrary.simpleMessage(
      "通过短信发送虚假快递链接",
    ),
    "september": MessageLookupByLibrary.simpleMessage("九月"),
    "septemberShort": MessageLookupByLibrary.simpleMessage("9月"),
    "serviceFingerprinting": MessageLookupByLibrary.simpleMessage("服务指纹识别"),
    "serviceFingerprintingGoesOneStep": MessageLookupByLibrary.simpleMessage(
      "服务指纹识别比端口扫描更进一步，会检测设备上运行的应用确切名称和版本号。",
    ),
    "sessionComplete": MessageLookupByLibrary.simpleMessage("本轮已完成"),
    "settings": MessageLookupByLibrary.simpleMessage("设置"),
    "severalLocalDeviceAddressesShow": MessageLookupByLibrary.simpleMessage(
      "多个本地设备地址同时出现",
    ),
    "shadowSentinel": MessageLookupByLibrary.simpleMessage("暗影哨兵"),
    "shadyBrowserExtensionsAskingTo": MessageLookupByLibrary.simpleMessage(
      "要求读取所有网站数据的可疑浏览器扩展程序可能会窃听你的密码和会话 Cookie。",
    ),
    "shareOfAlertsAcrossSix": MessageLookupByLibrary.simpleMessage(
      "六类威胁及其他警报的占比分布",
    ),
    "shareOfAnswers": m27,
    "shareTheCodeToKeep": MessageLookupByLibrary.simpleMessage("分享验证码以保持账号开启。"),
    "shareTheLoginPortIn": MessageLookupByLibrary.simpleMessage("在公开群聊中分享登录端口"),
    "sharpEye": MessageLookupByLibrary.simpleMessage("敏锐眼力"),
    "shopeeRewards": MessageLookupByLibrary.simpleMessage("Shopee 奖励"),
    "shortenedLinksOrUnexpectedAttachments":
        MessageLookupByLibrary.simpleMessage("短链接或意外附件"),
    "showAFakeLoginOr": MessageLookupByLibrary.simpleMessage(
      "展示看似真实的虚假登录或付款页面",
    ),
    "signInThroughTheLink": MessageLookupByLibrary.simpleMessage("通过信息中的链接登录。"),
    "signInUsingTheMessage": MessageLookupByLibrary.simpleMessage(
      "使用信息中的链接登录以取消。",
    ),
    "signOutAllUnknownSessions": MessageLookupByLibrary.simpleMessage(
      "在账号设置中退出所有未知会话",
    ),
    "signalSpotter": MessageLookupByLibrary.simpleMessage("信号侦察员"),
    "signinNoticesFromAStrange": MessageLookupByLibrary.simpleMessage(
      "来自陌生城市或陌生设备的登录通知",
    ),
    "silaBawaKalkulatorUntukKelas": MessageLookupByLibrary.simpleMessage(
      "请带计算器来上明天的数学课。",
    ),
    "simulasiLatihanSahajaVersiIni": MessageLookupByLibrary.simpleMessage(
      "仅限练习模拟器：此版本不使用实时 ",
    ),
    "smallDeliveryFeesFromRandom": MessageLookupByLibrary.simpleMessage(
      "陌生号码索要小额派送费是典型的银行卡诈骗，请改在官方快递应用内查询包裹物流。",
    ),
    "smallFeePaymentsThatCapture": MessageLookupByLibrary.simpleMessage(
      "套取银行卡信息的小额付款",
    ),
    "smishingCombinesSmsAndPhishing": MessageLookupByLibrary.simpleMessage(
      "Smishing 结合了 SMS 与钓鱼攻击，通过短信而非电子邮件针对受害者。",
    ),
    "sneakInThroughAMalicious": MessageLookupByLibrary.simpleMessage(
      "通过恶意邮件附件或虚假下载潜入",
    ),
    "snortDetection": MessageLookupByLibrary.simpleMessage("Snort 检测"),
    "someLessonsCoverTheCurrent": MessageLookupByLibrary.simpleMessage(
      "部分课程涵盖当前项目的示例。Snort 还可依据其他已配置的规则生成警报，级别名称与应对方式由生效规则和项目配置决定。",
    ),
    "someoneOnTheNetworkIs": MessageLookupByLibrary.simpleMessage(
      "网络中有人正在检查哪些设备处于活跃状态以及哪些端口开放。这一早期步骤有助于攻击者在发起正式攻击前寻找薄弱点。",
    ),
    "someoneSaysTheyFoundYour": MessageLookupByLibrary.simpleMessage(
      "有人声称捡到了你的设备，并要求你安装一款应用。",
    ),
    "someoneSendsAnApkOr": MessageLookupByLibrary.simpleMessage(
      "有人在聊天应用中发来 APK 或安装包文件",
    ),
    "sort6ScenariosSafeOr": MessageLookupByLibrary.simpleMessage(
      "对 6 个场景分类：安全或可疑",
    ),
    "sourceIp": MessageLookupByLibrary.simpleMessage("源 IP"),
    "sourcePort": MessageLookupByLibrary.simpleMessage("源端口"),
    "spotDevicesBeingDiscoveredOn": MessageLookupByLibrary.simpleMessage(
      "发现网络中正在被探测的设备",
    ),
    "spotDevicesThatShareFiles": MessageLookupByLibrary.simpleMessage(
      "发现公开共享文件或信息的设备",
    ),
    "spotFriendsAndFamilyNames": MessageLookupByLibrary.simpleMessage(
      "收集亲友姓名用于冒充",
    ),
    "spotOutdatedOrPoorlyProtected": MessageLookupByLibrary.simpleMessage(
      "发现版本过旧或防护薄弱的服务",
    ),
    "spotRepeatedAttemptsToGet": MessageLookupByLibrary.simpleMessage(
      "发现反复尝试登录账号的行为",
    ),
    "spotRiskyAppFilesSent": MessageLookupByLibrary.simpleMessage(
      "识别应用商店之外发送的高风险安装包",
    ),
    "spotScamMessages": MessageLookupByLibrary.simpleMessage("识别诈骗信息"),
    "spreadToConnectedUsbDrives": MessageLookupByLibrary.simpleMessage(
      "扩散至连接的 U 盘或通讯录",
    ),
    "spyOnUnencryptedTrafficOver": MessageLookupByLibrary.simpleMessage(
      "窃听共享 Wi-Fi 上未加密的流量",
    ),
    "startTimeOfThisGrouped": MessageLookupByLibrary.simpleMessage(
      "此分组攻击活动的开始时间。",
    ),
    "startWithYourMainEmail": MessageLookupByLibrary.simpleMessage(
      "优先处理主力邮箱和银行账户",
    ),
    "statsDetailWithPartial": m28,
    "statsDetailWithoutPartial": m29,
    "status": MessageLookupByLibrary.simpleMessage("状态"),
    "status2": MessageLookupByLibrary.simpleMessage("状态"),
    "stayAlert": MessageLookupByLibrary.simpleMessage("保持警惕"),
    "steadyGuardian": MessageLookupByLibrary.simpleMessage("稳健守护者"),
    "stealSessionCookiesToHijack": MessageLookupByLibrary.simpleMessage(
      "窃取会话 Cookie 以劫持活跃账号",
    ),
    "stealWhateverDetailsYouType": MessageLookupByLibrary.simpleMessage(
      "窃取你在表单中输入的任何信息",
    ),
    "stealingYourFullCardNumber": MessageLookupByLibrary.simpleMessage(
      "窃取你的完整卡号和安全码（CVV）",
    ),
    "stepsThatCanHelpReduce": MessageLookupByLibrary.simpleMessage(
      "有助于降低此类威胁风险的步骤。",
    ),
    "stillWaitingForAlertData": MessageLookupByLibrary.simpleMessage(
      "仍在等待警报数据",
    ),
    "stillWaitingForThreatLogs": MessageLookupByLibrary.simpleMessage(
      "仍在等待威胁日志",
    ),
    "stopBotsReusingLeakedPasswords": MessageLookupByLibrary.simpleMessage(
      "阻止机器人将泄露密码套用到你的账号上",
    ),
    "stopMessagingTheSuspiciousAccount": MessageLookupByLibrary.simpleMessage(
      "立即停止与该可疑账号通信",
    ),
    "stopReplyingAndDoNot": MessageLookupByLibrary.simpleMessage(
      "停止回复，也不要点击任何链接",
    ),
    "storeUniquePasswordsInA": MessageLookupByLibrary.simpleMessage(
      "将各不相同的密码保存在可信的密码管理器中",
    ),
    "strangePopupAdsOrBrowser": MessageLookupByLibrary.simpleMessage(
      "奇怪的弹窗广告或浏览器主页被篡改",
    ),
    "streamingPaymentMessage": MessageLookupByLibrary.simpleMessage(
      "你好：\n\n你的每月流媒体付款失败，套餐已暂停。请在此更新信用卡信息，以避免滞纳费：[链接]\n\n支持团队，\nStreamFlix 账务部",
    ),
    "strongProtection": MessageLookupByLibrary.simpleMessage("防护稳固"),
    "studentGrantMessage": MessageLookupByLibrary.simpleMessage(
      "学生你好：\n\n你符合 RM1,500 青年教育助学金资格！要领取资金，请今天回复并附上身份证清晰照片和银行卡号。\n\n此致，\n学生助学金委员会",
    ),
    "suaraYangDikenaliBolehDitiru": MessageLookupByLibrary.simpleMessage(
      "熟悉的声音可以被克隆，仅凭声音不能证明身份",
    ),
    "submitAnswer": MessageLookupByLibrary.simpleMessage("提交答案"),
    "suddenDeviceLagOverheatingOr": MessageLookupByLibrary.simpleMessage(
      "设备突然卡顿、过热或耗电过快",
    ),
    "suddenExtremeLagOrTotal": MessageLookupByLibrary.simpleMessage(
      "突然出现极度卡顿或服务完全中断",
    ),
    "sundayShort": MessageLookupByLibrary.simpleMessage("周日"),
    "suspicious": MessageLookupByLibrary.simpleMessage("可疑"),
    "suspicious2": MessageLookupByLibrary.simpleMessage("可疑"),
    "suspiciousActivityThatDeservesCareful":
        MessageLookupByLibrary.simpleMessage("值得密切关注的异常活动。"),
    "suspiciousLinksOrScamMessage": MessageLookupByLibrary.simpleMessage(
      "检测到可疑链接或诈骗信息模式。攻击者常伪造银行、快递应用或朋友的紧急警报来窃取登录凭证和钱财。",
    ),
    "suspiciousMessageAnalysis": MessageLookupByLibrary.simpleMessage("可疑信息分析"),
    "suspiciousMessageRiskAnalysis": MessageLookupByLibrary.simpleMessage(
      "可疑信息风险分析",
    ),
    "suspiciousSignals": MessageLookupByLibrary.simpleMessage("可疑信号"),
    "swipe1000SwipeSafetyScenarios": MessageLookupByLibrary.simpleMessage(
      "滑动 1,000 个安全场景。",
    ),
    "swipe100SwipeSafetyScenarios": MessageLookupByLibrary.simpleMessage(
      "滑动 100 个安全场景。",
    ),
    "swipe10SwipeSafetyScenarios": MessageLookupByLibrary.simpleMessage(
      "滑动 10 个安全场景。",
    ),
    "swipe500SwipeSafetyScenarios": MessageLookupByLibrary.simpleMessage(
      "滑动 500 个安全场景。",
    ),
    "swipe50SwipeSafetyScenarios": MessageLookupByLibrary.simpleMessage(
      "滑动 50 个安全场景。",
    ),
    "swipeCardAnswers": MessageLookupByLibrary.simpleMessage("滑动卡片作答记录"),
    "swipeCardGame": MessageLookupByLibrary.simpleMessage("滑动卡片游戏"),
    "swipeCardGame2": MessageLookupByLibrary.simpleMessage("滑动卡片游戏"),
    "swipeChampion": MessageLookupByLibrary.simpleMessage("滑动冠军"),
    "swipeCount": m30,
    "swipeLeftForSafeOr": MessageLookupByLibrary.simpleMessage(
      "向左滑动表示安全，向右滑动表示可疑",
    ),
    "swipeLegend": MessageLookupByLibrary.simpleMessage("滑动传奇"),
    "swipeMaster": MessageLookupByLibrary.simpleMessage("滑动大师"),
    "swipeRegular": MessageLookupByLibrary.simpleMessage("滑动常客"),
    "swipeVeteran": MessageLookupByLibrary.simpleMessage("滑动老手"),
    "switchToYourMobileData": MessageLookupByLibrary.simpleMessage(
      "改用移动数据或个人热点",
    ),
    "switchYourSocialMediaAccounts": MessageLookupByLibrary.simpleMessage(
      "将社交媒体账号设为私密",
    ),
    "tabletPrizeMessage": MessageLookupByLibrary.simpleMessage(
      "你是今天的幸运访客。请输入家庭地址领取新平板电脑。",
    ),
    "takeAPhotoOfThe": MessageLookupByLibrary.simpleMessage(
      "拍下勒索界面照片，并向可信长辈或 IT 支持报告",
    ),
    "takeAnotherLook": MessageLookupByLibrary.simpleMessage("再仔细看看"),
    "takeOverMultipleAccountsOwned": MessageLookupByLibrary.simpleMessage(
      "接管同一名用户的多个账号",
    ),
    "tangguhkanPemindahanWangHubungiSepupu":
        MessageLookupByLibrary.simpleMessage("暂缓转账。请直接联系你的表亲或其他家人 "),
    "tangkapanSkrinYangDikongsiSemula": MessageLookupByLibrary.simpleMessage(
      "转发的截图声称每位公民",
    ),
    "tapTheLinkAndEnter": MessageLookupByLibrary.simpleMessage(
      "点击链接并输入账户 PIN 码。",
    ),
    "tapToChooseThisAnswer": MessageLookupByLibrary.simpleMessage("点击选择此答案。"),
    "tapToExpandOrCollapse": MessageLookupByLibrary.simpleMessage(
      "点击展开或折叠此部分。",
    ),
    "targetAccountsWithoutLoginAttempt": MessageLookupByLibrary.simpleMessage(
      "针对没有登录次数限制的账号",
    ),
    "tellSchoolItThatThe": MessageLookupByLibrary.simpleMessage(
      "向学校 IT 反映网站无法访问。",
    ),
    "tellTheNetworkOwnerOr": MessageLookupByLibrary.simpleMessage(
      "告知网络所有者或管理员",
    ),
    "tellTheServiceOwnerAnd": MessageLookupByLibrary.simpleMessage(
      "通知服务负责人，并避免反复刷新页面。",
    ),
    "tellTheServiceProviderOr": MessageLookupByLibrary.simpleMessage(
      "告知服务提供商或网络管理员",
    ),
    "tellTheShopStaffOr": MessageLookupByLibrary.simpleMessage(
      "将假贴纸情况告知店员或大楼管理方",
    ),
    "tellTheTeamAndKeep": MessageLookupByLibrary.simpleMessage("通知团队并保留相关日志。"),
    "temporaryBansMakeYourWifi": MessageLookupByLibrary.simpleMessage(
      "临时封锁能让 Wi-Fi 下载更快",
    ),
    "textScam": MessageLookupByLibrary.simpleMessage("信息诈骗"),
    "textbasedScam": MessageLookupByLibrary.simpleMessage("短信/信息诈骗"),
    "textbasedScam2": MessageLookupByLibrary.simpleMessage("信息诈骗"),
    "textbasedScamDetected": MessageLookupByLibrary.simpleMessage("检测到信息诈骗"),
    "theAccountHasASlightly": MessageLookupByLibrary.simpleMessage(
      "该账号的用户名略有改动，或近期动态很少",
    ),
    "theAlertDetectedABurst": MessageLookupByLibrary.simpleMessage(
      "警报检测到突发流量，可能导致设备或服务变慢或离线。它主要影响可用性而非个人文件，但异常飙升仍值得关注。",
    ),
    "theAlertDetectedActivityLooking": MessageLookupByLibrary.simpleMessage(
      "警报检测到正在网络中寻找会响应的设备。这可能只是有人在摸清在线设备，请将其视为早期预警而非已遭入侵的证明。",
    ),
    "theAlertDetectedChecksFor": MessageLookupByLibrary.simpleMessage(
      "警报检测到对开放网络端口的探测，这可能暴露设备上运行的服务。这通常是值得留意核查的早期侦察，即便目前尚未发生入侵。",
    ),
    "theAlertDetectedRepeatedAttempts": MessageLookupByLibrary.simpleMessage(
      "警报检测到反复尝试猜测登录密码的行为。密码薄弱或重复使用是主要风险，请检查账号动态并加强登录防护。",
    ),
    "theAlertMatchedALink": MessageLookupByLibrary.simpleMessage(
      "警报匹配到与网络钓鱼相关的链接模式。虚假页面可能仿冒可信网站以窃取密码、银行卡信息或个人资料，在核实前请将其视为高风险。",
    ),
    "theAlertMatchedAMessage": MessageLookupByLibrary.simpleMessage(
      "警报匹配到与短信或聊天诈骗相关的信息模式。诈骗信息可能伪造银行或快递通知催促你付款或分享验证码，行动前请务必核实。",
    ),
    "theAppAsksForSms": MessageLookupByLibrary.simpleMessage(
      "应用索要与其功能无关的短信或无障碍权限",
    ),
    "theAttemptsWereLoggedFor": MessageLookupByLibrary.simpleMessage(
      "这些尝试已被记录下来供人员核查。",
    ),
    "theDailyChallengeProgressCould": MessageLookupByLibrary.simpleMessage(
      "无法保存每日挑战进度。",
    ),
    "theDeviceWasDefinitelyTaken": MessageLookupByLibrary.simpleMessage(
      "该设备肯定已被接管控制。",
    ),
    "theFirewallMayHaveBlocked": MessageLookupByLibrary.simpleMessage(
      "防火墙可能已拦截了部分尝试。",
    ),
    "theIpAddressThatInitiated": MessageLookupByLibrary.simpleMessage(
      "发起连接的 IP 地址。",
    ),
    "theItTeamSaysIt": MessageLookupByLibrary.simpleMessage(
      "IT 团队表示在公布的维护窗口期间正在检查哪些学校设备在线。",
    ),
    "theLocalIpAddressThat": MessageLookupByLibrary.simpleMessage(
      "接收连接的本地 IP 地址。",
    ),
    "theMessageMentionsSendingMoney": MessageLookupByLibrary.simpleMessage(
      "该信息提到了汇款或银行转账。",
    ),
    "thePreviewLinkLooksStrange": MessageLookupByLibrary.simpleMessage(
      "扫码后预览链接显得奇怪或拼写有误",
    ),
    "thePromotionPointsToA": MessageLookupByLibrary.simpleMessage(
      "该推广指向已知的学校门户，不索要隐私信息也不催促行动。",
    ),
    "theRawFieldsRecordedWith": MessageLookupByLibrary.simpleMessage(
      "随此警报记录的原始字段。",
    ),
    "theRecordedPathAndConnection": MessageLookupByLibrary.simpleMessage(
      "此次事件的已记录路径与连接详情。",
    ),
    "theSchoolWebsiteIsUnavailable": MessageLookupByLibrary.simpleMessage(
      "据通报出现故障期间，学校网站无法访问。",
    ),
    "theServiceMayBeSlower": MessageLookupByLibrary.simpleMessage("服务可能比平时更慢。"),
    "theSwipeGameAnswerWas": MessageLookupByLibrary.simpleMessage("滑动游戏作答未保存。"),
    "theTotalNumberOfAlerts": MessageLookupByLibrary.simpleMessage(
      "归入此次攻击的警报总数。",
    ),
    "theTrafficMayKnockThe": MessageLookupByLibrary.simpleMessage(
      "这些流量可能导致服务离线。",
    ),
    "theUrgentThreatAndUnexpected": MessageLookupByLibrary.simpleMessage(
      "紧急威胁和意外的登录链接都是警示信号，虚假页面可能试图收集你的密码。",
    ),
    "thereWereRepeatedFailedSignin": MessageLookupByLibrary.simpleMessage(
      "存在多次并非由你发起的登录失败尝试。",
    ),
    "theyOnlyLoadOnOlder": MessageLookupByLibrary.simpleMessage("只在较旧的台式电脑上加载"),
    "theyRefuseToAnswerA": MessageLookupByLibrary.simpleMessage(
      "对方拒绝接听简短语音电话并催促你赶快",
    ),
    "theyUseBrightColorsOn": MessageLookupByLibrary.simpleMessage(
      "在每个登录按钮上使用亮色",
    ),
    "theyUseLookalikeDomainNames": MessageLookupByLibrary.simpleMessage(
      "使用带有细微拼写差异的仿冒域名",
    ),
    "thisCheckIsExpectedAnd": MessageLookupByLibrary.simpleMessage(
      "这是计划维护窗口内由已确认 IT 团队执行的预期检查，设备发现本身并不一定有害。",
    ),
    "thisConfirmationMatchesAnExpected": MessageLookupByLibrary.simpleMessage(
      "这条确认信息与预期的活动报名一致，且未在网路上索要任何敏感信息。",
    ),
    "thisExpectedNoticeFromA": MessageLookupByLibrary.simpleMessage(
      "这是来自熟悉老师的预期通知，活动信息明确，不会催促你点链接或透露隐私信息。",
    ),
    "thisIsACasualMessage": MessageLookupByLibrary.simpleMessage(
      "这是朋友之间关于日常安排的随意聊天信息，不涉及转账、验证码或链接。",
    ),
    "thisIsANormalInapp": MessageLookupByLibrary.simpleMessage(
      "这是一条常规的应用内功能提示，引导你查看自己的菜单设置，不涉及外部下载或紧急威胁。",
    ),
    "thisIsANormalMessage": MessageLookupByLibrary.simpleMessage(
      "这是同学关于正在进行的小组作业的普通信息，没有可疑附件、紧迫感或登录请求。",
    ),
    "thisIsANormalReminder": MessageLookupByLibrary.simpleMessage(
      "这是一条普通提醒，没有紧急威胁、付款请求或可疑链接。",
    ),
    "thisIsAStandardCookie": MessageLookupByLibrary.simpleMessage(
      "这是普通网站上的标准 Cookie 提示，不要求下载文件或输入密码。",
    ),
    "thisIsAnExpectedMessage": MessageLookupByLibrary.simpleMessage(
      "这是来自已知联系人的预期信息，没有可疑请求或链接。",
    ),
    "thisLooksConsistentWithA": MessageLookupByLibrary.simpleMessage(
      "这符合正常的班级通知特征。如果出现任何 ",
    ),
    "thisNormalReminderComesFrom": MessageLookupByLibrary.simpleMessage(
      "这条普通提醒来自学校官方邮箱，建议线下办理且不索要链接或密码。",
    ),
    "thisNoticeDoesNotDemand": MessageLookupByLibrary.simpleMessage(
      "这条通知不要求付款或提供私密验证码，且引导你前往平时使用的应用而非未知链接。",
    ),
    "thisProjectGroupsDetectedActivity": MessageLookupByLibrary.simpleMessage(
      "本项目将检测到的活动分为三个级别：第 1 级记录严重程度较低的侦察行为，如端口探测；第 2 级突出信息诈骗等模式；第 3 级代表洪水攻击等严重程度较高的活动，此时 IPS 可能会拦截流量。请结合警报详情与拦截状态一起查看。",
    ),
    "thisRoutineReminderGivesClear": MessageLookupByLibrary.simpleMessage(
      "这条常规提醒提供了清晰信息，且不会要求你点击链接、付款或分享隐私信息。",
    ),
    "thisScenarioIsSafe": MessageLookupByLibrary.simpleMessage("此场景是安全的。"),
    "thisScenarioIsSuspicious": MessageLookupByLibrary.simpleMessage(
      "此场景是可疑的。",
    ),
    "thisThreatWasDetectedAnd": MessageLookupByLibrary.simpleMessage(
      "该威胁已被检测并记录。",
    ),
    "threatAnalytics": MessageLookupByLibrary.simpleMessage("威胁分析"),
    "threatAuthority": MessageLookupByLibrary.simpleMessage("威胁研判专家"),
    "threatDetails": MessageLookupByLibrary.simpleMessage("威胁详情"),
    "threatDetected": MessageLookupByLibrary.simpleMessage("检测到威胁"),
    "threatDetected2": MessageLookupByLibrary.simpleMessage("检测到威胁"),
    "threatDistribution": MessageLookupByLibrary.simpleMessage("威胁分布"),
    "threatHunter": MessageLookupByLibrary.simpleMessage("威胁猎手"),
    "threatLessons": MessageLookupByLibrary.simpleMessage("威胁课程"),
    "threatLevelElevated": MessageLookupByLibrary.simpleMessage("威胁等级升高"),
    "threatLibrary": MessageLookupByLibrary.simpleMessage("威胁库"),
    "threatLibraryProgressCouldNot": MessageLookupByLibrary.simpleMessage(
      "无法保存威胁库进度。",
    ),
    "threatTracker": MessageLookupByLibrary.simpleMessage("威胁追踪者"),
    "threatTrainingCard": MessageLookupByLibrary.simpleMessage("威胁训练卡"),
    "threatType": MessageLookupByLibrary.simpleMessage("威胁类型"),
    "threatsBySeverity": MessageLookupByLibrary.simpleMessage("按严重程度分类的威胁"),
    "throwAwayYourPhoneAnd": MessageLookupByLibrary.simpleMessage("扔掉手机去买一部新的"),
    "tiadaDesakanPautanLuarJangka": MessageLookupByLibrary.simpleMessage(
      "无紧迫感、无意外链接、无转账请求或敏感信息索要",
    ),
    "tiadaSumberAtauTarikhDiberikan": MessageLookupByLibrary.simpleMessage(
      "未提供信息来源或日期",
    ),
    "tier": MessageLookupByLibrary.simpleMessage("级别"),
    "tier1LessDangerousActivity": MessageLookupByLibrary.simpleMessage(
      "第 1 级：危险性较低的活动，例如扫描或侦察。",
    ),
    "tier2SuspiciousActivityThat": MessageLookupByLibrary.simpleMessage(
      "第 2 级：可能涉及诈骗或社会工程学的异常活动。",
    ),
    "tier3HighriskAttackActivity": MessageLookupByLibrary.simpleMessage(
      "第 3 级：可能需要紧急处理的高风险攻击活动。",
    ),
    "tierAssignmentIsAProject": MessageLookupByLibrary.simpleMessage(
      "级别划分仅为项目学习指引，请以实际警报显示的级别为准。",
    ),
    "tierLabel": m31,
    "toBlockYourKeyboardFrom": MessageLookupByLibrary.simpleMessage(
      "为了阻止你的键盘输入",
    ),
    "toChangeYourDesktopWallpaper": MessageLookupByLibrary.simpleMessage(
      "为了更换你的桌面壁纸",
    ),
    "toChangeYourScreenWallpaper": MessageLookupByLibrary.simpleMessage(
      "未经允许更换你的屏幕壁纸",
    ),
    "toCheckTheAppName": MessageLookupByLibrary.simpleMessage("为了查看应用名称和版本号"),
    "toFindOpenServicesAnd": MessageLookupByLibrary.simpleMessage(
      "寻找开放服务和薄弱环节",
    ),
    "toHelpYouSaveMobile": MessageLookupByLibrary.simpleMessage("为了帮你省回复时的流量"),
    "toMakeYouPanicAnd": MessageLookupByLibrary.simpleMessage(
      "为了让你慌乱之下不加思索就点击",
    ),
    "toOverloadASystemSo": MessageLookupByLibrary.simpleMessage(
      "使系统过载导致真实用户无法访问",
    ),
    "toQuietlyCopyYourPrivate": MessageLookupByLibrary.simpleMessage(
      "悄无声息地复制你的私密聊天记录",
    ),
    "toReachNextRank": MessageLookupByLibrary.simpleMessage("距离下一段位："),
    "toShowTheirCustomerService": MessageLookupByLibrary.simpleMessage(
      "为了展示他们客服响应快",
    ),
    "toSpeedUpYourWifi": MessageLookupByLibrary.simpleMessage("加快你的 Wi-Fi 网速"),
    "toStealAllYourPhotos": MessageLookupByLibrary.simpleMessage("立刻偷走你所有的照片"),
    "toYou": MessageLookupByLibrary.simpleMessage("收件人：你"),
    "top": MessageLookupByLibrary.simpleMessage("前排"),
    "totalAlerts": m32,
    "totalEvents": m33,
    "totalHitCount": MessageLookupByLibrary.simpleMessage("总命中次数"),
    "totalScore": MessageLookupByLibrary.simpleMessage("总分："),
    "trafficFromThisSourceIp": MessageLookupByLibrary.simpleMessage(
      "来自此源 IP 的流量已被封锁。",
    ),
    "trafficFromThisSourceIp2": MessageLookupByLibrary.simpleMessage(
      "来自此源 IP 的流量未被封锁。",
    ),
    "transferTheMoneyFirstAnd": MessageLookupByLibrary.simpleMessage("先转账再问"),
    "treatTheClaimAsUnverified": MessageLookupByLibrary.simpleMessage(
      "请将该说法视为未经核实，而非直接认定为真或假。",
    ),
    "trickingAUserIntoSharing": MessageLookupByLibrary.simpleMessage(
      "诱骗用户分享 OTP 验证码",
    ),
    "trustTracker": MessageLookupByLibrary.simpleMessage("可信度追踪者"),
    "trustworthyItems": MessageLookupByLibrary.simpleMessage("可信项目"),
    "tryAgain": MessageLookupByLibrary.simpleMessage("再试一次"),
    "tryAgainLaterWhenThe": MessageLookupByLibrary.simpleMessage("等服务恢复后再试。"),
    "tryThis": m34,
    "tryToBlockOrDisrupt": MessageLookupByLibrary.simpleMessage(
      "尝试阻断或干扰学校网络扫描。",
    ),
    "tryToLogInTo": MessageLookupByLibrary.simpleMessage("尝试登录这台陌生设备。"),
    "tryingThousandsOfPasswordCombinations":
        MessageLookupByLibrary.simpleMessage("自动尝试成千上万种密码组合"),
    "turnOffAutoconnectForOpen": MessageLookupByLibrary.simpleMessage(
      "关闭开放 Wi-Fi 网络的自动连接功能",
    ),
    "turnOffDeviceDiscoveryOn": MessageLookupByLibrary.simpleMessage(
      "在公共 Wi-Fi 上关闭设备发现",
    ),
    "turnOffFileAndDevice": MessageLookupByLibrary.simpleMessage(
      "关闭不需要的文件与设备共享",
    ),
    "turnOffFileSharingAnd": MessageLookupByLibrary.simpleMessage(
      "关闭文件共享和网络发现",
    ),
    "turnOffFileSharingAnd2": MessageLookupByLibrary.simpleMessage(
      "关闭文件共享和网络发现。",
    ),
    "turnOffLiveLocationSharing": MessageLookupByLibrary.simpleMessage(
      "在公开动态中关闭实时位置共享",
    ),
    "turnOffServicesYouDo": MessageLookupByLibrary.simpleMessage("关闭不使用的服务"),
    "turnOffSharingOnPublic": MessageLookupByLibrary.simpleMessage(
      "在公共 Wi-Fi 上关闭共享",
    ),
    "turnOffUnnecessaryBackgroundServices":
        MessageLookupByLibrary.simpleMessage("关闭不必要的后台服务"),
    "turnOffUpnpOnYour": MessageLookupByLibrary.simpleMessage(
      "不需要时关闭家用路由器的 UPnP 功能",
    ),
    "turnOffYourPhoneUntil": MessageLookupByLibrary.simpleMessage("关机到第二天早上"),
    "turnOffYourScreenLock": MessageLookupByLibrary.simpleMessage("关闭锁屏以便更快使用"),
    "turnOnAirplaneModeOr": MessageLookupByLibrary.simpleMessage(
      "开启飞行模式或断开 Wi-Fi 与移动数据",
    ),
    "turnOnAutomaticUpdatesFor": MessageLookupByLibrary.simpleMessage(
      "为应用和操作系统开启自动更新",
    ),
    "turnOnMultifactorAuthentication": MessageLookupByLibrary.simpleMessage(
      "开启多因素身份验证",
    ),
    "turnOnMultifactorAuthenticationOn": MessageLookupByLibrary.simpleMessage(
      "为该账号开启多因素身份验证",
    ),
    "turnOnMultifactorAuthenticationOn2": MessageLookupByLibrary.simpleMessage(
      "在所有社交和聊天应用中开启多因素身份验证",
    ),
    "turnOnMultifactorAuthenticationRight":
        MessageLookupByLibrary.simpleMessage("立即开启多因素身份验证"),
    "turnOnMultifactorSigninAnd": MessageLookupByLibrary.simpleMessage(
      "开启多因素登录，且绝不分享登录验证码",
    ),
    "turnOnYourDeviceFirewall": MessageLookupByLibrary.simpleMessage("开启设备防火墙"),
    "turningOnMultifactorAuthenticationEver":
        MessageLookupByLibrary.simpleMessage("在各处开启多因素身份验证"),
    "twoWifiNetworksWithNearly": MessageLookupByLibrary.simpleMessage(
      "出现两个名称几乎相同的 Wi-Fi 网络",
    ),
    "typeMessage": MessageLookupByLibrary.simpleMessage("输入信息..."),
    "unableToAnalyzeText": MessageLookupByLibrary.simpleMessage("无法分析此文本，请重试。"),
    "unableToLoadAlertCount": MessageLookupByLibrary.simpleMessage("无法加载警报数量"),
    "unableToLoadAnalytics": m35,
    "unableToLoadBadgeProgress": MessageLookupByLibrary.simpleMessage(
      "无法加载徽章进度",
    ),
    "unableToLoadSwipeAnalytics": m36,
    "unableToLoadSwipeSafety": MessageLookupByLibrary.simpleMessage(
      "无法加载滑动安全进度",
    ),
    "unableToReadTextFromClipboard": MessageLookupByLibrary.simpleMessage(
      "无法读取剪贴板中的文本。",
    ),
    "unableToRefreshAnalytics": m37,
    "unblockAnIpAddressFor": MessageLookupByLibrary.simpleMessage(
      "首次解除封锁 IP 地址。",
    ),
    "unblockSourceIp": MessageLookupByLibrary.simpleMessage("解除封锁源 IP"),
    "unblocked": MessageLookupByLibrary.simpleMessage("未拦截"),
    "understandSnortAlerts": MessageLookupByLibrary.simpleMessage(
      "看懂 Snort 警报",
    ),
    "unexpectedLinkAskingYouTo": MessageLookupByLibrary.simpleMessage(
      "要求你立即操作的意外链接",
    ),
    "unexpectedLoginPromptsOnCaptive": MessageLookupByLibrary.simpleMessage(
      "强制门户页面出现意外的登录提示",
    ),
    "unexpectedLoginsOnAnOld": MessageLookupByLibrary.simpleMessage(
      "很少打开的旧账号出现意外登录",
    ),
    "unexpectedNetworkActivity": MessageLookupByLibrary.simpleMessage("异常网络活动"),
    "unexpectedPortChecksCanBe": MessageLookupByLibrary.simpleMessage(
      "意外的端口检查可能是侦察行为，用于探查可能暴露的服务；扫描本身并不证明该设备已入侵成功。",
    ),
    "unexpectedPrizesAndACountdown": MessageLookupByLibrary.simpleMessage(
      "意外中奖和倒计时都是施压套路，请勿打开该链接。",
    ),
    "unexpectedPrizesThatAskFor": MessageLookupByLibrary.simpleMessage(
      "索要钱财或个人信息的意外中奖通知是危险信号，请在官方应用中核实。",
    ),
    "unfamiliarDevicesAppearOnYour": MessageLookupByLibrary.simpleMessage(
      "路由器列表中出现陌生设备",
    ),
    "uninstallOldSoftwareYouNo": MessageLookupByLibrary.simpleMessage(
      "卸载不再使用的旧软件",
    ),
    "uninstallSuspiciousAppsAndRemove": MessageLookupByLibrary.simpleMessage(
      "卸载可疑应用并移除未知浏览器扩展",
    ),
    "uninstallTheSuspiciousAppImmediately":
        MessageLookupByLibrary.simpleMessage("立即在“设置”中卸载可疑应用"),
    "uniquePasswordsStopOneExposed": MessageLookupByLibrary.simpleMessage(
      "各不相同的密码能防止某个账号泄露后连累其他账号。",
    ),
    "universalPlugAndPlayLets": MessageLookupByLibrary.simpleMessage(
      "通用即插即用（UPnP）允许应用自动打开路由器端口，可能无意间将家庭设备暴露给外部人员。",
    ),
    "unknownAppsOrBackgroundProcesses": MessageLookupByLibrary.simpleMessage(
      "从未安装过的未知应用或后台进程",
    ),
    "unknownDeviceNetworkActivity": MessageLookupByLibrary.simpleMessage(
      "未知设备 · 网络活动",
    ),
    "unknownNumber": MessageLookupByLibrary.simpleMessage("未知号码"),
    "unknownNumber2": MessageLookupByLibrary.simpleMessage("未知号码"),
    "unknownSource": MessageLookupByLibrary.simpleMessage("未知来源"),
    "unknownThreat": MessageLookupByLibrary.simpleMessage("未知威胁"),
    "unknownTime": MessageLookupByLibrary.simpleMessage("时间未知"),
    "unplugYourWifiRouterFor": MessageLookupByLibrary.simpleMessage(
      "把 Wi-Fi 路由器拔掉整整一周",
    ),
    "unrequestedPrizesThatCollectPersonal":
        MessageLookupByLibrary.simpleMessage("主动派发且收集个人信息的奖品很可疑，请勿填写你的地址。"),
    "unsolicitedLoginAlertsMeanSomeone": MessageLookupByLibrary.simpleMessage(
      "未经请求的登录提醒意味着有人已经拿到你的密码，正试图绕过第二重验证。",
    ),
    "unusualPaymentDetectedSignIn": MessageLookupByLibrary.simpleMessage(
      "检测到异常付款，请在此登录取消。",
    ),
    "unusualProbesRightAfterA": MessageLookupByLibrary.simpleMessage(
      "端口扫描警报后紧接着出现异常探测",
    ),
    "unusuallyHighIncomingTrafficAlerts": MessageLookupByLibrary.simpleMessage(
      "同一时间出现异常高的入站流量警报",
    ),
    "unusuallyHighPayAndPressure": MessageLookupByLibrary.simpleMessage(
      "薪资高得反常且催促尽快行动",
    ),
    "updateAffectedAppsAndOperating": MessageLookupByLibrary.simpleMessage(
      "更新受影响的应用和操作系统",
    ),
    "updateAnyOutdatedSoftwareFlagged": MessageLookupByLibrary.simpleMessage(
      "更新警报中标记的任何过时软件",
    ),
    "updatePasswordsThatUsePet": MessageLookupByLibrary.simpleMessage(
      "更换使用了宠物名或出生年份的密码",
    ),
    "updatesFixSecurityHolesThat": MessageLookupByLibrary.simpleMessage(
      "更新可修复黑客利用的安全漏洞",
    ),
    "updatesGiveYouUnlimitedFree": MessageLookupByLibrary.simpleMessage(
      "更新会赠送无限免费移动流量",
    ),
    "updatesMakeYourPhoneScreen": MessageLookupByLibrary.simpleMessage(
      "更新能让手机屏幕在户外更亮",
    ),
    "urgencyPushesYouToAct": MessageLookupByLibrary.simpleMessage(
      "紧迫感会驱使你凭情绪行事，从而忽略拼写错误或伪造的发件号码。",
    ),
    "urgentThreatAndAnUnfamiliar": MessageLookupByLibrary.simpleMessage(
      "紧急威胁与陌生链接",
    ),
    "urgentThreatDesignedToRush": MessageLookupByLibrary.simpleMessage(
      "旨在催促你匆忙行事的紧急威胁",
    ),
    "urgentThreatsSurpriseFeesOr": MessageLookupByLibrary.simpleMessage(
      "紧急威胁、意外费用或免费中奖声明",
    ),
    "useACopycatSiteAsking": MessageLookupByLibrary.simpleMessage(
      "使用要求输入密码的山寨网站。",
    ),
    "useADifferentPasswordFor": MessageLookupByLibrary.simpleMessage(
      "为每个账号使用不同的密码。",
    ),
    "useAFirewallToBlock": MessageLookupByLibrary.simpleMessage(
      "使用防火墙拦截不需要的探测",
    ),
    "useALongUniquePassword": MessageLookupByLibrary.simpleMessage("使用长且唯一的密码"),
    "useANewUniquePassword": MessageLookupByLibrary.simpleMessage(
      "在出现意外登录尝试后，使用新的独特密码并检查账号活动。",
    ),
    "useAPasswordManagerTo": MessageLookupByLibrary.simpleMessage(
      "使用密码管理器生成随机密码",
    ),
    "useAStrongWifiPassword": MessageLookupByLibrary.simpleMessage(
      "使用高强度 Wi-Fi 密码",
    ),
    "useATrustedVpnWhen": MessageLookupByLibrary.simpleMessage(
      "在公共 Wi-Fi 上办公时使用可信 VPN",
    ),
    "useAUniquePasswordEnable": MessageLookupByLibrary.simpleMessage(
      "使用独特密码、开启 MFA，并查看近期登录记录。",
    ),
    "useAnApprovedAlternativeAnd": MessageLookupByLibrary.simpleMessage(
      "使用获批的替代渠道并查看更新。",
    ),
    "useBankOfficialAppOrCardNumber": MessageLookupByLibrary.simpleMessage(
      "请使用银行官方应用或卡背号码核实异常付款提醒。",
    ),
    "useBotsToTestThose": MessageLookupByLibrary.simpleMessage(
      "使用机器人在各处批量测试相同的邮箱与密码组合",
    ),
    "useDhlOfficialAppTracking": MessageLookupByLibrary.simpleMessage(
      "请使用 DHL 官方应用中的追踪信息。",
    ),
    "useLongPassphrasesInsteadOf": MessageLookupByLibrary.simpleMessage(
      "使用较长的密码短语，而非简短常见词",
    ),
    "useManyInfectedDevicesAt": MessageLookupByLibrary.simpleMessage(
      "在 DDoS 洪水中同时调动大量受感染设备",
    ),
    "useMobileDataForBanking": MessageLookupByLibrary.simpleMessage(
      "进行网银、购物和敏感登录时使用移动数据",
    ),
    "useOfYourDeviceTo": MessageLookupByLibrary.simpleMessage("利用你的设备攻击他人或挖矿"),
    "useOfficialMerchantAppsFor": MessageLookupByLibrary.simpleMessage(
      "尽可能使用官方商户应用进行支付",
    ),
    "useOfficialUpdatesAndDo": MessageLookupByLibrary.simpleMessage(
      "关注官方进展，服务中断期间切勿发送额外流量。",
    ),
    "useStrongKeysOrMfa": MessageLookupByLibrary.simpleMessage(
      "使用强密钥或 MFA，不用时关闭",
    ),
    "useThatListToPlan": MessageLookupByLibrary.simpleMessage("利用该清单策划更深入的攻击"),
    "useTheApprovedIncidentPlan": MessageLookupByLibrary.simpleMessage(
      "使用获批的应急预案并保留日志，以便后续复盘该事件。",
    ),
    "useTheLinkAndEnter": MessageLookupByLibrary.simpleMessage(
      "使用该链接并输入 Google 密码。",
    ),
    "useTheOfficialAppOr": MessageLookupByLibrary.simpleMessage(
      "使用官方应用或已保存的书签",
    ),
    "useThosePersonalDetailsIn": MessageLookupByLibrary.simpleMessage(
      "将这些个人细节用于针对性诈骗信息",
    ),
    "useTrafficFilteringOrDdos": MessageLookupByLibrary.simpleMessage(
      "为托管服务器使用流量过滤或 DDoS 防护",
    ),
    "useTrustedAlternativesAndAvoid": MessageLookupByLibrary.simpleMessage(
      "故障期间使用可信替代渠道，避免访问非官方网站。",
    ),
    "useYourRouterControlsOr": MessageLookupByLibrary.simpleMessage(
      "使用路由器管理功能或咨询管理员，而不要去访问未知设备。",
    ),
    "usingALongUniquePassword": MessageLookupByLibrary.simpleMessage(
      "使用长且唯一的密码并开启 MFA",
    ),
    "usingTheSameShortPassword": MessageLookupByLibrary.simpleMessage(
      "为打字更快而使用相同的短密码",
    ),
    "usingYourBirthdaySoYou": MessageLookupByLibrary.simpleMessage("使用生日以免忘记"),
    "verifyTheRequestThroughThe": MessageLookupByLibrary.simpleMessage(
      "请通过官方应用、官方网站或你已信任的联系人核实该请求。",
    ),
    "verifyWhenAFriendAsks": MessageLookupByLibrary.simpleMessage(
      "朋友索要钱款或验证码时务必核实",
    ),
    "verifyWhoSentItBefore": MessageLookupByLibrary.simpleMessage(
      "点击或下载前先核实发件人身份",
    ),
    "viewAllRanksAndTheir": MessageLookupByLibrary.simpleMessage(
      "查看所有段位及其分数区间。",
    ),
    "viewLogs": MessageLookupByLibrary.simpleMessage("查看日志"),
    "visitTheAccountDirectlyAnd": MessageLookupByLibrary.simpleMessage(
      "直接访问账号并使用其安全设置，而不是点击意外邮件中的链接。",
    ),
    "vlcMediaPlayer": MessageLookupByLibrary.simpleMessage("VLC Media Player"),
    "votesOrLoginsOnA": MessageLookupByLibrary.simpleMessage("虚假投票链接上的投票或登录信息"),
    "waitAWhileThenTry": MessageLookupByLibrary.simpleMessage("稍等片刻后再尝试访问该网站。"),
    "waitAndAskSomeoneTo": MessageLookupByLibrary.simpleMessage(
      "先等等，请别人帮忙看看这条警告。",
    ),
    "waitAndSeeIfAnother": MessageLookupByLibrary.simpleMessage(
      "先等等看是否还会收到其他登录通知。",
    ),
    "waitForProviderUpdatesInstead": MessageLookupByLibrary.simpleMessage(
      "等待提供商通报进展，避免疯狂刷新",
    ),
    "waitForSchoolUpdateBeforeRetry": MessageLookupByLibrary.simpleMessage(
      "请等待学校更新后再试。",
    ),
    "waitUntilTomorrowToCheck": MessageLookupByLibrary.simpleMessage(
      "等到明天再查余额",
    ),
    "walletRewards": MessageLookupByLibrary.simpleMessage("电子钱包奖励"),
    "weNoticedANewLogin": MessageLookupByLibrary.simpleMessage(
      "我们检测到新的登录，请在此登录以保护你的账号。",
    ),
    "weUseEssentialCookiesTo": MessageLookupByLibrary.simpleMessage(
      "我们使用必要的 Cookie 以确保本网站顺畅运行。请在下方管理 Cookie 偏好或点击接受。",
    ),
    "websiteSupport": MessageLookupByLibrary.simpleMessage("网站支持"),
    "websitesLoadingOverHttpInstead": MessageLookupByLibrary.simpleMessage(
      "网站通过 HTTP 而非 HTTPS 加载",
    ),
    "wednesdayShort": MessageLookupByLibrary.simpleMessage("周三"),
    "weekdayVsWeekend": MessageLookupByLibrary.simpleMessage("工作日与周末对比"),
    "weekdays": MessageLookupByLibrary.simpleMessage("工作日"),
    "weekends": MessageLookupByLibrary.simpleMessage("周末"),
    "whatCanYouConcludeFrom": MessageLookupByLibrary.simpleMessage(
      "从该警报可以得出什么结论？",
    ),
    "whatDoTheyDo": MessageLookupByLibrary.simpleMessage("他们会做什么？"),
    "whatDoTheyWant": MessageLookupByLibrary.simpleMessage("他们想要什么？"),
    "whatDoesItMeanIf": MessageLookupByLibrary.simpleMessage(
      "电脑上的某个端口显示为“开放（Open）”意味着什么？",
    ),
    "whatDoesTheWordSmishing": MessageLookupByLibrary.simpleMessage(
      "网络安全中的“Smishing”（短信钓鱼）是什么意思？",
    ),
    "whatDoesThisActivityMainly": MessageLookupByLibrary.simpleMessage(
      "这项活动主要揭示了什么？",
    ),
    "whatDoesThisActivitySuggest": MessageLookupByLibrary.simpleMessage(
      "这种活动说明了什么？",
    ),
    "whatHappened": MessageLookupByLibrary.simpleMessage("发生了什么？"),
    "whatHappensDuringADevice": MessageLookupByLibrary.simpleMessage(
      "在本地 Wi-Fi 网络中进行设备扫描时会发生什么？",
    ),
    "whatIsABruteforcePassword": MessageLookupByLibrary.simpleMessage(
      "什么是暴力破解（Brute-Force）密码攻击？",
    ),
    "whatIsASafeNext": MessageLookupByLibrary.simpleMessage("安全的下一步是什么？"),
    "whatIsASafeResponse": MessageLookupByLibrary.simpleMessage("安全的应对方式是什么？"),
    "whatIsASensibleNext": MessageLookupByLibrary.simpleMessage("合理的下一步是什么？"),
    "whatIsTheBestDefense": MessageLookupByLibrary.simpleMessage(
      "防范自动化密码猜测攻击的最佳方式是什么？",
    ),
    "whatIsTheBestFirst": MessageLookupByLibrary.simpleMessage(
      "警报应用提示检测到端口扫描时，最好的第一步是什么？",
    ),
    "whatIsTheBestFirst2": MessageLookupByLibrary.simpleMessage(
      "应用标记出异常网络警报时，最好的第一步是什么？",
    ),
    "whatIsTheMainGoal": MessageLookupByLibrary.simpleMessage(
      "攻击者对你的设备运行端口扫描的主要目的是什么？",
    ),
    "whatIsTheMainGoal2": MessageLookupByLibrary.simpleMessage(
      "拒绝服务（DoS）攻击的主要目的是什么？",
    ),
    "whatIsTheSafestChoice": MessageLookupByLibrary.simpleMessage("最安全的选择是什么？"),
    "whatIsTheSafestNext": MessageLookupByLibrary.simpleMessage("最安全的下一步是什么？"),
    "whatIsTheSafestResponse": MessageLookupByLibrary.simpleMessage(
      "最安全的回应是什么？",
    ),
    "whatIsTheSafestRule": MessageLookupByLibrary.simpleMessage(
      "有人发来意料之外的文件或链接时，最安全的准则是什么？",
    ),
    "whatIsTheSafestSetting": MessageLookupByLibrary.simpleMessage(
      "最安全的检查设置是什么？",
    ),
    "whatIsTheSafestWay": MessageLookupByLibrary.simpleMessage("最安全的核查方式是什么？"),
    "whatIsTheSmartestWay": MessageLookupByLibrary.simpleMessage(
      "在咖啡馆或商场使用 Wi-Fi 时，最明智的安全做法是什么？",
    ),
    "whatIsThis": MessageLookupByLibrary.simpleMessage("这是什么？"),
    "whatMakesADdosAttack": MessageLookupByLibrary.simpleMessage(
      "相比基础 DoS 攻击，是什么让 DDoS 攻击更难拦截？",
    ),
    "whatMightThisAlertMean": MessageLookupByLibrary.simpleMessage(
      "这条警报可能意味着什么？",
    ),
    "whatShouldAVisitorDo": MessageLookupByLibrary.simpleMessage("访客应该怎么做？"),
    "whatShouldIDo": MessageLookupByLibrary.simpleMessage("我该怎么办？"),
    "whatShouldIDoIf": MessageLookupByLibrary.simpleMessage("如果发生了我该怎么办？"),
    "whatShouldTheTeamDo": MessageLookupByLibrary.simpleMessage("团队首先应该怎么做？"),
    "whatShouldYouAvoidDoing": MessageLookupByLibrary.simpleMessage(
      "连接免费公共 Wi-Fi 时，应避免做什么？",
    ),
    "whatShouldYouCheckFirst": MessageLookupByLibrary.simpleMessage(
      "首先应该检查什么？",
    ),
    "whatShouldYouDo": MessageLookupByLibrary.simpleMessage("你该怎么做？"),
    "whatShouldYouDoBefore": MessageLookupByLibrary.simpleMessage("登录前应该怎么做？"),
    "whatShouldYouDoFirst": MessageLookupByLibrary.simpleMessage("首先应该怎么做？"),
    "whatShouldYouDoNext": MessageLookupByLibrary.simpleMessage("接下来该怎么做？"),
    "whatShouldYouDoWhile": MessageLookupByLibrary.simpleMessage(
      "服务不可用期间你该怎么做？",
    ),
    "whatShouldYouDoWith": MessageLookupByLibrary.simpleMessage("你该如何处理这条信息？"),
    "whatShouldYouDoWith2": MessageLookupByLibrary.simpleMessage(
      "你该如何处理这个验证码？",
    ),
    "whatWouldYouDo": MessageLookupByLibrary.simpleMessage("你会怎么做？"),
    "whatWouldYouDoWith": MessageLookupByLibrary.simpleMessage("你会如何处理这条信息？"),
    "whatYouWillLearn": MessageLookupByLibrary.simpleMessage("你将学到什么"),
    "whenAiAnalysisIsAvailable": MessageLookupByLibrary.simpleMessage(
      "启用 AI 分析时，请避免粘贴个人隐私或敏感信息。",
    ),
    "whenTheFirstAlertIn": MessageLookupByLibrary.simpleMessage(
      "此次重复攻击中首条警报被检测到的时间。",
    ),
    "whenTheMostRecentAlert": MessageLookupByLibrary.simpleMessage(
      "此次重复攻击中最新警报被检测到的时间。",
    ),
    "whenUnsurePauseVerifyWith": MessageLookupByLibrary.simpleMessage(
      "不确定时请先停下来，向官方渠道或熟悉的联系人核实。",
    ),
    "whenYourFirewallDropsScan": MessageLookupByLibrary.simpleMessage(
      "当防火墙静默丢弃扫描请求时，扫描器无法判断你的设备是否在线。",
    ),
    "whereShouldYouCheckThe": MessageLookupByLibrary.simpleMessage(
      "应该去哪里查询派送状态？",
    ),
    "whichActionIsSafest": MessageLookupByLibrary.simpleMessage("哪种做法最安全？"),
    "whichDevicesAreActiveOn": MessageLookupByLibrary.simpleMessage(
      "局域网中有哪些设备处于活跃状态。",
    ),
    "whichHabitKeepsYourPersonal": MessageLookupByLibrary.simpleMessage(
      "哪种习惯能让个人账号最安全地免受未经授权的登录？",
    ),
    "whichPartOfTheCia": MessageLookupByLibrary.simpleMessage(
      "DoS 攻击破坏了 CIA 安全三要素中的哪一部分？",
    ),
    "whichRouterChannelHasThe": MessageLookupByLibrary.simpleMessage(
      "哪个路由器信道信号最强。",
    ),
    "whichWellknownToolDoSecurity": MessageLookupByLibrary.simpleMessage(
      "安全测试人员常用哪种知名工具来绘制网络拓扑和扫描端口？",
    ),
    "whyCanLeavingUpnpTurned": MessageLookupByLibrary.simpleMessage(
      "为什么在家用路由器中开启 UPnP 会有风险？",
    ),
    "whyDoAttackersUseBanner": MessageLookupByLibrary.simpleMessage(
      "攻击者找到开放端口后为什么会使用横幅抓取（Banner Grabbing）？",
    ),
    "whyDoDefenseSystemsUse": MessageLookupByLibrary.simpleMessage(
      "防御系统在攻击期间为何使用临时 IP 封锁而非永久封锁？",
    ),
    "whyDoScamMessagesAlways": MessageLookupByLibrary.simpleMessage(
      "为什么诈骗信息总是显得极其紧急，比如要求 10 分钟内处理？",
    ),
    "whyIsInstallingAnApk": MessageLookupByLibrary.simpleMessage(
      "为什么安装通过 WhatsApp 或 Telegram 发来的 APK 文件非常危险？",
    ),
    "whyIsInstallingSystemAnd": MessageLookupByLibrary.simpleMessage(
      "为什么及时安装系统和应用程序更新如此重要？",
    ),
    "whyIsReusingTheSame": MessageLookupByLibrary.simpleMessage(
      "为什么在多个应用中重复使用同一密码风险很高？",
    ),
    "wipeTheInfectedDeviceAnd": MessageLookupByLibrary.simpleMessage(
      "彻底清除受感染设备，并从干净的离线备份恢复文件",
    ),
    "workshopConfirmationMessage": MessageLookupByLibrary.simpleMessage(
      "你好：\n\n感谢你报名周六的青年科技工作坊。请于上午 10:00 到达时在登记处出示学生证。\n\n此致，\nYouth TechFest 组织者",
    ),
    "writingYourPasswordInsideYour": MessageLookupByLibrary.simpleMessage(
      "把密码写在社交主页简介里",
    ),
    "xpEarned": m38,
    "year": MessageLookupByLibrary.simpleMessage("年份"),
    "yesBrowsersBlockAllScams": MessageLookupByLibrary.simpleMessage(
      "是的，浏览器会拦截 HTTPS 网站上的所有诈骗",
    ),
    "yesOnlyVerifiedBusinessesCan": MessageLookupByLibrary.simpleMessage(
      "是的，只有经过认证的企业才能获得 HTTPS",
    ),
    "youAlreadyTypedYourCard": MessageLookupByLibrary.simpleMessage(
      "你已经在虚假快递链接中输入了银行卡信息，第一步该怎么做？",
    ),
    "youAreStartingToRecognize": MessageLookupByLibrary.simpleMessage(
      "你开始能够识别常见的网络威胁。",
    ),
    "youCanReceiveAlertNotifications": MessageLookupByLibrary.simpleMessage(
      "你可以接收警报通知。",
    ),
    "youCanSpotFamiliarWarning": MessageLookupByLibrary.simpleMessage(
      "你能发现熟悉的警示信号，并且正在学习 ",
    ),
    "youConnectToFreeCafe": MessageLookupByLibrary.simpleMessage(
      "你连上免费咖啡馆 Wi-Fi 后，注意到局域网设备 ping 探测。",
    ),
    "youConsistentlyNoticeSubtleThreats": MessageLookupByLibrary.simpleMessage(
      "你能持续察觉细微威胁，并做出 ",
    ),
    "youDidIt": MessageLookupByLibrary.simpleMessage("你做到了！"),
    "youGetAnSmsSaying": MessageLookupByLibrary.simpleMessage(
      "你收到一条短信称银行账户已锁定，并附带修复链接，你该怎么做？",
    ),
    "youGetMultipleLoginCode": MessageLookupByLibrary.simpleMessage(
      "你连续收到多条并非自己请求的登录验证码通知，首先该怎么做？",
    ),
    "youIdentifyManyThreatsAnd": MessageLookupByLibrary.simpleMessage(
      "你能识别多种威胁，并依据线索做出 ",
    ),
    "youReceiveAPasswordReset": MessageLookupByLibrary.simpleMessage(
      "你收到一封并非你主动申请的密码重置邮件。",
    ),
    "youRecognizeOnlineRisksAnd": MessageLookupByLibrary.simpleMessage(
      "你能察觉网络风险，并采取保护性 ",
    ),
    "youSeeSeveralSigninAttempts": MessageLookupByLibrary.simpleMessage(
      "你看到多条并非由你发起的登录尝试。",
    ),
    "youShowExceptionalThreatAwareness": MessageLookupByLibrary.simpleMessage(
      "你展现出卓越的威胁防范意识，并能稳定 ",
    ),
    "youUseTheSamePassword": MessageLookupByLibrary.simpleMessage(
      "你在邮箱、游戏和购物账号中使用了相同的密码。",
    ),
    "youWonANewPhone": MessageLookupByLibrary.simpleMessage(
      "你赢得了一部新手机，今天付费即可领取奖品。",
    ),
    "yourAnswerIs": MessageLookupByLibrary.simpleMessage("你的选择是："),
    "yourAntivirusSoftwareHasBeen": MessageLookupByLibrary.simpleMessage(
      "你的杀毒软件已被删除",
    ),
    "yourAssignmentFeedbackIsReady": MessageLookupByLibrary.simpleMessage(
      "你的作业反馈已发布，请打开平时使用的学校门户应用查看。",
    ),
    "yourBankAccountIsLocked": MessageLookupByLibrary.simpleMessage(
      "你的银行账户已被锁定。请立即在此发送你的 PIN 码以恢复访问。",
    ),
    "yourBorrowedBookIsDue": MessageLookupByLibrary.simpleMessage(
      "你借阅的图书将于周五到期，可通过学生门户网站在线续借。",
    ),
    "yourBrowserHistoryGetsWiped": MessageLookupByLibrary.simpleMessage(
      "浏览器历史记录被清空",
    ),
    "yourCurrentRank": MessageLookupByLibrary.simpleMessage("你当前的段位"),
    "yourDeviceIsDisconnectedFrom": MessageLookupByLibrary.simpleMessage(
      "你的设备已与路由器断开连接",
    ),
    "yourDeviceIsInfectedTap": MessageLookupByLibrary.simpleMessage(
      "你的设备已感染病毒！立即点击扫描并清除。",
    ),
    "yourEwalletAccountWillBe": MessageLookupByLibrary.simpleMessage(
      "你的电子钱包账户将于今天冻结，请在此验证。",
    ),
    "yourEwalletOrBankingLogin": MessageLookupByLibrary.simpleMessage(
      "你的电子钱包或网银登录信息",
    ),
    "yourFilesWillBeDeleted": MessageLookupByLibrary.simpleMessage(
      "除非通过此链接验证，否则你的文件将被删除。",
    ),
    "yourLearningPath": MessageLookupByLibrary.simpleMessage("你的学习路径"),
    "yourNetworkIsAtElevated": MessageLookupByLibrary.simpleMessage(
      "你的网络处于较高风险中。",
    ),
    "yourNetworkIsCurrentlySafe": MessageLookupByLibrary.simpleMessage(
      "你的网络目前很安全。",
    ),
    "yourNetworkNeedsAttention": MessageLookupByLibrary.simpleMessage(
      "你的网络需要关注。",
    ),
    "yourNetworkSecurityAtA": MessageLookupByLibrary.simpleMessage(
      "你的网络安全状况一览。",
    ),
    "yourParcelIsWaitingPay": MessageLookupByLibrary.simpleMessage(
      "你的包裹正在等待处理，请通过此链接支付小额重新派送费。",
    ),
    "yourPasswordOrOnetimeSignin": MessageLookupByLibrary.simpleMessage(
      "你的密码或一次性登录验证码",
    ),
    "yourPercentageSetsYourRank": MessageLookupByLibrary.simpleMessage(
      "你的百分比决定当前段位与子等级。",
    ),
    "yourPhoneBatteryDrainsTwice": MessageLookupByLibrary.simpleMessage(
      "手机电池耗电速度翻倍",
    ),
    "yourPhoneHeatsUpLags": MessageLookupByLibrary.simpleMessage(
      "手机突然发热、卡顿或耗电飞快",
    ),
    "yourPhoneWarnsThatThe": MessageLookupByLibrary.simpleMessage(
      "手机提示应用来源不受信任",
    ),
    "yourRank": MessageLookupByLibrary.simpleMessage("你的段位"),
    "yourScreenBrightnessDropsOn": MessageLookupByLibrary.simpleMessage(
      "屏幕亮度自动调低",
    ),
    "yourSixdigitVerificationCodeTo": MessageLookupByLibrary.simpleMessage(
      "你的六位数验证码，用于下一步劫持你的账号",
    ),
    "yourStoragePaymentFailedUpdate": MessageLookupByLibrary.simpleMessage(
      "你的存储空间扣款失败，请使用此链接更新银行卡。",
    ),
    "yourTeamNoticesASudden": MessageLookupByLibrary.simpleMessage(
      "你的团队注意到突发的流量激增影响了某项服务。",
    ),
    "yourWifiAppReportsA": MessageLookupByLibrary.simpleMessage(
      "你的 Wi-Fi 应用报告发现一台你不认识的设备。",
    ),
  };
}
