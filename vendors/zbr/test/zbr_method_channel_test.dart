import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zbr/zbr_method_channel.dart';

void main() {
  MethodChannelZbr platform = MethodChannelZbr();
  const MethodChannel channel = MethodChannel('zbr');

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
