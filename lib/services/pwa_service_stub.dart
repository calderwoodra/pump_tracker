// Stub implementation for non-web platforms

bool canInstallPwa() => false;

bool isStandalonePwa() => false;

Future<bool> triggerPwaInstall() async => false;

void setInstallReadyCallback(void Function() callback) {}

void setInstalledCallback(void Function() callback) {}
