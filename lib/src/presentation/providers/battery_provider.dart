import 'package:flutter/foundation.dart';
import 'dart:async';
import '../../data/models/battery_stats.dart';
import '../../domain/services/battery_service.dart';

/// Provider for managing battery monitoring and statistics
class BatteryProvider extends ChangeNotifier {
  final BatteryService _batteryService;
  
  BatteryStats? _batteryStats;
  bool _isLoading = false;
  String? _error;
  StreamSubscription<BatteryStats>? _batterySubscription;

  BatteryProvider(this._batteryService);

  // Getters
  BatteryStats? get batteryStats => _batteryStats;
  bool get isLoading => _isLoading;
  String? get error => _error;
  
  int get currentLevel => _batteryStats?.currentLevel ?? 0;
  String get stateDisplayName => _batteryStats?.stateDisplayName ?? 'Unknown';
  bool get isCharging => _batteryStats?.isCharging ?? false;
  double get estimatedSavings => _batteryStats?.estimatedSavings ?? 0.0;

  /// Initialize the provider
  Future<void> initialize() async {
    try {
      _setLoading(true);
      await _batteryService.initialize();
      await _loadInitialBatteryStats();
      _startBatteryMonitoring();
      _clearError();
    } catch (e) {
      _setError('Failed to initialize battery service: $e');
    } finally {
      _setLoading(false);
    }
  }

  /// Load initial battery statistics
  Future<void> _loadInitialBatteryStats() async {
    try {
      _batteryStats = await _batteryService.getBatteryStats();
      notifyListeners();
    } catch (e) {
      _setError('Failed to load battery stats: $e');
    }
  }

  /// Start monitoring battery changes
  void _startBatteryMonitoring() {
    _batterySubscription = _batteryService.batteryStateStream.listen(
      (stats) {
        _batteryStats = stats;
        notifyListeners();
      },
      onError: (error) {
        _setError('Battery monitoring error: $error');
      },
    );
  }

  /// Refresh battery statistics
  Future<void> refreshBatteryStats() async {
    try {
      _setLoading(true);
      _clearError();
      _batteryStats = await _batteryService.getBatteryStats();
      notifyListeners();
    } catch (e) {
      _setError('Failed to refresh battery stats: $e');
    } finally {
      _setLoading(false);
    }
  }

  /// Calculate and update estimated savings
  void updateEstimatedSavings() {
    if (_batteryStats != null) {
      final savings = _batteryService.calculateEstimatedSavings();
      _batteryStats = _batteryStats!.copyWith(estimatedSavings: savings);
      notifyListeners();
    }
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void _setError(String error) {
    _error = error;
    notifyListeners();
  }

  void _clearError() {
    _error = null;
    notifyListeners();
  }

  @override
  void dispose() {
    _batterySubscription?.cancel();
    _batteryService.dispose();
    super.dispose();
  }
}