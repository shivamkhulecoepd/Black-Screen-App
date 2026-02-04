/// Abstract service interface for authentication functionality
abstract class AuthService {
  /// Check if biometric authentication is available on device
  Future<bool> isBiometricAvailable();

  /// Authenticate user with biometrics
  Future<bool> authenticateWithBiometrics();

  /// Setup biometric authentication
  Future<void> setupBiometricAuth();

  /// Check if biometric authentication is enabled in app
  bool get isBiometricEnabled;

  /// Enable or disable biometric authentication
  Future<void> setBiometricEnabled(bool enabled);

  /// Initialize the authentication service
  Future<void> initialize();

  /// Dispose resources
  Future<void> dispose();
}