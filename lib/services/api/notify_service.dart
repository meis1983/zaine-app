// lib/services/api/notify_service.dart
// 通知提醒 API（v1.9.77）

import '../api_service.dart';
import '../../l10n/i18n.dart';

class NotifyService {
  /// 提醒待激活用户下载APP并签到
  static Future<Map<String, dynamic>> remindDownload(int receiverUserId) async {
    return await ApiService.post('/api/notify/remind-download', body: {
      'receiver_user_id': receiverUserId,
    });
  }

  /// 发送健康异常报警到守护圈 (v2.0)
  static Future<Map<String, dynamic>> sendHealthAlert(List<dynamic> alerts) async {
    return await ApiService.post('/api/notify/health-alert', body: {
      'alerts': alerts,
    });
  }

  /// 通知守护人：定时平安确认超时未确认
  static Future<Map<String, dynamic>> notifyGuardiansAboutMissedCheckIn(int missedCount) async {
    return await ApiService.post('/api/notify/guardians-missed-checkin', body: {
      'missed_count': missedCount,
      'timestamp': DateTime.now().toIso8601String(),
    });
  }

  /// 通知守护人：检测到跌倒事件
  ///
  /// 【v1.93.0 C-2】支持附带生命体征数据（心率、血氧、体温、血压等），
  /// 帮助守护者在收到通知时判断跌倒的严重程度。
  static Future<Map<String, dynamic>> notifyGuardiansAboutFall({
    required DateTime timestamp,
    String? latitude,
    String? longitude,
    Map<String, dynamic>? healthSummary, // 生命体征数据
  }) async {
    final body = <String, dynamic>{
      'timestamp': timestamp.toIso8601String(),
      'latitude': latitude,
      'longitude': longitude,
    };

    if (healthSummary != null && healthSummary.isNotEmpty) {
      body['health_summary'] = _extractVitalSigns(healthSummary);
    }

    return await ApiService.post('/api/notify/guardians-fall', body: body);
  }

  /// 从健康摘要中提取跌倒通知需要的生命体征
  static Map<String, dynamic> _extractVitalSigns(Map<String, dynamic> summary) {
    final vitals = <String, dynamic>{};

    if (summary.containsKey('heart_rate')) {
      vitals['heart_rate'] = summary['heart_rate'];
    }
    if (summary.containsKey('blood_oxygen')) {
      final bo = double.tryParse(summary['blood_oxygen'].toString()) ?? 0;
      vitals['blood_oxygen'] = bo > 1.0 ? bo : (bo * 100).toStringAsFixed(0);
    }
    if (summary.containsKey('body_temperature')) {
      vitals['body_temperature'] = summary['body_temperature'];
    }
    if (summary.containsKey('bp_systolic') && summary.containsKey('bp_diastolic')) {
      vitals['bp_systolic'] = summary['bp_systolic'];
      vitals['bp_diastolic'] = summary['bp_diastolic'];
    }
    if (summary.containsKey('resting_heart_rate')) {
      vitals['resting_heart_rate'] = summary['resting_heart_rate'];
    }
    if (summary.containsKey('hrv')) {
      vitals['hrv'] = summary['hrv'];
    }
    if (summary.containsKey('respiratory_rate')) {
      vitals['respiratory_rate'] = summary['respiratory_rate'];
    }

    return vitals;
  }

  /// 通知守护人：用户离开安全围栏
  static Future<Map<String, dynamic>> notifyGuardiansAboutFenceExit({
    required Map<String, dynamic> fence,
  }) async {
    return await ApiService.post('/api/notify/guardians-fence-exit', body: {
      'fence_name': fence['name'] ?? tr.z0460,
      'fence_type': fence['type'] ?? 'custom',
      'latitude': fence['latitude'],
      'longitude': fence['longitude'],
      'radius': fence['radius'],
      'timestamp': DateTime.now().toIso8601String(),
    });
  }

  /// 通知守护人：被守护者主动触发求助（方案C 合并版）
  ///
  /// 【CN 合规红线】必须由被守护者本人在 App 内明确触发（二次确认后调用），
  /// 绝不自动外发。message 可选，用于附加求助说明。
  static Future<Map<String, dynamic>> notifyGuardiansAboutHelp({String? message}) async {
    return ApiService.post('/api/notify/guardians-help', body: {
      if (message != null && message.isNotEmpty) 'message': message,
    });
  }

  /// 到家位置提醒 · 模式 B：自动通知守护人"已安全到家" + 自动记一笔签到
  ///
  /// 仅在用户开启"到家自动通知守护人"后、App 检测到进入家围栏时调用。
  /// 模式 A（本地提醒本人报平安）不调用本接口。
  /// [tzOffsetMinutes] 设备时区偏移（分钟），默认 480 = 中国 +8，用于后端按本地日去重。
  static Future<Map<String, dynamic>> notifyGuardiansAboutHomeArrival({
    int tzOffsetMinutes = 480,
  }) async {
    return ApiService.post('/api/notify/home-arrival', body: {
      'tz_offset': tzOffsetMinutes,
    });
  }

  /// 【v1.99.1+289 方案A】手动「同步并向守护圈报平安」的显式回音推送
  ///
  /// 与签到彻底解耦：不再依赖 do_checkin 的 success 分支，点一次按钮就通知守护人一次。
  /// 后端 /api/notify/checkin-echo 带 30 分钟冷静期（同一用户 30 分钟内只推一次）。
  /// 健康页 _reportSafe() 在 performSilentHeartbeatCheckin() 之后调用本方法。
  static Future<Map<String, dynamic>> sendCheckinEcho() async {
    return await ApiService.post('/api/notify/checkin-echo', body: {});
  }

  /// 【v1.99.4 回音闭环】守护人点报平安推送「❤️ 收到」→ 回音给报平安人。
  /// [reporterUserId] 由 APNs payload 的 reporter_user_id 透传（iOS didReceive 转发）。
  /// 后端校验守护关系 + 10 分钟冷静期，重复调用被静默跳过，幂等安全。
  static Future<Map<String, dynamic>> sendEchoReply(int reporterUserId) async {
    return await ApiService.post('/api/notify/echo-reply', body: {
      'reporter_user_id': reporterUserId,
    });
  }
}
