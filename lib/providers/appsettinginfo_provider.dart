import 'package:flutter/material.dart';

class AppsettinginfoProvider with ChangeNotifier {
  String? _serverURL;
  String? _printerMACAddr;
  String? get serverURL => _serverURL;
  String? get printerMACAddr => _printerMACAddr;
  set printerMACAddr(String? val) {
    _printerMACAddr = val;
    notifyListeners();
  }

  set serverURL(String? val) {
    _serverURL = val;
    notifyListeners();
  }

  void setPrinter(String Printer) {
    _printerMACAddr = Printer;
    notifyListeners();
  }

  void setServerURL(String serverURL) {
    _serverURL = serverURL;
    notifyListeners();
  }

  void clearServerURL() {
    _serverURL = null;
    notifyListeners();
  }

  void clearPrinterMACAddr() {
    _printerMACAddr = null;
    notifyListeners();
  }
}
