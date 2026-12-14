// lib/services/database/circle_event_dao.dart
// 守护圈今日事件本地表（v1.97.3+167 新增）
// 用途：纯本地聚合「今天圈内发生了什么」——体征异常预警 / 报平安等由 App 内动作或
//       安全引擎触发写库的事件。签到类事件由 checkin_dao / 守护者缓存实时派生，不在此表。
// 建表策略：惰性 CREATE TABLE IF NOT EXISTS，不 bump 数据库版本，兼容已发布版本升级。

import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'database_service.dart';
import '../../l10n/i18n.dart';

/// 事件类型常量
class CircleEventType {
  static const String vitalAnomaly = 'vital_anomaly'; // 体征异常预警
  static const String peace = 'peace';                // 报平安
}

/// 守护圈今日事件模型
class CircleEvent {
  final int? id;
  final String type;   // 见 CircleEventType
  final String actor;  // 触发者标识（'me' / 手机号）
  final String summary; // 主标题（如 tr.z0014 / tr.s495）
  final String detail; // 副标题/说明
  final int ts;        // Unix 毫秒时间戳
  final String extra;  // JSON 扩展字段

  CircleEvent({
    this.id,
    required this.type,
    required this.actor,
    required this.summary,
    required this.detail,
    required this.ts,
    this.extra = '',
  });

  factory CircleEvent.fromMap(Map<String, dynamic> map) => CircleEvent(
        id: map['id'] as int?,
        type: map['type'] as String,
        actor: map['actor'] as String,
        summary: map['summary'] as String,
        detail: map['detail'] as String? ?? '',
        ts: map['ts'] as int,
        extra: map['extra'] as String? ?? '',
      );

  Map<String, dynamic> toMap() => {
        'type': type,
        'actor': actor,
        'summary': summary,
        'detail': detail,
        'ts': ts,
        'extra': extra,
      };

  /// v1.99.1+286 跨语言重翻：写入时 extra 存 i18n 元数据（titleKey/detailKey/detailArg），
  /// 展示时按当前语言重新翻译，避免切语言后仍显示写入时的语言快照。
  /// 旧数据（extra 无 i18n 标记）返回原 summary/detail 兜底。
  ({String title, String subtitle}) localized() {
    if (extra.isEmpty) return _localizedByType();
    Map<String, dynamic>? meta;
    try {
      meta = jsonDecode(extra) as Map<String, dynamic>?;
    } catch (_) {}
    if (meta == null || meta['i18n'] != true) {
      return _localizedByType();
    }
    final titleKey = meta['titleKey'] as String?;
    final detailKey = meta['detailKey'] as String?;
    final detailArg = meta['detailArg'];
    // 按 key 映射到当前语言的 getter
    String reTitle = summary;
    if (titleKey == 's495') {
      reTitle = tr.s495;
    } else if (titleKey == 'z0014') {
      reTitle = tr.z0014;
    }
    String reDetail = detail;
    if (detailKey == 's577') {
      reDetail = tr.s577(detailArg);
    }
    return (title: reTitle, subtitle: reDetail);
  }

  /// v1.99.1+287 旧数据兜底：286 之前写入的事件没有 i18n 元数据，
  /// 切到中文后仍显示写入时语言（西/德）的快照。按 type 用当前语言重翻，
  /// 只处理本表已知的系统事件类型，不迁移 DB、不改表结构。
  ({String title, String subtitle}) _localizedByType() {
    switch (type) {
      case CircleEventType.peace:
        final count = int.tryParse(RegExp(r'\d+').firstMatch(detail)?.group(0) ?? '');
        return (
          title: tr.s495,
          subtitle: count != null && count > 0 ? tr.s577(count) : detail,
        );
      case CircleEventType.vitalAnomaly:
        return (title: tr.z0014, subtitle: detail);
      default:
        return (title: summary, subtitle: detail);
    }
  }
}

/// 守护圈事件 DAO（本地 SQLite）
class CircleEventDao {
  static const String _table = 'circle_events';
  static bool _initialized = false;

  /// 惰性建表（幂等），避免升级已发布版本时因未 bump DB 版本而缺表
  static Future<void> _ensureTable() async {
    if (_initialized) return;
    final db = await DatabaseService.database;
    await db.execute('''
      CREATE TABLE IF NOT EXISTS $_table (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        type TEXT NOT NULL,
        actor TEXT NOT NULL,
        summary TEXT NOT NULL,
        detail TEXT,
        ts INTEGER NOT NULL,
        extra TEXT DEFAULT ''
      )
    ''');
    _initialized = true;
    if (kDebugMode) debugPrint('[CircleEventDao] 表已就绪: $_table');
  }

  /// 插入一条事件
  static Future<int> insert(CircleEvent ev) async {
    await _ensureTable();
    final db = await DatabaseService.database;
    final id = await db.insert(_table, ev.toMap());
    if (kDebugMode) {
      debugPrint('[CircleEventDao] 插入事件: ${ev.type} | ${ev.summary}');
    }
    return id;
  }

  /// 今日（本地 0 点起）所有事件，按时间倒序
  static Future<List<CircleEvent>> getToday() async {
    await _ensureTable();
    final db = await DatabaseService.database;
    final start = _startOfTodayMs();
    final result = await db.query(
      _table,
      where: 'ts >= ?',
      whereArgs: [start],
      orderBy: 'ts DESC',
    );
    return result.map((e) => CircleEvent.fromMap(e)).toList();
  }

  /// 最近 N 条事件（不限日期），按时间倒序
  static Future<List<CircleEvent>> getRecent(int n) async {
    await _ensureTable();
    final db = await DatabaseService.database;
    final result = await db.query(
      _table,
      orderBy: 'ts DESC',
      limit: n,
    );
    return result.map((e) => CircleEvent.fromMap(e)).toList();
  }

  /// 工具：本地今天 0 点的毫秒时间戳
  static int _startOfTodayMs() {
    final now = DateTime.now();
    final start = DateTime(now.year, now.month, now.day);
    return start.millisecondsSinceEpoch;
  }
}
