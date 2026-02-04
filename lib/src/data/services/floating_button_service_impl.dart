import 'dart:async';
import 'dart:developer';
import 'dart:isolate';
import 'package:flutter/material.dart';
import 'package:system_alert_window/system_alert_window.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../domain/services/floating_button_service.dart';
import '../../data/models/button_config.dart';
import '../../utils/isolate_manager.dart';

/// Implementation of FloatingButtonService using system_alert_window for system-wide overlay
class FloatingButtonServiceImpl implements FloatingButtonService {
  bool _isButtonVisible = false;
  Offset _buttonPosition = const Offset(50, 100);
  ButtonConfig _buttonConfig = ButtonConfig.defaultConfig();
  
  final StreamController<bool> _visibilityController = StreamController<bool>.broadcast();
  final StreamController<Offset> _positionController = StreamController<Offset>.broadcast();
  
  // Callback for button tap events
  VoidCallback? _onButtonTap;
  ReceivePort? _port;

  @override
  bool get isButtonVisible => _isButtonVisible;

  @override
  Stream<bool> get buttonVisibilityStream => _visibilityController.stream;

  @override
  Stream<Offset> get buttonPositionStream => _positionController.stream;

  /// Set the callback for button tap events
  void setOnButtonTap(VoidCallback? callback) {
    _onButtonTap = callback;
  }

  @override
  Future<void> initialize() async {
    try {
      // Load saved button configuration
      await _loadButtonConfig();
      
      // Set up isolate communication for receiving messages from overlay
      _port = ReceivePort();
      IsolateManager.registerPortWithName(_port!.sendPort);
      _port!.listen((message) {
        log("Received message from overlay: $message");
        if (message == 'button_tap') {
          _onButtonTap?.call();
        }
      });
      
    } catch (e) {
      debugPrint('Error initializing floating button service: $e');
    }
  }

  @override
  Future<void> showFloatingButton() async {
    if (_isButtonVisible) return;

    try {
      // Check and request permission
      final hasPermission = await SystemAlertWindow.checkPermissions();
      if (hasPermission != true) {
        final granted = await SystemAlertWindow.requestPermissions();
        if (granted != true) {
          throw Exception('System overlay permission denied');
        }
      }

      // Show the floating button overlay
      await SystemAlertWindow.showSystemWindow(
        height: _buttonConfig.size.toInt(),
        width: _buttonConfig.size.toInt(),
        gravity: SystemWindowGravity.TOP,
        notificationTitle: "Floating Button",
        notificationBody: "Tap to toggle black screen",
      );

      _isButtonVisible = true;
      _visibilityController.add(_isButtonVisible);
    } catch (e) {
      debugPrint('Error showing floating button: $e');
      throw Exception('Failed to show floating button: $e');
    }
  }

  @override
  Future<void> hideFloatingButton() async {
    if (!_isButtonVisible) return;

    try {
      await SystemAlertWindow.closeSystemWindow();
      
      _isButtonVisible = false;
      _visibilityController.add(_isButtonVisible);
    } catch (e) {
      debugPrint('Error hiding floating button: $e');
      throw Exception('Failed to hide floating button: $e');
    }
  }

  @override
  Future<void> updateButtonPosition(Offset position) async {
    _buttonPosition = position;
    _positionController.add(_buttonPosition);
    await _saveButtonPosition();
    
    // If button is visible, we need to recreate it with new position
    // Note: system_alert_window doesn't support runtime position updates easily
    if (_isButtonVisible) {
      await hideFloatingButton();
      await showFloatingButton();
    }
  }

  @override
  Future<void> updateButtonAppearance(ButtonConfig config) async {
    _buttonConfig = config;
    await _saveButtonConfig();
    
    // If button is visible, recreate it with new appearance
    if (_isButtonVisible) {
      await hideFloatingButton();
      await showFloatingButton();
    }
  }

  @override
  Future<void> dispose() async {
    try {
      await hideFloatingButton();
      _port?.close();
      IsolateManager.removePortNameMapping(IsolateManager.foregroundPortName);
    } catch (e) {
      debugPrint('Error disposing floating button service: $e');
    } finally {
      await _visibilityController.close();
      await _positionController.close();
    }
  }

  Future<void> _loadButtonConfig() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      
      // Load button position
      final x = prefs.getDouble('floating_button_x') ?? 50.0;
      final y = prefs.getDouble('floating_button_y') ?? 100.0;
      _buttonPosition = Offset(x, y);
      
      // Load button configuration
      final size = prefs.getDouble('floating_button_size') ?? ButtonConfig.defaultConfig().size;
      final colorValue = prefs.getInt('floating_button_color') ?? ButtonConfig.defaultConfig().color.toARGB32();
      final opacity = prefs.getDouble('floating_button_opacity') ?? ButtonConfig.defaultConfig().opacity;
      
      _buttonConfig = ButtonConfig(
        size: size,
        color: Color(colorValue),
        opacity: opacity,
      );
    } catch (e) {
      debugPrint('Error loading button config: $e');
      // Use defaults if loading fails
      _buttonPosition = const Offset(50, 100);
      _buttonConfig = ButtonConfig.defaultConfig();
    }
  }

  Future<void> _saveButtonPosition() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setDouble('floating_button_x', _buttonPosition.dx);
      await prefs.setDouble('floating_button_y', _buttonPosition.dy);
    } catch (e) {
      debugPrint('Error saving button position: $e');
    }
  }

  Future<void> _saveButtonConfig() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setDouble('floating_button_size', _buttonConfig.size);
      await prefs.setInt('floating_button_color', _buttonConfig.color.toARGB32());
      await prefs.setDouble('floating_button_opacity', _buttonConfig.opacity);
    } catch (e) {
      debugPrint('Error saving button config: $e');
    }
  }
}