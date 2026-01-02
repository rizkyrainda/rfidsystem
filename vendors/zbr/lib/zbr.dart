import 'zbr_platform_interface.dart';

class Zbr {
  Future<String?> getPlatformVersion() {
    return ZbrPlatform.instance.getPlatformVersion();
  }

  Future<String?> getStarted(String macAddrBlue, String imgPath) {
    return ZbrPlatform.instance.getStarted(macAddrBlue, imgPath);
  }
}
