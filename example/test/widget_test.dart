import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ve_vod_controls_example/main.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const MethodChannel channel = MethodChannel('com.vevideoengine.ttsdkmanager.methodchannel');

  setUp(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(channel, (
      MethodCall call,
    ) async {
      if (call.method == 'getRangersDeivceID') return 'test-device-id';
      if (call.method == 'getEngineUniqueId') return 'test-engine-id';
      if (call.method == 'isDeviceSupportDrm' || call.method == 'isSupportH265HardwareDecode') {
        return true;
      }
      return null;
    });
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(channel, null);
  });

  testWidgets('shows SDK information after initialization', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.textContaining('Device ID: test-device-id'), findsOneWidget);
    expect(find.textContaining('Engine Unique ID: test-engine-id'), findsOneWidget);
    expect(find.textContaining('isDeviceSupportDrm: true'), findsOneWidget);
    expect(find.textContaining('isSupportH265HardwareDecode: true'), findsOneWidget);
  });
}
