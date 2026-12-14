import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart'; // 【v1.99.3+293】隐藏诊断入口三连击震动反馈
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'profile_page.dart';
import 'subscription_page.dart';
import 'onboarding_page.dart';
import '../main.dart';
import '../theme/theme_helper.dart';
import '../data/app_constants.dart';
import '../services/membership_service.dart';
import '../services/checkin_reminder_service.dart'; // 【v1.97.1+157】id=0/id=3 提醒排程（含签到闸门）
import '../services/home_arrival_service.dart'; // 【v1.98.0】到家围栏：配置读写 + 原生桥接 + 定位权限
import 'diagnostic_page.dart'; // 【v1.98.2 诊断页】地理围栏状态直读（调试）
import '../widgets/developer_mode.dart';
import '../config/feature_flags.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import '../services/api/user_service.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../l10n/i18n.dart';
import '../l10n/locale_notifier.dart';
import '../config/app_config.dart';
import '../utils/emergency_call.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> with DeveloperMode<SettingsPage> {
  TimeOfDay _reminderTime = const TimeOfDay(hour: 20, minute: 0);
  bool _reminderEnabled = true;
  bool _systemReminderEnabled = true; // 系统提醒：未签到时额外提醒
  String? _userName;
  bool _isLoggedIn = false;
  bool _isProfileComplete = false; // 【修复 v1.17.1】健康档案完整性标记
  ZaiNeThemeMode _currentTheme = ZaiNeThemeMode.light;

  // —— 到家提醒（v1.98.0）——
  bool _homeArrivalEnabled = false;
  bool _homeArrivalModeB = false; // false=仅提醒本人(本地通知) true=同时通知守护人
  bool _homeSet = false;
  String? _homeAddress;
  bool _locationAlways = false; // 定位权限是否有效（必须 Always，围栏后台唤醒前提）

  // 【v1.99.3+293 隐藏诊断入口】正式包三连击版本号进只读诊断页（完全静默，无视觉提示）
  // 独立于开发者模式 mixin 的 devTapCount，避免触发橙色高亮/计数徽标等暴露手势的反馈。
  int _hiddenDiagTapCount = 0;
  DateTime? _hiddenDiagLastTap;

  @override
  void initState() {
    super.initState();
    _loadSettings();
    themeNotifier.addListener(_onThemeChanged);
    // 【v1.98.9】监听原生定位授权变更（用户在系统弹窗选了始终/仅使用期间后回传）
    HomeArrivalService.onAuthChanged = _handleAuthChanged;
    // 【v1.98.0】新用户一次性引导开启到家提醒（仅海外版、仅一次）
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _maybeShowHomeArrivalNewUserPrompt();
    });
  }

  @override
  void dispose() {
    HomeArrivalService.onAuthChanged = null;
    themeNotifier.removeListener(_onThemeChanged);
    super.dispose();
  }

  void _onThemeChanged() {
    if (!mounted) return;
    setState(() => _currentTheme = themeNotifier.mode);
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    
    // 【修复 v1.75.0】按用户隔离读取健康档案，与 profile_page.dart 保存逻辑一致
    final userId = prefs.getString('user_id');
    final phone = prefs.getString('user_phone');
    
    String? profileJson;
    String? profileKey;
    
    if (userId != null && userId.isNotEmpty) {
      profileKey = 'user_profile_$userId';
      profileJson = prefs.getString(profileKey);
      
      // 兼容旧数据：如果用户特定的键不存在，尝试全局键
      if (profileJson == null) {
        profileJson = prefs.getString('user_profile');
        // 如果找到了旧数据，迁移到用户特定的键
        if (profileJson != null) {
          await prefs.setString(profileKey, profileJson);
          if (kDebugMode) debugPrint('[SettingsPage] ✅ 健康档案已从全局键迁移到用户特定键: $profileKey');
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
      // 未登录状态，读取全局键（兼容性）
      profileKey = 'user_profile';
      profileJson = prefs.getString(profileKey);
    }
    
    if (profileJson != null) {
      final profile = jsonDecode(profileJson);
      _userName = profile['name'];
    }
    // 【修复 v1.17.1】检查健康档案是否真正填写完整（与 newbie_task_card 逻辑一致）
    _isProfileComplete = _checkProfileComplete(profileJson);

    // 【v1.98.0】加载到家提醒配置
    _homeArrivalEnabled = await HomeArrivalService.isEnabled();
    _homeArrivalModeB = await HomeArrivalService.isModeB();
    _homeSet = await HomeArrivalService.hasHomeSet();
    _homeAddress = await HomeArrivalService.getHomeAddress();
    _locationAlways = _homeArrivalEnabled
        ? await HomeArrivalService.isLocationAlways()
        : false;

    if (!mounted) return;
    setState(() {
      _isLoggedIn = prefs.getBool('is_logged_in') ?? false;
      _reminderEnabled = prefs.getBool('reminder_enabled') ?? true;
      _systemReminderEnabled = prefs.getBool('system_reminder_enabled') ?? true;
      final hour = prefs.getInt('reminder_hour') ?? 20;
      final minute = prefs.getInt('reminder_minute') ?? 0;
      _reminderTime = TimeOfDay(hour: hour, minute: minute);
      _currentTheme = themeNotifier.mode;
    });
  }

  Future<void> _saveReminderTime(TimeOfDay time) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('reminder_hour', time.hour);
    await prefs.setInt('reminder_minute', time.minute);
    if (!mounted) return;
    setState(() => _reminderTime = time);

    // 如果提醒已开启，重新调度通知
    if (_reminderEnabled) {
      await _scheduleNotification(prefs);
    }

    if (mounted && _reminderEnabled) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(tr.s125(time.format(context))),
          backgroundColor: ZaiNeColors.brandOrange,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(ZaiNeRadius.small)),
        ),
      );
    }
  }

  Future<void> _toggleReminder(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('reminder_enabled', value);
    if (!mounted) return;
    setState(() => _reminderEnabled = value);

    if (value) {
      // 开启提醒 → 调度通知
      await _scheduleNotification(prefs);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(tr.s126(_reminderTime.format(context))),
            backgroundColor: ZaiNeColors.brandOrange,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(ZaiNeRadius.small)),
          ),
        );
      }
    } else {
      // 关闭提醒 → 取消所有签到通知
      await _cancelAllNotifications();
    }
  }

  // —— 到家提醒（v1.98.0）——
  /// 【v1.98.9 修复】开启到家提醒必须「始终允许」定位：Apple 规定后台地理围栏唤醒
  /// 被挂起/被杀的 App 唯一合法权限是 Always；WhenInUse 仅前台有效。
  /// 流程：已有 Always → 直接生效；否则先乐观开启 + 弹系统定位授权窗，
  ///       待用户在弹窗选择后由 _handleAuthChanged 最终裁定（非 Always 回退关闭）。
  Future<void> _toggleHomeArrival(bool value) async {
    if (!mounted) return;
    if (!value) {
      setState(() => _homeArrivalEnabled = false);
      await HomeArrivalService.setEnabled(enabled: false, modeB: _homeArrivalModeB);
      return;
    }

    final always = await HomeArrivalService.isLocationAlways();
    if (always) {
      setState(() => _homeArrivalEnabled = true);
      await HomeArrivalService.setEnabled(enabled: true, modeB: _homeArrivalModeB);
      _refreshLocationAlways();
      _maybeHintSetHome();
      return;
    }

    // 【v1.98.9 修复】无 Always 时只乐观开启开关，不再单独弹系统授权窗：
    // 授权请求统一由 setEnabled → _startMonitoring → 原生 startHomeGeofence 发起，
    // 消除同一次点击连续两次 requestAlwaysAuthorization() 导致的弹窗连发。
    // 注意：_startMonitoring 在无家位置时会 early return，此时不弹窗，
    // 故保留 _maybeHintSetHome 引导用户先设家位置（这条不与系统窗叠加）。
    setState(() => _homeArrivalEnabled = true);
    await HomeArrivalService.setEnabled(enabled: true, modeB: _homeArrivalModeB);
    _maybeHintSetHome();
  }

  /// 用户在系统弹窗选完定位权限后，由原生 onAuthChanged 回调触发：
  /// 【v1.98.9 修复】只有选「始终允许」才真正生效；选「仅使用期间」/拒绝 → 回退关闭。
  /// 【v1.99.1+283 修复】直接接收原生传入的 status，区分 iOS 两阶段授权：
  ///   - whileInUse = 中间态（用户刚点「使用期间允许」，紧跟着还会弹「始终允许」升级窗），
  ///     ★ 绝不能在此回退关闭★，否则第 2 阶段选了「始终」也会被守卫挡住、开关永远开不了。
  ///   - always = 最终授予 → 生效；denied/restricted = 明确拒绝 → 回退关闭。
  Future<void> _handleAuthChanged(String status) async {
    // 【v1.98.9 修复】回调守卫：功能未开启时完全忽略授权变更。
    // 否则冷启动创建 CLLocationManager / 用户在别处授权都会回传，
    // 导致功能没开也弹「需要始终允许」SnackBar，甚至被下方 always 分支误开启。
    if (!await HomeArrivalService.isEnabled()) return;
    if (!mounted) return;

    // 【v1.99.1+283】中间态：只更新 UI 标记，不动开关。
    // iOS 申请 Always 时先弹「使用期间」窗，选完紧接着弹「后台/始终」升级窗；
    // 第一次回调 status=whileInUse 时若关闭开关，第二次选了始终也会被判功能已关而丢弃。
    if (status == 'whileInUse' || status == 'notDetermined') {
      setState(() => _locationAlways = false);
      return;
    }

    setState(() => _locationAlways = (status == 'always'));
    if (status == 'always') {
      await HomeArrivalService.setEnabled(enabled: true, modeB: _homeArrivalModeB);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(tr.homeArrivalAlwaysGranted),
            backgroundColor: Colors.green,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(ZaiNeRadius.small)),
          ),
        );
      }
    } else {
      // denied / restricted：明确拒绝 → 功能无法后台触发，回退关闭
      setState(() => _homeArrivalEnabled = false);
      await HomeArrivalService.setEnabled(enabled: false, modeB: _homeArrivalModeB);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(tr.homeArrivalNeedLocationPerm),
            backgroundColor: Colors.orange,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(ZaiNeRadius.small)),
          ),
        );
      }
    }
  }

  void _refreshLocationAlways() async {
    final always = await HomeArrivalService.isLocationAlways();
    if (mounted) setState(() => _locationAlways = always);
  }

  /// 【v1.99.0+278】到家提醒权限「一键开启」：
  /// 先请求系统升级弹窗（含「始终允许」选项），用户在弹窗里选始终即可，
  /// 免去跳系统设置页手动翻找。
  /// 仅当用户已选「不允许」（永久拒绝，iOS 不会再弹窗）时才回退跳设置页。
  Future<void> _upgradeLocationAlways() async {
    final status = await Permission.locationWhenInUse.status;
    // 【v1.99.1+283】边界：升级窗 iOS 只弹一次。若已弹过（记录标志）却仍非 Always，
    // 说明用户在升级窗选了「仅使用期间」/拒绝——再请求会被系统静默忽略，
    // 必须跳系统设置让用户手动改「始终」，否则点了没反应、卡死。
    final alreadyPrompted = await HomeArrivalService.hasPromptedAlways();
    if (status.isPermanentlyDenied || (alreadyPrompted && !await HomeArrivalService.isLocationAlways())) {
      await HomeArrivalService.openAppSettings();
      return;
    }
    // 首次：未决定 / 仅使用期间 → 触发系统升级弹窗（含「始终」选项）
    // 授权结果由原生 onAuthChanged → _handleAuthChanged 最终裁定
    await HomeArrivalService.requestLocationAlways();
  }

  void _maybeHintSetHome() {
    if (!mounted) return;
    if (!_homeSet) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(tr.homeArrivalSetHomeHint),
          backgroundColor: ZaiNeColors.brandOrange,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(ZaiNeRadius.small)),
        ),
      );
    }
  }

  Future<void> _setHomeArrivalModeB(bool value) async {
    if (!mounted) return;
    setState(() => _homeArrivalModeB = value);
    await HomeArrivalService.setEnabled(enabled: _homeArrivalEnabled, modeB: value);
  }

  Future<void> _setHomeByCurrentLocation() async {
    try {
      await HomeArrivalService.setHomeByCurrentLocation();
      final addr = await HomeArrivalService.getHomeAddress();
      if (!mounted) return;
      setState(() {
        _homeSet = true;
        _homeAddress = addr;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(tr.homeArrivalHomeSet),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(ZaiNeRadius.small)),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${tr.homeArrivalSetHomeFailed}: $e'),
          backgroundColor: Colors.orange,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  Future<void> _setHomeByMapPicker() async {
    try {
      await HomeArrivalService.setHomeByMapPicker();
      final addr = await HomeArrivalService.getHomeAddress();
      if (!mounted) return;
      setState(() {
        _homeSet = true;
        _homeAddress = addr;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(tr.homeArrivalHomeSet),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(ZaiNeRadius.small)),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      // 用户在原生地图页取消选点会抛 CANCELLED，不当错误处理
      if (e.toString().contains('CANCELLED')) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${tr.homeArrivalSetHomeFailed}: $e'),
          backgroundColor: Colors.orange,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  Widget _buildHomeArrivalSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(tr.homeArrivalTitle),
        Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(ZaiNeRadius.card)),
          child: Column(
            children: [
              SwitchListTile(
                title: Text(tr.homeArrivalEnable),
                subtitle: Text(tr.homeArrivalDesc),
                value: _homeArrivalEnabled,
                onChanged: _toggleHomeArrival,
                activeThumbColor: ZaiNeColors.brandOrange,
              ),
              AnimatedSize(
                duration: const Duration(milliseconds: 250),
                curve: Curves.easeInOut,
                alignment: Alignment.topCenter,
                child: _homeArrivalEnabled
                    ? Column(
                        key: const ValueKey('home_arrival_options'),
                        children: [
                          const Divider(height: 1),
                          SwitchListTile(
                            title: Text(tr.homeArrivalModeBNotify),
                            subtitle: Text(tr.homeArrivalModeBDetail),
                            value: _homeArrivalModeB,
                            onChanged: _setHomeArrivalModeB,
                            activeThumbColor: ZaiNeColors.brandOrange,
                          ),
                          const Divider(height: 1),
                          // 设家：状态行 + 两个等宽按钮（避免塞进 trailing 被挤压导致竖排错乱）
                          Padding(
                            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                            child: Row(
                              children: [
                                Icon(Icons.home_outlined, color: Colors.orange.shade700),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        _homeSet ? tr.homeArrivalHomeSet : tr.homeArrivalSetHome,
                                        style: const TextStyle(fontWeight: FontWeight.w600),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        _homeSet
                                            ? (_homeAddress ?? tr.homeArrivalHomeSet)
                                            : tr.homeArrivalHomeNotSet,
                                        style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
                                      ),
                                    ],
                                  ),
                                ),
                                if (_homeSet)
                                  const Icon(Icons.check_circle_outline, color: Colors.green),
                              ],
                            ),
                          ),
                          // 【v1.99.1+286】两按钮改竖排各占整行：法语长文案原在平分宽度下逐词换行，美观度差
                          Padding(
                            padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
                            child: Column(
                              children: [
                                SizedBox(
                                  width: double.infinity,
                                  child: OutlinedButton.icon(
                                    icon: const Icon(Icons.map_outlined, size: 18),
                                    label: Text(tr.homeArrivalPickOnMap),
                                    onPressed: _setHomeByMapPicker,
                                    style: OutlinedButton.styleFrom(
                                      foregroundColor: Colors.orange.shade700,
                                      side: BorderSide(color: Colors.orange.shade200),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                SizedBox(
                                  width: double.infinity,
                                  child: OutlinedButton.icon(
                                    icon: const Icon(Icons.my_location, size: 18),
                                    label: Text(tr.homeArrivalUseCurrent),
                                    onPressed: _setHomeByCurrentLocation,
                                    style: OutlinedButton.styleFrom(
                                      foregroundColor: Colors.orange.shade700,
                                      side: BorderSide(color: Colors.orange.shade200),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          // 权限不足提示：功能需「始终允许」定位权限才能在后台触发
                          if (_homeArrivalEnabled && !_locationAlways)
                            Padding(
                              padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                              child: Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: Colors.orange.shade50,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(color: Colors.orange.shade200),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Icon(Icons.warning_amber_rounded,
                                            color: Colors.orange.shade700, size: 18),
                                        const SizedBox(width: 8),
                                        Expanded(
                                          child: Text(
                                            tr.homeArrivalNeedAlways,
                                            style: TextStyle(
                                                color: Colors.orange.shade900, fontSize: 13),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 8),
                                    Align(
                                      alignment: Alignment.centerRight,
                                      child: TextButton(
                                        onPressed: _upgradeLocationAlways,
                                        child: Text(tr.homeArrivalGoSettings),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                        ],
                      )
                    : const SizedBox.shrink(key: ValueKey('empty')),
              ),
              // 【v1.99.1+286】诊断页仅 debug 可见：正式版含经纬度/APNs/守护人 token 等调试信息，不对终端用户暴露
              // 【v1.99.3+290】编译期开关 ZAI_SHOW_DIAGNOSTICS：仅 TestFlight 排障包显式注入 =true 才显示；
              // 正式上架包不传该 define → 常量 false → 此入口编译期不存在，普通用户绝不可见。
              if (kDebugMode || const bool.fromEnvironment('ZAI_SHOW_DIAGNOSTICS'))
                ListTile(
                  leading: const Icon(Icons.bug_report_outlined, color: Colors.grey),
                  title: Text(tr.s1219),
                  subtitle: Text(tr.s1220),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const DiagnosticPage()),
                    );
                  },
                ),
            ],
          ),
        ),
      ],
    );
  }

  // —— 新用户一次性引导（v1.98.0）——
  Future<void> _maybeShowHomeArrivalNewUserPrompt() async {
    if (AppConfig.isChinaRegion) return;
    if (!await HomeArrivalService.shouldShowNewUserPrompt()) return;
    if (!mounted) return;
    _showHomeArrivalNewUserPrompt();
  }

  void _showHomeArrivalNewUserPrompt() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(ZaiNeRadius.card)),
        title: Row(
          children: [
            Icon(Icons.home_outlined, color: Colors.orange.shade700),
            const SizedBox(width: ZaiNeSpacing.sm),
            Text(tr.homeArrivalNewUserTitle),
          ],
        ),
        content: Text(tr.homeArrivalNewUserBody),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              HomeArrivalService.markNewUserPrompted();
            },
            child: Text(tr.homeArrivalNewUserLater),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(context);
              await HomeArrivalService.markNewUserPrompted();
              // 【v1.99.1+283】默认同时开启「通知守护人」——兑现「让牵挂有回音」卖点：
              // 用户点「开启」即让守护人收到「已安全到家」，不必再手动翻找第二行开关。
              if (mounted) setState(() => _homeArrivalModeB = true);
              await _toggleHomeArrival(true);
            },
            child: Text(tr.homeArrivalNewUserEnable),
          ),
        ],
      ),
    );
  }

  /// 初始化通知插件（单例模式）
  static final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();

  Future<void> _initNotifications() async {
    tz.initializeTimeZones();
    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );
    const initSettings = InitializationSettings(android: androidSettings, iOS: iosSettings);
    await _notifications.initialize(initSettings);
  }

  /// 调度每日签到提醒通知（v2.0 增加断签预警）
  /// 【v1.97.1+157 修复】id=0(主提醒)/id=3(系统提醒) 改由 CheckInReminderService 统一排程，
  ///   已实现「今日已签到则跳过 + 单次排程 + App 启动/前台重排」，根除「已签到仍收到定时提醒」。
  Future<void> _scheduleNotification(SharedPreferences prefs) async {
    // 先检查/请求通知权限
    final status = await Permission.notification.status;
    if (status.isDenied) {
      final result = await Permission.notification.request();
      if (result.isDenied) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar( SnackBar(
          content: Text(tr.s003),
          backgroundColor: Colors.orange,
          behavior: SnackBarBehavior.floating,
        ));
        return;
      }
    }

    await _initNotifications();

    // 取消旧的断签预警通知（id=0/id=3 由 CheckInReminderService 内部统一 cancel+排程）
    await _notifications.cancel(1);
    await _notifications.cancel(2);

    // ====== 主提醒(id=0) + 系统提醒(id=3)：委托 CheckInReminderService（含签到闸门）======
    await CheckInReminderService.scheduleReminders(
      prefs,
      systemReminderEnabled: _systemReminderEnabled,
    );

    // ====== 断签预警通知（id=1,2）—— 根据上次签到时间动态调度 ======
    await _scheduleMissedCheckInAlerts(prefs);

    // 立即保存调度状态
    await prefs.setBool('notification_scheduled', true);
  }

  /// 断签预警：根据上次签到时间，调度递进式提醒
  Future<void> _scheduleMissedCheckInAlerts(SharedPreferences prefs) async {
    final lastDateStr = prefs.getString('last_check_in_date');
    if (lastDateStr == null) return; // 从未签到，不触发预警

    final today = DateTime.now();
    final todayStr = '${today.year}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}';

    // 如果今天已签到，不需要预警
    if (lastDateStr == todayStr) return;

    final lastDate = DateTime.parse(lastDateStr);
    final daysSinceLastCheckIn = today.difference(lastDate).inDays;

    final alertAndroidDetails = AndroidNotificationDetails(
      'checkin_alert',
      tr.s004,
      channelDescription: tr.s005,
      importance: Importance.high,
      priority: Priority.high,
      showWhen: true,
      icon: '@mipmap/ic_launcher',
    );
    const alertIosDetails = DarwinNotificationDetails();
    final alertDetails = NotificationDetails(android: alertAndroidDetails, iOS: alertIosDetails);

    // 根据断签天数选择文案和时间（递进式）
    String title;
    String body;
    int alertHour;
    int alertMinute;

    if (daysSinceLastCheckIn == 1) {
      // 第1天未签到 → 18:00 温和提醒
      title = tr.s006;
      body = tr.s007;
      alertHour = 18;
      alertMinute = 0;
    } else if (daysSinceLastCheckIn == 2) {
      // 第2天未签到 → 12:00 中度提醒
      title = tr.s008;
      body = tr.s009;
      alertHour = 12;
      alertMinute = 0;
    } else if (daysSinceLastCheckIn >= 3) {
      // 第3天+未签到 → 09:00 强提醒（本机本地通知，仅提醒自己，不通知守护人，CN/海外均可）
      title = tr.s127(daysSinceLastCheckIn);
      body = tr.s011;
      alertHour = 9;
      alertMinute = 0;
    } else {
      return; // 今天已签到或异常情况
    }

    // 调度预警通知（只调度一次，今天如果过了时间就明天）
    var alertTime = today.copyWith(hour: alertHour, minute: alertMinute, second: 0);
    if (alertTime.isBefore(DateTime.now())) {
      alertTime = alertTime.add(const Duration(days: 1));
    }
    final tzAlertTime = tz.TZDateTime.from(alertTime, tz.local);

    await _notifications.zonedSchedule(
      1, // 使用id=1作为断签预警
      title,
      body,
      tzAlertTime,
      alertDetails,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation: UILocalNotificationDateInterpretation.absoluteTime,
    );

    if (kDebugMode) debugPrint('[Settings] 断签预警已调度: $daysSinceLastCheckIn天未签到，$alertHour:$alertMinute提醒');
  }

  /// 切换系统提醒开关
  Future<void> _toggleSystemReminder(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('system_reminder_enabled', value);
    if (!mounted) return;
    setState(() => _systemReminderEnabled = value);

    if (value && _reminderEnabled) {
      // 开启系统提醒且每日提醒已开启 → 重新调度通知
      await _scheduleNotification(prefs);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar( SnackBar(
          content: Text(tr.s012),
          backgroundColor: ZaiNeColors.brandOrange,
          behavior: SnackBarBehavior.floating,
        ));
      }
    } else if (!value) {
      // 关闭系统提醒 → 取消系统提醒通知（id=3）
      await _notifications.cancel(3);
    }
  }

  /// 取消所有签到提醒通知
  Future<void> _cancelAllNotifications() async {
    await _notifications.cancel(0);
    await _notifications.cancel(1);
    await _notifications.cancel(2);
    await _notifications.cancel(3); // 系统提醒
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('notification_scheduled', false);
  }

  Future<void> _selectTime() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: _reminderTime,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            timePickerTheme: TimePickerThemeData(
              backgroundColor: ZaiNeColors.cardBg(),  // 自动适配暗黑模式
              hourMinuteTextColor: ZaiNeColors.brandOrange,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null && picked != _reminderTime) {
      await _saveReminderTime(picked);
    }
  }

  void _openProfile() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (context) => const ProfilePage(isPushed: true)),
    ).then((_) => _loadSettings());
  }

  /// 【修复 v1.17.1】检查健康档案是否已真正填写完整
  /// 复用 newbie_task_card 的字段级判断逻辑，确保一致性
  static bool _checkProfileComplete(String? profileJson) {
    if (profileJson == null || profileJson.isEmpty) return false;
    try {
      final profile = jsonDecode(profileJson) as Map<String, dynamic>;
      final name = profile['name']?.toString();
      final bloodType = profile['bloodType']?.toString();
      final allergy = profile['allergy']?.toString();
      final disease = profile['disease']?.toString();
      final medicine = profile['medicine']?.toString();
      final emergencyNote = profile['emergencyNote']?.toString();
      final ageRaw = profile['age'];
      final age = ageRaw is int ? ageRaw : int.tryParse(ageRaw?.toString() ?? '');
      // 任一关键字段有实际内容即视为已完善
      return (name != null && name.isNotEmpty) ||
          (bloodType != null && bloodType.isNotEmpty && bloodType != tr.s013) ||
          (allergy != null && allergy.isNotEmpty) ||
          (disease != null && disease.isNotEmpty) ||
          (medicine != null && medicine.isNotEmpty) ||
          (emergencyNote != null && emergencyNote.isNotEmpty) ||
          (age != null && age > 0);
    } catch (e) {
      return false;
    }
  }

  Future<void> _logout() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(ZaiNeRadius.card)),
        title:  Text(tr.s014),
        content:  Text(tr.s015),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child:  Text(tr.s016),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child:  Text(tr.s017),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      final prefs = await SharedPreferences.getInstance();
      final userId = prefs.getString('user_id') ?? '';

      // 1. 清除登录态（SharedPreferences + iOS Keychain 两端都要清，F2 修复）
      await prefs.setBool('is_logged_in', false);
      await prefs.remove('auth_token');
      await prefs.remove('user_id');
      await prefs.remove('user_phone');
      const secureStorage = FlutterSecureStorage();
      await secureStorage.delete(key: 'auth_token');
      await secureStorage.delete(key: 'user_id');
      await secureStorage.delete(key: 'user_phone');

      // 2. 清除引导完成标记，确保下次回到引导页登录
      await prefs.remove('onboarding_completed');

      // 3. 清除本地健康档案（全局 + 用户隔离）
      await prefs.remove('user_profile');
      if (userId.isNotEmpty) {
        await prefs.remove('user_profile_$userId');
      }

      // 4. 清除头像数据（全局 + 用户隔离）
      await prefs.remove('avatar_path');
      await prefs.remove('avatar_base64');
      if (userId.isNotEmpty) {
        await prefs.remove('avatar_path_$userId');
        await prefs.remove('avatar_base64_$userId');
      }

      // 5. 清除紧急联系人（全局 + 用户隔离）
      await prefs.remove('emergency_contacts');
      if (userId.isNotEmpty) {
        await prefs.remove('emergency_contacts_$userId');
      }

      // 6. 清除签到状态
      await prefs.remove('last_check_in_date');
      if (userId.isNotEmpty) {
        await prefs.remove('last_check_in_date_$userId');
      }
      await prefs.remove('continuous_days');
      await prefs.remove('total_check_in_days');
      await prefs.remove('checkin_history');
      if (userId.isNotEmpty) {
        await prefs.remove('continuous_days_$userId');
        await prefs.remove('total_check_in_days_$userId');
        await prefs.remove('checkin_history_$userId');
      }

      // 7. 清除新手任务状态
      await prefs.remove('newbie_tasks_collapsed');
      await prefs.remove('newbie_tasks_all_done_shown');
      await prefs.remove('newbie_card_sent');
      await prefs.remove('newbie_task_location');

      // 8. 清除会员缓存
      await MembershipService.clear();

      // 9. 清除 pending card code
      await prefs.remove('pending-card-code');

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
         SnackBar(
          content: Text(tr.s018),
          backgroundColor: ZaiNeColors.brandOrange,
          behavior: SnackBarBehavior.floating,
        ),
      );

      // 退出后跳转到引导页（第5页就是登录页）
      await Future.delayed(const Duration(milliseconds: 800));
      if (!mounted) return;
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const OnboardingPage()),
        (route) => false,
      );
    }
  }

  void _showThemePicker() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => StatefulBuilder(
        builder: (context, setModalState) {
          return Padding(
            padding: const EdgeInsets.all(ZaiNeSpacing.xl),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                 Text(
                  tr.s019,
                  style: TextStyle(fontSize: ZaiNeFontSize.subtitle, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: ZaiNeSpacing.xl),
                _themeOption(
                  context, setModalState,
                  ZaiNeThemeMode.light,
                  Icons.wb_sunny_outlined,
                  tr.s020,
                  tr.s021,
                  const Color(0xFFFFF8F0),
                ),
                const SizedBox(height: ZaiNeSpacing.md),
                _themeOption(
                  context, setModalState,
                  ZaiNeThemeMode.dark,
                  Icons.nightlight_outlined,
                  tr.s022,
                  tr.s023,
                  const Color(0xFF121212),
                ),
                const SizedBox(height: ZaiNeSpacing.md),
                _themeOption(
                  context, setModalState,
                  ZaiNeThemeMode.soft,
                  Icons.auto_awesome_outlined,
                  tr.s024,
                  tr.s025,
                  const Color(0xFFF2EDE8),
                ),
                const SizedBox(height: ZaiNeSpacing.sm),
              ],
            ),
          );
        },
      ),
    );
  }

  // 【多语言 i18n Stage 5】当前语言偏好对应的展示名
  String _languageLabel(AppLanguage lang) {
    switch (lang) {
      case AppLanguage.system:
        return tr.langSystem;
      case AppLanguage.simplifiedChinese:
        return tr.langZhCn;
      case AppLanguage.traditionalChinese:
        return tr.langZhTw;
      case AppLanguage.english:
        return tr.langEn;
      case AppLanguage.japanese:
        return '日本語';
      case AppLanguage.korean:
        return '한국어';
      case AppLanguage.german:
        return 'Deutsch';
      case AppLanguage.french:
        return 'Français';
      case AppLanguage.spanish:
        return 'Español';
    }
  }

  // 【多语言 i18n Stage 5】语言选择弹窗
  void _showLanguagePicker() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => StatefulBuilder(
        builder: (context, setModalState) {
          final options = [
            // 【四语上架】语言列表按"独居安全目标群体占比"战略排序：
            // English(全球默认) → 简体中文(主人语言) → 日→韩→德→法(按独居相关度) → 繁體中文(TW/HK 合并)
            // 首次未选择时内部仍默认跟随系统（AppLanguage.system），不提供手动入口
            (AppLanguage.english, Icons.translate_outlined, tr.langEn),
            (AppLanguage.simplifiedChinese, Icons.translate_outlined, tr.langZhCn),
            (AppLanguage.japanese, Icons.translate_outlined, '日本語'),
            (AppLanguage.korean, Icons.translate_outlined, '한국어'),
            (AppLanguage.german, Icons.translate_outlined, 'Deutsch'),
            (AppLanguage.french, Icons.translate_outlined, 'Français'),
            (AppLanguage.spanish, Icons.translate_outlined, 'Español'),
            (AppLanguage.traditionalChinese, Icons.translate_outlined, tr.langZhTw),
          ];
          return SafeArea(
            child: Container(
              constraints: BoxConstraints(
                maxHeight: MediaQuery.of(context).size.height * 0.72,
              ),
              padding: EdgeInsets.only(
                left: ZaiNeSpacing.xl,
                right: ZaiNeSpacing.xl,
                top: ZaiNeSpacing.xl,
                bottom: ZaiNeSpacing.xl + MediaQuery.of(context).viewPadding.bottom,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    tr.languageSettings,
                    style: TextStyle(fontSize: ZaiNeFontSize.subtitle, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: ZaiNeSpacing.xl),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ...options.map((opt) {
                            final lang = opt.$1;
                            final icon = opt.$2;
                            final label = opt.$3;
                            final isSelected = localeNotifier.language == lang;
                            return Padding(
                              padding: const EdgeInsets.only(bottom: ZaiNeSpacing.md),
                              child: InkWell(
                                onTap: () async {
                                  final ctx = context;
                                  await localeNotifier.setLanguage(lang);
                                  if (!mounted) return;
                                  setModalState(() {});
                                  setState(() {});
                                  if (ctx.mounted) Navigator.pop(ctx);
                                },
                                borderRadius: BorderRadius.circular(ZaiNeRadius.card),
                                child: Container(
                                  padding: const EdgeInsets.all(ZaiNeSpacing.lg),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(ZaiNeRadius.card),
                                    border: Border.all(
                                      color: isSelected ? ZaiNeColors.brandOrange : Colors.grey.shade200,
                                      width: isSelected ? 2 : 1,
                                    ),
                                    color: isSelected
                                        ? ZaiNeColors.brandOrange.withValues(alpha: 0.05)
                                        : Colors.transparent,
                                  ),
                                  child: Row(
                                    children: [
                                      Icon(icon, color: isSelected ? ZaiNeColors.brandOrange : Colors.grey.shade600),
                                      const SizedBox(width: ZaiNeSpacing.md),
                                      Expanded(
                                        child: Text(
                                          label,
                                          style: TextStyle(
                                            fontSize: ZaiNeFontSize.body,
                                            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                                            color: isSelected ? ZaiNeColors.brandOrange : ZaiNeColors.textPrimary(),
                                          ),
                                        ),
                                      ),
                                      if (isSelected)
                                        Icon(Icons.check_circle, color: ZaiNeColors.brandOrange),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          }),
                          const SizedBox(height: ZaiNeSpacing.sm),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _themeOption(
    BuildContext context,
    StateSetter setModalState,
    ZaiNeThemeMode mode,
    IconData icon,
    String title,
    String subtitle,
    Color previewColor,
  ) {
    final isSelected = _currentTheme == mode;
    return InkWell(
      onTap: () async {
        final ctx = context; // 保存 context 引用
        await themeNotifier.setMode(mode);
        if (!mounted) return;
        setModalState(() {});
        setState(() => _currentTheme = mode);
        if (ctx.mounted) Navigator.pop(ctx);
      },
      borderRadius: BorderRadius.circular(ZaiNeRadius.card),
      child: Container(
        padding: const EdgeInsets.all(ZaiNeSpacing.lg),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(ZaiNeRadius.card),
          border: Border.all(
            color: isSelected ? ZaiNeColors.brandOrange : Colors.grey.shade200,
            width: isSelected ? 2 : 1,
          ),
          color: isSelected
              ? ZaiNeColors.brandOrange.withValues(alpha: 0.05)
              : Colors.transparent,
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: previewColor,
                borderRadius: BorderRadius.circular(ZaiNeRadius.small),
                border: Border.all(color: ZaiNeColors.borderColor()),
              ),
              child: Icon(icon, size: 20, color: ZaiNeColors.brandOrange),
            ),
            const SizedBox(width: ZaiNeSpacing.lg),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
                  Text(
                    subtitle,
                    style: TextStyle(fontSize: ZaiNeFontSize.caption, color: Colors.grey.shade500),
                  ),
                ],
              ),
            ),
            if (isSelected)
              const Icon(Icons.check_circle, color: ZaiNeColors.brandOrange),
          ],
        ),
      ),
    );
  }

  /// 【CN 合规】位置共享说明弹窗：讲清共享模型，强化 App 内告知
  void _showLocationSharingInfo() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(ZaiNeRadius.card)),
        title: Row(
          children: [
            const Icon(Icons.location_on_outlined, color: Colors.orange),
            const SizedBox(width: ZaiNeSpacing.sm),
            Text(tr.s1221),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(tr.s1222),
              const SizedBox(height: ZaiNeSpacing.sm),
              Text(tr.s1223),
              Text(tr.s1224),
              Text(tr.s1225),
              Text(tr.s1226),
              Text(tr.s1227),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(tr.s1228),
          ),
        ],
      ),
    );
  }

  /// 【修复 v1.16.0】隐私政策链接改用正式域名
  Future<void> _showPrivacyPolicy() async {
    final uri = Uri.parse(AppConstants.privacyUrl);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
           SnackBar(
            content: Text(tr.s026),
            backgroundColor: Colors.orange,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }

  /// 删除账号（苹果审核强制要求）
  Future<void> _deleteAccount() async {
    // 第一次确认
    final firstConfirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(ZaiNeRadius.card)),
        title:  Row(
          children: [
            Icon(Icons.warning_amber_rounded, color: Colors.red),
            SizedBox(width: ZaiNeSpacing.sm),
            Text(tr.s027, style: TextStyle(color: Colors.red)),
          ],
        ),
        content:  Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(tr.s028),
            SizedBox(height: ZaiNeSpacing.md),
            Text(tr.s029),
            Text(tr.s030),
            Text(tr.s031),
            Text(tr.s032),
            SizedBox(height: ZaiNeSpacing.md),
            Text(tr.s033,
                style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child:  Text(tr.s016)),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child:  Text(tr.s034),
          ),
        ],
      ),
    );
    if (firstConfirm != true || !mounted) return;

    // 二次确认——输入 "删除" 才能继续
    final controller = TextEditingController();
    final secondConfirm = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(ZaiNeRadius.card)),
        title:  Text(tr.s035, style: TextStyle(color: Colors.red)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
             Text(tr.s036),
            const SizedBox(height: ZaiNeSpacing.lg),
            TextField(
              controller: controller,
              autofocus: true,
              textAlign: TextAlign.center,
              decoration: InputDecoration(
                hintText: tr.s037,
                border: const OutlineInputBorder(),
                focusedBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: Colors.red, width: 2),
                  borderRadius: BorderRadius.circular(ZaiNeRadius.small),
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child:  Text(tr.s016)),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, controller.text.trim() == tr.s038),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child:  Text(tr.s039),
          ),
        ],
      ),
    );
    if (secondConfirm != true || !mounted) return;

    // 调用后端删除接口
    try {
      final result = await UserService.deleteAccount();
      if (result['success'] == true) {
        // 清除本地所有数据
        final prefs = await SharedPreferences.getInstance();
        await _cancelAllNotifications();
        for (final key in prefs.getKeys()) {
          await prefs.remove(key);
        }
        // F2 修复：同时清除 iOS Keychain 中的登录凭证，避免旧 token 残留被自动登录恢复
        const secureStorage = FlutterSecureStorage();
        await secureStorage.delete(key: 'auth_token');
        await secureStorage.delete(key: 'user_id');
        await secureStorage.delete(key: 'user_phone');
        if (mounted) {
          if (mounted) {
            await showDialog(
              context: context,
              barrierDismissible: false,
              builder: (context) => AlertDialog(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(ZaiNeRadius.card)),
                title:  Row(
                  children: [
                    Icon(Icons.check_circle, color: Colors.green),
                    SizedBox(width: ZaiNeSpacing.sm),
                    Text(tr.s040),
                  ],
                ),
                content:  Text(tr.s041),
                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                      // 【P0修复 v1.9.83】iOS 上 SystemNavigator.pop 不会终止应用，
                      // 改为清除导航栈并跳转到登录页，确保用户回到全新状态
                      Navigator.of(context).pushAndRemoveUntil(
                        MaterialPageRoute(builder: (_) => const OnboardingPage()),
                        (route) => false,
                      );
                    },
                    child:  Text(tr.s042),
                  ),
                ],
              ),
            );
          }
        }
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text(result['message']?.toString() ?? tr.s043),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
          ));
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(tr.s128(e)),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
        ));
      }
    }
  }

  void _showAbout() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(ZaiNeRadius.card)),
        title: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: ZaiNeColors.brandOrange,
                borderRadius: BorderRadius.circular(ZaiNeRadius.small),
              ),
              child: const Icon(Icons.favorite, color: Colors.white),
            ),
            const SizedBox(width: ZaiNeSpacing.md),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                 Text(tr.appTitle, style: TextStyle(fontWeight: FontWeight.bold)),
                Text(
                  'v${AppConstants.version} (Build ${AppConstants.buildNumber})',
                  style: const TextStyle(fontSize: ZaiNeFontSize.caption, color: Colors.grey),
                ),
              ],
            ),
          ],
        ),
        content:  Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              tr.s045,
              style: TextStyle(height: 1.5),
            ),
            SizedBox(height: ZaiNeSpacing.lg),
            Text(
              tr.s046,
              style: TextStyle(fontSize: ZaiNeFontSize.caption, color: Colors.grey),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () { Navigator.pop(context); _checkForUpdate(); },
            child:  Text(tr.s047),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child:  Text(tr.s048),
          ),
        ],
      ),
    );
  }

  /// 检查更新（带动画效果）
  void _checkForUpdate() {
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: '',
      transitionDuration: const Duration(milliseconds: 400),
      pageBuilder: (context, anim1, anim2) => _buildUpdateDialogContent(context),
      transitionBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(
          opacity: Tween<double>(begin: 0.0, end: 1.0).animate(
            CurvedAnimation(parent: animation, curve: Curves.easeOutCubic),
          ),
          child: ScaleTransition(
            scale: Tween<double>(begin: 0.85, end: 1.0).animate(
              CurvedAnimation(parent: animation, curve: Curves.easeOutBack),
            ),
            child: child,
          ),
        );
      },
    );
  }

  Widget _buildUpdateDialogContent(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(ZaiNeRadius.card)),
      title:  Row(
        children: [
          Icon(Icons.system_update, color: ZaiNeColors.brandOrange),
          SizedBox(width: ZaiNeSpacing.sm),
          Text(tr.s047),
        ],
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0.0, end: 1.0),
            duration: const Duration(milliseconds: 600),
            curve: Curves.elasticOut,
            builder: (context, value, child) => Transform.scale(
              scale: value,
              child: Icon(Icons.check_circle, size: 48, color: Colors.green.shade400),
            ),
          ),
          const SizedBox(height: ZaiNeSpacing.md),
          Text(
            tr.s129(AppConstants.version, AppConstants.buildNumber),
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: ZaiNeFontSize.body),
          ),
          const SizedBox(height: ZaiNeSpacing.sm),
           Text(
            tr.s050,
            style: TextStyle(color: Colors.green),
          ),
          const SizedBox(height: ZaiNeSpacing.xs),
          Text(
            tr.s051,
            style: TextStyle(fontSize: ZaiNeFontSize.caption, color: Colors.grey[600]),
          ),
        ],
      ),
      actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child:  Text(tr.s052),
          ),
        ],
    );
  }

  String _themeName(ZaiNeThemeMode mode) {
    switch (mode) {
      case ZaiNeThemeMode.dark: return tr.s053;
      case ZaiNeThemeMode.soft: return tr.s054;
      default: return tr.s055;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ZaiNeColors.scaffoldBg(),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(tr.s056, style: TextStyle(color: ZaiNeColors.textPrimary())),
        centerTitle: true,
      ),
      body: SafeArea(
        bottom: true,
        child: ListView(
          padding: const EdgeInsets.all(ZaiNeSpacing.lg),
        children: [
          // 用户信息卡片（【修复 v1.17.1】用档案完整性判断代替登录状态判断）
          if (_isProfileComplete)
            Container(
              padding: const EdgeInsets.all(ZaiNeSpacing.lg),
              margin: const EdgeInsets.only(bottom: ZaiNeSpacing.xl),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [ZaiNeColors.brandOrange, Color(0xFFFF8C42)],
                ),
                borderRadius: BorderRadius.circular(ZaiNeRadius.card),
              ),
              child: Row(
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white.withValues(alpha: 0.2),
                    ),
                    child: const Icon(Icons.person, color: Colors.white, size: 32),
                  ),
                  const SizedBox(width: ZaiNeSpacing.lg),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _userName ?? tr.s057,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: ZaiNeFontSize.title,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: ZaiNeSpacing.xs),
                         Text(
                          tr.s058,
                          style: TextStyle(color: Colors.white70, fontSize: ZaiNeFontSize.caption),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.edit, color: Colors.white),
                    onPressed: _openProfile,
                  ),
                ],
              ),
            )
          else
            Container(
              padding: const EdgeInsets.all(ZaiNeSpacing.lg),
              margin: const EdgeInsets.only(bottom: ZaiNeSpacing.xl),
              decoration: BoxDecoration(
                color: Colors.orange.shade50,
                borderRadius: BorderRadius.circular(ZaiNeRadius.card),
                border: Border.all(color: Colors.orange.shade200),
              ),
              child: Row(
                children: [
                  Icon(Icons.info_outline, color: Colors.orange.shade700),
                  const SizedBox(width: ZaiNeSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                         Text(tr.s059,
                            style: TextStyle(fontWeight: FontWeight.bold)),
                        const SizedBox(height: ZaiNeSpacing.xs),
                        Text(tr.s060,
                            style: TextStyle(
                                fontSize: ZaiNeFontSize.caption, color: ZaiNeColors.textSecondary())),
                      ],
                    ),
                  ),
                  ElevatedButton(
                    onPressed: _openProfile,
                    style: ElevatedButton.styleFrom(
                        backgroundColor: ZaiNeColors.brandOrange),
                    child:  Text(tr.s061),
                  ),
                ],
              ),
            ),

          // 主题设置（v1.2 新增）
          _buildSectionTitle(tr.s062),
          Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(ZaiNeRadius.card)),
            child: ListTile(
              leading: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.purple.shade50,
                  borderRadius: BorderRadius.circular(ZaiNeRadius.small),
                ),
                child: Icon(Icons.palette_outlined, color: Colors.purple.shade700),
              ),
              title:  Text(tr.s063),
              subtitle: Text(tr.s130(_themeName(_currentTheme))),
              trailing: const Icon(Icons.chevron_right),
              onTap: _showThemePicker,
            ),
          ),

          // 【多语言 i18n Stage 5】语言设置（CN 区强制锁 zh-CN，不提供切换）
          if (!AppConfig.isChinaRegion) ...[
            _buildSectionTitle(tr.languageSettings),
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(ZaiNeRadius.card)),
              child: ListTile(
                leading: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.blue.shade50,
                    borderRadius: BorderRadius.circular(ZaiNeRadius.small),
                  ),
                  child: Icon(Icons.translate_outlined, color: Colors.blue.shade700),
                ),
                title:  Text(tr.languageSettings),
                subtitle: Text(_languageLabel(localeNotifier.language)),
                trailing: const Icon(Icons.chevron_right),
                onTap: _showLanguagePicker,
              ),
            ),
            const SizedBox(height: ZaiNeSpacing.xl),
          ],

          const SizedBox(height: ZaiNeSpacing.xl),

          // 签到提醒设置
          _buildSectionTitle(tr.s065),
          Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(ZaiNeRadius.card)),
            child: Column(
              children: [
                SwitchListTile(
                  title:  Text(tr.s066),
                  subtitle:  Text(tr.s067),
                  value: _reminderEnabled,
                  onChanged: _toggleReminder,
                  activeThumbColor: ZaiNeColors.brandOrange,
                ),
                AnimatedSize(
                  duration: const Duration(milliseconds: 250),
                  curve: Curves.easeInOut,
                  alignment: Alignment.topCenter,
                  child: _reminderEnabled
                      ? Column(
                          key: const ValueKey('reminder_options'),
                          children: [
                            ListTile(
                              title:  Text(tr.s068),
                              subtitle: Text(_reminderTime.format(context)),
                              trailing: const Icon(Icons.chevron_right),
                              onTap: _selectTime,
                            ),
                            const Divider(height: 1),
                            SwitchListTile(
                              title:  Text(tr.s069),
                              subtitle:  Text(tr.s070),
                              value: _systemReminderEnabled,
                              onChanged: _toggleSystemReminder,
                              activeThumbColor: ZaiNeColors.brandOrange,
                            ),
                          ],
                        )
                      : const SizedBox.shrink(key: ValueKey('empty')),
                ),
              ],
            ),
          ),

          const SizedBox(height: ZaiNeSpacing.xl),

          // 到家提醒（v1.98.0）
          if (!AppConfig.isChinaRegion) ...[
            _buildHomeArrivalSection(),
            const SizedBox(height: ZaiNeSpacing.xl),
          ],

          // 求助设置
          _buildSectionTitle(tr.s071),
          Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(ZaiNeRadius.card)),
            child: Column(
              children: [
                ListTile(
                  leading: Icon(Icons.medical_information, color: Colors.red.shade400),
                  title:  Text(tr.s072(EmergencyCall.localEmergencyNumber())),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                       SnackBar(
                        content: Text(tr.s073),
                        backgroundColor: Colors.orange,
                      ),
                    );
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: ZaiNeSpacing.xl),

          // 会员管理
          if (_isLoggedIn) ...[
            _buildSectionTitle(tr.s074),
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(ZaiNeRadius.card)),
              // v1.99.1+287 升级按钮移到卡片下方独占一行，标题/说明不再被右侧按钮挤压
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ListTile(
                    leading: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(ZaiNeRadius.small),
                      ),
                      child: const Icon(Icons.home, color: Colors.white, size: 20),
                    ),
                    title: Text(tr.s075),
                    subtitle: Text(tr.s076, maxLines: 2, overflow: TextOverflow.ellipsis),
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (context) => const SubscriptionPage()),
                      ).then((_) => _loadSettings());
                    },
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(ZaiNeSpacing.md, 0, ZaiNeSpacing.md, ZaiNeSpacing.md),
                    child: GestureDetector(
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(builder: (context) => const SubscriptionPage()),
                        ).then((_) => _loadSettings());
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: ZaiNeSpacing.sm),
                        decoration: BoxDecoration(
                          color: MembershipService.getLevel() == 'smart'
                              ? Colors.green.shade50
                              : const Color(0xFFFF7043),
                          borderRadius: BorderRadius.circular(ZaiNeRadius.small),
                          border: MembershipService.getLevel() == 'smart'
                              ? Border.all(color: Colors.green.shade200)
                              : null,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            if (MembershipService.getLevel() == 'smart')
                              Icon(Icons.check_circle, size: 14, color: Colors.green.shade600)
                            else
                              const Icon(Icons.arrow_forward, size: 14, color: Colors.white),
                            const SizedBox(width: ZaiNeSpacing.xs),
                            Text(
                              MembershipService.getLevel() == 'smart' ? tr.s077 : tr.s078,
                              style: TextStyle(
                                color: MembershipService.getLevel() == 'smart'
                                    ? Colors.green.shade700
                                    : Colors.white,
                                fontSize: ZaiNeFontSize.caption,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: ZaiNeSpacing.xl),
          ],

          // 账号（v1.4 新增退出登录）
          if (_isLoggedIn) ...[
            _buildSectionTitle(tr.s079),
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(ZaiNeRadius.card)),
              child: Column(
                children: [
                  ListTile(
                    leading: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: Colors.red.shade50,
                        borderRadius: BorderRadius.circular(ZaiNeRadius.small),
                      ),
                      child: Icon(Icons.logout, color: Colors.red.shade400),
                    ),
                    title: Text(tr.s014,
                        style: TextStyle(color: Colors.red.shade600)),
                    onTap: _logout,
                  ),
                  const Divider(height: 1),
                  // 【新增 v1.9.78】删除账号（苹果审核强制要求）
                  ListTile(
                    leading: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: Colors.red.shade50,
                        borderRadius: BorderRadius.circular(ZaiNeRadius.small),
                      ),
                      child: Icon(Icons.delete_forever, color: Colors.red.shade700),
                    ),
                    title: Text(tr.s027,
                        style: TextStyle(color: Colors.red.shade700, fontWeight: FontWeight.w600)),
                    subtitle:  Text(tr.s080,
                        style: TextStyle(fontSize: ZaiNeFontSize.caption)),
                    onTap: _deleteAccount,
                  ),
                ],
              ),
            ),
            const SizedBox(height: ZaiNeSpacing.xl),
          ],

          // 隐私与数据
          _buildSectionTitle(tr.s081),
          Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(ZaiNeRadius.card)),
            child: Column(
              children: [
                ListTile(
                  leading: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Colors.blue.shade50,
                      borderRadius: BorderRadius.circular(ZaiNeRadius.small),
                    ),
                    child: Icon(Icons.privacy_tip_outlined,
                        color: Colors.blue.shade700),
                  ),
                  title:  Text(tr.s082),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: _showPrivacyPolicy,
                ),
                const Divider(height: 1),
                // 【CN 合规】位置共享说明：明确"何时/向谁/共享什么/如何停止"，
                // 与同意弹窗、解除弹窗共同满足个保法对"共享范围告知"的要求。
                if (kIsChinaBuild) ...[
                  ListTile(
                    leading: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: Colors.orange.shade50,
                        borderRadius: BorderRadius.circular(ZaiNeRadius.small),
                      ),
                      child: Icon(Icons.location_on_outlined,
                          color: Colors.orange.shade700),
                    ),
                    title: Text(tr.s1221),
                    subtitle: Text(tr.s1229),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: _showLocationSharingInfo,
                  ),
                  const Divider(height: 1),
                ],
                ListTile(
                  leading: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Colors.green.shade50,
                      borderRadius: BorderRadius.circular(ZaiNeRadius.small),
                    ),
                    child: Icon(Icons.shield_outlined,
                        color: Colors.green.shade700),
                  ),
                  title:  Text(tr.s083),
                  subtitle:  Text(tr.s084),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(ZaiNeRadius.card)),
                        title:  Row(
                          children: [
                            Icon(Icons.shield, color: Colors.green),
                            SizedBox(width: ZaiNeSpacing.sm),
                            Text(tr.s085),
                          ],
                        ),
                        content:  Text(
                          tr.s086,
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child:  Text(tr.s087),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: ZaiNeSpacing.xl),

          // 存储管理（v1.7 新增）
          _buildSectionTitle(tr.s088),
          Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(ZaiNeRadius.card)),
            child: Column(
              children: [
                ListTile(
                  leading: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Colors.blue.shade50,
                      borderRadius: BorderRadius.circular(ZaiNeRadius.small),
                    ),
                    child: Icon(Icons.cleaning_services_outlined, color: Colors.blue.shade700),
                  ),
                  title:  Text(tr.s089),
                  subtitle:  Text(tr.s090),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: _clearCache,
                ),
                const Divider(height: 1),
                ListTile(
                  leading: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Colors.red.shade50,
                      borderRadius: BorderRadius.circular(ZaiNeRadius.small),
                    ),
                    child: Icon(Icons.restart_alt, color: Colors.red.shade400),
                  ),
                  title:  Text(tr.s091, style: TextStyle(color: Colors.red)),
                  subtitle:  Text(tr.s092,
                      style: TextStyle(fontSize: ZaiNeFontSize.caption)),
                  onTap: _resetAllData,
                ),
              ],
            ),
          ),

          const SizedBox(height: ZaiNeSpacing.xl),

          // 关于
          _buildSectionTitle(tr.s093),
          Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(ZaiNeRadius.card)),
            child: Column(
              children: [
                ListTile(
                  leading: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Colors.purple.shade50,
                      borderRadius: BorderRadius.circular(ZaiNeRadius.small),
                    ),
                    child: Icon(Icons.info_outline, color: Colors.purple.shade700),
                  ),
                  title:  Text(tr.s094),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: _showAbout,
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const SizedBox(width: ZaiNeSpacing.xxl),
                  title: Row(
                    children: [
                      Text(
                        tr.s095,
                        style: TextStyle(
                          color: devTapCount >= 1 ? ZaiNeColors.brandOrange : null,
                          fontWeight: devTapCount >= 1 ? FontWeight.bold : null,
                        ),
                      ),
                      const Spacer(),
                      if (devTapCount >= 1)
                        Text(
                          devTapCount >= 3 ? tr.s096 : tr.s131(3 - devTapCount),
                          style: TextStyle(color: Colors.orange.shade600, fontSize: ZaiNeFontSize.micro),
                        ),
                    ],
                  ),
                  subtitle: Text('v${AppConstants.version} (Build ${AppConstants.buildNumber})'),
                  trailing: devTapCount >= 3
                      ? Container(
                          padding: const EdgeInsets.symmetric(horizontal: ZaiNeSpacing.sm, vertical: ZaiNeSpacing.xs),
                          decoration: BoxDecoration(
                            color: Colors.purple.shade100,
                            borderRadius: BorderRadius.circular(ZaiNeRadius.small),
                          ),
                          child: Icon(Icons.code, size: 14, color: Colors.purple.shade700),
                        )
                      : null,
                  onTap: () {
                    // 【v1.99.3+293 隐藏诊断入口】正式包：三连击版本号 → 只读诊断页
                    // 诊断页纯只读（授权状态/围栏/token 状态），无会员切换/模拟推送等写操作，
                    // 正式包开放安全；普通用户不知道此手势，不会误触。
                    if (kReleaseMode) {
                      final now = DateTime.now();
                      if (_hiddenDiagLastTap != null &&
                          now.difference(_hiddenDiagLastTap!).inSeconds > 3) {
                        _hiddenDiagTapCount = 0; // 超过3秒重置
                      }
                      _hiddenDiagLastTap = now;
                      _hiddenDiagTapCount++;
                      if (_hiddenDiagTapCount >= 3) {
                        _hiddenDiagTapCount = 0;
                        HapticFeedback.mediumImpact();
                        if (!mounted) return;
                        Navigator.of(context).push(
                          MaterialPageRoute(builder: (_) => const DiagnosticPage()),
                        );
                      }
                      return; // Release 包不进开发者菜单
                    }
                    // Debug/Profile 包：保持原开发者模式菜单（含会员/模拟推送等调试工具）
                    if (!FeatureFlags.enableDeveloperMode) return;
                    if (handleVersionTap()) {
                      showDeveloperMenu();
                    }
                    setState(() {});
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: ZaiNeSpacing.xxl),

          Center(
            child: Column(
              children: [
                 Text(
                  tr.appTitle,
                  style: TextStyle(
                    fontSize: ZaiNeFontSize.subtitle,
                    fontWeight: FontWeight.bold,
                    color: ZaiNeColors.brandOrange,
                  ),
                ),
                const SizedBox(height: ZaiNeSpacing.xs),
                Text(
                  tr.s098,
                  style: TextStyle(fontSize: ZaiNeFontSize.caption, color: Colors.grey.shade500),
                ),
              ],
            ),
          ),

          const SizedBox(height: ZaiNeSpacing.xxl),
        ],
      ),
      ),
    );
  }

  /// 清除缓存
  Future<void> _clearCache() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(ZaiNeRadius.card)),
        title:  Row(
          children: [
            Icon(Icons.cleaning_services, color: Colors.blue),
            SizedBox(width: ZaiNeSpacing.sm),
            Text(tr.s089),
          ],
        ),
        content:  Text(
          tr.s099,
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child:  Text(tr.s016)),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
            child:  Text(tr.s100),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('avatar_path_cache');
    } catch (_) {}

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar( SnackBar(
      content: Text(tr.s101),
      backgroundColor: Colors.teal,
      behavior: SnackBarBehavior.floating,
    ));
  }

  /// 重置所有数据（危险操作！需要二次确认）
  Future<void> _resetAllData() async {
    // 第一次确认
    final firstConfirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(ZaiNeRadius.card)),
        title:  Row(
          children: [
            Icon(Icons.warning_amber_rounded, color: Colors.red),
            SizedBox(width: ZaiNeSpacing.sm),
            Text(tr.s102, style: TextStyle(color: Colors.red)),
          ],
        ),
        content:  Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(tr.s103),
            SizedBox(height: ZaiNeSpacing.md),
            Text(tr.s104),
            Text(tr.s105),
            Text(tr.s031),
            Text(tr.s106),
            Text(tr.s107),
            SizedBox(height: ZaiNeSpacing.md),
            Text(tr.s108,
                style: TextStyle(color: Colors.orange, fontSize: 12)),
            Text(tr.s109,
                style: TextStyle(color: Colors.orange, fontSize: 12)),
            SizedBox(height: ZaiNeSpacing.md),
            Text(tr.s033,
                style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child:  Text(tr.s016)),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child:  Text(tr.s110),
          ),
        ],
      ),
    );
    if (firstConfirm != true || !mounted) return;

    // 二次确认——输入 "重置" 才能继续
    final secondConfirm = await _showResetConfirmation();
    if (secondConfirm != true || !mounted) return;

    // 执行重置
    try {
      final prefs = await SharedPreferences.getInstance();

      // 取消所有通知
      await _cancelAllNotifications();

      // 清除所有本地数据键值
      for (final key in prefs.getKeys()) {
        await prefs.remove(key);
      }

      // 【A 修复 188→189】清除 Keychain 登录凭证，避免旧 token 残留被自动登录恢复
      // （SharedPreferences 不包含 Keychain，之前漏清导致重置后重新登录又拉回服务端数据）
      const secureStorage = FlutterSecureStorage();
      await secureStorage.delete(key: 'auth_token');
      await secureStorage.delete(key: 'user_id');
      await secureStorage.delete(key: 'user_phone');

      // 【P2修复 v1.9.83】清除本地头像文件，避免残留占用存储
      try {
        final dir = await getApplicationDocumentsDirectory();
        final avatarFile = File('${dir.path}/avatar.png');
        if (await avatarFile.exists()) await avatarFile.delete();
        final files = dir.listSync();
        for (final file in files) {
          if (file is File &&
              file.path.contains('avatar_') &&
              file.path.endsWith('.jpg')) {
            await file.delete();
          }
        }
      } catch (e) {
        if (kDebugMode) debugPrint('[_resetAllData] 头像文件清理失败: $e');
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar( SnackBar(
          content: Text(tr.s111),
          backgroundColor: Colors.green,
          duration: Duration(seconds: 3),
          behavior: SnackBarBehavior.floating,
        ));

        // 重新加载页面状态
        _loadSettings();
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(tr.s132(e)),
        backgroundColor: Colors.red,
        behavior: SnackBarBehavior.floating,
      ));
    }
  }

  /// 二次确认对话框：要求输入"重置"
  Future<bool?> _showResetConfirmation() {
    final controller = TextEditingController();
    return showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(ZaiNeRadius.card)),
        title:  Text(tr.s113, style: TextStyle(color: Colors.red)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
             Text(tr.s114),
            const SizedBox(height: ZaiNeSpacing.lg),
            TextField(
              controller: controller,
              autofocus: true,
              textAlign: TextAlign.center,
              decoration: InputDecoration(
                hintText: tr.s115,
                border: const OutlineInputBorder(),
                focusedBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: Colors.red, width: 2),
                  borderRadius: BorderRadius.circular(ZaiNeRadius.small),
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child:  Text(tr.s016)),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, controller.text.trim() == tr.s116),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child:  Text(tr.s039),
          ),
        ],
      ),
    );
  }

  @override
  Future<void> resetTodayCheckIn() async {
    await super.resetTodayCheckIn();
    if (mounted) _loadSettings(); // 重置后刷新设置
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 8),
      child: Text(
        title,
        style: TextStyle(
          fontSize: ZaiNeFontSize.bodySm,
          fontWeight: FontWeight.w600,
          color: ZaiNeColors.textSecondary(),
        ),
      ),
    );
  }
}
