import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../theme/theme_helper.dart';
import '../utils/device_adapter.dart'; // 【Duo 适配】响应式列数
import '../services/platform/health_service.dart';
import '../services/api/user_service.dart';
import '../services/api/notify_service.dart'; // 【v1.99.1+289】方案A：手动报平安显式回音推送
import '../services/safety/vitals_assessment.dart';
import '../config/app_config.dart';
import 'menstrual_page.dart';
import 'menstrual_settings_page.dart';
import '../l10n/i18n.dart';

/// 生命体征守护页
///
/// 【信息架构 · 三层克制原则 · 勿改】
/// 本页**不是** Apple 健康 App 的镜像。原生桥虽已读取全部 ~70 项 HealthKit 指标，
/// 但 UI 只展示与「安全」相关的部分，理由见 VitalsAssessment 顶部注释。
///
///   ┌ 今日状态卡  一句人话结论 + 报平安动作（差异化核心）
///   ├ L1 守护级   5 项常驻：异常时守护圈需要被惊动的指标
///   ├ 睡眠卡      Apple Watch 原生睡眠分期
///   ├ L2 参考级   6 项折叠：辅助判断，不触发守护，默认收起
///   ├ 经期卡      女性健康（独立模块）
///   └ L3 深链     心电图/房颤/听力/体能 → 一行入口跳系统健康 App，不做卡片
///
/// 其中心电图、房颤、不规则心律 Apple **禁止**任何第三方读取，
/// 硬做只能是假数据，因此只提供深链跳转。

class HealthOverviewPage extends StatefulWidget {
  const HealthOverviewPage({super.key});

  @override
  State<HealthOverviewPage> createState() => _HealthOverviewPageState();
}

class _HealthOverviewPageState extends State<HealthOverviewPage> {
  bool _isLoading = true;
  Map<String, dynamic> _metrics = {};
  String _lastUpdated = '';
  List<String> _alerts = [];

  /// 安全信号引擎输出：把原始指标翻译成一句人话结论
  VitalsAssessment? _signal;

  /// L2 参考级指标是否展开（默认收起，不占首屏心智）
  bool _showMore = false;

  /// 报平安按钮 loading
  bool _reporting = false;

  /// 异常时是否自动通知守护圈（CN 版恒 false，且整个开关不显示）
  bool _autoAlert = false;

  /// 🔴【v1.97.3 修复 Bug 8】HealthKit 未授权标记
  bool _healthKitNotAuthorized = false;

  @override
  void initState() {
    super.initState();
    _loadAutoAlertPref();
    _loadHealthData();
  }

  Future<void> _loadAutoAlertPref() async {
    final v = await HealthService.isVitalsAutoAlertEnabled();
    if (mounted) setState(() => _autoAlert = v);
  }

