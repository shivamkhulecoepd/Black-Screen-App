# Design Document: Black Screen Overlay App

## Overview

The Black Screen Overlay App is a Flutter application that provides system-level black screen overlay functionality to save battery power on AMOLED/OLED devices while maintaining background audio/video playback. The app follows MVVM architecture with Provider for state management and implements a modular structure for maintainability and scalability.

## Architecture

### High-Level Architecture

The application follows a clean architecture pattern with clear separation of concerns:

```
lib/
├── src/
│   ├── data/           # Data layer (repositories, services, models)
│   ├── domain/         # Business logic (use cases, entities)
│   └── presentation/   # UI layer (screens, widgets, view models)
├── utils/              # Utility functions and constants
└── main.dart          # Application entry point
```

### State Management

**Provider Pattern**: Used for dependency injection and state management across the application. Key providers include:
- `OverlayProvider`: Manages overlay state and operations
- `SettingsProvider`: Handles user preferences and configuration
- `BatteryProvider`: Tracks battery statistics and monitoring
- `AuthProvider`: Manages biometric authentication state

### Platform-Specific Implementation

**Android**: Full system overlay functionality using `flutter_overlay_window`
**iOS**: Fallback to screen dimming due to platform limitations

## Components and Interfaces

### Core Services

#### OverlayService
```dart
abstract class OverlayService {
  Future<bool> showOverlay();
  Future<bool> hideOverlay();
  bool get isOverlayActive;
  Stream<bool> get overlayStateStream;
}
```

**Android Implementation**: Uses `flutter_overlay_window` to create system-level overlays
**iOS Implementation**: Uses screen brightness reduction as fallback

#### FloatingButtonService
```dart
abstract class FloatingButtonService {
  Future<void> showFloatingButton();
  Future<void> hideFloatingButton();
  Future<void> updateButtonPosition(Offset position);
  Future<void> updateButtonAppearance(ButtonConfig config);
}
```

#### SensorService
```dart
abstract class SensorService {
  Stream<double> get proximityStream;
  Stream<bool> get pocketModeStream;
  Future<void> startProximityMonitoring();
  Future<void> stopProximityMonitoring();
}
```

#### BatteryService
```dart
abstract class BatteryService {
  Stream<BatteryState> get batteryStateStream;
  Future<int> getCurrentBatteryLevel();
  Future<BatteryState> getBatteryState();
  double calculateEstimatedSavings();
}
```

#### AuthService
```dart
abstract class AuthService {
  Future<bool> isBiometricAvailable();
  Future<bool> authenticateWithBiometrics();
  Future<void> setupBiometricAuth();
}
```

### Data Models

#### OverlayConfig
```dart
class OverlayConfig {
  final bool isEnabled;
  final Color overlayColor;
  final bool showAlwaysOnElements;
  final AlwaysOnConfig alwaysOnConfig;
}
```

#### ButtonConfig
```dart
class ButtonConfig {
  final double size;
  final Color color;
  final double opacity;
  final Offset position;
}
```

#### BatteryStats
```dart
class BatteryStats {
  final int currentLevel;
  final BatteryState state;
  final double estimatedSavings;
  final DateTime lastUpdated;
}
```

### View Models

#### HomeViewModel
- Manages main screen state
- Coordinates overlay toggle operations
- Handles battery statistics display

#### SettingsViewModel
- Manages user preferences
- Handles authentication flow
- Coordinates service configurations

#### OverlayViewModel
- Controls overlay display logic
- Manages always-on display elements
- Handles pocket mode integration

## Data Models

### Persistent Storage

**SharedPreferences**: Used for storing user preferences and configuration
- Overlay settings (color, always-on display preferences)
- Floating button configuration (size, position, appearance)
- Authentication preferences
- Battery monitoring settings

### Configuration Models

#### AppConfig
```dart
class AppConfig {
  static const String overlayPermission = 'android.permission.SYSTEM_ALERT_WINDOW';
  static const String batteryPermission = 'android.permission.BATTERY_STATS';
  static const Color amoledBlack = Color(0xFF000000);
  static const Duration overlayToggleTimeout = Duration(milliseconds: 500);
}
```

#### PlatformConfig
```dart
class PlatformConfig {
  final bool supportsSystemOverlay;
  final bool supportsBiometrics;
  final bool supportsProximitySensor;
  final bool supportsQuickSettings;
}
```

## Correctness Properties

