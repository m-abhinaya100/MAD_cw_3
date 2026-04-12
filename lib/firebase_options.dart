// This is a placeholder so the project compiles before you run:
//   dart pub global activate flutterfire_cli
//   flutterfire configure
// That command overwrites this file with real values from your Firebase project.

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

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSy0000000000000000000000000000000',
    appId: '1:000000000000:web:000000000000000000000',
    messagingSenderId: '000000000000',
    projectId: 'task-manager-placeholder',
    authDomain: 'task-manager-placeholder.firebaseapp.com',
    storageBucket: 'task-manager-placeholder.firebasestorage.app',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSy0000000000000000000000000000000',
    appId: '1:000000000000:android:000000000000000000000',
    messagingSenderId: '000000000000',
    projectId: 'task-manager-placeholder',
    storageBucket: 'task-manager-placeholder.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSy0000000000000000000000000000000',
    appId: '1:000000000000:ios:000000000000000000000',
    messagingSenderId: '000000000000',
    projectId: 'task-manager-placeholder',
    storageBucket: 'task-manager-placeholder.firebasestorage.app',
    iosBundleId: 'com.example.taskManager',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSy0000000000000000000000000000000',
    appId: '1:000000000000:ios:000000000000000000001',
    messagingSenderId: '000000000000',
    projectId: 'task-manager-placeholder',
    storageBucket: 'task-manager-placeholder.firebasestorage.app',
    iosBundleId: 'com.example.taskManager',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSy0000000000000000000000000000000',
    appId: '1:000000000000:web:000000000000000000001',
    messagingSenderId: '000000000000',
    projectId: 'task-manager-placeholder',
    authDomain: 'task-manager-placeholder.firebaseapp.com',
    storageBucket: 'task-manager-placeholder.firebasestorage.app',
  );

  static const FirebaseOptions linux = FirebaseOptions(
    apiKey: 'AIzaSy0000000000000000000000000000000',
    appId: '1:000000000000:web:000000000000000000002',
    messagingSenderId: '000000000000',
    projectId: 'task-manager-placeholder',
    authDomain: 'task-manager-placeholder.firebaseapp.com',
    storageBucket: 'task-manager-placeholder.firebasestorage.app',
  );
}
