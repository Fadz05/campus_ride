import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'theme/app_theme.dart';

// Auth
import 'screens/auth/splash_screen.dart';
import 'screens/auth/onboarding_screen.dart';
import 'screens/auth/login_screen.dart';
import 'screens/auth/register_screen.dart';

// Rider
import 'screens/rider/rider_home_screen.dart';
import 'screens/rider/booking_screen.dart';
import 'screens/rider/payment_screen.dart';

// Driver (placeholder)
import 'screens/driver/driver_home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.dark,
  ));

  runApp(const CampusRideApp());
}

class CampusRideApp extends StatelessWidget {
  const CampusRideApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CampusRide',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: '/',
      routes: {
        // Auth
        '/':             (_) => const SplashScreen(),
        '/onboarding':   (_) => const OnboardingScreen(),
        '/login':        (_) => const LoginScreen(),
        '/register':     (_) => const RegisterScreen(),

        // Rider
        '/rider/home':    (_) => const RiderHomeScreen(),
        '/rider/booking': (_) => const BookingScreen(),
        '/rider/payment': (_) => const PaymentScreen(),

        // Driver (partner replaces the placeholder)
        '/driver/home':   (_) => const DriverHomeScreen(),
      },
    );
  }
}