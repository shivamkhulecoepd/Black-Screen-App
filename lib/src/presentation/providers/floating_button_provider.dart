import 'package:flutter/material.dart';
import '../../domain/services/floating_button_service.dart';
import '../../data/models/button_config.dart';

/// Provider for managing floating button state and operations
class FloatingButtonProvider extends ChangeNotifier {
  final FloatingButtonService _floatingButtonService;
  
  bool _isLoading = false;
  String? _error;
  Offset _buttonPosition = const Offset(50, 100);
  ButtonConfig _buttonConfig = ButtonConfig.defaultConfig();

  FloatingButtonProvider(this._floatingButtonService);

  // Getters
  bool get isButtonVisible => _floatingButtonService.isButtonVisible;
  bool get isLoading => _isLoading;
  String? get error => _error;
  Offset get buttonPosition => _buttonPosition;
  ButtonConfig get buttonConfig => _buttonConfig;

  /// Initialize the floating button service
  Future<void> initialize() async {
    _setLoading(true);
    _clearError();
    
    try {
      await _floatingButtonService.initialize();
      
      // Listen to button visibility changes
      _floatingButtonService.buttonVisibilityStream.listen((isVisible) {
        notifyListeners();
      });
      
      // Listen to button position changes
      _floatingButtonService.buttonPositionStream.listen((position) {
        _buttonPosition = position;
        notifyListeners();
      });
      
    } catch (e) {
      _setError('Failed to initialize floating button: $e');
    } finally {
      _setLoading(false);
    }
  }

  /// Show the floating button
  Future<void> showFloatingButton() async {
    if (isButtonVisible) return;
    
    _setLoading(true);
    _clearError();
    
    try {
      await _floatingButtonService.showFloatingButton();
    } catch (e) {
      _setError('Failed to show floating button: $e');
    } finally {
      _setLoading(false);
    }
  }

  /// Hide the floating button
  Future<void> hideFloatingButton() async {
    if (!isButtonVisible) return;
    
    _setLoading(true);
    _clearError();
    
    try {
      await _floatingButtonService.hideFloatingButton();
    } catch (e) {
      _setError('Failed to hide floating button: $e');
    } finally {
      _setLoading(false);
    }
  }

  /// Toggle floating button visibility
  Future<void> toggleFloatingButton() async {
    if (isButtonVisible) {
      await hideFloatingButton();
    } else {
      await showFloatingButton();
    }
  }

  /// Update button position
  Future<void> updateButtonPosition(Offset position) async {
    _setLoading(true);
    _clearError();
    
    try {
      await _floatingButtonService.updateButtonPosition(position);
      _buttonPosition = position;
    } catch (e) {
      _setError('Failed to update button position: $e');
    } finally {
      _setLoading(false);
    }
  }

  /// Update button appearance
  Future<void> updateButtonAppearance(ButtonConfig config) async {
    _setLoading(true);
    _clearError();
    
    try {
      await _floatingButtonService.updateButtonAppearance(config);
      _buttonConfig = config;
    } catch (e) {
      _setError('Failed to update button appearance: $e');
    } finally {
      _setLoading(false);
    }
  }

  /// Dispose resources
  @override
  void dispose() {
    _floatingButtonService.dispose();
    super.dispose();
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
}