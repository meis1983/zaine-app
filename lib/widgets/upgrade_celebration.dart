// lib/widgets/upgrade_celebration.dart
// 升级成功庆祝动画组件 —— 贵宾卡质感（月付珊瑚橙织锦 / 年付鎏金对称光泽）

import 'dart:math';

import 'package:flutter/material.dart';

import '../theme/theme_helper.dart';
import '../l10n/i18n.dart';

/// 展示升级成功的庆祝动画
/// 调用方式：UpgradeCelebration.show(context, isYearly: bool)
class UpgradeCelebration extends StatefulWidget {
  /// 是否为年度订阅（决定卡片配色：年付鎏金 / 月付珊瑚橙）
  final bool isYearly;

  const UpgradeCelebration({super.key, required this.isYearly});

  /// 便捷展示方法
  static void show(BuildContext context, {required bool isYearly}) {
    showDialog(
      context: context,
      barrierDismissible: true, // 点弹窗外部可关闭，避免死屏
      barrierColor: Colors.black.withValues(alpha: 0.35),
      builder: (_) => UpgradeCelebration(isYearly: isYearly),
    );
  }

  @override
  State<UpgradeCelebration> createState() => _UpgradeCelebrationState();
}

class _UpgradeCelebrationState extends State<UpgradeCelebration>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeIn;
  late Animation<double> _scaleIn;

  // 纸屑粒子
  final List<ConfettiParticle> _particles = [];

  // ── 主题色板：年付鎏金 / 月付珊瑚橙 ──────────────────────────────
  bool get _isYearly => widget.isYearly;

  Color get _cardTop => _isYearly ? const Color(0xFFFFC93C) : const Color(0xFFFF7F50);
  Color get _cardBottom => _isYearly ? const Color(0xFFCC8A1F) : const Color(0xFFE67047);
  Color get _gold => _isYearly ? const Color(0xFFFFE55C) : const Color(0xFFFFD700);
  Color get _goldSoft => _isYearly ? const Color(0xFFFFF3C4) : const Color(0xFFFFE8B0);
  Color get _ink => _isYearly ? const Color(0xFF4A2A10) : const Color(0xFF4A1F10);
  Color get _shieldFill => _isYearly ? const Color(0xFFCC8A1F) : const Color(0xFFE67047);
  Color get _confettiGold => _isYearly ? const Color(0xFFFFE55C) : const Color(0xFFFFD700);

  @override
  void initState() {
    super.initState();

    // 生成纸屑粒子（金 + 珊瑚橙，贴主题）
    final rng = Random();
    for (int i = 0; i < 60; i++) {
      _particles.add(ConfettiParticle(
        x: rng.nextDouble(),
        delay: rng.nextDouble() * 0.8,
        speed: 0.3 + rng.nextDouble() * 0.5,
        size: 4 + rng.nextDouble() * 6,
        color: rng.nextBool() ? _confettiGold : _cardTop,
        rotation: rng.nextDouble() * pi * 2,
        rotationSpeed: 1 + rng.nextDouble() * 3,
      ));
    }

    _controller = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    );

    _fadeIn = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0, 0.3, curve: Curves.easeOut),
    );

    _scaleIn = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.1, 0.4, curve: Curves.elasticOut),
    );

    _controller.forward();
    // ✅ v1.99.0：去掉 2.8 秒自动关闭，让用户看清；点卡片/外部/返回键关闭
  }

  /// 统一关闭入口：带 mounted 保护，避免 context 失效导致静默失败
  void _dismiss() {
    if (!mounted) return;
    final navigator = Navigator.of(context);
    if (navigator.canPop()) navigator.pop();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: true, // 允许返回键/侧滑关闭
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Stack(
            children: [
              // 纸屑层
              ...List.generate(_particles.length, (i) {
                final p = _particles[i];
                final progress =
                    ((_controller.value - p.delay) / (1 - p.delay))
                        .clamp(0.0, 1.0);
                final y = -0.1 + progress * p.speed * 1.3;
                final x = p.x + sin(progress * pi * 4) * 0.05;
                final opacity = progress < 0.1
                    ? progress / 0.1
                    : (1 - progress) / 0.9;
                final rotation = p.rotation + progress * p.rotationSpeed;

                return Positioned(
                  left: x * MediaQuery.of(context).size.width,
                  top: y * MediaQuery.of(context).size.height + 30,
                  child: Opacity(
                    opacity: opacity.clamp(0.0, 1.0),
                    child: Transform.rotate(
                      angle: rotation,
                      child: Container(
                        width: p.size,
                        height: p.size * 1.5,
                        decoration: BoxDecoration(
                          color: p.color,
                          borderRadius: BorderRadius.circular(ZaiNeRadius.tiny),
                          boxShadow: ZaiNeShadows.card,
                        ),
                      ),
                    ),
                  ),
                );
              }),

              // 中心卡片
              Center(
                child: FadeTransition(
                  opacity: _fadeIn,
                  child: ScaleTransition(
                    scale: _scaleIn,
                    child: GestureDetector(
                      onTap: _dismiss, // 点卡片任意处关闭
                      child: _buildSuccessCard(),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildSuccessCard() {
    return Container(
      width: 280,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [_cardTop, _cardTop, _cardBottom],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          stops: const [0.0, 0.62, 1.0],
        ),
        borderRadius: BorderRadius.circular(ZaiNeRadius.xl),
        boxShadow: [
          BoxShadow(
            color: _cardBottom.withValues(alpha: 0.35),
            blurRadius: 40,
            offset: const Offset(0, 16),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(ZaiNeRadius.xl),
        child: Stack(
          children: [
            // 年付专属：左右对称 V 形光泽
            if (_isYearly) _buildSymmetricGloss(),
            // 月付专属：交叉织锦细纹
            if (!_isYearly) _buildWovenPattern(),
            // 内容层
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 30),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // 徽章：盾牌 + 辐射光线
                  _buildEmblem(),
                  const SizedBox(height: ZaiNeSpacing.xl),
                  // 标题（情感化文案）
                  Text(
                    _isYearly ? tr.z1002 : tr.z0760,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.w800,
                      color: _ink,
                      letterSpacing: 0.3,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: ZaiNeSpacing.md),
                  // 副标题
                  Text(
                    _isYearly ? tr.z1003 : tr.z0761,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: _ink.withValues(alpha: 0.85),
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: ZaiNeSpacing.xl),
                  // 分隔线 + 落款
                  Container(
                    height: 1,
                    color: _goldSoft.withValues(alpha: 0.7),
                  ),
                  const SizedBox(height: ZaiNeSpacing.md),
                  Text(
                    _isYearly ? tr.z1007 : tr.z1006,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: _gold,
                      letterSpacing: 0.5,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 年付：左右对称 V 形光泽带（外层 ClipRRect 统一裁四角）
  Widget _buildSymmetricGloss() {
    return Positioned.fill(
      child: CustomPaint(painter: _GlossPainter(_goldSoft)),
    );
  }

  /// 月付：交叉织锦细纹（外层 ClipRRect 统一裁四角）
  Widget _buildWovenPattern() {
    return Positioned.fill(
      child: CustomPaint(painter: _WovenPainter(_goldSoft)),
    );
  }

  /// 徽章：三层圆 + 居中盾牌 + 辐射光线
  Widget _buildEmblem() {
    return SizedBox(
      width: 96,
      height: 96,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // 辐射光线（8 道细线）
          CustomPaint(
            size: const Size(96, 96),
            painter: _RaysPainter(_gold),
          ),
          // 三层圆
          Container(
            width: 78,
            height: 78,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: _goldSoft,
              boxShadow: [
                BoxShadow(
                  color: _gold.withValues(alpha: 0.5),
                  blurRadius: 18,
                ),
              ],
            ),
            child: Center(
              child: Container(
                width: 66,
                height: 66,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _gold,
                ),
                child: Center(
                  child: Container(
                    width: 58,
                    height: 58,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color(0xFFFFF8F0),
                    ),
                    // 居中盾牌 + 双层描边 + 对勾
                    child: Center(
                      child: CustomPaint(
                        size: const Size(34, 40),
                        painter: _ShieldPainter(
                          fill: _shieldFill,
                          outline: _gold,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// 年付对称光泽（左右两道斜向高光，V 形汇聚）
class _GlossPainter extends CustomPainter {
  final Color color;
  _GlossPainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color.withValues(alpha: 0.22)
      ..style = PaintingStyle.fill;
    final w = size.width;
    final h = size.height;

    // 左光带：顶宽底窄，向中心汇聚
    canvas.drawPoly([
      Offset(0, 0),
      Offset(w * 0.22, 0),
      Offset(w * 0.52, h),
      Offset(w * 0.32, h),
    ], paint);

    // 右光带：镜像
    canvas.drawPoly([
      Offset(w, 0),
      Offset(w * 0.78, 0),
      Offset(w * 0.48, h),
      Offset(w * 0.68, h),
    ], paint);
  }

  @override
  bool shouldRepaint(covariant _GlossPainter old) => old.color != color;
}

/// 月付交叉织锦细纹
class _WovenPainter extends CustomPainter {
  final Color color;
  _WovenPainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color.withValues(alpha: 0.10)
      ..strokeWidth = 0.6
      ..style = PaintingStyle.stroke;
    final w = size.width;
    final h = size.height;

    for (double offset = -h; offset < w + h; offset += 26) {
      canvas.drawLine(Offset(offset, 0), Offset(offset + h, h), paint);
      canvas.drawLine(Offset(offset, h), Offset(offset + h, 0), paint);
    }
  }

  @override
  bool shouldRepaint(covariant _WovenPainter old) => old.color != color;
}

/// 辐射光线（8 道）
class _RaysPainter extends CustomPainter {
  final Color color;
  _RaysPainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;
    final c = size.center(Offset.zero);
    const inner = 41.0;
    const outer = 47.0;

    for (int i = 0; i < 8; i++) {
      final angle = i * pi / 4;
      final dx = cos(angle);
      final dy = sin(angle);
      canvas.drawLine(
        c + Offset(dx * inner, dy * inner),
        c + Offset(dx * outer, dy * outer),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _RaysPainter old) => old.color != color;
}

/// 居中盾牌 + 双层描边 + 对勾
class _ShieldPainter extends CustomPainter {
  final Color fill;
  final Color outline;
  _ShieldPainter({required this.fill, required this.outline});

  Path _shieldPath(double w, double h) {
    final path = Path();
    path.moveTo(w / 2, 2);
    path.lineTo(w - 3, 9);
    path.lineTo(w - 3, h * 0.55);
    path.quadraticBezierTo(w - 3, h - 6, w / 2, h - 2);
    path.quadraticBezierTo(3, h - 6, 3, h * 0.55);
    path.lineTo(3, 9);
    path.close();
    return path;
  }

  @override
  void paint(Canvas canvas, Size size) {
    // 外层盾
    final outerPath = _shieldPath(size.width, size.height);
    canvas.drawPath(outerPath, Paint()..color = fill);

    // 内嵌描边（缩小版盾形）
    final innerPath =
        _shieldPath(size.width - 7, size.height - 7).shift(const Offset(3.5, 3.5));
    canvas.drawPath(
      innerPath,
      Paint()
        ..color = outline.withValues(alpha: 0.9)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2,
    );

    // 居中对勾
    final check = Path()
      ..moveTo(size.width * 0.30, size.height * 0.50)
      ..lineTo(size.width * 0.44, size.height * 0.63)
      ..lineTo(size.width * 0.70, size.height * 0.34);
    canvas.drawPath(
      check,
      Paint()
        ..color = outline
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3.2
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
  }

  @override
  bool shouldRepaint(covariant _ShieldPainter old) =>
      old.fill != fill || old.outline != outline;
}

/// 纸屑粒子数据模型
class ConfettiParticle {
  final double x;
  final double delay;
  final double speed;
  final double size;
  final Color color;
  final double rotation;
  final double rotationSpeed;

  const ConfettiParticle({
    required this.x,
    required this.delay,
    required this.speed,
    required this.size,
    required this.color,
    required this.rotation,
    required this.rotationSpeed,
  });
}

/// Canvas 扩展：绘制多边形
extension _CanvasPolygon on Canvas {
  void drawPoly(List<Offset> points, Paint paint) {
    if (points.isEmpty) return;
    final path = Path()..moveTo(points.first.dx, points.first.dy);
    for (int i = 1; i < points.length; i++) {
      path.lineTo(points[i].dx, points[i].dy);
    }
    path.close();
    drawPath(path, paint);
  }
}