*A property is a characteristic or behavior that should hold true across all valid executions of a system—essentially, a formal statement about what the system should do. Properties serve as the bridge between human-readable specifications and machine-verifiable correctness guarantees.*

### Property-Based Testing Overview

Property-based testing validates software correctness by testing universal properties across many generated inputs. Each property is a formal specification that should hold for all valid inputs.

### Converting EARS to Properties

Based on the prework analysis, the following properties have been identified and refined to eliminate redundancy:

**Property 1: Overlay Coverage Consistency**
*For any* screen configuration and device orientation, when the overlay is activated, it should completely cover the display area and maintain coverage through orientation changes
**Validates: Requirements 1.1, 1.4**

**Property 2: Background Playback Preservation**
*For any* active audio or video playback, activating the overlay should not interrupt or modify the playback state
**Validates: Requirements 1.2**

**Property 3: AMOLED Color Optimization**
*For any* overlay display, the background color should always be true black (#000000) for AMOLED optimization
**Validates: Requirements 1.3**

**Property 4: System Navigation Compatibility**
*For any* system UI interaction while overlay is active, the system navigation should remain functional and accessible
**Validates: Requirements 1.5**

**Property 5: Floating Button Persistence**
*For any* application context with system overlay permission, the floating toggle button should remain visible and functional
**Validates: Requirements 2.1**

**Property 6: Button Drag and Position Memory**
*For any* drag gesture on the floating button, the button should move to the new position and persist that location across app restarts
**Validates: Requirements 2.2, 2.5**

**Property 7: Toggle Functionality**
*For any* tap on the floating button or quick settings tile, the overlay state should toggle between active and inactive
**Validates: Requirements 2.3, 7.2**

**Property 8: Button Configuration Persistence**
*For any* button customization settings (size, color, opacity), the changes should be applied immediately and restored on app restart
**Validates: Requirements 2.4, 2.5**

**Property 9: Authentication Enforcement**
*For any* attempt to access settings when biometric authentication is enabled, authentication should be required and access denied on failure
**Validates: Requirements 3.2, 3.3**

**Property 10: Privacy Data Minimization**
*For any* operation when privacy mode is active, the system should minimize data collection and avoid storing sensitive information
**Validates: Requirements 3.4**

**Property 11: Proximity Sensor Automation**
*For any* proximity sensor state change, pocket mode should activate overlay when covered and deactivate when uncovered (with appropriate delays)
**Validates: Requirements 4.1, 4.3**

**Property 12: Pocket Mode Touch Blocking**
*For any* touch input while pocket mode is active, the input should be blocked to prevent accidental interactions
**Validates: Requirements 4.2**

**Property 13: Settings-Controlled Behavior**
*For any* feature disabled in settings (pocket mode, always-on display), the system should not respond to related sensor events or triggers
**Validates: Requirements 4.4**

**Property 14: Graceful Feature Degradation**
*For any* unavailable hardware feature (proximity sensor, biometrics), the system should disable related functionality gracefully and inform the user
**Validates: Requirements 4.5, 8.3, 9.3**

**Property 15: Always-On Display Functionality**
*For any* always-on display configuration, when enabled, the system should display dim clock and battery information with user-specified positioning and appearance
**Validates: Requirements 5.1, 5.4**

**Property 16: Minimal Brightness Optimization**
*For any* always-on display elements, the system should use minimal brightness levels to preserve battery
**Validates: Requirements 5.2**

**Property 17: Real-Time Information Updates**
*For any* time or battery status change, the always-on display should update within the specified time limits
**Validates: Requirements 5.3, 6.3**

**Property 18: Wake Lock Management**
*For any* always-on display activation, the system should acquire and manage partial wake locks appropriately
**Validates: Requirements 5.5**

**Property 19: Comprehensive Battery Monitoring**
*For any* battery monitoring request, the system should display current level, charging status, health information, and estimated savings in real-time
**Validates: Requirements 6.1, 6.2, 6.4**

**Property 20: Educational Content Display**
*For any* AMOLED optimization activation, the system should provide relevant educational information about power savings
**Validates: Requirements 6.5**

**Property 21: Quick Settings Integration**
*For any* Android platform, the quick settings tile should be available, function independently, and maintain state synchronization with the overlay
**Validates: Requirements 7.1, 7.3, 7.5**

**Property 22: User Guidance Provision**
*For any* missing quick settings tile installation, the system should provide clear instructions to the user
**Validates: Requirements 7.4**

**Property 23: Conditional Permission Requests**
*For any* feature requiring permissions (battery monitoring, biometric auth), the system should request permissions with clear explanations when the feature is accessed
**Validates: Requirements 8.2, 8.4**

**Property 24: Core Functionality Preservation**
*For any* denied optional permissions, the system should maintain core overlay functionality while gracefully disabling related features
**Validates: Requirements 8.5**

**Property 25: Platform-Specific Feature Provision**
*For any* supported platform (Android/iOS), the system should provide appropriate functionality (full overlay on Android, dimming fallback on iOS)
**Validates: Requirements 9.1, 9.2**

**Property 26: Cross-Platform Consistency**
*For any* core functionality, the behavior should remain consistent across supported platforms
**Validates: Requirements 9.4**

**Property 27: Platform-Adaptive Interface**
*For any* platform-specific capability differences, the user interface should adapt appropriately to available features
**Validates: Requirements 9.5**

**Property 28: Resource Efficiency**
*For any* system state (overlay active/inactive), CPU usage, memory consumption, and background resource usage should remain within efficient bounds
**Validates: Requirements 10.1, 10.2, 10.3**

**Property 29: AMOLED Power Optimization**
*For any* AMOLED display, the system should use true black pixels to maximize power savings
**Validates: Requirements 10.4**

**Property 30: Responsive Performance**
*For any* overlay toggle operation, the system should complete the operation within 500 milliseconds
**Validates: Requirements 10.5**

## Error Handling

### Permission Errors
- **System Overlay Permission Denied**: Gracefully disable overlay functionality, show explanatory dialog, and guide user to settings
- **Battery Stats Permission Denied**: Disable detailed battery monitoring while maintaining basic functionality
- **Biometric Permission Denied**: Disable biometric authentication, fall back to app-level security

### Hardware Limitations
- **Proximity Sensor Unavailable**: Disable pocket mode, inform user of limitation
- **Biometric Hardware Unavailable**: Disable biometric authentication options
- **Platform Limitations**: Adapt functionality based on platform capabilities (iOS overlay limitations)

### Service Failures
- **Overlay Service Failure**: Retry overlay operations with exponential backoff, fallback to app-level dimming
- **Sensor Service Failure**: Gracefully disable sensor-dependent features, log errors for debugging
- **Battery Service Failure**: Show cached battery information, disable real-time monitoring

### Network and Storage Errors
- **SharedPreferences Failure**: Use in-memory defaults, attempt to restore on next app launch
- **Configuration Load Failure**: Use default configurations, attempt to recreate user preferences

## Testing Strategy

### Dual Testing Approach

The application will use both unit testing and property-based testing for comprehensive coverage:

**Unit Tests**: Verify specific examples, edge cases, and error conditions
- Widget rendering tests for overlay components
- Service integration tests for platform-specific functionality
- Error handling tests for permission denials and hardware limitations
- Configuration persistence tests for user preferences

**Property Tests**: Verify universal properties across all inputs
- Each correctness property will be implemented as a property-based test
- Minimum 100 iterations per property test for thorough validation
- Tests will use Flutter's built-in testing framework with additional property testing libraries

### Property-Based Testing Configuration

**Testing Framework**: Flutter's built-in test framework with `test` package for property-based testing
**Test Configuration**: Each property test runs minimum 100 iterations
**Test Tagging**: Each test tagged with format: **Feature: black-screen-overlay, Property {number}: {property_text}**

### Testing Libraries
- `flutter_test`: Core Flutter testing framework
- `test`: Dart testing framework with property-based testing support
- `mockito`: For mocking platform-specific services during testing
- `integration_test`: For end-to-end testing across platforms

### Test Categories

**Widget Tests**: Verify UI components render correctly
- Overlay widget displays with correct properties
- Floating button responds to user interactions
- Settings screens show appropriate options

**Integration Tests**: Verify service interactions
- Overlay service integrates with platform APIs
- Sensor service responds to hardware events
- Battery service provides accurate information

**Property Tests**: Verify universal correctness properties
- All 30 identified properties implemented as property-based tests
- Each test validates specific requirements from the design document
- Tests cover both Android and iOS platform variations where applicable

### Performance Testing
- Memory usage monitoring during overlay operations
- CPU usage measurement for background services
- Battery consumption analysis on real devices
- Response time validation for overlay toggle operations