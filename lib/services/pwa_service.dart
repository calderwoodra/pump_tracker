import 'package:flutter/foundation.dart';
import 'pwa_service_stub.dart'
    if (dart.library.js_interop) 'pwa_service_web.dart' as platform;

/// Service for handling PWA installation prompts.
class PwaService extends ChangeNotifier {
  static final PwaService _instance = PwaService._internal();
  factory PwaService() => _instance;

  bool _canInstall = false;
  bool _isStandalone = false;
  bool _dismissed = false;

  bool get canInstall => _canInstall && !_isStandalone;
  bool get isStandalone => _isStandalone;
  bool get isWeb => kIsWeb;
  bool get showInstallBanner => kIsWeb && !_isStandalone && !_dismissed;

  void dismissBanner() {
    _dismissed = true;
    notifyListeners();
  }

  PwaService._internal() {
    _initialize();
  }

  void _initialize() {
    _isStandalone = platform.isStandalonePwa();
    _canInstall = platform.canInstallPwa();

    platform.setInstallReadyCallback(() {
      _canInstall = true;
      notifyListeners();
    });

    platform.setInstalledCallback(() {
      _canInstall = false;
      _isStandalone = true;
      notifyListeners();
    });
  }

  Future<bool> promptInstall() async {
    if (!_canInstall) return false;
    final accepted = await platform.triggerPwaInstall();
    if (accepted) {
      _canInstall = false;
      notifyListeners();
    }
    return accepted;
  }
}
