import 'package:battery_plus/battery_plus.dart';

/// Model for battery statistics and monitoring data
class BatteryStats {
  final int currentLevel;
  final BatteryState state;
  final double estimatedSavings;
  final DateTime lastUpdated;

  const BatteryStats({
    required this.currentLevel,
    required this.state,
    this.estimatedSavings = 0.0,
    required this.lastUpdated,
  });

  BatteryStats copyWith({
    int? currentLevel,
    BatteryState? state,
    double? estimatedSavings,
    DateTime? lastUpdated,
  }) {
    return BatteryStats(
      currentLevel: currentLevel ?? this.currentLevel,
      state: state ?? this.state,
      estimatedSavings: estimatedSavings ?? this.estimatedSavings,
      lastUpdated: lastUpdated ?? this.lastUpdated,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'currentLevel': currentLevel,
      'state': state.toString(),
      'estimatedSavings': estimatedSavings,
      'lastUpdated': lastUpdated.toIso8601String(),
    };
  }

  factory BatteryStats.fromJson(Map<String, dynamic> json) {
    return BatteryStats(
      currentLevel: json['currentLevel'] ?? 0,
      state: _batteryStateFromString(json['state'] ?? 'unknown'),
      estimatedSavings: json['estimatedSavings']?.toDouble() ?? 0.0,
      lastUpdated: DateTime.tryParse(json['lastUpdated'] ?? '') ?? DateTime.now(),
    );
  }

  static BatteryState _batteryStateFromString(String state) {
    switch (state) {
      case 'BatteryState.charging':
        return BatteryState.charging;
      case 'BatteryState.discharging':
        return BatteryState.discharging;
      case 'BatteryState.full':
        return BatteryState.full;
      case 'BatteryState.connectedNotCharging':
        return BatteryState.connectedNotCharging;
      default:
        return BatteryState.unknown;
    }
  }

  String get stateDisplayName {
    switch (state) {
      case BatteryState.charging:
        return 'Charging';
      case BatteryState.discharging:
        return 'Discharging';
      case BatteryState.full:
        return 'Full';
      case BatteryState.connectedNotCharging:
        return 'Connected';
      default:
        return 'Unknown';
    }
  }

  bool get isCharging => state == BatteryState.charging;
  bool get isFull => state == BatteryState.full;
}