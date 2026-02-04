import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'src/presentation/providers/overlay_provider.dart';
import 'src/presentation/providers/settings_provider.dart';
import 'src/presentation/providers/battery_provider.dart';
import 'src/presentation/providers/floating_button_provider.dart';
import 'src/data/services/overlay_service_impl.dart';
import 'src/data/services/auth_service_impl.dart';
import 'src/data/services/battery_service_impl.dart';
import 'src/data/services/floating_button_service_impl.dart';
import 'src/presentation/screens/home_screen.dart';
import 'utils/app_config.dart';

void main() {
  runApp(const BlackScreenApp());
}

class BlackScreenApp extends StatelessWidget {
  const BlackScreenApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Create services
    final overlayService = OverlayServiceImpl();
    final floatingButtonService = FloatingButtonServiceImpl();
    
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (context) => OverlayProvider(overlayService),
        ),
        ChangeNotifierProvider(
          create: (context) => SettingsProvider(AuthServiceImpl()),
        ),
        ChangeNotifierProvider(
          create: (context) => BatteryProvider(BatteryServiceImpl()),
        ),
        ChangeNotifierProvider(
          create: (context) => FloatingButtonProvider(floatingButtonService),
        ),
      ],
      child: MaterialApp(
        title: AppConfig.appName,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.blue,
            brightness: Brightness.dark,
          ),
          useMaterial3: true,
        ),
        home: AppIntegrationWrapper(
          overlayService: overlayService,
          floatingButtonService: floatingButtonService,
        ),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}

/// Wrapper widget to handle service integration
class AppIntegrationWrapper extends StatefulWidget {
  final OverlayServiceImpl overlayService;
  final FloatingButtonServiceImpl floatingButtonService;

  const AppIntegrationWrapper({
    super.key,
    required this.overlayService,
    required this.floatingButtonService,
  });

  @override
  State<AppIntegrationWrapper> createState() => _AppIntegrationWrapperState();
}

class _AppIntegrationWrapperState extends State<AppIntegrationWrapper> {
  @override
  void initState() {
    super.initState();
    // Set up the integration after the widget tree is built
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _setupIntegration();
    });
  }

  void _setupIntegration() {
    // Set up the integration: floating button tap toggles overlay
    widget.floatingButtonService.setOnButtonTap(() {
      final overlayProvider = context.read<OverlayProvider>();
      overlayProvider.toggleOverlay();
    });
  }

  @override
  Widget build(BuildContext context) {
    return const HomeScreen();
  }
}