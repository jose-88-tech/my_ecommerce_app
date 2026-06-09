import 'package:flutter/material.dart';
import 'package:my_app/providers/auth_provider.dart';
import 'package:my_app/routes/app_routes.dart';
import 'package:my_app/utils/app_theme.dart';
import 'package:my_app/widgets/custom_button.dart';
import 'package:provider/provider.dart';

class GatewayScreen extends StatelessWidget {
  const GatewayScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          TextButton(
            onPressed: () async {
              await context.read<AuthProvider>().loginAsGuest();
              if (context.mounted) {
                Navigator.pushReplacementNamed(context, AppRoutes.home);
              }
            },
            child: const Text(
              'Browse as Guest',
              style: TextStyle(color: AppTheme.accentSky),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.blur_on,
              size: 100,
              color: AppTheme.accentSky,
            ),
            const SizedBox(height: 24),
            Text(
              'Orbit Marketplace',
              style: Theme.of(context).textTheme.headlineLarge,
            ),
            const SizedBox(height: 12),
            const Text(
              'Your galactic portal to premium e-commerce.',
              textAlign: TextAlign.center,
              style: TextStyle(color: AppTheme.mutedLabel, fontSize: 16),
            ),
            const SizedBox(height: 60),
            CustomButton(
              text: 'Sign In with Account',
              onPressed: () => Navigator.pushNamed(context, AppRoutes.login),
            ),
            const SizedBox(height: 16),
            OutlinedButton(
              onPressed: () => Navigator.pushNamed(context, AppRoutes.register),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(double.infinity, 54),
                side: const BorderSide(color: AppTheme.accentSky),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text(
                'Create New Account',
                style: TextStyle(color: AppTheme.accentSky, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
