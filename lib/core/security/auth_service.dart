import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:local_auth/local_auth.dart';
import 'package:crypto/crypto.dart';
import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';

abstract class AuthService {
  Future<bool> isLockEnabled();
  Future<bool> verifyPin(String pin);
  Future<void> setPin(String pin);
  Future<void> clearPin();
  Future<bool> isBiometricAvailable();
  Future<bool> authenticateWithBiometric();
}

class AuthServiceImpl implements AuthService {
  final _storage = const FlutterSecureStorage();
  final _localAuth = LocalAuthentication();

  static const _pinKey = 'user_pin_hash';
  static const _lockEnabledKey = 'pin_lock_enabled';

  @override
  Future<bool> isLockEnabled() async {
    final enabled = await _storage.read(key: _lockEnabledKey);
    return enabled == 'true';
  }

  @override
  Future<bool> verifyPin(String pin) async {
    final storedHash = await _storage.read(key: _pinKey);
    if (storedHash == null) return false;
    
    final hash = sha256.convert(utf8.encode(pin)).toString();
    return hash == storedHash;
  }

  @override
  Future<void> setPin(String pin) async {
    final hash = sha256.convert(utf8.encode(pin)).toString();
    await _storage.write(key: _pinKey, value: hash);
    await _storage.write(key: _lockEnabledKey, value: 'true');
  }

  @override
  Future<void> clearPin() async {
    await _storage.delete(key: _pinKey);
    await _storage.write(key: _lockEnabledKey, value: 'false');
  }

  @override
  Future<bool> isBiometricAvailable() async {
    return await _localAuth.canCheckBiometrics || await _localAuth.isDeviceSupported();
  }

  @override
  Future<bool> authenticateWithBiometric() async {
    try {
      return await _localAuth.authenticate(
        localizedReason: 'Please authenticate to access AccountPro',
        persistAcrossBackgrounding: true,
        biometricOnly: true,
      );
    } catch (e) {
      return false;
    }
  }
}

final authServiceProvider = Provider<AuthService>((ref) {
  return AuthServiceImpl();
});
