import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../data/models/button_config.dart';
import '../../domain/services/auth_service.dart';
import '../../../utils/app_config.dart';

/// Provider for managing app settings and user preferences
class SettingsProvider extends ChangeNotifier {
  final AuthService _authService;
  late SharedPreferences _prefs;
  
  ButtonConfig _buttonConfig = const ButtonConfig();
  bool _pocketModeEnabled = true;
  bool _biometricEnabled = false;
  bool _isLoading = false;
  String? _error;

  SettingsProvider(this._authService);

  // Getters
  ButtonConfig get buttonConfig => _buttonConfig;
  bool get pocketModeEnabled => _pocketModeEnabled;
  bool get biometricEnabled => _biometricEnabled;
  bool get isLoading => _isLoading;
  String? get error => _error;

  /// Initialize the provider
  Future<void> initialize() async {
    try {
      _setLoading(true);
      _prefs = await SharedPreferences.getInstance();
      await _authService.initialize();
      await _loadSettings();
      _clearError();
    } catch (e) {
      _setError('Failed to initialize settings: $e');
    } finally {
      _setLoading(false);
    }
  }

  /// Load settings from SharedPreferences
  Future<void> _loadSettings() async {
    // Load button configuration
    final buttonConfigJson = _prefs.getString(AppConfig.keyButtonConfig);
    if (buttonConfigJson != null) {
      try {
        final Map<String, dynamic> json = {};
        // Parse JSON string if needed
        _buttonConfig = ButtonConfig.fromJson(json);
      } catch (e) {
        debugPrint('Error loading button config: $e');
      }
    }

    // Load other settings
    _pocketModeEnabled = _prefs.getBool(AppConfig.keyPocketModeEnabled) ?? true;
    _biometricEnabled = _prefs.getBool(AppConfig.keyBiometricEnabled) ?? false;
    
    notifyListeners();
  }

  /// Save settings to SharedPreferences
  Future<void> _saveSettings() async {
    try {
      await _prefs.setString(AppConfig.keyButtonConfig, _buttonConfig.toJson().toString());
      await _prefs.setBool(AppConfig.keyPocketModeEnabled, _pocketModeEnabled);
      await _prefs.setBool(AppConfig.keyBiometricEnabled, _biometricEnabled);
    } catch (e) {
      _setError('Failed to save settings: $e');
    }
  }

  /// Update button configuration
  Future<void> updateButtonConfig(ButtonConfig config) async {
    _buttonConfig = config;
    await _saveSettings();
    notifyListeners();
  }

  /// Enable/disable pocket mode
  Future<void> setPocketModeEnabled(bool enabled) async {
    _pocketModeEnabled = enabled;
    await _saveSettings();
    notifyListeners();
  }

  /// Enable/disable biometric authentication
  Future<void> setBiometricEnabled(bool enabled) async {
    try {
      if (enabled) {
        final isAvailable = await _authService.isBiometricAvailable();
        if (!isAvailable) {
          _setError('Biometric authentication is not available on this device');
          return;
        }
        
        await _authService.setupBiometricAuth();
      }
      
      _biometricEnabled = enabled;
      await _authService.setBiometricEnabled(enabled);
      await _saveSettings();
      _clearError();
      notifyListeners();
    } catch (e) {
      _setError('Failed to setup biometric authentication: $e');
    }
  }

  /// Authenticate with biometrics
  Future<bool> authenticateWithBiometrics() async {
    try {
      if (!_biometricEnabled) return true;
      
      return await _authService.authenticateWithBiometrics();
    } catch (e) {
      _setError('Authentication failed: $e');
      return false;
    }
  }

  /// Check if this is the first app launch
  bool get isFirstLaunch => _prefs.getBool(AppConfig.keyFirstLaunch) ?? true;

  /// Mark first launch as complete
  Future<void> completeFirstLaunch() async {
    await _prefs.setBool(AppConfig.keyFirstLaunch, false);
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void _setError(String error) {
    _error = error;
    notifyListeners();
  }

  void _clearError() {
    _error = null;
    notifyListeners();
  }

  @override
  void dispose() {
    _authService.dispose();
    super.dispose();
  }
}