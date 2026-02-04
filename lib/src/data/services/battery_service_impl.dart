import 'dart:async';
import 'package:battery_plus/battery_plus.dart';
import '../../domain/services/battery_service.dart';
import '../../data/models/battery_stats.dart';

/// Implementation of BatteryService for battery monitoring
class BatteryServiceImpl implements BatteryService {
  final Battery _battery = Battery();
  final StreamController<BatteryStats> _batteryStatsController = StreamController<BatteryStats>.broadcast();
  Timer? _updateTimer;

  @override
  Stream<BatteryStats> get batteryStateStream => _batteryStatsController.stream;

  @override
  Future<void> initialize() async {
    // Start periodic battery updates
    _updateTimer = Timer.periodic(const Duration(seconds: 5), (_) async {
      final stats = await getBatteryStats();
      _batteryStatsController.add(stats);
    });
  }

  @override
  Future<int> getCurrentBatteryLevel() async {
    return await _battery.batteryLevel;
  }

  @override
  Future<BatteryState> getBatteryState() async {
    return await _battery.batteryState;
  }

  @override
  Future<BatteryStats> getBatteryStats() async {
    final level = await getCurrentBatteryLevel();
    final state = await getBatteryState();
    final savings = calculateEstimatedSavings();
    
    return BatteryStats(
      currentLevel: level,
      state: state,
      estimatedSavings: savings,
      lastUpdated: DateTime.now(),
    );
  }

  @override
  double calculateEstimatedSavings() {
    // TODO: Implement actual savings calculation based on overlay usage
    // For now, return a placeholder value
    return 15.0; // 15% estimated savings
  }

  @override
  Future<void> dispose() async {
    _updateTimer?.cancel();
    await _batteryStatsController.close();
  }
}