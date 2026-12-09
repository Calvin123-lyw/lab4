import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class ThemePrefs {
  static const _storage = FlutterSecureStorage();
  static const _key = 'app_theme_mode';

  /// 启动时读取主题模式，默认返回 true (Dark Mode)
  static Future<bool> loadThemeMode() async {
    final val = await _storage.read(key: _key);
    if (val == 'light') return false;
    return true;
  }

  /// 保存用户的明暗主题偏好 ('dark' 或 'light')
  static Future<void> saveThemeMode(bool isDarkMode) async {
    await _storage.write(
      key: _key,
      value: isDarkMode ? 'dark' : 'light',
    );
  }
}