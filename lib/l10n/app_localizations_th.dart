// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class AppLocalizationsTh extends AppLocalizations {
  AppLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get appTitle => 'คลีนแอป';

  @override
  String get login => 'เข้าสู่ระบบ';

  @override
  String get home => 'หน้าหลัก';

  @override
  String get settings => 'การตั้งค่า';

  @override
  String detailFor(Object id) {
    return 'หน้ารายละเอียดสำหรับไอเท็ม #$id';
  }
}
