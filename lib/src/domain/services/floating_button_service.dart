import 'package:flutter/material.dart';
import '../../data/models/button_config.dart';

/// Abstract service interface for floating button functionality
abstract class FloatingButtonService {
  /// Show the floating toggle button
  Future<void> showFloatingButton();

  /// Hide the floating toggle button
  Future<void> hideFloatingButton();

  /// Update button position
  Future<void> updateButtonPosition(Offset position);

  /// Update button appearance configuration
  Future<void> updateButtonAppearance(ButtonConfig config);

  /// Check if floating button is currently visible
  bool get isButtonVisible;

  /// Stream of button visibility changes
  Stream<bool> get buttonVisibilityStream;

  /// Stream of button position changes
  Stream<Offset> get buttonPositionStream;

  /// Initialize the floating button service
  Future<void> initialize();

  /// Dispose resources
  Future<void> dispose();
}