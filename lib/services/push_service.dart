// lib/services/push_service.dart
// 【v1.98.0】APNs 推送：令牌注册与上传
// 新定位「让牵挂有回音」的到达通道——守护人收到「TA 刚刚报了平安 / 今天还没报平安」
// 设计：原生 AppDelegate 负责 权限/注册/token 回调（MethodChannel 'zaine/push'）；
//       Dart 负责登录态判断与 token 上传（/api/devices/register，幂等 upsert）。
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import 'api_service.dart';
import 'api/auth_service.dart';
import 'api/notify_service.dart';
import '../l10n/locale_notifier.dart';

class PushService {
  PushService._();
  static final PushService instance = PushService._();

  static const MethodChannel _channel = MethodChannel('zaine/push');
  bool _uploading = false;
  // 【v1.99.4】回音回应本地去重（原生即时+1.5s 兜底会发两次）
  int? _lastEchoReplyId;
  DateTime _lastEchoReplyAt = DateTime.fromMillisecondsSinceEpoch(0);

  /// App 启动时调用：注册原生回调；若原生已缓存 token 且已登录 → 静默补传。
  /// 权限申请不在这里弹（避免冷启动打扰），登录成功后走 promptAndRegister()。
  Future<void> init() async {
    if (!Platform.isIOS) return;
    _channel.setMethodCallHandler((call) async {
      if (call.method == 'onToken') {
        final token = call.arguments as String?;
        if (token != null && token.isNotEmpty) {
          await _uploadToken(token);
        }
      } else if (call.method == 'onEchoReplyTapped') {
        // 【v1.99.4 回音闭环】守护人点报平安推送「❤️ 收到」→ 回音给报平安人。
        // iOS 原生会发两次（即时 + 1.5s 冷启动兜底）；后端 10 分钟冷静期保证幂等，
        // 这里再叠一层本地去重，避免同一毫秒双发请求。
        final args = call.arguments;
        int? reporterId;
        if (args is Map) {
          final raw = args['reporter_user_id'];
          reporterId = raw is int ? raw : int.tryParse(raw?.toString() ?? '');
        }
        if (reporterId != null && reporterId > 0) {
          if (reporterId == _lastEchoReplyId &&
              DateTime.now().difference(_lastEchoReplyAt).inSeconds < 5) {
            debugPrint('[Push] 回音回应本地去重，跳过重复点击 reporter=$reporterId');
            return;
          }
          _lastEchoReplyId = reporterId;
          _lastEchoReplyAt = DateTime.now();
          try {
            final res = await NotifyService.sendEchoReply(reporterId);
            debugPrint('[Push] ✅ 回音回应已发送 reporter=$reporterId: $res');
          } catch (e) {
            debugPrint('[Push] ⚠️ 回音回应失败(不影响主流程): $e');
          }
        } else {
          debugPrint('[Push] ⚠️ 回音回应缺少 reporter_user_id: $args');
        }
      }
    });

    try {
      final cached = await _channel.invokeMethod<String>('getCachedToken');
      if (cached != null && cached.isNotEmpty) {
        await _uploadToken(cached);
      }
    } on PlatformException catch (e) {
      debugPrint('[Push] init 读取缓存 token 失败: ${e.code}');
    }
  }

  /// 登录成功后调用：请求通知权限（首次弹系统框）+ 注册远程推送。
  /// token 异步到达时走原生 onToken 回调 → _uploadToken。
  Future<void> promptAndRegister() async {
    if (!Platform.isIOS) return;
    try {
      final granted =
          await _channel.invokeMethod<bool>('requestPermission');
      debugPrint('[Push] 通知权限 granted=$granted');
      if (granted != true) return;
      await _channel.invokeMethod('registerRemote');
      // 竞态兜底：token 若在 registerRemote 前已注册过，缓存立即可用
      final cached = await _channel.invokeMethod<String>('getCachedToken');
      if (cached != null && cached.isNotEmpty) {
        await _uploadToken(cached);
      }
    } on PlatformException catch (e) {
      debugPrint('[Push] 注册失败: ${e.code} ${e.message}');
    }
  }

  /// 【v1.99.4 诊断】发一条带 ECHO_REPLY_CATEGORY 的本地通知（自检按钮是否渲染）。
  /// 不经过 APNs/后端；用于区分「系统渲染问题」vs「APNs payload 问题」。
  Future<bool> sendLocalEchoTestNotification() async {
    if (!Platform.isIOS) return false;
    try {
      final ok = await _channel.invokeMethod<bool>(
        'sendLocalEchoTestNotification', '回音按钮自检 ❤️');
      return ok ?? false;
    } on PlatformException catch (e) {
      debugPrint('[Push] 本地自检通知失败: ${e.code} ${e.message}');
      return false;
    }
  }

  /// 上报给后端用于推送文案本地化的语言码。
  /// system 时按设备真实 locale 解析（中文手机 → zh-CN，繁中 → zh-TW），
  /// 未知语言兜底 en。
  String _pushLanguageCode() {
    final lang = localeNotifier.language;
    if (lang != AppLanguage.system) return lang.prefKey;
    final deviceLocale = WidgetsBinding.instance.platformDispatcher.locale;
    final code = deviceLocale.languageCode.toLowerCase();
    if (code == 'zh') {
      final region = deviceLocale.countryCode?.toUpperCase() ?? '';
      return (region == 'TW' || region == 'HK') ? 'zh-TW' : 'zh-CN';
    }
    const supported = {'en', 'ja', 'ko', 'de', 'fr', 'es'};
    return supported.contains(code) ? code : 'en';
  }

  Future<void> _uploadToken(String token) async {
    if (_uploading) return;
    // 未登录不传（后端要求 Bearer）；登录成功后 promptAndRegister/init 会补传
    final authToken = await AuthService.getToken();
    if (authToken == null || authToken.isEmpty) {
      debugPrint('[Push] 未登录，token 暂不上传');
      return;
    }
    _uploading = true;
    try {
      final res = await ApiService.post('/api/devices/register', body: {
        'token': token,
        'platform': 'ios',
        'tz_offset_minutes': DateTime.now().timeZoneOffset.inMinutes,
        // v1.99.2：上报 App 内语言，供守护人推送文案本地化
        'language': _pushLanguageCode(),
      });
      debugPrint('[Push] ✅ token 已上传: $res');
    } catch (e) {
      debugPrint('[Push] ⚠️ token 上传失败(下次启动重试): $e');
    } finally {
      _uploading = false;
    }
  }
}
