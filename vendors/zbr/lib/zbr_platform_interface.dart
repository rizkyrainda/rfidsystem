import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'zbr_method_channel.dart';

abstract class ZbrPlatform extends PlatformInterface {
  /// Constructs a ZbrPlatform.
  ZbrPlatform() : super(token: _token);

  static final Object _token = Object();

  static ZbrPlatform _instance = MethodChannelZbr();

  /// The default instance of [ZbrPlatform] to use.
  ///
  /// Defaults to [MethodChannelZbr].
  static ZbrPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [ZbrPlatform] when
  /// they register themselves.
  static set instance(ZbrPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }

  Future<String?> getStarted(String macAddrBlue, String imgPath) {
    throw UnimplementedError('getStarted() has not been implemented.');
  }
}
