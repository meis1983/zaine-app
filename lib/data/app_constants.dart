// lib/data/app_constants.dart
// App 全局常量（v1.6 新增，v1.17.4 配置迁移到 .env）

import 'dart:io';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:package_info_plus/package_info_plus.dart';
import '../l10n/i18n.dart';
import '../utils/phone_util.dart'; // 【2026-10-31 断点#1】统一手机号归一化

class AppConstants {
  /// 版本号（运行时从 pubspec.yaml 读取，保证与构建版本一致）
  static String version = '1.93.10';
  /// Build 号（运行时读取，用于区分每次编译）
  static String buildNumber = '1';
  static String appName = tr.z0278;

  /// 初始化版本号（在 main.dart 中调用，确保读取到真实构建版本）
  static Future<void> initVersion() async {
    final packageInfo = await PackageInfo.fromPlatform();
    version = packageInfo.version;
    buildNumber = packageInfo.buildNumber;
  }

  /// iOS App Store 下载链接（审核通过后生效）
  static const String appStoreUrl = 'https://apps.apple.com/app/zaine/id6763441206';

  /// Android Google Play 下载链接（待上架后补充，25美元个人开发者即可）
  static const String googlePlayUrl = ''; // 待 Google Play 上架后补充

  /// 获取当前平台的下载链接
  /// iOS → App Store，Android → Google Play（未上架时返回空字符串）
  static String getPlatformDownloadUrl(bool isIOS) {
    return isIOS ? appStoreUrl : googlePlayUrl;
  }

  // ─── 以下配置从 .env 读取，不复用硬编码 ────────────────────────

  /// H5 分享页 OSS 地址
  static String get h5ShareBaseUrl =>
      dotenv.env['H5_SHARE_BASE_URL'] ??
      'https://zaine-share.oss-cn-hangzhou.aliyuncs.com/index.html';

  /// OSS Landing 页地址
  static String get ossLandingPageUrl =>
      dotenv.env['OSS_LANDING_PAGE_URL'] ??
      'https://zaine-share.oss-cn-hangzhou.aliyuncs.com/landing.html';

  /// 后端 API 基础地址（阿里云 FC）
  static String get backendBaseUrl =>
      dotenv.env['BACKEND_BASE_URL'] ??
      'https://zaine-api-skhntjskvp.cn-hangzhou.fcapp.run';

  /// Landing 页基础域名（ICP 备案域名）
  static String get landingBaseUrl =>
      dotenv.env['LANDING_BASE_URL'] ?? 'https://zaine.love';

  // ─── URL 辅助方法 ─────────────────────────────

  /// 拼接 Landing 页完整 URL
  /// 用法: landingUrl('/landing/contacts_13800138000')
  static String landingUrl(String path) => '$landingBaseUrl$path';

  /// 守护卡片分享链接
  static String guardianCardUrl(String cardCode) =>
      '$landingBaseUrl/landing/$cardCode';

  /// 联系人邀请链接
  /// 【修复 v1.75.0】使用更短路径 /i/c 替代 /landing/contacts_，缩短 15 字符避免短信换行
  /// 【2026-10-31 断点#1】改走 PhoneUtil.normalize，与后端反查端格式一致
  static String contactsInviteUrl(String phone) =>
      '$landingBaseUrl/i/c${PhoneUtil.normalize(phone)}';

  /// 【v1.76.0】签到里程碑分享二维码 — 跳转 Apple Store（不绑定守护关系，适合分享朋友圈/社群）
  static String get checkinMilestoneUrl => appStoreUrl;

  /// 欢迎页链接
  static String get welcomeUrl => '$landingBaseUrl/landing/welcome';

  /// 守护人邀请链接
  static String get guardianInviteUrl =>
      '$landingBaseUrl/landing/guardian_invite';

  /// 隐私政策链接
  /// 【2026-11-14 四语上架】按系统语言六语分流：
  /// zh→中文页(privacy)、ja/ko/de/fr→对应 _xx.html、默认 en(privacy_en.html)。
  /// 与后端 main.py 隐私页路由一一对应，呼应 Apple 3.1.2(c) 本地化要求。
  static String get privacyUrl => '$landingBaseUrl/$_privacyFile';

  static String get _privacyFile {
    switch (_deviceLang) {
      case 'zh':
        return 'privacy';
      case 'ja':
        return 'privacy_ja.html';
      case 'ko':
        return 'privacy_ko.html';
      case 'de':
        return 'privacy_de.html';
      case 'fr':
        return 'privacy_fr.html';
      default:
        return 'privacy_en.html';
    }
  }

  /// 服务条款（用户协议 / EULA）链接【Apple 审核 Guideline 3.1.2(c) 要求】
  /// 【2026-11-14 四语上架】同隐私政策六语分流。
  static String get termsUrl => '$landingBaseUrl/$_termsFile';

  static String get _termsFile {
    switch (_deviceLang) {
      case 'zh':
        return 'terms';
      case 'ja':
        return 'terms_ja.html';
      case 'ko':
        return 'terms_ko.html';
      case 'de':
        return 'terms_de.html';
      case 'fr':
        return 'terms_fr.html';
      default:
        return 'terms_en.html';
    }
  }

  /// 设备主语言代码（取 locale 首段小写）：zh / ja / ko / de / fr / en 等。
  /// 用于隐私/条款页六语分流。用 Platform.localeName 而非 App 内语言，
  /// 静态 getter 无 BuildContext 可用。
  static String get _deviceLang {
    final l = Platform.localeName.toLowerCase();
    return l.split(RegExp(r'[-_]')).first;
  }
}
