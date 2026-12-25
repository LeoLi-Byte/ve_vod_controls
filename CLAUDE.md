# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project

`ve_vod_controls` is a Flutter plugin that wraps Volcengine's `ve_vod` player with custom playback controls. The SDK facade and almost all player/UI behavior are implemented in Dart; the Android and iOS plugin classes are still Flutter template stubs. Public API documentation and user-facing playback messages are in Chinese.

The package requires Dart `^3.11.0` and Flutter `>=3.41.0`. The Android plugin namespace and published package are `org.leoli.plugin.ve_vod_controls`; the example application uses `org.leoli.plugin.ve_vod_controls.example` on Android.

## Development commands

Run these from the repository root unless noted otherwise:

```bash
flutter pub get
flutter analyze
dart format lib test example/lib
flutter test
```

Run one test file or one named test:

```bash
flutter test test/ve_vod_controls_test.dart
flutter test --plain-name 'uses the ve_vod_controls method channel' test/ve_vod_controls_method_channel_test.dart
```

Analyze or run the example separately:

```bash
cd example
flutter pub get
flutter analyze
flutter run
flutter build apk
flutter build ios --no-codesign
```

The root analysis configuration enables strict casts/inference and a 120-column formatter page width.

## Architecture

### Public API and SDK initialization

- `lib/ve_vod_controls.dart` is the package entry point. It re-exports `package:ve_vod/ve_vod.dart` and an explicit set of player APIs. Update its `show` list when a previously internal player type must become public.
- `lib/interface/ve_vod_controls.dart` contains the `VeVodControls` singleton and uses `part` files for its platform interface and implementation.
- Despite its name, `MethodChannelVeVodControls` does not call a native method channel. Its methods delegate directly to `FlutterTTSDKManager` and other `ve_vod` APIs. The `methodChannel` field exists for the legacy test setup. Likewise, the native `VeVodControlsPlugin` implementations only answer `getPlatformVersion`; do not assume SDK calls belong in Kotlin or Swift.

### Player library and state

`lib/player/ve_vod_player.dart` is the central library. `ve_vod_player_body.dart`, `ve_vod_player_config.dart`, `ve_vod_player_controller.dart`, `ve_vod_player_controls.dart`, and `ve_vod_player_value.dart` are `part` files, so their imports and shared private declarations live in the parent library. `lib/controls/ve_vod_player_controls.dart` similarly groups the top, center, bottom, and individual control widgets through `part` directives.

- `VeVodPlayerController` is a `ValueNotifier<VeVodPlayerValue>`. It creates a `VodPlayerFlutter` when the `TTVideoPlayerView` platform view is created, subscribes to engine callbacks, polls position/buffered state, and owns seeking, speed, mute/volume, brightness, looping, preview limits, wakelock, orientation, and disposal.
- `VeVodPlayerValue` is immutable. When adding state, update its constructor, public or private `copyWith` path, equality, `hashCode`, and `toString` as appropriate. Vertical-drag UI state is deliberately private and preserved through the separate `_copyWith` path; do not accidentally clear it during ordinary playback updates.
- `VeVodPlayerConfig` controls engine/playback/fullscreen behavior. `VeVodPlayerControlsConfig` controls control-layer appearance and optional gestures/builders.
- `VeVodPlayer` owns the controller's disposal once mounted. `VeVodPlayerBody` handles app lifecycle and route-driven pause/resume; apps should register `VeVodPlayer.observer` in `MaterialApp.navigatorObservers` for the route behavior.

### Controls and fullscreen

- The widget stack is: native video view, optional overlays, controls, then placeholder widgets. `Provider` supplies the controller, while `VeVodPlayerInherited` lets descendant control widgets find it.
- `VeVodPlayerControlsController` is a separate `ChangeNotifier` for control visibility and auto-hide timing. It tracks both ordinary visibility and immediate visibility; gestures, locking, and playback state combine to determine which controls are enabled.
- Fullscreen does not push a route. `toggleFullScreen` changes player value, device orientations, system overlays, and a stream consumed by the controls. It also invokes `VeVodPlayerConfig.onFullScreenChanged`; host applications must hide or resize their surrounding UI in that callback.
- Horizontal gestures/seek-bar taps are capped by `maxPreviewTime` when configured. Preview completion pauses at the boundary and can leave fullscreen through `resetOnMaxPreviewEnd`.

## Platform and example constraints

- Initialize the Volcengine SDK with a valid app ID and license asset before playback. The README documents the standard versus premium `ve_vod` subspec selection; the example currently selects `premium`.
- iOS consumes the plugin through CocoaPods for `ve_vod` compatibility. The example Podfile includes the Volcengine spec source and forces all Pod targets to iOS 15.0 in `post_install`; the plugin's CocoaPods and Swift Package manifests also target iOS 15. iOS consuming applications must add the Volcengine CocoaPods spec source as described in `README.md`. Android Maven repositories, SDK dependencies, permissions, Java 17 compatibility, and consumer ProGuard rules are handled by this plugin and `ve_vod`; the plugin itself does not add `WRITE_EXTERNAL_STORAGE`, although the example app declares it.
- For system-volume control, the README documents a manual normalization patch to `ve_vod`'s `TTVideoEngineBridge.java`. Check that integration note before changing volume behavior.
- `example/lib/main.dart` currently demonstrates SDK initialization and device information, not actual video playback. Native playback changes require a real device and valid license configuration.

## Test baseline

The checked-in Dart tests are minimal platform-interface scaffolding; there are no player or control-widget tests. They verify the default platform implementation and the legacy method-channel name without invoking `FlutterTTSDKManager`. `flutter analyze`, `cd example && flutter analyze`, and `flutter test` pass after the Flutter 3.41 / `ve_vod 1.52.31` migration; these tests do not cover SDK initialization or playback behavior.
