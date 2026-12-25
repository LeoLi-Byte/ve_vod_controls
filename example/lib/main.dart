import 'package:flutter/material.dart';
import 'package:ve_vod_controls/ve_vod_controls.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  String _pluginData = 'Unknown';
  final VeVodControls _veVodControlsPlugin = VeVodControls();

  @override
  void initState() {
    super.initState();

    initPlatformState();
  }

  Future<void> initPlatformState() async {
    await _veVodControlsPlugin.init(
      appId: '938699',
      licenseFilePath: 'assets/license/vod.lic',
      appName: 'volcengine_ttsdk_test',
      appVersion: '0.0.1',
      appChannel: 'TestDemo',
      isDebug: true,
    );

    final String pluginVersion = await _veVodControlsPlugin.getPluginVersion() ?? 'Unknown plugin version';
    final String deviceId = await _veVodControlsPlugin.getDeviceID() ?? 'Unknown device id';
    final String engineUniqueId = await _veVodControlsPlugin.getEngineUniqueID() ?? 'Unknown engine unique id';
    final bool isDeviceSupportDrm = await _veVodControlsPlugin.isDeviceSupportDrm() ?? false;
    final bool isSupportH265HardwareDecode = await _veVodControlsPlugin.isSupportH265HardwareDecode() ?? false;

    // If the widget was removed from the tree while the asynchronous platform
    // message was in flight, we want to discard the reply rather than calling
    // setState to update our non-existent appearance.
    if (!mounted) return;

    setState(() {
      _pluginData =
          'Plugin Version: $pluginVersion\n\n'
          'Device ID: $deviceId\n\n'
          'Engine Unique ID: $engineUniqueId\n\n'
          'isDeviceSupportDrm: $isDeviceSupportDrm\n\n'
          'isSupportH265HardwareDecode: $isSupportH265HardwareDecode';
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Plugin example app')),
        body: Container(
          alignment: Alignment.topCenter,
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Text(_pluginData),
        ),
      ),
    );
  }
}
