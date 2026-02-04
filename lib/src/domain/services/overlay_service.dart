/// Abstract service interface for overlay functionality
abstract class OverlayService {
  /// Show the black screen overlay
  Future<bool> showOverlay();

  /// Hide the black screen overlay
  Future<bool> hideOverlay();

  /// Check if overlay is currently active
  bool get isOverlayActive;

  /// Stream of overlay state changes
  Stream<bool> get overlayStateStream;

  /// Initialize the overlay service
  Future<void> initialize();

  /// Dispose resources
  Future<void> dispose();
}