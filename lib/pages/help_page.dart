import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:permission_handler/permission_handler.dart';
import 'dart:async';
import 'dart:convert';
import '../services/platform/location_service.dart';
import '../services/platform/health_service.dart'; // 【v1.93.0】Watch SOS 信号
import '../services/membership_service.dart';
import '../services/api_service.dart';
import '../services/safety/safety_service.dart';
import '../theme/theme_helper.dart';
import '../widgets/help_result_dialog.dart';
import '../widgets/full_help_page_widget.dart';
import '../widgets/lightweight_guide_widget.dart';
import 'profile_page.dart';
import 'contacts_page.dart';
import '../l10n/i18n.dart';
import '../utils/emergency_call.dart';
import '../utils/phone_util.dart';
import '../services/api/notify_service.dart'; // 【v1.98.8】SOS 主路径补 APNs 通知守护人

class HelpPage extends StatefulWidget {
  const HelpPage({super.key});

  @override
  State<HelpPage> createState() => _HelpPageState();
}

class _HelpPageState extends State<HelpPage> with TickerProviderStateMixin {

  // ========== 三道门前置状态 ==========
  bool _prerequisitesChecked = false;
  bool _hasProfileReady = false;
  bool _hasContactsReady = false;
  bool _hasLocationReady = false;

  // ========== 防止 iOS 手势返回误 pop ==========
  /// 当有子页面被 push 到栈上时设为 true，
  /// 阻止 iOS 手势返回直接把求助页面弹走（导致黑屏）
  bool _isChildPageOpen = false;

  // ========== 定位相关 ==========
  String? _address;
  String? _coordLat;
  String? _coordLng;
  bool _locationLoading = true;

  // ========== 健康档案数据 ==========
  String _userName = '';
  int _userAge = 0;
  String _bloodType = tr.s013;
  String _allergy = '';
  String _disease = '';
  String _medicine = '';
  String _emergencyNote = '';
  String? _myPhone; // 用户自己的手机号（用于短信模板和UI预览）

  // ========== 求助触发状态 ==========
  bool _isTriggering = false;
  int _countdown = 5;  // 改为 5 秒倒计时（用户可取消）

  // ========== 求助已触发后的行动状态 ==========
  final bool _smsSent = false;
  bool _calledContact = false;
  bool _locationObtained = false;

  // ========== SOS 实时位置推送（方案 B） ==========
  /// SOS 触发后启动的定时器，每 30s 把最新 GPS 推到后端
  Timer? _sosLocationTimer;
  /// 当前 SOS 短链 token（用于 PATCH /api/sos/{token}/location）
  String _sosToken = '';

