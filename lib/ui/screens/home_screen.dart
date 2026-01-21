import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../services/pwa_service.dart';
import '../providers/settings_provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final pwaService = PwaService();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pump Tracker'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Column(
        children: [
          // PWA Install Banner
          if (pwaService.showInstallBanner)
            ListenableBuilder(
              listenable: pwaService,
              builder: (context, _) {
                if (!pwaService.showInstallBanner) {
                  return const SizedBox.shrink();
                }
                return MaterialBanner(
                  content: const Text('Install this app for offline use'),
                  leading: const Icon(Icons.install_mobile),
                  actions: [
                    TextButton(
                      onPressed: pwaService.dismissBanner,
                      child: const Text('DISMISS'),
                    ),
                    if (pwaService.canInstall)
                      FilledButton(
                        onPressed: pwaService.promptInstall,
                        child: const Text('INSTALL'),
                      ),
                  ],
                );
              },
            ),
          // Main content
          Expanded(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.flutter_dash,
                    size: 100,
                    color: Colors.blue,
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Welcome!',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 16),
                  Consumer<SettingsProvider>(
                    builder: (context, settings, _) {
                      return Text(
                        'Settings initialized: ${settings.initialized}',
                        style: Theme.of(context).textTheme.bodyLarge,
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
