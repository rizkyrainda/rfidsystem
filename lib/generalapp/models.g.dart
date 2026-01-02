// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'models.dart';

// **************************************************************************
// RealmObjectGenerator
// **************************************************************************

class BasicAppSettings extends _BasicAppSettings
    with RealmEntity, RealmObjectBase, RealmObject {
  static var _defaultsSet = false;

  BasicAppSettings({
    bool isDarkMode = false,
    bool isBypassPairingInHomeMode = false,
    bool isBypassPairingInSODetailMode = false,
    String? currentLanguage,
    String serverURL = AppInfo.appDefaultApi,
    String printerMACAddr = AppInfo.appDefaultPrinterMacAddress,
  }) {
    if (!_defaultsSet) {
      _defaultsSet = RealmObjectBase.setDefaults<BasicAppSettings>({
        'isDarkMode': false,
        'isBypassPairingInHomeMode': false,
        'isBypassPairingInSODetailMode': false,
        'serverURL': AppInfo.appDefaultApi,
        'printerMACAddr': AppInfo.appDefaultPrinterMacAddress,
      });
    }
    RealmObjectBase.set(this, 'isDarkMode', isDarkMode);
    RealmObjectBase.set(
        this, 'isBypassPairingInHomeMode', isBypassPairingInHomeMode);
    RealmObjectBase.set(
        this, 'isBypassPairingInSODetailMode', isBypassPairingInSODetailMode);
    RealmObjectBase.set(this, 'currentLanguage', currentLanguage);
    RealmObjectBase.set(this, 'serverURL', serverURL);
    RealmObjectBase.set(this, 'printerMACAddr', printerMACAddr);
  }

  BasicAppSettings._();

  @override
  bool get isDarkMode => RealmObjectBase.get<bool>(this, 'isDarkMode') as bool;
  @override
  set isDarkMode(bool value) => RealmObjectBase.set(this, 'isDarkMode', value);

  @override
  bool get isBypassPairingInHomeMode =>
      RealmObjectBase.get<bool>(this, 'isBypassPairingInHomeMode') as bool;
  @override
  set isBypassPairingInHomeMode(bool value) =>
      RealmObjectBase.set(this, 'isBypassPairingInHomeMode', value);

  @override
  bool get isBypassPairingInSODetailMode =>
      RealmObjectBase.get<bool>(this, 'isBypassPairingInSODetailMode') as bool;
  @override
  set isBypassPairingInSODetailMode(bool value) =>
      RealmObjectBase.set(this, 'isBypassPairingInSODetailMode', value);

  @override
  String? get currentLanguage =>
      RealmObjectBase.get<String>(this, 'currentLanguage') as String?;
  @override
  set currentLanguage(String? value) =>
      RealmObjectBase.set(this, 'currentLanguage', value);

  @override
  String get serverURL =>
      RealmObjectBase.get<String>(this, 'serverURL') as String;
  @override
  set serverURL(String value) => RealmObjectBase.set(this, 'serverURL', value);

  @override
  String get printerMACAddr =>
      RealmObjectBase.get<String>(this, 'printerMACAddr') as String;
  @override
  set printerMACAddr(String value) =>
      RealmObjectBase.set(this, 'printerMACAddr', value);

  @override
  Stream<RealmObjectChanges<BasicAppSettings>> get changes =>
      RealmObjectBase.getChanges<BasicAppSettings>(this);

  @override
  BasicAppSettings freeze() =>
      RealmObjectBase.freezeObject<BasicAppSettings>(this);

  static SchemaObject get schema => _schema ??= _initSchema();
  static SchemaObject? _schema;
  static SchemaObject _initSchema() {
    RealmObjectBase.registerFactory(BasicAppSettings._);
    return const SchemaObject(
        ObjectType.realmObject, BasicAppSettings, 'BasicAppSettings', [
      SchemaProperty('isDarkMode', RealmPropertyType.bool),
      SchemaProperty('isBypassPairingInHomeMode', RealmPropertyType.bool),
      SchemaProperty('isBypassPairingInSODetailMode', RealmPropertyType.bool),
      SchemaProperty('currentLanguage', RealmPropertyType.string,
          optional: true),
      SchemaProperty('serverURL', RealmPropertyType.string),
      SchemaProperty('printerMACAddr', RealmPropertyType.string),
    ]);
  }
}