  // ========== 动画控制器 ==========
  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);
    _checkPrerequisites();
    // 【v1.93.0 修复】监听 Watch SOS 信号 — Watch 触发 SOS 时自动启动求助倒计时
    HealthService.watchSOSSignal.addListener(_onWatchSOS);
    // 如果在 HelpPage 构建之前就收到了 SOS 信号（首次切到求助 Tab），立即触发
    if (HealthService.pendingWatchSOS) {
      HealthService.pendingWatchSOS = false;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && !_isTriggering) {
          if (kDebugMode) debugPrint('[HelpPage] 🚨 检测到待处理 Watch SOS，自动触发紧急求助');
          _triggerHelp();
        }
      });
    }
  }

  /// 【v1.93.0 修复】Watch SOS 信号回调
  void _onWatchSOS() {
    if (mounted && !_isTriggering) {
      HealthService.pendingWatchSOS = false;
      if (kDebugMode) debugPrint('[HelpPage] 🚨 收到 Watch SOS 信号，自动触发紧急求助');
      _triggerHelp();
    }
  }

  @override
  void dispose() {
    _stopSosLocationTracking();
    HealthService.watchSOSSignal.removeListener(_onWatchSOS);
    _pulseController.dispose();
    super.dispose();
  }

  // ==================== 三道门前置检查 ====================

  Future<void> _checkPrerequisites() async {
    try {
      final prefs = await SharedPreferences.getInstance();

      // 条件0：提前读取用户手机号（确保短信模板可用）
      _myPhone = prefs.getString('user_phone') ?? '';

      // 条件1：个人档案【修复 v1.9.x】按用户隔离读取，防止跨账号串数据
      final userId = prefs.getString('user_id');
      final phone = prefs.getString('user_phone');
      String? profileKey;
      String? profileJson;
      
      // 优先使用 user_id 作为隔离标识
      if (userId != null && userId.isNotEmpty) {
        profileKey = 'user_profile_$userId';
        profileJson = prefs.getString(profileKey);
        // 兼容旧数据：如果用户特定的键不存在，尝试全局键并迁移
        if (profileJson == null) {
          profileJson = prefs.getString('user_profile');
          if (profileJson != null) {
            await prefs.setString(profileKey, profileJson);
            if (kDebugMode) debugPrint('[Help] ✅ 健康档案已从全局键迁移到用户特定键: $profileKey');
          }
        }
      } else if (phone != null && phone.isNotEmpty) {
        profileKey = 'user_profile_$phone';
        profileJson = prefs.getString(profileKey);
        if (profileJson == null) {
          profileJson = prefs.getString('user_profile');
          if (profileJson != null) {
            await prefs.setString(profileKey, profileJson);
          }
        }
      } else {
        profileJson = prefs.getString('user_profile');
      }
      
      bool profileOk = false;
      if (profileJson != null) {
        try {
          final profile = jsonDecode(profileJson);
          _userName = profile['name'] ?? '';
          _userAge = profile['age'] ?? 0;
          _bloodType = profile['bloodType'] ?? tr.s013;
          _allergy = profile['allergy'] ?? '';
          _disease = profile['disease'] ?? '';
          _medicine = profile['medicine'] ?? '';
          _emergencyNote = profile['emergencyNote'] ?? '';
          profileOk = _userName.isNotEmpty && _userAge > 0 && _bloodType != tr.s013 && _bloodType.isNotEmpty;
        } catch (_) {}
      }
      _hasProfileReady = profileOk;

      // 条件2：紧急联系人（与 contacts_page.dart 保持一致的 key 规则）
      // userId 已在上方 line 92 声明，此处直接复用
      final contactsKey = (userId != null && userId.isNotEmpty)
          ? 'emergency_contacts_$userId'
          : 'emergency_contacts';
      final contactsJson = prefs.getString(contactsKey) ?? '[]';
      List<dynamic> contacts = [];
      try { contacts = jsonDecode(contactsJson); } catch (_) {}
      _hasContactsReady = contacts.isNotEmpty;

      // 条件3：位置权限（加超时保护，防止原生桥调用卡住导致白屏）
      try {
        _hasLocationReady = await LocationService.hasPermission()
            .timeout(const Duration(seconds: 5), onTimeout: () {
          if (kDebugMode) debugPrint('[Help] hasPermission 超时(5s)，默认 false');
          return false;
        });
      } catch (e) {
        if (kDebugMode) debugPrint('[Help] hasPermission 异常: $e');
        _hasLocationReady = false;
      }

      if (!mounted) return;
      setState(() => _prerequisitesChecked = true);

      if (_hasProfileReady && _hasContactsReady && _hasLocationReady) {
        _loadLocation();
      }
    } catch (e) {
      if (kDebugMode) debugPrint('[Help] _checkPrerequisites 异常: $e');
      // 即使出错也要让页面渲染出来，不能白屏
      if (mounted) {
        setState(() => _prerequisitesChecked = true);
      }
    }
  }

  /// 跳转到目标页面（用 push，不用 replacement，保证返回不黑屏）
  Future<void> _goToPage(Widget page) async {
    setState(() => _isChildPageOpen = true);
    await Navigator.of(context).push(
      MaterialPageRoute(builder: (context) => page),
    );
    // 用户返回后清除标记并重新检查状态
    if (mounted) {
      setState(() => _isChildPageOpen = false);
      _recheck();
    }
  }

  /// 请求位置权限（极简版 —— 用户点一下就搞定）
  ///
  /// 设计原则：
  /// - 不搞复杂引导、不搞多步说明
  /// - 用户点「去开启」→ request() → 弹系统框 → 点允许 → 完成
  /// - 如果系统不弹框（永久拒绝态）→ 一句话 + 一个按钮跳设置
  Future<void> _requestLocationPermission() async {
    if (kDebugMode) debugPrint('[Help] _requestLocationPermission 开始, 当前 _hasLocationReady=$_hasLocationReady');
    
    // ★ 修复：跳过 hasPermission 缓存检查，直接请求（Geolocator.requestPermission 会返回最新的 iOS 实际状态）
    if (kDebugMode) debugPrint('[Help] ===== 开始请求位置权限（用户主动点击）=====');
    final status = await LocationService.requestPermission();
    if (kDebugMode) debugPrint('[Help] 权限请求结果: $status, isGranted=${status.isGranted}, isLimited=${status.isLimited}');

    if ((status.isGranted || status.isLimited) && mounted) {
      // ✅ 成功 → 绿色提示
      if (kDebugMode) debugPrint('[Help] 权限授权成功！setState _hasLocationReady=true');
      setState(() => _hasLocationReady = true);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content:  Row(
            children: [
              Icon(Icons.check_circle, color: Colors.white, size: 18),
              SizedBox(width: ZaiNeSpacing.sm),
              Text(tr.s843),
            ],
          ),
          backgroundColor: Colors.green.shade600,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(ZaiNeRadius.small)),
          duration: const Duration(seconds: 2),
        ),
      );
    } else if (status.isPermanentlyDenied && mounted) {
      // ★ 永久拒绝 → 弹对话框引导去系统设置
      if (kDebugMode) debugPrint('[Help] 权限被永久拒绝，弹出引导对话框');
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          title:  Text(tr.s844),
          content:  Text(tr.s845),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child:  Text(tr.s016),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(ctx);
                _openLocationSettings();
              },
              child:  Text(tr.s846),
            ),
          ],
        ),
      );
    } else if (mounted) {
      // ❌ 失败 → SnackBar提示
      if (kDebugMode) debugPrint('[Help] 权限请求失败: $status');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content:  Row(
            children: [
              Icon(Icons.location_off, color: Colors.white, size: 18),
              SizedBox(width: ZaiNeSpacing.sm),
              Expanded(child: Text(tr.s847)),
            ],
          ),
          backgroundColor: Colors.orange.shade700,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(ZaiNeRadius.small)),
          duration: const Duration(seconds: 5),
          action: SnackBarAction(
            label: tr.s846,
            textColor: Colors.white,
            onPressed: () => _openLocationSettings(),
          ),
        ),
      );
    }
  }

  /// 打开系统设置页面（位置服务或 App 设置）
  /// ⚠️ 重要：使用 Navigator.push + EventChannel 监听 App 从后台恢复，
  ///       这样当用户在设置中开启权限并返回时，能自动刷新权限状态。
  Future<void> _openLocationSettings() async {
    try {
      if (kDebugMode) debugPrint('[Help] 调用 openAppSettings()...');
      // 使用 permission_handler 的 openAppSettings，它会在用户返回后 resolve
      final opened = await openAppSettings();
      if (kDebugMode) debugPrint('[Help] 用户已从设置返回，opened=$opened');
    } catch (e) {
      if (kDebugMode) debugPrint('[Help] openAppSettings 失败: $e');
    }

    // ⭐ 关键：用户从设置返回后，立刻重新检查权限
    if (!mounted) return;
    if (kDebugMode) debugPrint('[Help] 重新检查位置权限...');
    final hasPerm = await LocationService.hasPermission();
    if (kDebugMode) debugPrint('[Help] 重新检查结果: hasPerm=$hasPerm');

    if (hasPerm && mounted) {
      if (kDebugMode) debugPrint('[Help] 设置返回后权限已开启！setState _hasLocationReady=true');
      setState(() => _hasLocationReady = true);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content:  Row(
            children: [
              Icon(Icons.check_circle, color: Colors.white, size: 18),
              SizedBox(width: ZaiNeSpacing.sm),
              Text(tr.s843),
            ],
          ),
          backgroundColor: Colors.green.shade600,
          behavior: SnackBarBehavior.floating,
          shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(10))),
          duration: const Duration(seconds: 2),
        ),
      );
    } else if (mounted) {
      // 还是没有权限——可能用户没改，给个轻提示
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content:  Text(tr.s848),
          backgroundColor: Colors.orange.shade700,
          behavior: SnackBarBehavior.floating,
          shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(10))),
          duration: const Duration(seconds: 3),
        ),
      );
    }
  }

  /// 重新检查三道门（静默检查，不切回 loading，防止白屏）
  void _recheck() {
    // 不再把 _prerequisitesChecked 设为 false！
    // 直接在后台静默重新检查，完成后 setState 更新各状态即可
    _checkPrerequisites();
  }

  // ==================== 实时定位 ====================

  Future<void> _loadLocation() async {
    if (mounted) setState(() => _locationLoading = true);
    final result = await LocationService.getCurrentLocation();
    if (!mounted) return;
    setState(() {
      _locationLoading = false;
      if (result.isSuccess && result.latitude != null) {
        // 【v1.97.8】逆地理地址可能为 null（海外弱网/系统编码失败），不再强解包；
        // 地址缺失时由坐标 + Apple/Google 地图链接兜底。
        // 清洗 '+' 类字符（全角＋/上标⁺等），避免污染短信地址行与地图链接。
        _address = result.address
            ?.replaceAll(RegExp(r'[\u002B\uFF0B\u207A\u208B\u2795\uFB29]'), '')
            .trim();
        _coordLat = tr.s849(result.latitude!.toStringAsFixed(6));
        _coordLng = tr.s850(result.longitude!.toStringAsFixed(6));
      } else {
        _address = null;
        _coordLat = null;
        _coordLng = null;
      }
    });
  }

  // ==================== 构建 UI ====================

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !_isChildPageOpen,
      child: Builder(
        builder: (context) {
          try {
            return _buildActualPage(context);
          } catch (e, st) {
            if (kDebugMode) debugPrint('[Help] ⚠️ build 异常: $e\n$st');
            // 防止白屏：渲染一个错误提示页面，至少让用户能看到信息
            return Scaffold(
              backgroundColor: ZaiNeColors.scaffoldBg(),
              appBar: AppBar(
                backgroundColor: Colors.transparent, elevation: 0,
                leading: null,
                title: Text(tr.s851, style: TextStyle(color: ZaiNeColors.textPrimary())),
                centerTitle: true,
              ),
              body: Center(
                child: Padding(
                  padding: const EdgeInsets.all(ZaiNeSpacing.xl),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.error_outline, color: Colors.red, size: 48),
                      const SizedBox(height: ZaiNeSpacing.lg),
                       Text(tr.s852, style: TextStyle(fontSize: ZaiNeFontSize.title, fontWeight: FontWeight.bold)),
                      const SizedBox(height: ZaiNeSpacing.sm),
                      Text(tr.s853(e), style: const TextStyle(fontSize: ZaiNeFontSize.caption, color: Colors.grey)),
                      const SizedBox(height: ZaiNeSpacing.xl),
                      ElevatedButton(
                        onPressed: () => setState(() {}),
                        child:  Text(tr.s699),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }
        },
      ),
    );
  }

  /// 实际的页面构建逻辑
  Widget _buildActualPage(BuildContext context) {
    Widget child;
    if (!_prerequisitesChecked) {
      child = Scaffold(
        backgroundColor: ZaiNeColors.scaffoldBg(),
        appBar: AppBar(
          backgroundColor: Colors.transparent, elevation: 0,
          leading: null,
          title: Text(tr.s851, style: TextStyle(color: ZaiNeColors.textPrimary())),
          centerTitle: true,
        ),
        body: const Center(child: CircularProgressIndicator()),
      );
    } else {
      final missingItems = <String>[];
      if (!_hasProfileReady) missingItems.add(tr.s854);
      if (!_hasContactsReady) missingItems.add(tr.s855);
      if (!_hasLocationReady) missingItems.add(tr.s856);

      child = missingItems.isNotEmpty
          ? LightweightGuideWidget(
              hasProfileReady: _hasProfileReady,
              hasContactsReady: _hasContactsReady,
              hasLocationReady: _hasLocationReady,
              pulseController: _pulseController,
              onGoToProfile: () => _goToPage(const ProfilePage(isPushed: true)),
              onGoToContacts: () => _goToPage(const ContactsPage()),
              onRequestLocationPermission: _requestLocationPermission,
            )
          : _buildFullHelpPageWidget();
    }
    return child;
  }

  /// 构建完整求助页面 Widget（包装 FullHelpPageWidget）
  Widget _buildFullHelpPageWidget() {
    return FullHelpPageWidget(
      isTriggering: _isTriggering,
      countdown: _countdown,
      myPhone: _myPhone,
      userName: _userName,
      userAge: _userAge,
      bloodType: _bloodType,
      pulseController: _pulseController,
      onTriggerHelp: _triggerHelp,
      onCancelHelp: _cancelHelp,
      onShowPhoneInput: _showPhoneInputDialog,
      locationLoading: _locationLoading,
      locationLat: _coordLat,
      locationLng: _coordLng,
      locationAddress: _address,
      onLocationRefresh: _loadLocation,
    );
  }

  // ==================== 完整求助主界面 ====================


  /// 实时定位卡片（增强版 - 详细信息）

  // ==================== 求助核心方法 ====================

  /// 弹出手机号设置对话框（用户补填）
  void _showPhoneInputDialog() {
    final controller = TextEditingController(text: _myPhone ?? '');
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(ZaiNeRadius.card)),
        title:  Text(tr.s857, style: TextStyle(fontSize: ZaiNeFontSize.title)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
             Text(tr.s858, style: TextStyle(fontSize: ZaiNeFontSize.caption, color: Colors.grey)),
            const SizedBox(height: ZaiNeSpacing.md),
            TextField(
              controller: controller,
              keyboardType: TextInputType.phone,
              maxLength: 11,
              autofocus: true,
              decoration: InputDecoration(
                labelText: tr.s859,
                hintText: tr.s356,
                prefixIcon: const Icon(Icons.phone),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(ZaiNeRadius.input)),
                counterText: '',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child:  Text(tr.s016)),
          ElevatedButton(
            onPressed: () async {
              final phone = controller.text.trim();
              // 【2026-11-03 断点#4 修复】原硬编码 `length < 11` 只适配中国大陆 11 位号，
              // 海外号（香港 8 位、新加坡 8 位、瑞典 7-9 位、美国 10 位等）会被拒。
              // 统一走 PhoneUtil.isValid（归一化后 7-15 位即合法）。
              if (!PhoneUtil.isValid(phone)) {
                ScaffoldMessenger.of(context).showSnackBar(
                   SnackBar(content: Text(tr.s860), backgroundColor: Colors.orange),
                );
                return;
              }
              final prefs = await SharedPreferences.getInstance();
              final normalizedPhone = PhoneUtil.normalize(phone);
              await prefs.setString('user_phone', normalizedPhone);
              setState(() => _myPhone = normalizedPhone);
              if (!ctx.mounted) return;
              Navigator.pop(ctx);
              if (mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(tr.s861(normalizedPhone)), backgroundColor: Colors.green),
                );
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: ZaiNeColors.brandOrange),
            child:  Text(tr.s366, style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _triggerHelp() {
    HapticFeedback.heavyImpact();
    setState(() => _isTriggering = true);
    _countdown = 5;  // 改为5秒倒计时
    _startCountdown();
  }

  void _startCountdown() async {
    for (int i = 5; i > 0; i--) {  // 从5倒数到1
      if (!mounted || !_isTriggering) return;
      setState(() => _countdown = i);
      // 逐步加强震动反馈：5→轻，4→中，3→重，2→极重，1→警告
      if (i <= 2) {
        HapticFeedback.heavyImpact();
      } else if (i <= 4) {
        HapticFeedback.mediumImpact();
      } else {
        HapticFeedback.lightImpact();
      }
      await Future.delayed(const Duration(seconds: 1));
    }
    if (!mounted || !_isTriggering) return;
    await _executeHelp();
  }

  Future<void> _executeHelp() async {
    HapticFeedback.heavyImpact();
    _sosToken = ''; // 每次求助重新生成短链，避免沿用上一次残留的 token
    final prefs = await SharedPreferences.getInstance();
    // 与 contacts_page.dart 保持一致的 key 规则
    final userId = prefs.getString('user_id');
    final contactsKey = (userId != null && userId.isNotEmpty)
        ? 'emergency_contacts_$userId'
        : 'emergency_contacts';
    String contactsJson = prefs.getString(contactsKey) ?? '[]';
    List<Map<String, dynamic>> contacts = [];
    if (contactsJson.isNotEmpty) { try { contacts = List<Map<String, dynamic>>.from(jsonDecode(contactsJson)); } catch (_) {} }
    
    // 先获取最新位置
    await _loadLocation();

    // 【修复 v1.19.2】上传 SOS 位置到后端（守护者可通过后端查询最后位置）
    try {
      await SafetyService().recordLocationOnSOS();
      if (kDebugMode) debugPrint('[Help] SOS位置已上传到后端');
    } catch (e) {
      if (kDebugMode) debugPrint('[Help] SOS位置上传失败: $e');
    }

    // 获取用户自己的手机号
    _myPhone = prefs.getString('user_phone') ?? '';

    // 解析坐标（用于短信模板中的导航链接）
    String? latStr, lngStr;
    if (_coordLat != null && _coordLng != null) {
      // 【v1.98.8 修复】坐标格式为 "40.007569° N"（后缀），旧的 replaceAll('北纬 '/'N ') 匹配不到，
      // 导致 double.parse("40.007569N") 抛异常 → 短链生成失败 → 回退长短信（两条直链点不开）。
      // 改为正则提取纯数字，兼容 ° N/E、北纬/东经、N/E 等所有语言格式。
      latStr = RegExp(r'-?\d+(?:\.\d+)?').firstMatch(_coordLat!)?.group(0);
      lngStr = RegExp(r'-?\d+(?:\.\d+)?').firstMatch(_coordLng!)?.group(0);
    }

    // 【方案 C v1.95】SOS 短信改为"超短文本 + 后端短链(H5 求助页)"：
    // 短信仅一句求助 + zaine.love/sos/{token} 短链（约 80 字，单条 SMS 不触发 MMS），
    // 完整健康信息 / 内嵌地图 / 一键拨打急救电话 由 H5 页承载 → 根治 iOS→安卓 MMS 丢链/失败。
    String sosShortUrl = '';
    if (latStr != null && lngStr != null) {
      try {
        final lat = double.parse(latStr);
        final lng = double.parse(lngStr);
        final res = await ApiService.createSosLink(
          lat: lat,
          lng: lng,
          address: _address ?? '',
          userName: _userName,
          userPhone: _myPhone ?? '',
          age: _userAge > 0 ? _userAge : null,
          gender: '',
          bloodType: _bloodType,
          disease: _disease,
          medicine: _medicine,
          allergy: _allergy,
          message: _emergencyNote,
        );
        sosShortUrl = (res['short_url']?.toString() ?? '').trim();
        _sosToken = (res['token']?.toString() ?? '').trim();
      } catch (e) {
        if (kDebugMode) debugPrint('[Help] 生成 SOS 短链失败，回退直链长短信: $e');
      }
    }

    // 【方案 B v1.95】SOS 触发后启动实时位置推送（每 30s），
    // 让 H5 求助页真正"实时跟随"，同时同步 App 内守护圈位置
    if (_sosToken.isNotEmpty) {
      _startSosLocationTracking(_sosToken);
    }

    // 【v1.95.3】SOS 短信按接收人个性化（收发双方姓名，强化信任）。
    // 短链可用时逐人生成带姓名的单段短信；短链失败则回退超长直链兜底短信。
    String buildSosBody(Map<String, dynamic> c) {
      if (sosShortUrl.isNotEmpty) {
        return _buildShortSosMessage(
          _userName,
          (c['name']?.toString() ?? '').trim(),
          sosShortUrl,
        );
      }
      return _generateHelpMessage(_myPhone ?? '', latStr, lngStr);
    }
    if (kDebugMode) {
      final previewContact = contacts.isNotEmpty ? contacts.first : const <String, dynamic>{};
      debugPrint('[Help] 短信模板(首联系人):\n${buildSosBody(previewContact)}');
    }

    // 标记位置已获取
    _locationObtained = true;

    // ⭐ 弹出求助已触发结果对话框
    // 一条短信含完整健康/位置信息 + 苹果/Google 两条短链（短链在短信末尾各自独占一行，
    // 保证 iPhone→安卓 跨平台接收方数据检测器必能识别为可点链接）
    if (mounted) _showHelpResultDialog(contacts, buildSosBody);

    // 【v1.98.8】SOS 主路径补齐 APNs：本人 5 秒倒计时明确触发后，通知守护人 App。
    // 此前 help_page 只发短信/电话，守护人收不到 App 推送（首页"需要帮助"小路径才有）。
    // 合规：本人主动触发（非自动外发），符合 guardians-help 的红线；失败不影响短信/H5 短链主流程。
    try {
      final locationHint = (_address != null && _address!.isNotEmpty)
          ? _address
          : (latStr != null && lngStr != null ? '坐标 $latStr, $lngStr' : '位置获取中');
      await NotifyService.notifyGuardiansAboutHelp(
        message: '$_userName 触发了 SOS 求助，位置：$locationHint，请尽快联系 TA',
      );
      if (kDebugMode) debugPrint('[Help] SOS 已推送守护人（APNs）');
    } catch (e) {
      if (kDebugMode) debugPrint('[Help] SOS 推送守护人失败（不影响短信主流程）: $e');
    }
  }

  void _cancelHelp() {
    HapticFeedback.lightImpact();
    _stopSosLocationTracking();
    setState(() => _isTriggering = false);
  }

  // ========== 方案 B：SOS 实时位置推送 ==========
  /// SOS 触发后启动定时器，每 30s 把最新 GPS 推到后端，
  /// 使 H5 求助页（接收端 30s 轮询）真正"实时跟随"求助方移动。
  void _startSosLocationTracking(String token) {
    _stopSosLocationTracking(); // 防重复启动
    _sosLocationTimer = Timer.periodic(const Duration(seconds: 30), (_) async {
      if (!mounted || !_isTriggering || token.isEmpty) return;
      try {
        final result = await LocationService.getCurrentLocation();
        if (!mounted || !result.isSuccess || result.latitude == null) return;
        final lat = result.latitude!;
        final lng = result.longitude!;
        final addr = (result.address ?? '')
            .replaceAll(RegExp(r'[\u002B\uFF0B\u207A\u208B\u2795\uFB29]'), '')
            .trim();

        // 1) 推送到 H5 求助页（接收端 30s 轮询跟随）
        try {
          await ApiService.updateSosLocation(token, lat, lng, address: addr);
          if (kDebugMode) debugPrint('[Help] SOS 实时位置已推送至 H5');
        } catch (e) {
          if (kDebugMode) debugPrint('[Help] SOS 实时位置推送 H5 失败: $e');
        }

        // 2) 同步 App 内守护圈实时位置（与 recordLocationOnSOS 同源）
        try {
          await ApiService.post('/api/safety/sos-location', body: {
            'latitude': lat,
            'longitude': lng,
            'accuracy': 0.0,
            'timestamp': DateTime.now().toIso8601String(),
          }, auth: true);
        } catch (e) {
          if (kDebugMode) debugPrint('[Help] SOS 实时位置同步守护圈失败: $e');
        }

        // 3) 刷新本页位置预览
        if (mounted) {
          setState(() {
            _coordLat = tr.s864(lat.toStringAsFixed(6));
            _coordLng = tr.s865(lng.toStringAsFixed(6));
            if (addr.isNotEmpty) _address = addr;
          });
        }
      } catch (e) {
        if (kDebugMode) debugPrint('[Help] SOS 实时定位获取失败: $e');
      }
    });
  }

  /// 停止 SOS 实时位置推送定时器（取消求助 / 页面销毁时调用）
  void _stopSosLocationTracking() {
    _sosLocationTimer?.cancel();
    _sosLocationTimer = null;
  }

  Future<void> _callEmergency() async {
    await EmergencyCall.callEmergency();
  }

  String _generateHelpMessage(String myPhone, [String? latStr, String? lngStr]) {
    final now = DateTime.now();
    // 急救号码跟随设备地区（海外/港澳台/海外华裔统一按地区自适应，不再硬编码 120）
    final emergencyNum = EmergencyCall.localEmergencyNumber();
    // 【修复 v1.94.x / 2026-10-31 断点#1】手机号防御性清洗（兼容历史脏数据），
    // 统一走 PhoneUtil.normalize 与后端格式对齐
    final cleanPhone = PhoneUtil.normalize(myPhone);
    // 【v1.95.0+115 修复】日期与时间之间插入零宽空格(\u200B)：
    // 视觉不变，但打断 iOS SMS Data Detector 对"日期时间"模式的识别 → 时间戳不再显示无意义下划线
    // （手机号保持数字连续格式，Data Detector 仍识别为可拨打电话，予以保留）
    final timeStr = '${now.year}-${now.month.toString().padLeft(2,'0')}-'
        '${now.day.toString().padLeft(2,'0')}\u200B${now.hour.toString().padLeft(2,'0')}:'
        '${now.minute.toString().padLeft(2,'0')}';
    final rawAddr = (_address != null && _address!.isNotEmpty) ? _address! : tr.s866;
    // 【v1.95.0+115 修复】正则清洗所有"加号类"Unicode 字符（覆盖全角/上标/下标等伪加号变体）
    final addrPart = rawAddr.replaceAll(RegExp(r'[\u002B\uFF0B\u207A\u208B\u2795\uFB29]'), '');
    // 坐标格式：无空格，确保 iOS SMS 能正确识别为 URL
    final coordPart = (latStr != null && lngStr != null)
        ? '$latStr,$lngStr'
        : '';

    final sb = StringBuffer();
    sb.writeln(tr.s867);
    sb.writeln(timeStr);
    sb.writeln('');
    sb.writeln(tr.s868(_userName.isNotEmpty ? _userName : tr.s1242));
    // 求救者手机号——始终显示（紧急场景不能缺此信息），未设置时提示
    sb.writeln(tr.s869(cleanPhone.isNotEmpty ? cleanPhone : tr.s1243));
    sb.writeln(tr.s870(_userAge > 0 ? tr.s1244(_userAge) : tr.s1242));
    sb.writeln(tr.s871(_bloodType));
    if (_disease.isNotEmpty) sb.writeln(tr.s872(_disease));
    if (_medicine.isNotEmpty) sb.writeln(tr.s873(_medicine));
    if (_allergy.isNotEmpty) sb.writeln(tr.s874(_allergy));
    if (_emergencyNote.isNotEmpty) sb.writeln(tr.s875(_emergencyNote));
    sb.writeln('');
    // 改用普通空格破坏地址连续性，防止 iOS 短信将地址识别为可点击链接（占用 Data Detector 配额）
    final addrBroken = addrPart.contains(tr.s876)
        ? addrPart.replaceFirst(tr.s876, tr.s877)
        : addrPart.contains(tr.s878)
            ? addrPart.replaceFirst(tr.s878, tr.s879)
            : addrPart.contains(tr.s880)
                ? addrPart.replaceFirst(tr.s880, tr.s881)
                : addrPart;
    sb.writeln(tr.s882(addrBroken));

    // 【最终方案】直接使用 maps.apple.com / Google Maps 官方域名直链（海外去高德）。
    // ① maps.apple.com 是苹果自有域名，iOS Data Detector 100% 识别为可点链接；
    // ② Google Maps 全球通用，Android/iOS 均可识别；
    // ③ 不经过 FC 后端 → 无 302 跳转 → 无中转页 HTML → 无"下载提示"；
    // ④ 每条 URL 独占一行，前后空行隔离，最大化跨平台 SMS Data Detector 识别率。
    if (coordPart.isNotEmpty) {
      sb.writeln('');
      sb.writeln(tr.s883);
      // 【修复 v1.94.x】用 daddr= 而非 ll= ：ll 仅居中地图视图、不进入导航模式，
      // 接收端打开后停在坐标点、无出发点、无法一键导航；
      // daddr= 让苹果地图直接进入导航模式，起点默认取接收端当前位置（"我的位置"），
      // 接收端点"出发"即可导航到求救者位置。终点名称无需在 URL 携带（短信正文已有纯文本地址）。
      sb.writeln('https://maps.apple.com/?daddr=$coordPart');
      sb.writeln(tr.s884);
      // Google Maps 全球通用（q=纬度,经度）
      sb.writeln('https://www.google.com/maps?q=$latStr,$lngStr');
    } else {
      sb.writeln('');
      sb.writeln(tr.s885);
      sb.writeln(tr.s886);
    }

    // 页脚放在导航链接之后（用户要求：链接在上方，求助提示在最末尾）
    sb.writeln('');
    sb.writeln(tr.s887(emergencyNum));
    sb.writeln(tr.s888);
    return sb.toString().trim();
  }

  /// 【方案 C v1.95 修正】SOS 超短短信：单条 SMS 段（≤70 字、无 emoji、单行）。
  /// 关键：emoji + 多行 + 长文本会让 iOS 把发给安卓的短信转成 MMS，
  /// 而安卓 MMS 网关常整条丢弃 → 安卓"压根收不到"。压成单行纯文本段后，
  /// iOS 以"绿气泡纯短信"发送，安卓 100% 收到并自动识别短链。
  /// 完整健康信息 / 实时位置 / 内嵌地图由 H5 求助页承载。
  /// 【信任增强 v1.95.3】SOS 超短短信（单条 SMS 段 ≤70 字）：
  /// 带「发送人 + 接收人」双姓名，丰富求助语境，让紧急联系人第一眼认出是谁、明白严重性、敢点链接。
  /// iOS→iOS（iMessage）可发长文本无压力；iOS→安卓虽会转 MMS 丢链，但发送端已自动复制带链接文案可补发。
  String _buildShortSosMessage(String senderName, String receiverName, String shortUrl) {
    final s = senderName.isNotEmpty ? senderName : tr.s320;
    final r = receiverName.isNotEmpty ? receiverName : tr.s889;
    final emergencyNum = EmergencyCall.localEmergencyNumber();
    return tr.s890(r, s, shortUrl, emergencyNum);
  }

  /// 求助已触发结果弹窗
  /// 布局结构（从上到下）：
  /// 1. ⚠️ 标题栏：紧急求助已触发
  /// 2. 📨 发送求救短信模块（橙色醒目按钮）
  /// 3. 📋 求救信息预览（ExpansionTile 可展开/收起）
  /// 4. 📊 正在采取以下行动（状态追踪）
  /// 5. 🚑 拨打120急救大按钮
  /// 6. 底部「我没事了」取消
  void _showHelpResultDialog(List<Map<String, dynamic>> contacts, String Function(Map<String, dynamic>) smsContentBuilder) {
    // 取第一位联系人的信息用于"拨打联系人电话"
    final firstContact = contacts.isNotEmpty ? contacts.first : null;
    final firstContactName = firstContact?['name']?.toString() ?? tr.s346;
    final firstContactPhone = firstContact?['phone']?.toString() ?? '';

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => HelpResultDialog(
        contacts: contacts,
        contactCount: contacts.length,
        firstContactName: firstContactName,
        firstContactPhone: firstContactPhone,
        smsContentBuilder: smsContentBuilder,
        autoCallLimit: MembershipService.getAutoCallLimit(),
        onSendSMS: () async { /* 已迁移到 HelpResultDialog 内部处理 */ },
        onCallContact: () async {
          if (firstContactPhone.isNotEmpty) {
            final uri = Uri(scheme: 'tel', path: firstContactPhone);
            if (await canLaunchUrl(uri)) { await launchUrl(uri); }
            setState(() => _calledContact = true);
          }
        },
        onCall120: () async {
          await _callEmergency();
        },
        onCancel: () {
          Navigator.pop(ctx);
          _stopSosLocationTracking();
          setState(() => _isTriggering = false);
        },
        onStatusChanged: (String status) {
          if (kDebugMode) debugPrint('[HelpPage] Status changed: $status');
        },
        data: HelpDataSnapshot(
          userName: _userName,
          myPhone: _myPhone,
          userAge: _userAge,
          bloodType: _bloodType,
          disease: _disease,
          medicine: _medicine,
          allergy: _allergy,
          address: _address,
          coordLat: _coordLat,
          coordLng: _coordLng,
          calledContact: _calledContact,
          smsSent: _smsSent,
          locationObtained: _locationObtained,
        ),
        isPremium: MembershipService.isSmartMember(),
      ),
    );
  }
}
