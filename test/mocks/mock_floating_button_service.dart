import 'dart:async';
import 'package:flutter/material.dart';
import 'package:blackscreen/src/domain/services/floating_button_service.dart';
import 'package:blackscreen/src/data/models/button_config.dart';

/// Mock implementation of FloatingButtonService for testing
class MockFloatingButtonService implements FloatingButtonService {
  bool _isButtonVisible = false;
  Offset _buttonPosition = const Offset(50, 100);
  ButtonConfig _buttonConfig = ButtonConfig.defaultConfig();
  
  final StreamController<bool> _visibilityController = StreamController<bool>.broadcast();
  final StreamController<Offset> _positionController = StreamController<Offset>.broadcast();
  
  // Mock state for testing
  bool _shouldFailOperations = false;
  String? _mockError;

  @override
  bool get isButtonVisible => _isButtonVisible;

  @override
  Stream<bool> get buttonVisibilityStream => _visibilityController.stream;

  @override
  Stream<Offset> get buttonPositionStream => _positionController.stream;

  /// Set whether operations should fail (for testing error scenarios)
  void setShouldFailOperations(bool shouldFail, [String? error]) {
    _shouldFailOperations = shouldFail;
    _mockError = error;
  }

  @override
  Future<void> initialize() async {
    if (_shouldFailOperations) {
      throw Exception(_mockError ?? 'Mock initialization failed');
    }
    // Mock initialization - no actual dependencies
  }

  @override
  Future<void> showFloatingButton() async {
    if (_shouldFailOperations) {
      throw Exception(_mockError ?? 'Mock show operation failed');
    }
    
    if (!_isButtonVisible) {
      _isButtonVisible = true;
      _visibilityController.add(_isButtonVisible);
    }
  }

  @override
  Future<void> hideFloatingButton() async {
    if (_shouldFailOperations) {
      throw Exception(_mockError ?? 'Mock hide operation failed');
    }
    
    if (_isButtonVisible) {
      _isButtonVisible = false;
      _visibilityController.add(_isButtonVisible);
    }
  }

  @override
  Future<void> updateButtonPosition(Offset position) async {
    if (_shouldFailOperations) {
      throw Exception(_mockError ?? 'Mock position update failed');
    }
    
    _buttonPosition = position;
    _positionController.add(_buttonPosition);
  }

  @override
  Future<void> updateButtonAppearance(ButtonConfig config) async {
    if (_shouldFailOperations) {
      throw Exception(_mockError ?? 'Mock appearance update failed');
    }
    
    _buttonConfig = config;
  }

  @override
  Future<void> dispose() async {
    await _visibilityController.close();
    await _positionController.close();
  }

  // Test helper methods
  Offset get currentPosition => _buttonPosition;
  ButtonConfig get currentConfig => _buttonConfig;
}