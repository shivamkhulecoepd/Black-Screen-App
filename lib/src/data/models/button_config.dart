import 'package:flutter/material.dart';

/// Configuration model for floating button appearance and behavior
class ButtonConfig {
  final double size;
  final Color color;
  final double opacity;
  final Offset position;

  const ButtonConfig({
    this.size = 56.0,
    this.color = Colors.blue,
    this.opacity = 0.8,
    this.position = const Offset(0.9, 0.5),
  });

  /// Create a default button configuration
  static ButtonConfig defaultConfig() {
    return const ButtonConfig();
  }

  ButtonConfig copyWith({
    double? size,
    Color? color,
    double? opacity,
    Offset? position,
  }) {
    return ButtonConfig(
      size: size ?? this.size,
      color: color ?? this.color,
      opacity: opacity ?? this.opacity,
      position: position ?? this.position,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'size': size,
      'color': color.toARGB32(),
      'opacity': opacity,
      'position': {'dx': position.dx, 'dy': position.dy},
    };
  }

  factory ButtonConfig.fromJson(Map<String, dynamic> json) {
    return ButtonConfig(
      size: json['size']?.toDouble() ?? 56.0,
      color: Color(json['color'] ?? Colors.blue.toARGB32()),
      opacity: json['opacity']?.toDouble() ?? 0.8,
      position: json['position'] != null
          ? Offset(json['position']['dx']?.toDouble() ?? 0.9,
                   json['position']['dy']?.toDouble() ?? 0.5)
          : const Offset(0.9, 0.5),
    );
  }
}