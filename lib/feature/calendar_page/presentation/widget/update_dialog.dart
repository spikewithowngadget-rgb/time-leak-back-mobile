import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:time_leak_flutter/core/dependencies/injection.dart';
import 'package:time_leak_flutter/core/extension/l10n_ext.dart';
import 'package:time_leak_flutter/core/resources/colors.dart';
import 'package:time_leak_flutter/core/resources/style.dart';
import 'package:time_leak_flutter/core/service/dio.dart';

class UpdateChecker {
  static final Uri _storeUrl = Uri.parse(
    Platform.isIOS
        ? 'https://apps.apple.com/app/id6762095094'
        : 'https://play.google.com/store/apps/details?id=kz.timeleak.app',
  );

  static Future<void> checkAndShowDialog(BuildContext context) async {
    try {
      final dio = sl<DioClient>().dio;
      final response = await dio.get('/api/v1/app/version');
      final data = response.data;
      if (data is! Map) return;

      final latestVersion = data['version']?.toString();
      final changelog = data['changelog']?.toString() ?? '';
      final forceUpdate = data['force_update'] == true;

      if (latestVersion == null || latestVersion.isEmpty) return;

      final info = await PackageInfo.fromPlatform();
      final currentVersion = info.version;

      if (_isNewerVersion(latestVersion, currentVersion) && context.mounted) {
        _showUpdateDialog(context, latestVersion, changelog, forceUpdate);
      }
    } on DioException catch (_) {
      // Network error — silently skip
    } catch (_) {}
  }

  static bool _isNewerVersion(String latest, String current) {
    final lParts = latest.split('.').map((s) => int.tryParse(s) ?? 0).toList();
    final cParts = current.split('.').map((s) => int.tryParse(s) ?? 0).toList();

    for (var i = 0; i < 3; i++) {
      final l = i < lParts.length ? lParts[i] : 0;
      final c = i < cParts.length ? cParts[i] : 0;
      if (l > c) return true;
      if (l < c) return false;
    }
    return false;
  }

  static void _showUpdateDialog(
    BuildContext context,
    String version,
    String changelog,
    bool force,
  ) {
    showDialog(
      context: context,
      barrierDismissible: !force,
      builder: (ctx) => PopScope(
        canPop: !force,
        child: Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        backgroundColor: AppColors.backgroundColor,
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: AppColors.brandColor,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(Icons.system_update_rounded, color: AppColors.brandColor1, size: 32),
              ),
              const SizedBox(height: 16),
              Text(
                ctx.l10n.update_title,
                style: AppStyle.style(20, fontWeight: FontWeight.w700, color: AppColors.black),
              ),
              const SizedBox(height: 6),
              Text(
                'v$version',
                style: AppStyle.style(14, color: AppColors.grey, fontWeight: FontWeight.w500),
              ),
              if (changelog.isNotEmpty) ...[
                const SizedBox(height: 16),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.brandColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    changelog,
                    style: AppStyle.style(13, color: AppColors.black, fontWeight: FontWeight.w400),
                  ),
                ),
              ],
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.brandColor1,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    elevation: 0,
                  ),
                  onPressed: () {
                    launchUrl(_storeUrl, mode: LaunchMode.externalApplication);
                    if (!force) Navigator.of(ctx).pop();
                  },
                  child: Text(ctx.l10n.update_action, style: AppStyle.style(16, fontWeight: FontWeight.w600, color: Colors.white)),
                ),
              ),
              if (!force) ...[
                const SizedBox(height: 8),
                TextButton(
                  onPressed: () => Navigator.of(ctx).pop(),
                  child: Text(ctx.l10n.update_later, style: AppStyle.style(14, color: AppColors.grey)),
                ),
              ],
            ],
          ),
        ),
      ),
      ),
    );
  }
}
