import 'package:package_info_plus/package_info_plus.dart';

class VersionService {
  VersionService._();

  static PackageInfo? _info;

  static Future<void> init() async {
    _info = await PackageInfo.fromPlatform();
  }

  static String get version => _info?.version ?? '';
  static String get build => _info?.buildNumber ?? '';
  static String get full => build.isEmpty ? version : '$version+$build';
}
