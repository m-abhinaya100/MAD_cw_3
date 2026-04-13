// Generated from `android/app/google-services.json` and
// `ios/Runner/GoogleService-Info.plist` after `flutterfire configure` stopped
// early. Re-run `flutterfire configure` (after `sudo gem install xcodeproj` if
// needed) to refresh all platforms from the CLI.

import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        return macos;
      case TargetPlatform.windows:
        return windows;
      case TargetPlatform.linux:
        return linux;
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyANME9Y4UegOfhM-cXFTbuJBnl42K94su4',
    appId: '1:288905931874:android:84e3b581edad2438f7753b',
    messagingSenderId: '288905931874',
    projectId: 'cw03-1c1e7',
    storageBucket: 'cw03-1c1e7.firebasestorage.app',
  );

  /// From `android/app/google-services.json`

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyCyjAAAHn7oWp0_iGcQaBVakodEFmzmSEU',
    appId: '1:288905931874:ios:0ab2644955b6baa8f7753b',
    messagingSenderId: '288905931874',
    projectId: 'cw03-1c1e7',
    storageBucket: 'cw03-1c1e7.firebasestorage.app',
    iosBundleId: 'com.example.taskManager',
  );

  /// From `ios/Runner/GoogleService-Info.plist`

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyCyjAAAHn7oWp0_iGcQaBVakodEFmzmSEU',
    appId: '1:288905931874:ios:0ab2644955b6baa8f7753b',
    messagingSenderId: '288905931874',
    projectId: 'cw03-1c1e7',
    storageBucket: 'cw03-1c1e7.firebasestorage.app',
    iosBundleId: 'com.example.taskManager',
  );

  /// macOS uses the same Firebase iOS-style options pattern as FlutterFire.

  /// Web / Windows / Linux: run `flutterfire configure` again to fill these

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyD8X41zediXAx__20yUStcHop9txXNUhBw',
    appId: '1:288905931874:web:27a4ee390727e0a8f7753b',
    messagingSenderId: '288905931874',
    projectId: 'cw03-1c1e7',
    authDomain: 'cw03-1c1e7.firebaseapp.com',
    storageBucket: 'cw03-1c1e7.firebasestorage.app',
  );

  /// from the Firebase console if `flutter run` on web/desktop fails.

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyD8X41zediXAx__20yUStcHop9txXNUhBw',
    appId: '1:288905931874:web:53a6a4d47704a556f7753b',
    messagingSenderId: '288905931874',
    projectId: 'cw03-1c1e7',
    authDomain: 'cw03-1c1e7.firebaseapp.com',
    storageBucket: 'cw03-1c1e7.firebasestorage.app',
  );

  static const FirebaseOptions linux = FirebaseOptions(
    apiKey: 'AIzaSyANME9Y4UegOfhM-cXFTbuJBnl42K94su4',
    appId: '1:288905931874:web:000000000000000000002',
    messagingSenderId: '288905931874',
    projectId: 'cw03-1c1e7',
    authDomain: 'cw03-1c1e7.firebaseapp.com',
    storageBucket: 'cw03-1c1e7.firebasestorage.app',
  );
}