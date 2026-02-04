import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:blackscreen/src/presentation/providers/overlay_provider.dart';
import 'package:blackscreen/src/presentation/providers/settings_provider.dart';
import 'package:blackscreen/src/presentation/providers/battery_provider.dart';
import 'package:blackscreen/src/data/services/overlay_service_impl.dart';
import 'package:blackscreen/src/data/services/auth_service_impl.dart';
import 'package:blackscreen/src/data/services/battery_service_impl.dart';
import 'package:blackscreen/src/data/models/button_config.dart';
import 'package:blackscreen/utils/app_config.dart';

void main() {
  group('Project Structure Tests', () {
    test('should create OverlayProvider with OverlayServiceImpl', () {
      // Arrange & Act
      final provider = OverlayProvider(OverlayServiceImpl());
      
      // Assert
      expect(provider, isA<OverlayProvider>());
      expect(provider.isOverlayActive, false);
      expect(provider.isLoading, false);
      expect(provider.error, isNull);
    });

    test('should create SettingsProvider with AuthServiceImpl', () {
      // Arrange & Act
      final provider = SettingsProvider(AuthServiceImpl());
      
      // Assert
      expect(provider, isA<SettingsProvider>());
      expect(provider.buttonConfig, isA<ButtonConfig>());
      expect(provider.pocketModeEnabled, true);
      expect(provider.biometricEnabled, false);
      expect(provider.isLoading, false);
      expect(provider.error, isNull);
    });

    test('should create BatteryProvider with BatteryServiceImpl', () {
      // Arrange & Act
      final provider = BatteryProvider(BatteryServiceImpl());
      
      // Assert
      expect(provider, isA<BatteryProvider>());
      expect(provider.batteryStats, isNull);
      expect(provider.isLoading, false);
      expect(provider.error, isNull);
      expect(provider.currentLevel, 0);
      expect(provider.estimatedSavings, 0.0);
    });

    test('should have correct AppConfig constants', () {
      // Assert
      expect(AppConfig.appName, 'Black Screen Overlay');
      expect(AppConfig.appVersion, '1.0.0');
      expect(AppConfig.amoledBlack.toARGB32(), 0xFF000000);
      expect(AppConfig.overlayToggleTimeout.inMilliseconds, 500);
      expect(AppConfig.defaultButtonSize, 56.0);
      expect(AppConfig.defaultButtonOpacity, 0.8);
    });

    test('should have correct SharedPreferences keys', () {
      // Assert
      expect(AppConfig.keyOverlayConfig, 'overlay_config');
      expect(AppConfig.keyButtonConfig, 'button_config');
      expect(AppConfig.keyAlwaysOnConfig, 'always_on_config');
      expect(AppConfig.keyBiometricEnabled, 'biometric_enabled');
      expect(AppConfig.keyPocketModeEnabled, 'pocket_mode_enabled');
      expect(AppConfig.keyFirstLaunch, 'first_launch');
    });

    test('should create MultiProvider with all required providers', () {
      // Arrange
      final providers = [
        ChangeNotifierProvider(create: (context) => OverlayProvider(OverlayServiceImpl())),
        ChangeNotifierProvider(create: (context) => SettingsProvider(AuthServiceImpl())),
        ChangeNotifierProvider(create: (context) => BatteryProvider(BatteryServiceImpl())),
      ];
      
      // Assert
      expect(providers.length, 3);
      expect(providers[0], isA<ChangeNotifierProvider<OverlayProvider>>());
      expect(providers[1], isA<ChangeNotifierProvider<SettingsProvider>>());
      expect(providers[2], isA<ChangeNotifierProvider<BatteryProvider>>());
    });

    test('should have correct directory structure imports', () {
      // This test verifies that all imports are working correctly
      // by instantiating the main classes
      
      // Data layer
      expect(OverlayServiceImpl(), isA<OverlayServiceImpl>());
      expect(AuthServiceImpl(), isA<AuthServiceImpl>());
      expect(BatteryServiceImpl(), isA<BatteryServiceImpl>());
      
      // Domain layer (interfaces are tested through implementations)
      
      // Presentation layer
      expect(OverlayProvider(OverlayServiceImpl()), isA<OverlayProvider>());
      expect(SettingsProvider(AuthServiceImpl()), isA<SettingsProvider>());
      expect(BatteryProvider(BatteryServiceImpl()), isA<BatteryProvider>());
      
      // Utils
      expect(AppConfig.appName, isNotEmpty);
    });
  });
}