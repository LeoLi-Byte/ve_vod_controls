/// @Describe: Plugin entry.
///
/// @Author: LiWeNHuI
/// @Date: 2024/7/15

library;

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';
import 'package:ve_vod/ve_vod.dart';

part 've_vod_controls_method_channel.dart';

part 've_vod_controls_platform_interface.dart';

class VeVodControls {
  static final VeVodControls _instance = VeVodControls();

  static VeVodControls get instance => _instance;

  /// {@macro ve.vod.controls.setStaticOption}
  Future<void> setStaticOption<T>(int key, T value) => VeVodControlsPlatform.instance.setStaticOption(key, value);

  /// {@macro ve.vod.controls.init}
  Future<void> init({
    required String appId,
    required String licenseFilePath,
    required String appName,
    required String appVersion,
    required String? appChannel,
    String? cacheDirPath,
    int? maxCacheSize,
    bool isDebug = false,
  }) => VeVodControlsPlatform.instance.init(
    appId: appId,
    licenseFilePath: licenseFilePath,
    appName: appName,
    appVersion: appVersion,
    appChannel: appChannel,
    cacheDirPath: cacheDirPath,
    maxCacheSize: maxCacheSize,
    isDebug: isDebug,
  );

  /// {@macro ve.vod.controls.getPluginVersion}
  Future<String?> getPluginVersion() => VeVodControlsPlatform.instance.getPluginVersion();

  /// {@macro ve.vod.controls.setUserUniqueID}
  Future<void> setUserUniqueID(String userId) => VeVodControlsPlatform.instance.setUserUniqueID(userId);

  /// {@macro ve.vod.controls.getUserUniqueID}
  Future<String?> getUserUniqueID() => VeVodControlsPlatform.instance.getUserUniqueID();

  /// {@macro ve.vod.controls.clearUserUniqueID}
  Future<void> clearUserUniqueID() => VeVodControlsPlatform.instance.clearUserUniqueID();

  /// {@macro ve.vod.controls.getDeviceID}
  Future<String?> getDeviceID() => VeVodControlsPlatform.instance.getDeviceID();

  /// {@macro ve.vod.controls.getEngineUniqueID}
  Future<String?> getEngineUniqueID() => VeVodControlsPlatform.instance.getEngineUniqueID();

  /// {@macro ve.vod.controls.isDeviceSupportDrm}
  Future<bool?> isDeviceSupportDrm() => VeVodControlsPlatform.instance.isDeviceSupportDrm();

  /// {@macro ve.vod.controls.isSupportH265HardwareDecode}
  Future<bool?> isSupportH265HardwareDecode() => VeVodControlsPlatform.instance.isSupportH265HardwareDecode();
}

extension StringExtension on String? {
  /// 是否为空
  bool get isBlank {
    if (this == null) return true;

    /// 去除所有空格
    final String replace = this!.replaceAll(RegExp(r'\s+\b|\b\s'), '');
    return replace.isEmpty;
  }

  /// 空处理信息
  String? get value => isBlank ? null : this;
}
