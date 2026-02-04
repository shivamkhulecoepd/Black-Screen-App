import 'package:flutter/material.dart';
import '../../../utils/app_config.dart';

/// Black screen overlay widget for AMOLED optimization
class BlackScreenOverlay extends StatefulWidget {
  final bool showAlwaysOnElements;
  final VoidCallback? onTap;

  const BlackScreenOverlay({
    super.key,
    this.showAlwaysOnElements = false,
    this.onTap,
  });

  @override
  State<BlackScreenOverlay> createState() => _BlackScreenOverlayState();
}

class _BlackScreenOverlayState extends State<BlackScreenOverlay> {
  final DateTime _currentTime = DateTime.now();
  late Stream<DateTime> _timeStream;

  @override
  void initState() {
    super.initState();
    // Create a stream that updates every second for the clock
    _timeStream = Stream.periodic(
      const Duration(seconds: 1),
      (_) => DateTime.now(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: AppConfig.amoledBlack, // True black for AMOLED
        body: GestureDetector(
          onTap: widget.onTap,
          child: Container(
            width: double.infinity,
            height: double.infinity,
            color: AppConfig.amoledBlack,
            child: widget.showAlwaysOnElements
                ? _buildAlwaysOnElements()
                : const SizedBox.expand(),
          ),
        ),
      ),
    );
  }

  Widget _buildAlwaysOnElements() {
    return StreamBuilder<DateTime>(
      stream: _timeStream,
      initialData: _currentTime,
      builder: (context, snapshot) {
        final time = snapshot.data ?? DateTime.now();
        
        return Stack(
          children: [
            // Clock display
            Positioned(
              left: MediaQuery.of(context).size.width * AppConfig.defaultClockPosition.dx - 50,
              top: MediaQuery.of(context).size.height * AppConfig.defaultClockPosition.dy,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Text(
                  _formatTime(time),
                  style: TextStyle(
                    color: AppConfig.alwaysOnTextColor,
                    fontSize: 24,
                    fontWeight: FontWeight.w300,
                  ),
                ),
              ),
            ),
            
            // Battery display (placeholder - will be connected to battery service later)
            Positioned(
              left: MediaQuery.of(context).size.width * AppConfig.defaultBatteryPosition.dx - 30,
              top: MediaQuery.of(context).size.height * AppConfig.defaultBatteryPosition.dy,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.battery_std,
                      color: AppConfig.alwaysOnTextColor,
                      size: 20,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '85%', // Placeholder - will be dynamic
                      style: TextStyle(
                        color: AppConfig.alwaysOnTextColor,
                        fontSize: 16,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            // Tap hint (very dim)
            Positioned(
              bottom: 50,
              left: 0,
              right: 0,
              child: Center(
                child: Text(
                  'Tap to close',
                  style: TextStyle(
                    color: AppConfig.alwaysOnTextColor.withValues(alpha: 0.3),
                    fontSize: 12,
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  String _formatTime(DateTime time) {
    final hour = time.hour.toString().padLeft(2, '0');
    final minute = time.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }
}