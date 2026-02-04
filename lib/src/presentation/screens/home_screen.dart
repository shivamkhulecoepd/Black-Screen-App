import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/overlay_provider.dart';
import '../providers/battery_provider.dart';
import '../providers/settings_provider.dart';
import '../providers/floating_button_provider.dart';
import '../../../utils/app_config.dart';

/// Main home screen of the Black Screen Overlay app
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    // Schedule initialization to happen after the build is complete
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initializeProviders();
    });
  }

  Future<void> _initializeProviders() async {
    final overlayProvider = context.read<OverlayProvider>();
    final batteryProvider = context.read<BatteryProvider>();
    final settingsProvider = context.read<SettingsProvider>();
    final floatingButtonProvider = context.read<FloatingButtonProvider>();

    await Future.wait([
      overlayProvider.initialize(),
      batteryProvider.initialize(),
      settingsProvider.initialize(),
      floatingButtonProvider.initialize(),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text(
          AppConfig.appName,
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.grey[900],
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings, color: Colors.white),
            onPressed: () {
              // TODO: Navigate to settings screen
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Settings screen coming soon')),
              );
            },
          ),
        ],
      ),
      body: Consumer4<OverlayProvider, BatteryProvider, SettingsProvider, FloatingButtonProvider>(
        builder: (context, overlayProvider, batteryProvider, settingsProvider, floatingButtonProvider, child) {
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                // Overlay Control Section
                Card(
                  color: Colors.grey[900],
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Overlay Control',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              overlayProvider.isOverlayActive ? 'Overlay Active' : 'Overlay Inactive',
                              style: TextStyle(
                                color: overlayProvider.isOverlayActive ? Colors.green : Colors.grey,
                                fontSize: 16,
                              ),
                            ),
                            ElevatedButton(
                              onPressed: overlayProvider.isLoading
                                  ? null
                                  : () => overlayProvider.toggleOverlay(),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: overlayProvider.isOverlayActive
                                    ? Colors.red
                                    : Colors.green,
                              ),
                              child: overlayProvider.isLoading
                                  ? const SizedBox(
                                      width: 20,
                                      height: 20,
                                      child: CircularProgressIndicator(strokeWidth: 2),
                                    )
                                  : Text(
                                      overlayProvider.isOverlayActive ? 'Hide Overlay' : 'Show Overlay',
                                      style: const TextStyle(color: Colors.white),
                                    ),
                            ),
                          ],
                        ),
                        if (overlayProvider.error != null) ...[
                          const SizedBox(height: 8),
                          Text(
                            overlayProvider.error!,
                            style: const TextStyle(color: Colors.red),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
                
                const SizedBox(height: 16),
                
                // Battery Statistics Section
                Card(
                  color: Colors.grey[900],
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Battery Statistics',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 16),
                        if (batteryProvider.batteryStats != null) ...[
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text('Battery Level:', style: TextStyle(color: Colors.white)),
                              Text(
                                '${batteryProvider.currentLevel}%',
                                style: TextStyle(
                                  color: batteryProvider.currentLevel > 20 ? Colors.green : Colors.red,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text('Status:', style: TextStyle(color: Colors.white)),
                              Text(
                                batteryProvider.stateDisplayName,
                                style: TextStyle(
                                  color: batteryProvider.isCharging ? Colors.green : Colors.white,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text('Estimated Savings:', style: TextStyle(color: Colors.white)),
                              Text(
                                '${batteryProvider.estimatedSavings.toStringAsFixed(1)}%',
                                style: const TextStyle(
                                  color: Colors.green,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ] else ...[
                          const Center(
                            child: CircularProgressIndicator(),
                          ),
                        ],
                        if (batteryProvider.error != null) ...[
                          const SizedBox(height: 8),
                          Text(
                            batteryProvider.error!,
                            style: const TextStyle(color: Colors.red),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
                
                const SizedBox(height: 16),
                
                // AMOLED Information Section
                Card(
                  color: Colors.grey[900],
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'AMOLED Power Savings',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'This app uses true black (#000000) pixels to turn off individual pixels on AMOLED/OLED displays, providing significant battery savings.',
                          style: TextStyle(color: Colors.white70),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          '• AMOLED displays can save 20-40% battery with black screens\n'
                          '• Each black pixel consumes no power\n'
                          '• Perfect for audio/video playback scenarios',
                          style: TextStyle(color: Colors.white70),
                        ),
                      ],
                    ),
                  ),
                ),
                
                const SizedBox(height: 32),
                
                // Quick Actions
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: floatingButtonProvider.isLoading
                            ? null
                            : () => floatingButtonProvider.toggleFloatingButton(),
                        icon: Icon(floatingButtonProvider.isButtonVisible 
                            ? Icons.visibility_off 
                            : Icons.touch_app),
                        label: Text(floatingButtonProvider.isButtonVisible 
                            ? 'Hide Floating Button' 
                            : 'Show Floating Button'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: floatingButtonProvider.isButtonVisible 
                              ? Colors.red 
                              : Colors.blue,
                          foregroundColor: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {
                          // TODO: Navigate to about screen
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('About screen coming soon')),
                          );
                        },
                        icon: const Icon(Icons.info),
                        label: const Text('About'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.grey[700],
                          foregroundColor: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
                
                // Floating Button Status
                if (floatingButtonProvider.error != null) ...[
                  const SizedBox(height: 16),
                  Card(
                    color: Colors.red[900],
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Row(
                        children: [
                          const Icon(Icons.error, color: Colors.red),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              floatingButtonProvider.error!,
                              style: const TextStyle(color: Colors.white),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: 32), // Bottom padding
              ],
            ),
          ),
        );
        },
      ),
    );
  }
}