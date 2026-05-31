// ===================================================
// OWNER: SHARED MODULE
//
// App shell and route registration for all workspace features.
// Person 3 adds the face workspace routes here.
// ===================================================
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import 'core/constants/app_routes.dart';
import 'core/theme/app_theme.dart';
import 'firebase_options.dart';
import 'features/face_workspace/screens/selfie_camera_screen.dart';
import 'presentation/screens/admin/admin_dashboard_screen.dart';
import 'presentation/screens/dashboard/dashboard_screen.dart';
import 'presentation/screens/face/face_failed_screen.dart';
import 'presentation/screens/face/face_success_screen.dart';
import 'presentation/screens/history/history_screen.dart';
import 'presentation/screens/login/login_screen.dart';
import 'presentation/screens/notification/notification_screen.dart';
import 'presentation/screens/payslip/payslip_screen.dart';
import 'presentation/screens/profile/profile_screen.dart';
import 'presentation/screens/splash/splash_screen.dart';
import 'presentation/providers/dashboard_provider.dart';
import 'presentation/providers/history_provider.dart';
import 'presentation/providers/profile_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  final providers = <SingleChildWidget>[
    ChangeNotifierProvider(create: (_) => DashboardProvider()),
    ChangeNotifierProvider(create: (_) => HistoryProvider()),
    ChangeNotifierProvider(create: (_) => ProfileProvider()),
  ];
  runApp(
    providers.isEmpty
        ? const HadirMokApp()
        : MultiProvider(providers: providers, child: const HadirMokApp()),
  );
}

class HadirMokApp extends StatelessWidget {
  const HadirMokApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'HadirMok',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: AppRoutes.splash,
      routes: {
        AppRoutes.splash: (_) => const SplashScreen(),
        AppRoutes.login: (_) => const LoginScreen(),
        AppRoutes.dashboard: (_) => const DashboardScreen(),
        AppRoutes.adminDashboard: (_) => const AdminDashboardScreen(),
        AppRoutes.history: (_) => const HistoryScreen(),
        AppRoutes.notification: (_) => const NotificationScreen(),
        AppRoutes.profile: (_) => const ProfileScreen(),
        AppRoutes.payslip: (_) => const PayslipScreen(),
        AppRoutes.faceSelfieCamera: (_) => const SelfieCameraScreen(),
        AppRoutes.faceSuccess: (_) => const FaceSuccessScreen(),
        AppRoutes.faceFailed: (_) => const FaceFailedScreen(),
      },
    );
  }
}