  Future<void> _loadHealthData() async {
    setState(() => _isLoading = true);
    try {
      // 1. 尝试从后端获取最新同步的数据
      final res = await UserService.getProfile();
      if (res['success'] == true && res['health_metrics'] != null) {
        _metrics = res['health_metrics'];
        _lastUpdated = _metrics['updated_at'] ?? '';
      }

      // 2. 同时尝试从本地 HealthKit 获取最新数据并同步一次
      // 🔴【v1.97.3 修复 Bug 8】即使 summary 为空也要 setState，让 UI 显示未授权 banner
      Map<String, dynamic> summary;
      try {
        summary = await HealthService.getHealthSummary().timeout(
          const Duration(seconds: 8),
          onTimeout: () => <String, dynamic>{},
        );
      } catch (e) {
        if (kDebugMode) debugPrint('[HealthOverview] getHealthSummary 异常: $e');
        summary = <String, dynamic>{};
      }
      // 🔴 主动调一次 syncHealthData，让它在 summary 为空时也写 prefs 标记
      await HealthService.syncHealthData();
      // 读同步状态
      final prefs = await SharedPreferences.getInstance();
      final syncStatus = prefs.getString('health_last_sync_status') ?? '';
      final notAuthorized = summary.isEmpty || syncStatus == 'not_authorized';

      if (summary.isNotEmpty) {
        setState(() {
          _metrics.addAll(summary);
          _lastUpdated = DateFormat('yyyy-MM-dd HH:mm:ss').format(DateTime.now());
          _healthKitNotAuthorized = false;
        });
      } else if (notAuthorized) {
        if (mounted) setState(() => _healthKitNotAuthorized = true);
      }

      // 3. 检查异常
      final anomalies = HealthService.checkAnomalies(_metrics);
      // 4. 安全信号引擎：把 ~70 项原始指标翻译成一句结论
      final signal = evaluateVitals(_metrics);
      setState(() {
        _alerts = anomalies != null ? List<String>.from(anomalies['alerts']) : [];
        _signal = signal;
      });
    } catch (e) {
      if (kDebugMode) debugPrint('[HealthOverview] 加载失败: $e');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ZaiNeColors.scaffoldBg(),
      appBar: AppBar(
        title:  Text(tr.s776, style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: ZaiNeColors.cardBg(),
        foregroundColor: ZaiNeColors.textPrimary(),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _loadHealthData,
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _loadHealthData,
              child: ListView(
                padding: const EdgeInsets.all(ZaiNeSpacing.section),
                children: [
                  // 🔴【v1.97.3 修复 Bug 8】HealthKit 未授权 banner（顶部常驻，用户点「知道了」才隐藏）
                  if (_healthKitNotAuthorized) ...[
                    _buildHealthKitAuthBanner(),
                    const SizedBox(height: ZaiNeSpacing.lg),
                  ],
                  // ① 今日状态卡：一句结论 + 一个动作（本页差异化核心）
                  _buildTodayStatusCard(),
                  if (_alerts.isNotEmpty) ...[
                    const SizedBox(height: ZaiNeSpacing.xl),
                    _buildAlertBanner(),
                  ],
                  // ①-b 自动守护开关（海外版专属；CN 版合规屏蔽）
                  if (!AppConfig.isChinaRegion) ...[
                    const SizedBox(height: ZaiNeSpacing.lg),
                    _buildAutoAlertSwitch(),
                  ],
                  // ② L1 守护级：异常时守护圈需要被惊动的 5 项
                  const SizedBox(height: ZaiNeSpacing.xl),
                  _buildSectionTitle(
                    tr.s777,
                    AppConfig.isChinaRegion
                        ? tr.s778
                        : tr.s779,
                  ),
                  const SizedBox(height: ZaiNeSpacing.lg),
                  _buildL1Grid(),
                  // ③ 睡眠（Apple Watch 原生分期）
                  const SizedBox(height: ZaiNeSpacing.xl),
                  _buildSleepCard(),
                  // ④ L2 参考级：折叠
                  const SizedBox(height: ZaiNeSpacing.xl),
                  _buildMoreMetricsSection(),
                  // ⑤ 经期（独立模块，保持原样）
                  const SizedBox(height: ZaiNeSpacing.xl),
                  _buildMenstruationCard(),
                  // ⑥ L3 深链：Apple 封闭数据不做假卡片
                  const SizedBox(height: ZaiNeSpacing.xl),
                  _buildAppleHealthLink(),
                  const SizedBox(height: ZaiNeSpacing.xxl),
                  _buildDisclaimer(),
                ],
              ),
            ),
    );
  }

  // ==================== ① 今日状态卡（差异化核心） ====================

  /// 🔴【v1.97.3 修复 Bug 8】HealthKit 未授权引导 banner
  Widget _buildHealthKitAuthBanner() {
    return Container(
      padding: const EdgeInsets.all(ZaiNeSpacing.lg),
      decoration: BoxDecoration(
        color: Colors.orange.shade50,
        borderRadius: BorderRadius.circular(ZaiNeRadius.card),
        border: Border.all(color: Colors.orange.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.health_and_safety_outlined, color: Colors.orange.shade700, size: 24),
              const SizedBox(width: ZaiNeSpacing.sm),
               Expanded(
                child: Text(
                  tr.s780,
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            tr.s781,
            style: TextStyle(fontSize: 13, color: Colors.grey.shade700),
          ),
          const SizedBox(height: 10),
          // 【德语长词修复】两按钮各包 Flexible，label 单行省略，避免德语长词截断
          Row(
            children: [
              Flexible(
                child: TextButton.icon(
                  onPressed: () => setState(() => _healthKitNotAuthorized = false),
                  icon: const Icon(Icons.check, size: 16),
                  label: Text(tr.s489, maxLines: 1, overflow: TextOverflow.ellipsis),
                  style: TextButton.styleFrom(
                    foregroundColor: Colors.orange.shade700,
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    minimumSize: const Size(0, 32),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                ),
              ),
              Flexible(
                child: TextButton.icon(
                  onPressed: _loadHealthData,
                  icon: const Icon(Icons.refresh, size: 16),
                  label: Text(tr.s782, maxLines: 1, overflow: TextOverflow.ellipsis),
                  style: TextButton.styleFrom(
                    foregroundColor: Colors.orange.shade700,
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    minimumSize: const Size(0, 32),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// Apple 健康说「静息心率 62 bpm」，我们说「今天状态平稳，可以报平安了」。
  /// 指标是原料，**结论 + 动作**才是产品。
  Widget _buildTodayStatusCard() {
    final s = _signal;
    final color = s?.color ?? const Color(0xFF8E8E93);
    final headline = s?.headline ?? tr.s783;
    final detail = s?.detail ?? '';

    return Container(
      padding: const EdgeInsets.all(ZaiNeSpacing.section),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [color.withValues(alpha: 0.14), color.withValues(alpha: 0.04)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(ZaiNeRadius.card),
        border: Border.all(color: color.withValues(alpha: 0.35), width: 1.2),
        boxShadow: ZaiNeShadows.card,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.18),
                  shape: BoxShape.circle,
                ),
                child: Icon(s?.icon ?? Icons.watch_off_rounded, color: color, size: 24),
              ),
              const SizedBox(width: ZaiNeSpacing.lg),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      headline,
                      style: TextStyle(
                        fontSize: ZaiNeFontSize.title,
                        fontWeight: FontWeight.w800,
                        color: ZaiNeColors.textPrimary(),
                      ),
                    ),
                    if (detail.isNotEmpty) ...[
                      const SizedBox(height: 2),
                      Text(
                        detail,
                        style: TextStyle(
                          fontSize: ZaiNeFontSize.caption,
                          color: ZaiNeColors.textSecondary(),
                          height: 1.35,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),

          // 判定依据明细（仅在有异常时展开，正常时不打扰）
          if (s != null && s.reasons.isNotEmpty) ...[
            const SizedBox(height: ZaiNeSpacing.lg),
            ...s.reasons.map((r) => Padding(
                  padding: const EdgeInsets.only(bottom: ZaiNeSpacing.sm),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(r.icon,
                          size: 16,
                          color: r.level == VitalsLevel.alert
                              ? const Color(0xFFFF3B30)
                              : const Color(0xFFFF9500)),
                      const SizedBox(width: ZaiNeSpacing.sm),
                      Expanded(
                        child: Text(
                          r.text,
                          style: TextStyle(
                            fontSize: ZaiNeFontSize.caption,
                            color: ZaiNeColors.textPrimary().withValues(alpha: 0.8),
                          ),
                        ),
                      ),
                    ],
                  ),
                )),
          ],

          const SizedBox(height: ZaiNeSpacing.lg),
          // 一个动作：把结论同步给在乎你的人。这是 Apple 健康 App 永远不会做的事。
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _reporting ? null : _reportSafe,
              style: ElevatedButton.styleFrom(
                backgroundColor: ZaiNeColors.brandOrange,
                foregroundColor: Colors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: ZaiNeSpacing.lg),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(ZaiNeRadius.small),
                ),
              ),
              // 【v1.97.8-217】按钮内红心+文字必须整体居中。
              // 教训：Row 在 ElevatedButton 的"无限宽"约束下，外层 Center 无法真正居中，
              // 红心被钉最左（216/217/220/241/242 连续翻车）。
              // 终极修法：用 Text.rich + WidgetSpan 把红心内联进文字流，整块文本
              // textAlign:center 居中——与按钮约束彻底解耦，中英文一致、长英文仍
              // maxLines 2 折行+ellipsis。
              child: Center(
                child: Text.rich(
                  TextSpan(
                    children: [
                      WidgetSpan(
                        alignment: PlaceholderAlignment.middle,
                        // v1.99.1+287 图标与文字拉开 8px，德语长句下不再糊在一起
                        child: Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: _reporting
                              ? const SizedBox(
                                  width: 16,
                                  height: 16,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Colors.white,
                                  ),
                                )
                              : const Icon(Icons.favorite, size: 16, color: Colors.white),
                        ),
                      ),
                      TextSpan(
                        text: _reporting ? tr.s784 : tr.s785,
                        style: const TextStyle(fontSize: ZaiNeFontSize.bodySm),
                      ),
                    ],
                  ),
                  textAlign: TextAlign.center,
                  // 【德语长词修复】德语整句 76 字符，3 行仍截断，放宽到 4 行
                  maxLines: 4,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
          ),
          const SizedBox(height: ZaiNeSpacing.sm),
          Text(
            _lastUpdated.isNotEmpty ? tr.s786(_lastUpdated) : tr.s787,
            style: TextStyle(
              color: ZaiNeColors.textSecondary(),
              fontSize: ZaiNeFontSize.micro,
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _reportSafe() async {
    setState(() => _reporting = true);
    try {
      // ① 同步健康数据 + 静默签到（原有行为，当天已签到时会被去重跳过）
      await HealthService.performSilentHeartbeatCheckin();

      // ② 【v1.99.1+289 方案A】显式通知守护人「报平安」——与签到解耦。
      // 修复根因：当天已签到时 do_checkin 返回 already_checked_in，回音永远不触发，
      // 导致这个按钮点了守护人收不到任何推送。现在无论签到状态如何都推一次（后端 30 分钟冷静期）。
      // 推送失败不影响本地成功提示（后端端点自身已吞异常）。
      try {
        await NotifyService.sendCheckinEcho();
      } catch (e) {
        if (kDebugMode) debugPrint('[报平安] 回音推送失败(不影响签到): $e');
      }

      await _loadHealthData();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
           SnackBar(content: Text(tr.s788)),
        );
      }
    } finally {
      if (mounted) setState(() => _reporting = false);
    }
  }

  // ==================== ①-b 自动守护开关（海外版专属） ====================

  /// 「检测到异常时自动通知守护圈」—— 本 App 相对 Apple 健康 App 的核心差异：
  /// 它顶多推个通知给你自己，我们**替你通知家人**。
  ///
  /// 🔴 CN 合规版整个开关不渲染（外层 `!AppConfig.isChinaRegion` 判断），
  /// 且 `HealthService.isSafetyAutoAlertEnabled()` 在 CN 恒返回 false，
  /// 双保险确保 CN 版无任何自动外发路径。
  Widget _buildAutoAlertSwitch() {
    return Container(
      padding: const EdgeInsets.symmetric(
          horizontal: ZaiNeSpacing.section, vertical: ZaiNeSpacing.md),
      decoration: BoxDecoration(
        color: ZaiNeColors.cardBg(),
        borderRadius: BorderRadius.circular(ZaiNeRadius.card),
        boxShadow: ZaiNeShadows.card,
      ),
      child: Row(
        children: [
          Icon(Icons.shield_moon_rounded,
              size: 20,
              color: _autoAlert
                  ? ZaiNeColors.brandOrange
                  : ZaiNeColors.textSecondary()),
          const SizedBox(width: ZaiNeSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                 Text(tr.s789,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: ZaiNeFontSize.caption)),
                const SizedBox(height: 2),
                Text(
                  _autoAlert
                      ? tr.s790
                      : tr.s791,
                  style: TextStyle(
                      color: ZaiNeColors.textSecondary(),
                      fontSize: ZaiNeFontSize.micro),
                ),
              ],
            ),
          ),
          Switch(
            value: _autoAlert,
            activeThumbColor: ZaiNeColors.brandOrange,
            onChanged: (v) async {
              await HealthService.setVitalsAutoAlertEnabled(v);
              if (!mounted) return;
              setState(() => _autoAlert = v);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(v ? tr.s792 : tr.s793),
                  duration: const Duration(seconds: 2),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title, String subtitle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
              fontSize: ZaiNeFontSize.subtitle, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 2),
        Text(
          subtitle,
          style: TextStyle(
              color: ZaiNeColors.textSecondary(), fontSize: ZaiNeFontSize.micro),
        ),
      ],
    );
  }

  Widget _buildAlertBanner() {
    return Container(
      padding: const EdgeInsets.all(ZaiNeSpacing.lg),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF1F0),
        borderRadius: BorderRadius.circular(ZaiNeRadius.card),
        border: Border.all(color: Colors.red.shade200),
      
        boxShadow: ZaiNeShadows.card,),
      child: Column(
        children: _alerts.map((alert) => Padding(
          padding: const EdgeInsets.symmetric(vertical: ZaiNeSpacing.xs),
          child: Row(
            children: [
              const Icon(Icons.warning_amber_rounded, color: Colors.red, size: 20),
              const SizedBox(width: ZaiNeSpacing.md),
              Expanded(
                child: Text(
                  alert,
                  style: const TextStyle(color: Color(0xFFCF1322), fontWeight: FontWeight.w600, fontSize: ZaiNeFontSize.bodySm),
                ),
              ),
            ],
          ),
        )).toList(),
      ),
    );
  }

  // ==================== ② L1 守护级（5 项常驻） ====================

  /// 入选标准只有一条：**这项异常时，守护圈需不需要被惊动？**
  /// 不看指标多高级 —— VO2Max 掉 3 个点家人不需要知道，
  /// 但「今天一动没动」家人必须知道。
  Widget _buildL1Grid() {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: responsiveCrossAxisCount(context, compactCount: 2, mediumCount: 3, expandedCount: 3),
      mainAxisSpacing: 16,
      crossAxisSpacing: 16,
      childAspectRatio: 1.1,
      children: [
        // 核心三件套（心率/血压/血氧）常驻首屏；睡眠见下方独立卡；
        // 活动量/步行稳定性归入「更多指标」折叠区，避免首屏过载
        _buildMetricCard(
          title: tr.s440,
          value: _metrics['heart_rate'] != null ? '${_metrics['heart_rate']} bpm' : '--',
          icon: Icons.favorite,
          color: Colors.red,
          subtitle: _hrRangeText(),
          isAlert: _alerts.any((a) => a.contains(tr.s440)),
        ),
        _buildMetricCard(
          title: tr.s796,
          value: (_metrics['bp_systolic'] != null && _metrics['bp_diastolic'] != null)
              ? '${_parseValue(_metrics['bp_systolic']).toInt()}/${_parseValue(_metrics['bp_diastolic']).toInt()}'
              : '--',
          icon: Icons.speed,
          color: Colors.deepPurple,
          subtitle: tr.s797,
          isAlert: _alerts.any((a) => a.contains(tr.s796)),
        ),
        _buildMetricCard(
          title: tr.s441,
          value: _metrics['blood_oxygen'] != null
              ? _formatSpo2(_parseValue(_metrics['blood_oxygen']))
              : '--',
          icon: Icons.bloodtype,
          color: Colors.blue,
          subtitle: tr.s794,
          isAlert: _alerts.any((a) => a.contains(tr.s441)),
        ),
        // 【v1.98.5】第4格：睡眠呼吸暂停（iOS18/watchOS11+ 真实 HealthKit 类型）
        _buildMetricCard(
          title: tr.s1216,
          value: _apneaCount().toString(),
          icon: Icons.air_rounded,
          color: const Color(0xFF185FA5),
          subtitle: tr.s1217(_apneaCount()),
          isAlert: false,
        ),
      ],
    );
  }

  /// 睡眠呼吸暂停事件数（近30天），iOS18/watchOS11+ 由原生桥写入 sleep_apnea_events_30d
  int _apneaCount() {
    final raw = _metrics['sleep_apnea_events_30d'];
    if (raw is int) return raw;
    return _parseValue(raw).toInt();
  }

  /// 今日活动卡：步数 / 运动 / 站立 三合一，是「无活动」判定的可视化载体
  String _hrRangeText() {
    final min = _parseValue(_metrics['heart_rate_min']).toInt();
    final max = _parseValue(_metrics['heart_rate_max']).toInt();
    if (min > 0 && max > 0) return tr.s802(min, max);
    return tr.s803;
  }

  String _steadinessText() {
    final v = _parseValue(_metrics['walking_steadiness_pct']);
    if (v <= 0) return tr.s804;
    if (v >= 70) return tr.s805;
    if (v >= 50) return tr.s806;
    return tr.s807;
  }

  double _parseValue(dynamic val) {
    if (val == null) return 0;
    return double.tryParse(val.toString()) ?? 0;
  }

  /// 【2026-07-15 修复】血氧(SpO2)显示：HealthKit 可能返回 0.0–1.0 分数或 0–100 百分比，
  /// 统一归一化为百分比；超出合理区间(70%–100%)视为脏数据，显示「数据异常」，避免误导。
  String _formatSpo2(double raw) {
    if (raw <= 0) return tr.s808;
    final pct = raw <= 1.0 ? raw * 100 : raw; // 分数→百分比，或已为百分比
    if (pct >= 70 && pct <= 100) return '${pct.toStringAsFixed(0)}%';
    return tr.s808;
  }

  Widget _buildMetricCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
    required String subtitle,
    bool isAlert = false,
  }) {
    return Container(
      padding: const EdgeInsets.all(ZaiNeSpacing.lg),
      decoration: BoxDecoration(
        color: isAlert ? const Color(0xFFFFF1F0) : Colors.white,
        borderRadius: BorderRadius.circular(ZaiNeRadius.card),
        border: isAlert ? Border.all(color: Colors.red.shade200, width: 1.5) : null,
        boxShadow: [
          BoxShadow(
            color: isAlert ? Colors.red.withValues(alpha: 0.1) : color.withValues(alpha: 0.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: isAlert ? Colors.red : color, size: 20),
              const SizedBox(width: ZaiNeSpacing.sm),
              Expanded(
                child: Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: isAlert ? Colors.red.shade700 : Colors.grey.shade700, fontSize: ZaiNeFontSize.bodySm, fontWeight: FontWeight.w600),
                ),
              ),
              if (isAlert) ...[
                const SizedBox(width: ZaiNeSpacing.xs),
                const Icon(Icons.error_outline, color: Colors.red, size: 16),
              ],
            ],
          ),
          const Spacer(),
          Text(
            value,
            style: TextStyle(fontSize: ZaiNeFontSize.title, fontWeight: FontWeight.bold, color: isAlert ? Colors.red.shade900 : Colors.black),
          ),
          const SizedBox(height: ZaiNeSpacing.xs),
          Text(
            subtitle,
            style: TextStyle(color: isAlert ? Colors.red.withValues(alpha: 0.6) : Colors.grey.shade500, fontSize: ZaiNeFontSize.micro),
          ),
        ],
      ),
    );
  }

  Widget _buildSleepCard() {
    final int totalMinutes = _metrics['sleep_total'] ?? 0;
    final String hours = (totalMinutes / 60).floor().toString();
    final String minutes = (totalMinutes % 60).toString();

    return Container(
      padding: const EdgeInsets.all(ZaiNeSpacing.section),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.indigo.shade400, Colors.indigo.shade700],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(ZaiNeRadius.card),
        boxShadow: [
          BoxShadow(
            color: Colors.indigo.withValues(alpha: 0.3),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // 【德语长词修复】左侧标题可伸缩+省略，右侧数字缩小字号，避免德语长句截断
              Flexible(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.nights_stay, color: Colors.white, size: 24),
                    SizedBox(width: ZaiNeSpacing.md),
                    Flexible(
                      child: Text(
                        tr.s809,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(color: Colors.white, fontSize: ZaiNeFontSize.subtitle, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: ZaiNeSpacing.sm),
              Flexible(
                child: Text(
                  totalMinutes > 0 ? tr.s810(hours, minutes) : tr.s811,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.right,
                  style: const TextStyle(color: Colors.white, fontSize: ZaiNeFontSize.subtitle, fontWeight: FontWeight.w800),
                ),
              ),
            ],
          ),
          const SizedBox(height: ZaiNeSpacing.xl),
          Row(
            children: [
              _buildSleepBit(tr.s812, _metrics['sleep_deep'] ?? 0, Colors.blue.shade200),
              _buildSleepBit('REM', _metrics['sleep_rem'] ?? 0, Colors.purple.shade200),
              _buildSleepBit(tr.s813, _metrics['sleep_core'] ?? _metrics['sleep_asleep'] ?? 0, Colors.indigo.shade200),
            ],
          ),
          const SizedBox(height: ZaiNeSpacing.sm),
          Text(
            tr.s814,
            style: TextStyle(color: Colors.white.withValues(alpha: 0.6), fontSize: ZaiNeFontSize.micro),
          ),
        ],
      ),
    );
  }

  Widget _buildSleepBit(String label, int mins, Color color) {
    return Expanded(
      child: Column(
        children: [
          Text(
            '${(mins / 60).floor()}h${mins % 60}m',
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: ZaiNeFontSize.bodySm),
          ),
          const SizedBox(height: ZaiNeSpacing.xs),
          Text(label, style: TextStyle(color: Colors.white.withValues(alpha: 0.7), fontSize: ZaiNeFontSize.micro)),
        ],
      ),
    );
  }

  Widget _buildMenstruationCard() {
    final bool hasData = _metrics['has_menstruation'] == true;
    final bool isInPeriod = _metrics['is_in_period'] == true;
    final int cycleDay = _parseValue(_metrics['cycle_day']).toInt();
    final int avgCycle = _parseValue(_metrics['average_cycle_length']).toInt();
    final String predictedNext = _metrics['predicted_next_date']?.toString() ?? '';

    // 经期状态颜色
    final Color statusColor = isInPeriod ? Colors.pink : Colors.grey.shade400;
    final String statusText = isInPeriod ? tr.s815 : (hasData ? tr.s816 : tr.s817);

    return Container(
      padding: const EdgeInsets.all(ZaiNeSpacing.section),
      decoration: BoxDecoration(
        gradient: isInPeriod
            ? LinearGradient(
                colors: [Colors.pink.shade50, Colors.pink.shade100],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              )
            : null,
        color: isInPeriod ? null : Colors.white,
        borderRadius: BorderRadius.circular(ZaiNeRadius.card),
        border: Border.all(
          color: isInPeriod ? Colors.pink.shade200 : Colors.grey.shade200,
          width: 1.5,
        ),
      
        boxShadow: ZaiNeShadows.card,),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 标题行
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(ZaiNeSpacing.cardXs),
                decoration: BoxDecoration(
                  color: isInPeriod ? Colors.pink.shade100 : Colors.grey.shade100,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.water_drop,
                  color: statusColor,
                  size: 22,
                ),
              ),
              const SizedBox(width: ZaiNeSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                     Text(tr.s818,
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: ZaiNeFontSize.body)),
                    const SizedBox(height: ZaiNeSpacing.xs),
                    Text(
                      statusText,
                      style: TextStyle(
                        color: statusColor,
                        fontSize: ZaiNeFontSize.caption,
                        fontWeight: isInPeriod ? FontWeight.w600 : FontWeight.normal,
                      ),
                    ),
                  ],
                ),
              ),
              if (hasData)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: ZaiNeSpacing.md, vertical: ZaiNeSpacing.xs),
                  decoration: BoxDecoration(
                    color: isInPeriod
                        ? Colors.pink.shade100
                        : Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(ZaiNeRadius.small),
                
                    boxShadow: ZaiNeShadows.card,),
                  child: Text(
                    tr.s819(cycleDay),
                    style: TextStyle(
                      color: statusColor,
                      fontSize: ZaiNeFontSize.caption,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
            ],
          ),
          // 详情行（有数据时显示）
          if (hasData) ...[
            const SizedBox(height: ZaiNeSpacing.lg),
            Container(
              padding: const EdgeInsets.all(ZaiNeSpacing.cardSm),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.7),
                borderRadius: BorderRadius.circular(ZaiNeRadius.small),
              
                boxShadow: ZaiNeShadows.card,),
              child: Row(
                children: [
                  _buildMenstruationInfoItem(
                    label: tr.s820,
                    value: tr.s821(avgCycle),
                    icon: Icons.calendar_today,
                    color: Colors.pink.shade300,
                  ),
                  const SizedBox(width: ZaiNeSpacing.lg),
                  _buildMenstruationInfoItem(
                    label: tr.s822,
                    value: predictedNext.isNotEmpty
                        ? _formatPredictedDate(predictedNext)
                        : tr.s823,
                    icon: Icons.event,
                    color: Colors.purple.shade300,
                  ),
                ],
              ),
            ),
          ],
          // 【v1.93.9 优化】无数据时显示引导提示
          if (!hasData) ...[
            const SizedBox(height: ZaiNeSpacing.lg),
            Container(
              padding: const EdgeInsets.all(ZaiNeSpacing.cardSm),
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                borderRadius: BorderRadius.circular(ZaiNeRadius.small),
              ),
              child: Row(
                children: [
                  Icon(Icons.info_outline, color: Colors.grey.shade500, size: 18),
                  const SizedBox(width: ZaiNeSpacing.sm),
                  Expanded(
                    child: Text(
                      tr.s824,
                      style: TextStyle(color: Colors.grey.shade600, fontSize: ZaiNeFontSize.micro),
                    ),
                  ),
                ],
              ),
            ),
          ],
          // ✅ 按钮（记录经期 + 设置）
          const SizedBox(height: ZaiNeSpacing.lg),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const MenstrualPage()),
                    ).then((_) => _loadHealthData());
                  },
                  icon: const Icon(Icons.edit_calendar, size: 16),
                  label: Text(hasData ? tr.s825 : tr.s826),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: hasData ? Colors.pink : ZaiNeColors.brandOrange,
                    side: BorderSide(color: hasData ? Colors.pink.shade200 : ZaiNeColors.brandOrange.withValues(alpha: 0.5)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(ZaiNeRadius.small),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: ZaiNeSpacing.md),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const MenstrualSettingsPage()),
                    );
                  },
                  icon: const Icon(Icons.settings, size: 16),
                  // 【德语长词修复】Einstellungen 单行省略，避免按字符断词
                  label: Text(tr.s056, maxLines: 1, overflow: TextOverflow.ellipsis),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.grey.shade700,
                    side: BorderSide(color: Colors.grey.shade300),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(ZaiNeRadius.small),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMenstruationInfoItem({
    required String label,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Expanded(
      child: Row(
        children: [
          Icon(icon, color: color, size: 18),
          const SizedBox(width: ZaiNeSpacing.sm),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label,
                  style: TextStyle(color: ZaiNeColors.textSecondary(), fontSize: ZaiNeFontSize.micro)),
              Text(value,
                  style: const TextStyle(
                      fontWeight: FontWeight.w600, fontSize: ZaiNeFontSize.bodySm)),
            ],
          ),
        ],
      ),
    );
  }

  String _formatPredictedDate(String dateStr) {
    try {
      final date = DateTime.parse(dateStr);
      final now = DateTime.now();
      final diff = date.difference(DateTime(now.year, now.month, now.day)).inDays;
      if (diff <= 0) return tr.s164;
      if (diff == 1) return tr.s827;
      if (diff <= 7) return tr.s828(diff);
      return '${date.month}/${date.day}';
    } catch (_) {
      return dateStr;
    }
  }

  // ==================== ④ L2 参考级（折叠，默认收起） ====================

  /// 这些指标不触发守护判定，但能为「今日状态」提供依据。
  /// 默认收起 —— 不占首屏心智，需要时点开即可。
  Widget _buildMoreMetricsSection() {
    return Container(
      decoration: BoxDecoration(
        color: ZaiNeColors.cardBg(),
        borderRadius: BorderRadius.circular(ZaiNeRadius.card),
        boxShadow: ZaiNeShadows.card,
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          InkWell(
            onTap: () => setState(() => _showMore = !_showMore),
            child: Padding(
              padding: const EdgeInsets.all(ZaiNeSpacing.section),
              child: Row(
                children: [
                  Icon(Icons.tune_rounded,
                      size: 20, color: ZaiNeColors.textSecondary()),
                  const SizedBox(width: ZaiNeSpacing.md),
                   Expanded(
                    child: Text(
                      tr.s829,
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: ZaiNeFontSize.body),
                    ),
                  ),
                  Text(
                    _showMore ? tr.s748 : tr.s749,
                    style: TextStyle(
                        color: ZaiNeColors.textSecondary(),
                        fontSize: ZaiNeFontSize.caption),
                  ),
                  AnimatedRotation(
                    turns: _showMore ? 0.5 : 0,
                    duration: const Duration(milliseconds: 220),
                    child: Icon(Icons.keyboard_arrow_down_rounded,
                        color: ZaiNeColors.textSecondary()),
                  ),
                ],
              ),
            ),
          ),
          AnimatedCrossFade(
            firstChild: const SizedBox(width: double.infinity, height: 0),
            secondChild: Padding(
              padding: const EdgeInsets.fromLTRB(ZaiNeSpacing.section, 0,
                  ZaiNeSpacing.section, ZaiNeSpacing.section),
              child: Column(
                children: [
                  _buildMiniRow(tr.s830, _fmt(_metrics['resting_heart_rate'], 'bpm'),
                      Icons.monitor_heart_outlined, Colors.orange),
                  _buildMiniRow(tr.s831, _fmt(_metrics['hrv'], 'ms', decimals: 0),
                      Icons.bolt_outlined, Colors.amber),
                  _buildMiniRow(tr.s832, _fmt(_metrics['respiratory_rate'], tr.s833),
                      Icons.air_rounded, Colors.teal),
                  _buildMiniRow(
                      tr.s834,
                      _metrics['wrist_temperature'] != null
                          ? '${_parseValue(_metrics['wrist_temperature']).toStringAsFixed(1)}°C'
                          : tr.s835,
                      Icons.thermostat_rounded,
                      Colors.cyan),
                  _buildMiniRow(
                      tr.s836,
                      _metrics['distance_m'] != null
                          ? '${(_parseValue(_metrics['distance_m']) / 1000).toStringAsFixed(1)} km'
                          : '--',
                      Icons.straighten_rounded,
                      Colors.blue),
                  _buildMiniRow(tr.s837, _fmt(_metrics['active_energy'], tr.s838),
                      Icons.local_fire_department_outlined, Colors.deepOrange),
                  // 次级指标（核心四件套之外）折叠于此：步行稳定性 + 今日活动
                  _buildMiniRow(
                      tr.s795,
                      _metrics['walking_steadiness_pct'] != null
                          ? '${_parseValue(_metrics['walking_steadiness_pct']).toStringAsFixed(0)}%'
                          : '--',
                      Icons.accessibility_new, Colors.indigo),
                  _buildMiniRow(
                      tr.s798,
                      (_metrics['steps'] != null || _metrics['ring_stand_hours'] != null)
                          ? tr.s799(_parseValue(_metrics['steps']).toInt())
                          : '--',
                      Icons.directions_walk, Colors.green, isLast: true),
                ],
              ),
            ),
            crossFadeState:
                _showMore ? CrossFadeState.showSecond : CrossFadeState.showFirst,
            duration: const Duration(milliseconds: 220),
            sizeCurve: Curves.easeOutCubic,
          ),
        ],
      ),
    );
  }

  Widget _buildMiniRow(String label, String value, IconData icon, Color color,
      {bool isLast = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: ZaiNeSpacing.md),
      decoration: isLast
          ? null
          : BoxDecoration(
              border: Border(
                bottom: BorderSide(
                    color: ZaiNeColors.textSecondary().withValues(alpha: 0.12)),
              ),
            ),
      child: Row(
        children: [
          Icon(icon, size: 18, color: color),
          const SizedBox(width: ZaiNeSpacing.md),
          Expanded(
            child: Text(label,
                style: const TextStyle(fontSize: ZaiNeFontSize.bodySm)),
          ),
          Text(
            value,
            style: const TextStyle(
                fontSize: ZaiNeFontSize.bodySm, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }

  String _fmt(dynamic v, String unit, {int decimals = 0}) {
    if (v == null) return '--';
    final d = _parseValue(v);
    if (d <= 0) return '--';
    return '${d.toStringAsFixed(decimals)} $unit';
  }

  // ==================== ⑥ L3 深链（不做假卡片） ====================

  /// 心电图、房颤病史、不规则心律通知 —— Apple **禁止**任何第三方 App 读取，
  /// 硬做卡片只能显示假数据或永远的 '--'，那是欺骗用户。
  /// 听力暴露、体能 VO2Max 对「安全」判定零贡献，同样不占首屏。
  /// 这一层只做一行入口，一行，不是十张卡。
  Widget _buildAppleHealthLink() {
    return InkWell(
      borderRadius: BorderRadius.circular(ZaiNeRadius.card),
      onTap: _openAppleHealth,
      child: Container(
        padding: const EdgeInsets.all(ZaiNeSpacing.section),
        decoration: BoxDecoration(
          color: ZaiNeColors.cardBg(),
          borderRadius: BorderRadius.circular(ZaiNeRadius.card),
          border: Border.all(
              color: ZaiNeColors.textSecondary().withValues(alpha: 0.15)),
        ),
        child: Row(
          children: [
            const Icon(Icons.favorite_border_rounded,
                color: Color(0xFFFF2D55), size: 22),
            const SizedBox(width: ZaiNeSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                   Text(tr.s839,
                      style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: ZaiNeFontSize.bodySm)),
                  const SizedBox(height: 2),
                  Text(
                    tr.s840,
                    style: TextStyle(
                        color: ZaiNeColors.textSecondary(),
                        fontSize: ZaiNeFontSize.micro),
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right_rounded,
                color: ZaiNeColors.textSecondary()),
          ],
        ),
      ),
    );
  }

  Future<void> _openAppleHealth() async {
    try {
      final ok = await launchUrl(
        Uri.parse('x-apple-health://'),
        mode: LaunchMode.externalApplication,
      );
      if (!ok && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
           SnackBar(content: Text(tr.s841)),
        );
      }
    } catch (e) {
      if (kDebugMode) debugPrint('[HealthOverview] 打开健康 App 失败: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
           SnackBar(content: Text(tr.s841)),
        );
      }
    }
  }

  Widget _buildDisclaimer() {
    return Column(
      children: [
        Icon(Icons.shield_outlined, color: ZaiNeColors.textSecondary(), size: 32),
        const SizedBox(height: ZaiNeSpacing.md),
        Text(
          tr.s842,
          textAlign: TextAlign.center,
          style: TextStyle(color: ZaiNeColors.textSecondary(), fontSize: ZaiNeFontSize.caption, height: 1.5),
        ),
      ],
    );
  }
}
