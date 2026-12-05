// lib/widgets/guard_status_widget.dart
// 守护状态条组件（从 home_page.dart 提取）
// v1.17.4 P3-2 代码复杂度优化
// 【v1.99.1 修复】删掉「· N 位守护成员/守护者」尾缀：
//   原实现用 total_registered（后端 invitation_stats 累计被注册数 = 历史累计裂变数），
//   与守护圈页展示的「当前真实守护关系数」语义不一致 —— 用户在首页看到「8 位守护成员」，
//   点进守护圈却只有 1 位，会误以为数据丢失/出 bug。
//   该横条定位是「状态宣告」，只保留连续守护天数；当前守护人数由守护圈页负责。
//   注：arb 的 z0900/z0901 保留未删（z0901 本就是死代码），避免 10 语 arb 同步改动。

import 'package:flutter/material.dart';
import '../theme/theme_helper.dart';
import '../l10n/i18n.dart';

/// 守护状态条
/// 显示守护状态、连续天数
class GuardStatusWidget extends StatelessWidget {
  final bool isLoggedIn;
  final int continuousDays;

  const GuardStatusWidget({
    super.key,
    required this.isLoggedIn,
    required this.continuousDays,
  });

  @override
  Widget build(BuildContext context) {
    // 【P2】显示历史最高连续纪录，减少断签心理落差
    String statusText = isLoggedIn
        ? tr.z0898(continuousDays)
        : tr.z0899;

    final statusColor = isLoggedIn ? Colors.green : Colors.orange;
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: ZaiNeSpacing.lg,  // 16
        vertical: ZaiNeSpacing.sm,   // 8
      ),
      decoration: BoxDecoration(
        color: statusColor.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(ZaiNeRadius.small),  // 12
        border: Border.all(color: statusColor.withValues(alpha: 0.2)),
      ),
      child: Row(
        children: [
          Icon(Icons.shield_outlined, color: statusColor, size: 18),
          const SizedBox(width: ZaiNeSpacing.sm),  // 8
          Expanded(
            child: Text(
              statusText,
              style: TextStyle(
                fontSize: ZaiNeFontSize.caption,  // 13
                color: statusColor,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          if (isLoggedIn) Icon(Icons.check_circle, color: statusColor, size: 16),
        ],
      ),
    );
  }
}
