import 'package:flutter/material.dart';
import 'package:notifications_guard/core/services/notification_handler.dart';
import 'package:notifications_guard/features/onboarding/screens/permission_screen.dart';
import 'package:notifications_guard/features/dashboard/screens/dashboard_screen.dart';

void main() {
  // Initialize MethodChannel to receive notifications from Android
  WidgetsFlutterBinding.ensureInitialized();
  initializeMethodChannel();

  runApp(const EthicalNotificationsGuardApp());
}

class EthicalNotificationsGuardApp extends StatelessWidget {
  const EthicalNotificationsGuardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ethical Notifications Guard',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      themeMode: ThemeMode.system,
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const PermissionScreen(),
        '/dashboard': (context) => const DashboardScreen(),
      },
    );
  }
}
