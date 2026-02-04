import 'package:battery_plus/battery_plus.dart';
import '../../data/models/battery_stats.dart';

/// Abstract service interface for battery monitoring functionality
abstract class BatteryService {
  /// Stream of battery state changes
  Stream<BatteryStats> get batteryStateStream;

  /// Get current battery level (0-100)
  Future<int> getCurrentBatteryLevel();

  /// Get current battery state
  Future<BatteryState> getBatteryState();

  /// Calculate estimated battery savings from using overlay
  double calculateEstimatedSavings();

  /// Get comprehensive battery statistics
  Future<BatteryStats> getBatteryStats();

  /// Initialize the battery service
  Future<void> initialize();

  /// Dispose resources
  Future<void> dispose();
}