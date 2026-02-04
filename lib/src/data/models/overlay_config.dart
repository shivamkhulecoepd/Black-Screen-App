import 'package:flutter/material.dart';

/// Configuration model for overlay settings
class OverlayConfig {
  final bool isEnabled;
  final Color overlayColor;
  final bool showAlwaysOnElements;
  final AlwaysOnConfig alwaysOnConfig;

  const OverlayConfig({
    this.isEnabled = false,
    this.overlayColor = Colors.black,
    this.showAlwaysOnElements = false,
    required this.alwaysOnConfig,
  });

  OverlayConfig copyWith({
    bool? isEnabled,
    Color? overlayColor,
    bool? showAlwaysOnElements,
    AlwaysOnConfig? alwaysOnConfig,
  }) {
    return OverlayConfig(
      isEnabled: isEnabled ?? this.isEnabled,
      overlayColor: overlayColor ?? this.overlayColor,
      showAlwaysOnElements: showAlwaysOnElements ?? this.showAlwaysOnElements,
      alwaysOnConfig: alwaysOnConfig ?? this.alwaysOnConfig,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'isEnabled': isEnabled,
      'overlayColor': overlayColor.toARGB32(),
      'showAlwaysOnElements': showAlwaysOnElements,
      'alwaysOnConfig': alwaysOnConfig.toJson(),
    };
  }

  factory OverlayConfig.fromJson(Map<String, dynamic> json) {
    return OverlayConfig(
      isEnabled: json['isEnabled'] ?? false,
      overlayColor: Color(json['overlayColor'] ?? Colors.black.toARGB32()),
      showAlwaysOnElements: json['showAlwaysOnElements'] ?? false,
      alwaysOnConfig: AlwaysOnConfig.fromJson(json['alwaysOnConfig'] ?? {}),
    );
  }
}

/// Configuration for always-on display elements
class AlwaysOnConfig {
  final bool showClock;
  final bool showBattery;
  final Color textColor;
  final double brightness;
  final Offset clockPosition;
  final Offset batteryPosition;

  const AlwaysOnConfig({
    this.showClock = true,
    this.showBattery = true,
    this.textColor = Colors.white24,
    this.brightness = 0.1,
    this.clockPosition = const Offset(0.5, 0.3),
    this.batteryPosition = const Offset(0.5, 0.7),
  });

  AlwaysOnConfig copyWith({
    bool? showClock,
    bool? showBattery,
    Color? textColor,
    double? brightness,
    Offset? clockPosition,
    Offset? batteryPosition,
  }) {
    return AlwaysOnConfig(
      showClock: showClock ?? this.showClock,
      showBattery: showBattery ?? this.showBattery,
      textColor: textColor ?? this.textColor,
      brightness: brightness ?? this.brightness,
      clockPosition: clockPosition ?? this.clockPosition,
      batteryPosition: batteryPosition ?? this.batteryPosition,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'showClock': showClock,
      'showBattery': showBattery,
      'textColor': textColor.toARGB32(),
      'brightness': brightness,
      'clockPosition': {'dx': clockPosition.dx, 'dy': clockPosition.dy},
      'batteryPosition': {'dx': batteryPosition.dx, 'dy': batteryPosition.dy},
    };
  }

  factory AlwaysOnConfig.fromJson(Map<String, dynamic> json) {
    return AlwaysOnConfig(
      showClock: json['showClock'] ?? true,
      showBattery: json['showBattery'] ?? true,
      textColor: Color(json['textColor'] ?? Colors.white24.toARGB32()),
      brightness: json['brightness']?.toDouble() ?? 0.1,
      clockPosition: json['clockPosition'] != null
          ? Offset(json['clockPosition']['dx']?.toDouble() ?? 0.5,
                   json['clockPosition']['dy']?.toDouble() ?? 0.3)
          : const Offset(0.5, 0.3),
      batteryPosition: json['batteryPosition'] != null
          ? Offset(json['batteryPosition']['dx']?.toDouble() ?? 0.5,
                   json['batteryPosition']['dy']?.toDouble() ?? 0.7)
          : const Offset(0.5, 0.7),
    );
  }
}