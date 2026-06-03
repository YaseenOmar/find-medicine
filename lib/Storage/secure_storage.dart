import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorageController {
  SecureStorageController._();
  static final SecureStorageController instance = SecureStorageController._();

  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  static const String _tokenKey = 'auth_token';
  static const String _emailKey = 'remember_email';

  // 🔐 TOKEN
  Future<void> saveToken(String token) async {
    await _storage.write(key: _tokenKey, value: 'Bearer $token');
  }

  Future<String?> getToken() async {
    return _storage.read(key: _tokenKey);
  }

  Future<void> deleteToken() async {
    await _storage.delete(key: _tokenKey);
  }

  // 📧 REMEMBER ME EMAIL (NO PASSWORD)
  Future<void> saveEmail(String email) async {
    await _storage.write(key: _emailKey, value: email);
  }

  Future<String?> getEmail() async {
    return _storage.read(key: _emailKey);
  }

  Future<void> deleteEmail() async {
    await _storage.delete(key: _emailKey);
  }

  Future<void> clearAll() async {
    await _storage.deleteAll();
  }
}
