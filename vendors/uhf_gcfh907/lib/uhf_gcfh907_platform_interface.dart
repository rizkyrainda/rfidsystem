import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'uhf_gcfh907_method_channel.dart';

abstract class UhfGcfh907Platform extends PlatformInterface {
  /// Constructs a UhfGcfh907Platform.
  UhfGcfh907Platform() : super(token: _token);

  static final Object _token = Object();

  static UhfGcfh907Platform _instance = MethodChannelUhfGcfh907();

  /// The default instance of [UhfGcfh907Platform] to use.
  ///
  /// Defaults to [MethodChannelUhfGcfh907].
  static UhfGcfh907Platform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [UhfGcfh907Platform] when
  /// they register themselves.
  static set instance(UhfGcfh907Platform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }

  Future<String?> writeRfidPage() {
    throw UnimplementedError('getStarted() has not been implemented.');
  }

  Future<dynamic> getRFIDList() {
    throw UnimplementedError('getRFIDList() has not been implemented.');
  }
}
