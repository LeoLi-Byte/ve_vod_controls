import 'package:flutter_test/flutter_test.dart';
import 'package:ve_vod_controls/interface/ve_vod_controls.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final MethodChannelVeVodControls platform = MethodChannelVeVodControls();

  test('uses the ve_vod_controls method channel', () {
    expect(platform.methodChannel.name, 've_vod_controls');
  });
}
