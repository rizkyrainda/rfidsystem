import 'package:flutter_test/flutter_test.dart';
import 'package:zbr/zbr.dart';
import 'package:zbr/zbr_platform_interface.dart';
import 'package:zbr/zbr_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockZbrPlatform
    with MockPlatformInterfaceMixin
    implements ZbrPlatform {

  @override
  Future<String?> getPlatformVersion() => Future.value('42');
}

void main() {
  final ZbrPlatform initialPlatform = ZbrPlatform.instance;

  test('$MethodChannelZbr is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelZbr>());
  });

  test('getPlatformVersion', () async {
    Zbr zbrPlugin = Zbr();
    MockZbrPlatform fakePlatform = MockZbrPlatform();
    ZbrPlatform.instance = fakePlatform;

    expect(await zbrPlugin.getPlatformVersion(), '42');
  });
}
