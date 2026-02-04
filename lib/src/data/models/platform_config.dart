import 'dart:io';

/// Configuration model for platform-specific capabilities
class PlatformConfig {
  final bool supportsSystemOverlay;
  final bool supportsBiometrics;
  final bool supportsProximitySensor;
  final bool supportsQuickSettings;

  const PlatformConfig({
    required this.supportsSystemOverlay,
    required this.supportsBiometrics,
    required this.supportsProximitySensor,
    required this.supportsQuickSettings,
  });

  /// Create platform configuration based on current platform
  factory PlatformConfig.forCurrentPlatform() {
    if (Platform.isAndroid) {
      return const PlatformConfig(
        supportsSystemOverlay: true,
        supportsBiometrics: true,
        supportsProximitySensor: true,
        supportsQuickSettings: true,
      );
    } else if (Platform.isIOS) {
      return const PlatformConfig(
        supportsSystemOverlay: false, // iOS limitations
        supportsBiometrics: true,
        supportsProximitySensor: true,
        supportsQuickSettings: false, // iOS doesn't support custom quick settings
      );
    } else {
      // Desktop or other platforms
      return const PlatformConfig(
        supportsSystemOverlay: false,
        supportsBiometrics: false,
        supportsProximitySensor: false,
        supportsQuickSettings: false,
      );
    }
  }

  bool get isAndroid => Platform.isAndroid;
  bool get isIOS => Platform.isIOS;
  bool get isDesktop => Platform.isWindows || Platform.isMacOS || Platform.isLinux;

  Map<String, dynamic> toJson() {
    return {
      'supportsSystemOverlay': supportsSystemOverlay,
      'supportsBiometrics': supportsBiometrics,
      'supportsProximitySensor': supportsProximitySensor,
      'supportsQuickSettings': supportsQuickSettings,
    };
  }

  factory PlatformConfig.fromJson(Map<String, dynamic> json) {
    return PlatformConfig(
      supportsSystemOverlay: json['supportsSystemOverlay'] ?? false,
      supportsBiometrics: json['supportsBiometrics'] ?? false,
      supportsProximitySensor: json['supportsProximitySensor'] ?? false,
      supportsQuickSettings: json['supportsQuickSettings'] ?? false,
    );
  }
}