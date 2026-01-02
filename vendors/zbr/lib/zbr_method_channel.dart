import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'zbr_platform_interface.dart';

/// An implementation of [ZbrPlatform] that uses method channels.
class MethodChannelZbr extends ZbrPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('zbr');

  @override
  Future<String?> getPlatformVersion() async {
    final version = await methodChannel.invokeMethod<String>('getPlatformVersion');
    return version;
  }

  Future<String?> getStarted(String macAddrBlue, String imgPath) async {
    final getStarted = await methodChannel.invokeMethod<String>('getStarted', {"macAddr": macAddrBlue, "imgPath": imgPath});
    return getStarted;
  }
}
