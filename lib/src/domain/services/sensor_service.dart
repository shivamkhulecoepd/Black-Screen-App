/// Abstract service interface for sensor functionality
abstract class SensorService {
  /// Stream of proximity sensor values (0.0 = covered, > 0.0 = uncovered)
  Stream<double> get proximityStream;

  /// Stream of pocket mode state changes
  Stream<bool> get pocketModeStream;

  /// Start proximity sensor monitoring
  Future<void> startProximityMonitoring();

  /// Stop proximity sensor monitoring
  Future<void> stopProximityMonitoring();

  /// Check if proximity sensor is available
  Future<bool> isProximitySensorAvailable();

  /// Check if pocket mode is currently active
  bool get isPocketModeActive;

  /// Initialize the sensor service
  Future<void> initialize();

  /// Dispose resources
  Future<void> dispose();
}