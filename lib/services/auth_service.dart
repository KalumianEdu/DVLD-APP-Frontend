import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class AuthService {
  static final _storage = FlutterSecureStorage();

  static Future<void> saveToken(String token) async {
    await _storage.write(key: 'jwt', value: token);
  }

  static Future<void> saveClientID(int clientID) async {
    await _storage.write(key: 'clientID', value: clientID.toString());
  }

  static Future<String?> getClientID() async {
    return await _storage.read(key: 'clientID');
  }

  // get token from storage (Mobile Secure Storage)
  static Future<String?> getToken() async {
    return await _storage.read(key: 'jwt');
  }

  // Check if user is logged in by verifying if token exists
  static Future<bool> isLoggedIn() async {
    return await getToken() != null;
  }

  static Future<void> logout() async {
    await _storage.delete(key: 'jwt');
    await _storage.delete(key: 'clientID');
  }
}
