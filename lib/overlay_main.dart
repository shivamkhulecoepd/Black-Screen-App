import 'package:flutter/material.dart';
import 'package:flutter_overlay_window/flutter_overlay_window.dart';
import 'src/presentation/widgets/black_screen_overlay.dart';

/// Entry point for the overlay window
@pragma("vm:entry-point")
void overlayMain() {
  runApp(const OverlayApp());
}

class OverlayApp extends StatelessWidget {
  const OverlayApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlackScreenOverlay(
      showAlwaysOnElements: true, // TODO: Make this configurable
      onTap: () {
        // Close overlay when tapped
        FlutterOverlayWindow.closeOverlay();
      },
    );
  }
}