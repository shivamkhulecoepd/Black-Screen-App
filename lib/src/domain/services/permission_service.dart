import 'package:permission_handler/permission_handler.dart';

/// Abstract service interface for permission management
abstract class PermissionService {
  /// Request system alert window permission
  Future<bool> requestSystemAlertWindowPermission();

  /// Request battery stats permission
  Future<bool> requestBatteryStatsPermission();

  /// Request biometric permissions
  Future<bool> requestBiometricPermissions();

  /// Check if system alert window permission is granted
  Future<bool> hasSystemAlertWindowPermission();

  /// Check if battery stats permission is granted
  Future<bool> hasBatteryStatsPermission();

  /// Check if biometric permissions are granted
  Future<bool> hasBiometricPermissions();

  /// Show permission explanation dialog
  Future<void> showPermissionExplanation(Permission permission, String explanation);

  /// Handle permission denial gracefully
  Future<void> handlePermissionDenial(Permission permission);

  /// Initialize the permission service
  Future<void> initialize();

  /// Dispose resources
  Future<void> dispose();
}