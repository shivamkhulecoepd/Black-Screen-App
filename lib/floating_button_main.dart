import 'dart:developer';
import 'dart:isolate';
import 'package:flutter/material.dart';
import 'src/utils/isolate_manager.dart';

/// Entry point for the floating button overlay using system_alert_window
@pragma("vm:entry-point")
void floatingButtonMain() {
  runApp(const FloatingButtonOverlayApp());
}

/// Callback function to send data to the main app isolate
void callBackFunction(String tag) {
  log("Sending callback: $tag");
  SendPort? port = IsolateManager.lookupPortByName();
  if (port != null) {
    port.send(tag);
  } else {
    log("Port not found, cannot send callback");
  }
}

class FloatingButtonOverlayApp extends StatelessWidget {
  const FloatingButtonOverlayApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const FloatingButtonWidget(),
    );
  }
}

class FloatingButtonWidget extends StatefulWidget {
  const FloatingButtonWidget({super.key});

  @override
  State<FloatingButtonWidget> createState() => _FloatingButtonWidgetState();
}

class _FloatingButtonWidgetState extends State<FloatingButtonWidget> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Center(
        child: GestureDetector(
          onTap: () {
            log("Floating button tapped");
            // Send tap event back to main app using isolate communication
            callBackFunction("button_tap");
          },
          child: Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: Colors.blue.withValues(alpha: 0.8),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.3),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: const Icon(
              Icons.visibility_off,
              color: Colors.white,
              size: 28,
            ),
          ),
        ),
      ),
    );
  }
}