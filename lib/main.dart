import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'screens/splash_screen.dart';
import 'services/local_storage_service.dart';
import 'theme/app_colors.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);
  final storage = LocalStorageService();
  runApp(DigiLockerApp(storage: storage));
}

class DigiLockerApp extends StatelessWidget {
  const DigiLockerApp({super.key, required this.storage});

  final LocalStorageService storage;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DigiLocker',
      debugShowCheckedModeBanner: false,
      scrollBehavior: const MaterialScrollBehavior().copyWith(
        dragDevices: {
          PointerDeviceKind.touch,
          PointerDeviceKind.mouse,
          PointerDeviceKind.trackpad,
        },
      ),
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primaryPurple,
          primary: AppColors.primaryPurple,
        ),
        scaffoldBackgroundColor: Colors.white,
        platform: TargetPlatform.iOS,
      ),
      builder: (context, child) {
        if (!kIsWeb || child == null) return child ?? const SizedBox.shrink();
        final size = MediaQuery.sizeOf(context);
        if (size.width <= 520) return child;
        final frameHeight = (size.height - 32).clamp(680.0, 852.0);
        // Keep iPhone 16 proportions when previewed in a wide desktop Chrome tab.
        return ColoredBox(
          color: const Color(0xFF141122),
          child: Center(
            child: Container(
              width: 393,
              height: frameHeight,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(36),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.45),
                    blurRadius: 32,
                    offset: const Offset(0, 12),
                  ),
                ],
              ),
              clipBehavior: Clip.antiAlias,
              child: MediaQuery(
                data: MediaQuery.of(context).copyWith(
                  size: Size(393, frameHeight),
                ),
                child: child,
              ),
            ),
          ),
        );
      },
      home: SplashScreen(storage: storage),
    );
  }
}
