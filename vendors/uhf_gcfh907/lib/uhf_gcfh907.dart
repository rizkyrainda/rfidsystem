import 'uhf_gcfh907_platform_interface.dart';

class UhfGcfh907 {
  Future<String?> getPlatformVersion() {
    return UhfGcfh907Platform.instance.getPlatformVersion();
  }

  Future<String?> writeRfidPage() {
    return UhfGcfh907Platform.instance.writeRfidPage();
  }

  Future<dynamic> getRFIDList() {
    return UhfGcfh907Platform.instance.getRFIDList();
  }
}
