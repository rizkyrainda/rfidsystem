import 'package:flutter/material.dart';

class AccountinfoProvider with ChangeNotifier {
  String? _username;
  String? _npk;
  String? _token;
  String? _refreshToken;
  String? _apiKey;
  List<String> _role = [];
  List<String> _location_no = [];

  String? get username => _username;
  String? get npk => _npk;
  String? get token => _token;
  String? get refreshToken => _refreshToken;
  String? get apiKey => _apiKey;
  List<String> get role => _role;
  List<String> get location_no => _location_no;

  set username(String? val) {
    _username = val;
    notifyListeners();
  }

  void setUsername(String username) {
    _username = username;
    notifyListeners();
  }

  set npk(String? val) {
    _npk = val;
    notifyListeners();
  }

  void setNpk(String npk) {
    _npk = npk;
    notifyListeners();
  }

  set token(String? val) {
    _token = val;
    notifyListeners();
  }

  void setToken(String token) {
    _token = token;
    notifyListeners();
  }

  set refreshToken(String? val) {
    _refreshToken = val;
    notifyListeners();
  }

  void setRefreshToken(String refreshToken) {
    _refreshToken = refreshToken;
    notifyListeners();
  }

  set apiKey(String? val) {
    _apiKey = val;
    notifyListeners();
  }

  void setApiKey(String apiKey) {
    _apiKey = apiKey;
    notifyListeners();
  }

  set role(List<String> val) {
    _role = val;
    notifyListeners();
  }

  void setRole(List<dynamic> role) {
    _role = role.cast<String>() as List<String>;
    notifyListeners();
  }

  set location_no(List<String> val) {
    _location_no = val;
    notifyListeners();
  }

  void setLocationNo(List<String> location_no) {
    _location_no = location_no;
    notifyListeners();
  }

  void clearUsername() {
    _username = null;
    notifyListeners();
  }

  void clearNpk() {
    _npk = null;
    notifyListeners();
  }

  void clearToken() {
    _token = null;
    notifyListeners();
  }

  void clearRefreshToken() {
    _refreshToken = null;
    notifyListeners();
  }

  void clearApiKey() {
    _apiKey = null;
    notifyListeners();
  }

  void clearRole() {
    _role = [];
    notifyListeners();
  }

  void clearLocationNo() {
    _location_no = [];
    notifyListeners();
  }
}
