// lib/services/api/subscription_service.dart
// 订阅管理 API（StoreKit 2 凭证验证）

// 【v2 真验签 2026-12-03】
// 支付验证不再依赖客户端裸字段 + HMAC（密钥硬编码可被逆向，且 originalTransactionId
// 取值失败导致 422）。改为传 Apple 签名的 JWS，后端用官方库验签后只信任凭证字段。

import '../api_service.dart';

class SubscriptionService {
  /// 获取订阅状态
  static Future<Map<String, dynamic>> getStatus() async {
    return await ApiService.get('/api/subscription/status');
  }

  /// 验证 StoreKit 2 购买凭证
  ///
  /// [jws] 为 Apple 签名的交易凭证（verificationData.serverVerificationData），
  /// 是真验签的唯一可信来源；其余字段仅作兼容兜底。
  static Future<Map<String, dynamic>> verifyReceipt({
    String? jws,
    required String transactionId,
    required String productId,
    required int purchaseDateMs,
    String? originalTransactionId,
    int? expiresDateMs,
    bool isInIntroPeriod = false,
  }) async {
    return await ApiService.post('/api/subscription/verify-receipt', body: {
      'jws': jws ?? '',
      'transaction_id': transactionId,
      'original_transaction_id': originalTransactionId ?? '',
      'product_id': productId,
      'purchase_date_ms': purchaseDateMs,
      'expires_date_ms': expiresDateMs,
      'is_in_intro_period': isInIntroPeriod,
    });
  }

  /// 恢复购买
  static Future<Map<String, dynamic>> restorePurchase() async {
    return await ApiService.post('/api/subscription/restore');
  }

  /// 【v1.99.0 订阅状态权威化】主动校准
  ///
  /// 后端拿用户的 originalTransactionId 向 Apple 查真实订阅状态，
  /// 与本地会员镜像对比并以 Apple 为准修正（续费延续/退款降级/过期回收）。
  /// 建议在登录成功后、进入订阅页时调用；失败不影响主链路（后端静默降级）。
  static Future<Map<String, dynamic>> reconcile() async {
    return await ApiService.post('/api/subscription/reconcile');
  }
}
