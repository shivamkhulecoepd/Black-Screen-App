# Requirements Document

## Introduction

A cross-platform Flutter application that provides a system-level black screen overlay to save battery power on AMOLED/OLED devices while allowing background audio/video playback to continue. The app includes privacy features, customizable floating controls, and battery optimization tools.

## Glossary

- **Black_Screen_Overlay**: A full-screen black container that covers all other applications while maintaining system functionality
- **Floating_Toggle_Button**: A draggable, persistent button that appears over other applications to control the overlay
- **Pocket_Mode**: Automatic overlay activation when proximity sensor detects the device is in a pocket or face-down
- **Always_On_Display**: Optional dim elements (clock, battery) shown on the black overlay
- **Privacy_Mode**: Biometric authentication protection for app settings and sensitive features
- **Quick_Settings_Tile**: Android system quick settings integration for one-tap overlay control
- **Battery_Monitor**: Real-time battery level and charging status tracking
- **AMOLED_Optimization**: True black color (#000000) usage to turn off individual pixels on OLED displays

## Requirements

### Requirement 1: Core Black Screen Overlay

**User Story:** As a user, I want to activate a black screen overlay while keeping audio/video playing, so that I can save battery power on my AMOLED device.

#### Acceptance Criteria

1. WHEN a user activates the overlay, THE Black_Screen_Overlay SHALL display a full-screen black container over all applications
2. WHILE the overlay is active, THE System SHALL continue playing background audio and video content
3. WHEN the overlay is displayed, THE Black_Screen_Overlay SHALL use true black color (#000000) for AMOLED optimization
4. WHEN device orientation changes, THE Black_Screen_Overlay SHALL maintain full-screen coverage
5. IF the overlay blocks system UI elements, THEN THE Black_Screen_Overlay SHALL handle system navigation appropriately

### Requirement 2: Floating Toggle Control

**User Story:** As a user, I want a floating button that I can drag around and tap to toggle the overlay, so that I can quickly control the black screen without opening the main app.

#### Acceptance Criteria

1. THE Floating_Toggle_Button SHALL persist over other applications when granted system overlay permission
2. WHEN a user drags the button, THE Floating_Toggle_Button SHALL move to the new position and remember the location
3. WHEN a user taps the button, THE System SHALL toggle the black screen overlay on or off
4. WHERE customization is enabled, THE Floating_Toggle_Button SHALL allow user configuration of size, color, and opacity
5. WHEN the app starts, THE Floating_Toggle_Button SHALL restore the user's preferred position and appearance settings

### Requirement 3: Privacy and Authentication

**User Story:** As a user, I want biometric authentication to protect my app settings, so that others cannot access or modify my privacy configurations.

#### Acceptance Criteria

1. WHEN a user first opens app settings, THE Privacy_Mode SHALL prompt for biometric authentication setup
2. WHEN biometric authentication is enabled, THE System SHALL require fingerprint or face ID to access settings
3. IF biometric authentication fails, THEN THE System SHALL deny access to settings and show an error message
4. WHEN privacy mode is active, THE System SHALL minimize data collection and avoid storing sensitive information
5. THE System SHALL comply with GDPR and DPDP privacy requirements without collecting location data

### Requirement 4: Pocket Mode Detection

**User Story:** As a user, I want the overlay to automatically activate when my phone is in my pocket, so that I can prevent accidental touches while listening to audio.

#### Acceptance Criteria

1. WHEN the proximity sensor detects the device is covered, THE Pocket_Mode SHALL automatically activate the black screen overlay
2. WHILE in pocket mode, THE System SHALL disable touch input to prevent accidental interactions
3. WHEN the proximity sensor detects the device is uncovered, THE Pocket_Mode SHALL deactivate the overlay after a brief delay
4. WHERE pocket mode is disabled in settings, THE System SHALL not respond to proximity sensor changes
5. IF proximity sensor is unavailable, THEN THE System SHALL gracefully disable pocket mode functionality

### Requirement 5: Always-On Display Elements

**User Story:** As a user, I want to see essential information like time and battery level on the black screen, so that I can check these details without fully turning on my display.

#### Acceptance Criteria

1. WHERE always-on display is enabled, THE Always_On_Display SHALL show dim clock and battery information on the black overlay
2. WHEN displaying always-on elements, THE System SHALL use minimal brightness to preserve battery
3. WHEN time or battery status changes, THE Always_On_Display SHALL update the information in real-time
4. WHERE customization is available, THE Always_On_Display SHALL allow users to configure position, color, and visibility of elements
5. WHEN always-on display is active, THE System SHALL use partial wake lock to maintain minimal screen activity

### Requirement 6: Battery Monitoring and Statistics

**User Story:** As a user, I want to see real-time battery information and estimated savings, so that I can understand the benefits of using the black screen overlay.

#### Acceptance Criteria

1. THE Battery_Monitor SHALL display current battery percentage and charging status in real-time
2. WHEN the overlay is active, THE Battery_Monitor SHALL track estimated battery savings compared to normal screen usage
3. WHEN battery level changes, THE System SHALL update the display within 5 seconds
4. THE Battery_Monitor SHALL show battery statistics including current level, charging state, and health information
5. WHERE AMOLED optimization is active, THE System SHALL provide educational information about power savings

### Requirement 7: Quick Settings Integration

**User Story:** As an Android user, I want to toggle the overlay from the quick settings panel, so that I can activate it without opening the app or finding the floating button.

#### Acceptance Criteria

1. WHERE Android platform is detected, THE Quick_Settings_Tile SHALL be available for installation in the system quick settings
2. WHEN the quick settings tile is tapped, THE System SHALL toggle the black screen overlay state
3. WHEN the overlay state changes, THE Quick_Settings_Tile SHALL update its visual indicator accordingly
4. IF the tile is not added to quick settings, THEN THE System SHALL prompt the user with instructions to add it
5. THE Quick_Settings_Tile SHALL function independently of the main app being open

### Requirement 8: Permission Management

**User Story:** As a user, I want the app to request only necessary permissions with clear explanations, so that I understand why each permission is needed and can make informed decisions.

#### Acceptance Criteria

1. WHEN the app first launches, THE System SHALL request SYSTEM_ALERT_WINDOW permission with explanatory dialog
2. WHEN battery monitoring is accessed, THE System SHALL request BATTERY_STATS permission if required
3. IF a permission is denied, THEN THE System SHALL show an explanation dialog and gracefully disable related features
4. WHEN biometric authentication is enabled, THE System SHALL request biometric permissions with clear purpose explanation
5. THE System SHALL function with core features even if optional permissions are denied

### Requirement 9: Cross-Platform Compatibility

**User Story:** As a user on different platforms, I want the app to work appropriately on both Android and iOS, so that I can use it regardless of my device choice.

#### Acceptance Criteria

1. WHEN running on Android 5.0+, THE System SHALL provide full overlay functionality with system-level integration
2. WHEN running on iOS, THE System SHALL provide screen dimming as a fallback for overlay limitations
3. WHERE platform-specific features are unavailable, THE System SHALL gracefully disable those features and inform the user
4. THE System SHALL maintain consistent core functionality across supported platforms
5. WHEN platform capabilities differ, THE System SHALL adapt the user interface appropriately

### Requirement 10: Performance and Battery Optimization

**User Story:** As a user, I want the app to be lightweight and battery-efficient, so that it doesn't drain my battery while trying to save it.

#### Acceptance Criteria

1. THE System SHALL minimize CPU usage while the overlay is active
2. WHEN not actively displaying overlays, THE System SHALL use minimal background resources
3. THE System SHALL optimize memory usage to prevent impact on other applications
4. WHEN running on AMOLED displays, THE System SHALL use true black pixels to achieve maximum power savings
5. THE System SHALL complete overlay toggle operations within 500 milliseconds for responsive user experience