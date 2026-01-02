import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:uhf_gcfh907/uhf_gcfh907_method_channel.dart';

void main() {
  MethodChannelUhfGcfh907 platform = MethodChannelUhfGcfh907();
  const MethodChannel channel = MethodChannel('uhf_gcfh907');

  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    channel.setMockMethodCallHandler((MethodCall methodCall) async {
      return '42';
    });
  });

  tearDown(() {
    channel.setMockMethodCallHandler(null);
  });

  test('getPlatformVersion', () async {
    expect(await platform.getPlatformVersion(), '42');
  });
}
