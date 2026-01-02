import 'package:flutter_test/flutter_test.dart';
import 'package:uhf_gcfh907/uhf_gcfh907.dart';
import 'package:uhf_gcfh907/uhf_gcfh907_platform_interface.dart';
import 'package:uhf_gcfh907/uhf_gcfh907_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockUhfGcfh907Platform
    with MockPlatformInterfaceMixin
    implements UhfGcfh907Platform {

  @override
  Future<String?> getPlatformVersion() => Future.value('42');
}

void main() {
  final UhfGcfh907Platform initialPlatform = UhfGcfh907Platform.instance;

  test('$MethodChannelUhfGcfh907 is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelUhfGcfh907>());
  });

  test('getPlatformVersion', () async {
    UhfGcfh907 uhfGcfh907Plugin = UhfGcfh907();
    MockUhfGcfh907Platform fakePlatform = MockUhfGcfh907Platform();
    UhfGcfh907Platform.instance = fakePlatform;

    expect(await uhfGcfh907Plugin.getPlatformVersion(), '42');
  });
}
