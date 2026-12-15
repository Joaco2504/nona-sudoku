import 'package:package_info_plus/package_info_plus.dart';

abstract interface class AppVersionService {
  Future<String> getVersionName();
}

class PackageInfoVersionService implements AppVersionService {
  const PackageInfoVersionService();

  @override
  Future<String> getVersionName() async {
    final info = await PackageInfo.fromPlatform();
    return info.version;
  }
}
