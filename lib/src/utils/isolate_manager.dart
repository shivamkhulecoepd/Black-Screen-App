import 'dart:isolate';
import 'dart:ui';

/// Manager for isolate communication between main app and overlay
class IsolateManager {
  static const String foregroundPortName = "foreground_port";

  static SendPort? lookupPortByName() {
    return IsolateNameServer.lookupPortByName(foregroundPortName);
  }

  static bool registerPortWithName(SendPort port) {
    removePortNameMapping(foregroundPortName);
    return IsolateNameServer.registerPortWithName(port, foregroundPortName);
  }

  static bool removePortNameMapping(String name) {
    return IsolateNameServer.removePortNameMapping(name);
  }
}