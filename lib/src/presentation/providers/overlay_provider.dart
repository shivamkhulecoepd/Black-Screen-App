import 'package:flutter/foundation.dart';
import '../../data/models/overlay_config.dart';
import '../../domain/services/overlay_service.dart';

/// Provider for managing overlay state and operations
class OverlayProvider extends ChangeNotifier {
  final OverlayService _overlayService;
  
  OverlayConfig _config = const OverlayConfig(
    alwaysOnConfig: AlwaysOnConfig(),
  );
  bool _isLoading = false;
  String? _error;

  OverlayProvider(this._overlayService);

  // Getters
  OverlayConfig get config => _config;
  bool get isOverlayActive => _overlayService.isOverlayActive;
  bool get isLoading => _isLoading;
  String? get error => _error;
  Stream<bool> get overlayStateStream => _overlayService.overlayStateStream;

  /// Initialize the provider
  Future<void> initialize() async {
    try {
      _setLoading(true);
      await _overlayService.initialize();
      _clearError();
    } catch (e) {
      _setError('Failed to initialize overlay service: $e');
    } finally {
      _setLoading(false);
    }
  }

  /// Toggle overlay on/off
  Future<void> toggleOverlay() async {
    try {
      _setLoading(true);
      _clearError();
      
      bool success;
      if (isOverlayActive) {
        success = await _overlayService.hideOverlay();
      } else {
        success = await _overlayService.showOverlay();
      }
      
      if (!success) {
        _setError('Failed to toggle overlay');
      }
    } catch (e) {
      _setError('Error toggling overlay: $e');
    } finally {
      _setLoading(false);
    }
  }

  /// Show overlay
  Future<void> showOverlay() async {
    try {
      _setLoading(true);
      _clearError();
      
      final success = await _overlayService.showOverlay();
      if (!success) {
        _setError('Failed to show overlay');
      }
    } catch (e) {
      _setError('Error showing overlay: $e');
    } finally {
      _setLoading(false);
    }
  }

  /// Hide overlay
  Future<void> hideOverlay() async {
    try {
      _setLoading(true);
      _clearError();
      
      final success = await _overlayService.hideOverlay();
      if (!success) {
        _setError('Failed to hide overlay');
      }
    } catch (e) {
      _setError('Error hiding overlay: $e');
    } finally {
      _setLoading(false);
    }
  }

  /// Update overlay configuration
  void updateConfig(OverlayConfig newConfig) {
    _config = newConfig;
    notifyListeners();
  }

  /// Enable/disable always-on display
  void setAlwaysOnDisplay(bool enabled) {
    _config = _config.copyWith(showAlwaysOnElements: enabled);
    notifyListeners();
  }

  /// Update always-on configuration
  void updateAlwaysOnConfig(AlwaysOnConfig alwaysOnConfig) {
    _config = _config.copyWith(alwaysOnConfig: alwaysOnConfig);
    notifyListeners();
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
    _overlayService.dispose();
    super.dispose();
  }
}