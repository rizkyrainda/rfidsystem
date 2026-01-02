import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'uhf_gcfh907_platform_interface.dart';

/// An implementation of [UhfGcfh907Platform] that uses method channels.
class MethodChannelUhfGcfh907 extends UhfGcfh907Platform {
  List<dynamic> gRFIDList = <dynamic>[];

  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('uhf_gcfh907');

  @override
  Future<String?> getPlatformVersion() async {
    final version = await methodChannel.invokeMethod<String>('getPlatformVersion');
    return version;
  }

  Future<String?> writeRfidPage() async {
    final writeRfidPage = await methodChannel.invokeMethod<String>('writeRfidPage');
    return writeRfidPage;
  }

  Future<List<dynamic>> getRFIDList() async {
    gRFIDList = await methodChannel.invokeMethod('getRFIDList');
    return gRFIDList.toSet().toList();
  }
}
