import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

// ─────────────────────────────────────────────────────────────────────────────
// PLACEHOLDER — This screen is for your PARTNER to complete.
// They need to build:
//   1. driver_home_screen.dart   (this file — dashboard with today's bookings)
//   2. create_ride_screen.dart   (form to post a new ride)
//   3. passenger_list_screen.dart (list of riders per ride)
//   4. tap_inout_screen.dart     (AFC tap-in / tap-out buttons)
//   5. earnings_screen.dart      (earnings summary)
// ─────────────────────────────────────────────────────────────────────────────

class DriverHomeScreen extends StatelessWidget {
  const DriverHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              color: AppTheme.surface,
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Welcome, Driver!',
                            style: Theme.of(context).textTheme.bodyMedium),
                        Text('CampusRide',
                            style: Theme.of(context)
                                .textTheme
                                .headlineLarge
                                ?.copyWith(color: AppTheme.driverColor)),
                      ],
                    ),
                  ),
                  CircleAvatar(
                    radius: 22,
                    backgroundColor:
                        AppTheme.driverColor.withOpacity(0.15),
                    child: const Icon(Icons.drive_eta_rounded,
                        color: AppTheme.driverColor),
                  ),
                ],
              ),
            ),

            // Body
            Expanded(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(32),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(28),
                        decoration: BoxDecoration(
                          color: AppTheme.driverColor.withOpacity(0.1),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.construction_rounded,
                            size: 56, color: AppTheme.driverColor),
                      ),
                      const SizedBox(height: 24),
                      Text('Driver Side — Coming Soon',
                          style: Theme.of(context)
                              .textTheme
                              .headlineMedium
                              ?.copyWith(color: AppTheme.driverColor),
                          textAlign: TextAlign.center),
                      const SizedBox(height: 12),
                      Text(
                        'This section is assigned to your partner.\n\n'
                        'Files to build:\n'
                        '• driver_home_screen.dart\n'
                        '• create_ride_screen.dart\n'
                        '• passenger_list_screen.dart\n'
                        '• tap_inout_screen.dart\n'
                        '• earnings_screen.dart',
                        style: Theme.of(context).textTheme.bodyMedium,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 32),
                      OutlinedButton.icon(
                        onPressed: () => Navigator.pushReplacementNamed(
                            context, '/login'),
                        icon: const Icon(Icons.logout_rounded,
                            color: AppTheme.error),
                        label: const Text('Sign Out',
                            style: TextStyle(color: AppTheme.error)),
                        style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: AppTheme.error)),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}