import '../../domain/services/auth_service.dart';

/// Implementation of AuthService for biometric authentication
class AuthServiceImpl implements AuthService {
  bool _isBiometricEnabled = false;

  @override
  bool get isBiometricEnabled => _isBiometricEnabled;

  @override
  Future<void> initialize() async {
    // TODO: Initialize local_auth
    // This will be implemented in the authentication task
  }

  @override
  Future<bool> isBiometricAvailable() async {
    // TODO: Implement actual biometric availability check using local_auth
    // For now, return true to simulate availability
    return true;
  }

  @override
  Future<bool> authenticateWithBiometrics() async {
    // TODO: Implement actual biometric authentication using local_auth
    // For now, return true to simulate successful authentication
    return true;
  }

  @override
  Future<void> setupBiometricAuth() async {
    // TODO: Implement biometric setup using local_auth
    // For now, just mark as enabled
  }

  @override
  Future<void> setBiometricEnabled(bool enabled) async {
    _isBiometricEnabled = enabled;
  }

  @override
  Future<void> dispose() async {
    // TODO: Cleanup resources
  }
}