class AccountInfo extends _AccountInfo
    with RealmEntity, RealmObjectBase, RealmObject {
  AccountInfo({
    String? username,
    String? npk,
    String? token,
    String? refreshToken,
    String? apikey,
    Iterable<String> role = const [],
  }) {
    RealmObjectBase.set(this, 'username', username);
    RealmObjectBase.set(this, 'npk', npk);
    RealmObjectBase.set(this, 'token', token);
    RealmObjectBase.set(this, 'refreshToken', refreshToken);
    RealmObjectBase.set(this, 'apikey', apikey);
    RealmObjectBase.set<RealmList<String>>(
        this, 'role', RealmList<String>(role));
  }

  AccountInfo._();

  @override
  String? get username =>
      RealmObjectBase.get<String>(this, 'username') as String?;
  @override
  set username(String? value) => RealmObjectBase.set(this, 'username', value);

  @override
  String? get npk => RealmObjectBase.get<String>(this, 'npk') as String?;
  @override
  set npk(String? value) => RealmObjectBase.set(this, 'npk', value);

  @override
  RealmList<String> get role =>
      RealmObjectBase.get<String>(this, 'role') as RealmList<String>;
  @override
  set role(covariant RealmList<String> value) =>
      throw RealmUnsupportedSetError();

  @override
  String? get token => RealmObjectBase.get<String>(this, 'token') as String?;
  @override
  set token(String? value) => RealmObjectBase.set(this, 'token', value);

  @override
  String? get refreshToken =>
      RealmObjectBase.get<String>(this, 'refreshToken') as String?;
  @override
  set refreshToken(String? value) =>
      RealmObjectBase.set(this, 'refreshToken', value);

  @override
  String? get apikey => RealmObjectBase.get<String>(this, 'apikey') as String?;
  @override
  set apikey(String? value) => RealmObjectBase.set(this, 'apikey', value);

  @override
  Stream<RealmObjectChanges<AccountInfo>> get changes =>
      RealmObjectBase.getChanges<AccountInfo>(this);

  @override
  AccountInfo freeze() => RealmObjectBase.freezeObject<AccountInfo>(this);

  static SchemaObject get schema => _schema ??= _initSchema();
  static SchemaObject? _schema;
  static SchemaObject _initSchema() {
    RealmObjectBase.registerFactory(AccountInfo._);
    return const SchemaObject(
        ObjectType.realmObject, AccountInfo, 'AccountInfo', [
      SchemaProperty('username', RealmPropertyType.string, optional: true),
      SchemaProperty('npk', RealmPropertyType.string, optional: true),
      SchemaProperty('role', RealmPropertyType.string,
          collectionType: RealmCollectionType.list),
      SchemaProperty('token', RealmPropertyType.string, optional: true),
      SchemaProperty('refreshToken', RealmPropertyType.string, optional: true),
      SchemaProperty('apikey', RealmPropertyType.string, optional: true),
    ]);
  }
}

class AccountInfoLocation extends _AccountInfoLocation
    with RealmEntity, RealmObjectBase, RealmObject {
  AccountInfoLocation({
    String? location_no,
  }) {
    RealmObjectBase.set(this, 'location_no', location_no);
  }

  AccountInfoLocation._();

  @override
  String? get location_no =>
      RealmObjectBase.get<String>(this, 'location_no') as String?;
  @override
  set location_no(String? value) =>
      RealmObjectBase.set(this, 'location_no', value);

  @override
  Stream<RealmObjectChanges<AccountInfoLocation>> get changes =>
      RealmObjectBase.getChanges<AccountInfoLocation>(this);

  @override
  AccountInfoLocation freeze() =>
      RealmObjectBase.freezeObject<AccountInfoLocation>(this);

  static SchemaObject get schema => _schema ??= _initSchema();
  static SchemaObject? _schema;
  static SchemaObject _initSchema() {
    RealmObjectBase.registerFactory(AccountInfoLocation._);
    return const SchemaObject(
        ObjectType.realmObject, AccountInfoLocation, 'AccountInfoLocation', [
      SchemaProperty('location_no', RealmPropertyType.string, optional: true),
    ]);
  }
}

class BarcodeIds extends _BarcodeIds
    with RealmEntity, RealmObjectBase, RealmObject {
  BarcodeIds({
    String? barcode_id,
  }) {
    RealmObjectBase.set(this, 'barcode_id', barcode_id);
  }

  BarcodeIds._();

  @override
  String? get barcode_id =>
      RealmObjectBase.get<String>(this, 'barcode_id') as String?;
  @override
  set barcode_id(String? value) =>
      RealmObjectBase.set(this, 'barcode_id', value);

  @override
  Stream<RealmObjectChanges<BarcodeIds>> get changes =>
      RealmObjectBase.getChanges<BarcodeIds>(this);

  @override
  BarcodeIds freeze() => RealmObjectBase.freezeObject<BarcodeIds>(this);

  static SchemaObject get schema => _schema ??= _initSchema();
  static SchemaObject? _schema;
  static SchemaObject _initSchema() {
    RealmObjectBase.registerFactory(BarcodeIds._);
    return const SchemaObject(
        ObjectType.realmObject, BarcodeIds, 'BarcodeIds', [
      SchemaProperty('barcode_id', RealmPropertyType.string, optional: true),
    ]);
  }
}
