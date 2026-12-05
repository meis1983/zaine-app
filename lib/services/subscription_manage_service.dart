// lib/services/subscription_manage_service.dart
// 订阅管理入口（v1.99.1）
//
// 【为什么需要这个文件】
// 原实现：订阅页「前往 Apple ID 管理」按钮直接跳
// https://apps.apple.com/account/subscriptions —— 这是**生产环境** iTunes Store 的
// 账户管理页。沙盒账号（xxx@test.com）在生产 iTunes Store 根本不存在，
// 会弹「不可建立 iTunes 账户。此 Apple 账户目前无法在 iTunes Store 使用。」，
// 导致沙盒用户（含所有 TestFlight 测试员）**完全无法取消订阅**，
// 也就无法验证「取消 → 到期 → 权益降级」这条链路。
//
// 【解决方案】
// 走 StoreKit 2 的 AppStore.showManageSubscriptionsInApp()（原生，见 ios/Runner/AppDelegate.swift
// 的 setupSubscriptionMethodChannel）：调起系统内嵌的订阅管理面板，
// **沙盒/生产通吃**，沙盒下可直接看到当前订阅并点「取消订阅」。
//
// 【降级兜底】
// 原生调用失败（如设备不支持/异常）时，回退到原生产 URL —— 因为生产用户的
// Apple ID 确实可以用那个页面管理订阅，不能因此牺牲真实用户的体验。

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

class SubscriptionManageService {
  SubscriptionManageService._();

  static const MethodChannel _channel = MethodChannel('zaine/subscription');

  /// 生产环境 iTunes Store 订阅管理页（原生失败时的兜底）
  static const String _fallbackUrl = 'https://apps.apple.com/account/subscriptions';

  /// 打开系统订阅管理面板。
  /// 返回值：
  ///   - `true`  = 面板已打开（原生成功）
  ///   - `false` = 已回退到网页方式（原生失败但网页已打开）
  /// 抛异常 = 网页也打不开（极少见）
  static Future<bool> showManageSubscriptions() async {
    try {
      await _channel.invokeMethod<void>('showManageSubscriptions');
      if (kDebugMode) {
        debugPrint('[SubscriptionManage] ✅ 系统订阅管理面板已打开');
      }
      return true;
    } catch (e) {
      if (kDebugMode) {
        debugPrint('[SubscriptionManage] ⚠️ 原生面板失败，回退网页: $e');
      }
      await _openFallbackWeb();
      return false;
    }
  }

  /// 兜底：打开生产 iTunes Store 订阅管理页
  static Future<void> _openFallbackWeb() async {
    final uri = Uri.parse(_fallbackUrl);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }
}
