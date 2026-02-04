import 'package:flutter/material.dart';

/// Application configuration constants
class AppConfig {
  // Permission constants
  static const String overlayPermission = 'android.permission.SYSTEM_ALERT_WINDOW';
  static const String batteryPermission = 'android.permission.BATTERY_STATS';
  
  // Color constants
  static const Color amoledBlack = Color(0xFF000000);
  static const Color defaultButtonColor = Colors.blue;
  static const Color alwaysOnTextColor = Colors.white24;
  
  // Timing constants
  static const Duration overlayToggleTimeout = Duration(milliseconds: 500);
  static const Duration batteryUpdateInterval = Duration(seconds: 5);
  static const Duration proximityDebounceDelay = Duration(milliseconds: 1000);
  
  // Size constants
  static const double defaultButtonSize = 56.0;
  static const double defaultButtonOpacity = 0.8;
  static const double alwaysOnBrightness = 0.1;
  
  // Position constants
  static const Offset defaultButtonPosition = Offset(0.9, 0.5);
  static const Offset defaultClockPosition = Offset(0.5, 0.3);
  static const Offset defaultBatteryPosition = Offset(0.5, 0.7);
  
  // SharedPreferences keys
  static const String keyOverlayConfig = 'overlay_config';
  static const String keyButtonConfig = 'button_config';
  static const String keyAlwaysOnConfig = 'always_on_config';
  static const String keyBiometricEnabled = 'biometric_enabled';
  static const String keyPocketModeEnabled = 'pocket_mode_enabled';
  static const String keyFirstLaunch = 'first_launch';
  
  // App metadata
  static const String appName = 'Black Screen Overlay';
  static const String appVersion = '1.0.0';
  static const String appDescription = 'Battery-saving black screen overlay for AMOLED devices';
}