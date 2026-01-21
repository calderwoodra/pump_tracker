import 'dart:js_interop';

@JS('canInstallPwa')
external bool _canInstallPwa();

@JS('isStandalonePwa')
external bool _isStandalonePwa();

@JS('triggerPwaInstall')
external JSPromise<JSBoolean> _triggerPwaInstall();

bool canInstallPwa() {
  try {
    return _canInstallPwa();
  } catch (_) {
    return false;
  }
}

bool isStandalonePwa() {
  try {
    return _isStandalonePwa();
  } catch (_) {
    return false;
  }
}

Future<bool> triggerPwaInstall() async {
  try {
    final result = await _triggerPwaInstall().toDart;
    return result.toDart;
  } catch (_) {
    return false;
  }
}

void setInstallReadyCallback(void Function() callback) {
  _setFlutterPwaInstallReady(callback.toJS);
}

void setInstalledCallback(void Function() callback) {
  _setFlutterPwaInstalled(callback.toJS);
}

@JS('Object.defineProperty')
external void _defineProperty(JSObject obj, String name, JSObject descriptor);

void _setFlutterPwaInstallReady(JSFunction callback) {
  final descriptor = <String, dynamic>{
    'value': callback,
    'writable': true,
  }.jsify() as JSObject;
  _defineProperty(globalContext, 'flutterPwaInstallReady', descriptor);
}

void _setFlutterPwaInstalled(JSFunction callback) {
  final descriptor = <String, dynamic>{
    'value': callback,
    'writable': true,
  }.jsify() as JSObject;
  _defineProperty(globalContext, 'flutterPwaInstalled', descriptor);
}
