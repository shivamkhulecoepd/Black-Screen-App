import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_overlay_window/flutter_overlay_window.dart';
import '../../domain/services/overlay_service.dart';

/// Implementation of OverlayService for managing system overlay
class OverlayServiceImpl implements OverlayService {
  bool _isOverlayActive = false;
  final StreamController<bool> _overlayStateController = StreamController<bool>.broadcast();

  @override
  bool get isOverlayActive => _isOverlayActive;

  @override
  Stream<bool> get overlayStateStream => _overlayStateController.stream;

  @override
  Future<void> initialize() async {
    try {
      // Check if overlay permission is granted
      final hasPermission = await FlutterOverlayWindow.isPermissionGranted();
      if (!hasPermission) {
        // Permission will be requested when first trying to show overlay
        return;
      }
      
      // Listen for overlay status changes
      FlutterOverlayWindow.overlayListener.listen((data) {
        if (data != null && data is bool) {
          _isOverlayActive = data;
          _overlayStateController.add(_isOverlayActive);
        }
      });
    } catch (e) {
      // Handle initialization errors gracefully
      debugPrint('Error initializing overlay service: $e');
    }
  }

  @override
  Future<bool> showOverlay() async {
    try {
      // Check permission first
      final hasPermission = await FlutterOverlayWindow.isPermissionGranted();
      if (!hasPermission) {
        // Request permission
        final granted = await FlutterOverlayWindow.requestPermission();
        if (granted != true) {
          return false;
        }
      }

      // Show the overlay with black screen
      await FlutterOverlayWindow.showOverlay(
        enableDrag: false,
        overlayTitle: "Black Screen Overlay",
        overlayContent: 'Black Screen Active',
        flag: OverlayFlag.defaultFlag,
        visibility: NotificationVisibility.visibilityPublic,
        positionGravity: PositionGravity.none,
        width: WindowSize.matchParent,
        height: WindowSize.matchParent,
        alignment: OverlayAlignment.center,
      );

      _isOverlayActive = true;
      _overlayStateController.add(_isOverlayActive);
      return true;
    } catch (e) {
      debugPrint('Error showing overlay: $e');
      return false;
    }
  }

  @override
  Future<bool> hideOverlay() async {
    try {
      final isActive = await FlutterOverlayWindow.isActive();
      if (isActive == true) {
        await FlutterOverlayWindow.closeOverlay();
      }
      
      _isOverlayActive = false;
      _overlayStateController.add(_isOverlayActive);
      return true;
    } catch (e) {
      debugPrint('Error hiding overlay: $e');
      return false;
    }
  }

  @override
  Future<void> dispose() async {
    try {
      // Close overlay if active
      final isActive = await FlutterOverlayWindow.isActive();
      if (isActive == true) {
        await FlutterOverlayWindow.closeOverlay();
      }
    } catch (e) {
      debugPrint('Error disposing overlay service: $e');
    } finally {
      await _overlayStateController.close();
    }
  }
}