part of 've_vod_controls.dart';

/// An implementation of [VeVodControlsPlatform] that uses method channels.
class MethodChannelVeVodControls extends VeVodControlsPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final MethodChannel methodChannel = const MethodChannel('ve_vod_controls');

  @override
  Future<void> setStaticOption<T>(int key, T value) => FlutterTTSDKManager.setStaticOption(key, value);

  @override
  Future<void> init({
    required String appId,
    required String licenseFilePath,
    required String appName,
    required String appVersion,
    required String? appChannel,
    String? cacheDirPath,
    int? maxCacheSize,
    bool isDebug = false,
  }) async {
    assert(_isAppVersion(appVersion), '请使用合法版本号，例如：1.0.0');

    if (isDebug) {
      /// 开启日志
      await FlutterTTSDKManager.openAllLog();

      /// 插件版本
      final String? pluginVersion = await FlutterTTSDKManager.getPluginVersion();
      _kLog('VeVod PluginVersion: $pluginVersion');

      /// 注册插件日志
      TTFLogger.onLog = (LogLevel level, String msg) => _kLog('TTFLogger $level: $msg');
    }

    /// 设置缓存信息
    final TTSDKVodConfiguration vodConfig = TTSDKVodConfiguration()
      ..cachePath = cacheDirPath.value ?? ''
      ..cacheMaxSize = maxCacheSize ?? _kMaxCacheSize;

    /// 设置初始化信息
    final TTSDKConfiguration config =
        TTSDKConfiguration.defaultConfigurationWithAppIDAndLicPath(
            appID: appId,
            licenseFilePath: licenseFilePath,
            channel: appChannel.value ?? _kAppChannel,
          )
          ..appName = appName.value
          ..appVersion = appVersion.value
          ..vodConfiguration = vodConfig;

    /// 初始化
    await FlutterTTSDKManager.startWithConfiguration(config);
  }

  @override
  Future<String?> getPluginVersion() => FlutterTTSDKManager.getPluginVersion();

  @override
  Future<void> setUserUniqueID(String userId) => FlutterTTSDKManager.setCurrentUserUniqueID(userId);

  @override
  Future<String?> getUserUniqueID() => FlutterTTSDKManager.getCurrentUserUniqueID();

  @override
  Future<void> clearUserUniqueID() => FlutterTTSDKManager.clearUserUniqueID();

  @override
  Future<String?> getDeviceID() => FlutterTTSDKManager.getDeviceID();

  @override
  Future<String?> getEngineUniqueID() => FlutterTTSDKManager.getEngineUniqueId();

  @override
  Future<bool?> isDeviceSupportDrm() => FlutterTTSDKManager.isDeviceSupportDrm();

  @override
  Future<bool?> isSupportH265HardwareDecode() => FlutterTTSDKManager.isSupportH265HardwareDecode();
}

/// 渠道默认值
const String _kAppChannel = 'VeVodControlsChannel';

/// 默认缓存地址文件夹大小
/// Android 300 * 1024 * 1024 (300MB)
/// iOS 100 * 1024 * 1024 (100MB)
int _kMaxCacheSize = (_isIOS ? 100 : 300) * 1024 * 1024;

/// Whether the operating system is a version of
/// [iOS](https://en.wikipedia.org/wiki/IOS).
bool _isIOS = defaultTargetPlatform == TargetPlatform.iOS;

/// 版本号合规验证
bool _isAppVersion(String input) => input.isNotEmpty && RegExp(r'^\d+(\.\d+){2,}$').hasMatch(input);

/// 日志
void _kLog(String message) => debugPrint('VeVodControls $message');
