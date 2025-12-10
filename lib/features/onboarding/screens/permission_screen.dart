import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'dart:io';

class PermissionScreen extends StatefulWidget {
  const PermissionScreen({super.key});

  @override
  State<PermissionScreen> createState() => _PermissionScreenState();
}

class _PermissionScreenState extends State<PermissionScreen> {
  bool _isChecking = false;
  bool _hasPermission = false;

  @override
  void initState() {
    super.initState();
    _checkPermissionStatus();
  }

  Future<void> _checkPermissionStatus() async {
    setState(() => _isChecking = true);

    // Note: Android's NotificationListenerService is a special permission that:
    // 1. Cannot be requested via standard Android permission dialogs
    // 2. Must be manually enabled by the user in Settings > Apps > Permissions > Notification Access
    // 3. This is by design - Android makes this a conscious, manual action for privacy
    
    // We assume the user hasn't granted it until they return from settings
    await Future.delayed(const Duration(milliseconds: 500));

    setState(() {
      _isChecking = false;
      _hasPermission = false; // Always show permission request first
    });
  }

  Future<void> _requestPermission() async {
    if (Platform.isAndroid) {
      // Open notification listener settings
      await openAppSettings();

      // Show a dialog with instructions
      if (mounted) {
        _showInstructionsDialog();
      }
    }
  }

  void _showInstructionsDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Enable Notification Access'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('To use Ethical Notifications Guard, please:'),
            SizedBox(height: 16),
            Text('1. Find "Ethical Notifications Guard" in the list'),
            SizedBox(height: 8),
            Text('2. Toggle the switch to ON'),
            SizedBox(height: 8),
            Text('3. Confirm the permission dialog'),
            SizedBox(height: 8),
            Text('4. Return to this app'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _checkPermissionStatus();
            },
            child: const Text('Done'),
          ),
        ],
      ),
    );
  }

  void _continueToApp() {
    // Navigate to main app (dashboard)
    Navigator.pushReplacementNamed(context, '/dashboard');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight:
                    MediaQuery.of(context).size.height -
                    MediaQuery.of(context).padding.top -
                    MediaQuery.of(context).padding.bottom -
                    48,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // App icon placeholder
                      Icon(
                        Icons.notifications_off_rounded,
                        size: 120,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                      const SizedBox(height: 32),
                      // Title
                      Text(
                        'Welcome to\nEthical Notifications Guard',
                        style: Theme.of(context).textTheme.headlineMedium
                            ?.copyWith(fontWeight: FontWeight.bold),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 16),
                      // Subtitle
                      Text(
                        'Reclaim your attention. Filter noise. Stay focused.',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: Colors.grey[600],
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 32),
                      // Feature cards
                      _buildFeatureCard(
                        context,
                        icon: Icons.privacy_tip_outlined,
                        title: 'Privacy by Design',
                        description:
                            'All filtering happens on your device. No cloud. No tracking. No data collection.',
                      ),
                      const SizedBox(height: 12),
                      _buildFeatureCard(
                        context,
                        icon: Icons.eco_outlined,
                        title: 'Green Software',
                        description:
                            'Reduces battery drain by filtering unnecessary notifications before they wake your phone.',
                      ),
                      const SizedBox(height: 12),
                      _buildFeatureCard(
                        context,
                        icon: Icons.psychology_outlined,
                        title: 'Responsible AI',
                        description:
                            'You control what matters. Transparent filtering. No manipulation.',
                      ),
                      const SizedBox(height: 24),
                      // Permission explanation
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.blue.shade50,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.blue.shade200),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  Icons.info_outline,
                                  color: Colors.blue.shade700,
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    'Notification Access Permission',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.blue.shade900,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Text(
                              'Why Android makes this manual:',
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 13,
                                color: Colors.blue.shade800,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              '• This is a system-level permission that Android protects carefully\n'
                              '• You must manually enable it in Settings to prevent apps from secretly monitoring notifications\n'
                              '• We process everything on your device—no data leaves your phone\n'
                              '• You can revoke this permission anytime',
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.blue.shade800,
                                height: 1.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  // Bottom buttons
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 24),
                      if (_isChecking)
                        const Center(child: CircularProgressIndicator())
                      else if (_hasPermission)
                        FilledButton(
                          onPressed: _continueToApp,
                          style: FilledButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                          ),
                          child: const Text('Continue to App'),
                        )
                      else
                        FilledButton(
                          onPressed: _requestPermission,
                          style: FilledButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                          ),
                          child: const Text('Grant Notification Access'),
                        ),
                      const SizedBox(height: 12),
                      TextButton(
                        onPressed: _continueToApp,
                        child: const Text('Skip for now (Testing)'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFeatureCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Theme.of(context).colorScheme.primary, size: 28),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: TextStyle(fontSize: 14, color: Colors.grey.shade700),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
