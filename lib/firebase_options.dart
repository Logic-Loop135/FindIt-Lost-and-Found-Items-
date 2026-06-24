
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

/// Default [FirebaseOptions] for use with your Firebase apps.
///
/// Example:
/// ```dart
/// import 'firebase_options.dart';
/// // ...
/// await Firebase.initializeApp(
///   options: DefaultFirebaseOptions.currentPlatform,
/// );
/// ```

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
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for linux - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyAWVnLNCLZHeKsqCMPw5nS0rgMk1GpyJ78',
    appId: '1:709245560259:web:451b9d91cdb3ebaf004976',
    messagingSenderId: '709245560259',
    projectId: 'findit-lostfound',
    authDomain: 'findit-lostfound.firebaseapp.com',
    storageBucket: 'findit-lostfound.firebasestorage.app',
    measurementId: 'G-YZZXPBJT4M',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyBVAxigaCC3JuGDypFV8V_KqbbMgJF9Xy8',
    appId: '1:709245560259:android:b54e07668d3aff0b004976',
    messagingSenderId: '709245560259',
    projectId: 'findit-lostfound',
    storageBucket: 'findit-lostfound.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyCTLy4HlIGaSCB9K3m8lxpFBYMh2jz5ADI',
    appId: '1:709245560259:ios:96e92e76d1791812004976',
    messagingSenderId: '709245560259',
    projectId: 'findit-lostfound',
    storageBucket: 'findit-lostfound.firebasestorage.app',
    iosClientId: '709245560259-2o6f5uh90hq9b2l96rf0h2v1knbnbd49.apps.googleusercontent.com',
    iosBundleId: 'com.example.project1',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyCTLy4HlIGaSCB9K3m8lxpFBYMh2jz5ADI',
    appId: '1:709245560259:ios:96e92e76d1791812004976',
    messagingSenderId: '709245560259',
    projectId: 'findit-lostfound',
    storageBucket: 'findit-lostfound.firebasestorage.app',
    iosBundleId: 'com.example.project1',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyAWVnLNCLZHeKsqCMPw5nS0rgMk1GpyJ78',
    appId: '1:709245560259:web:471411ee1cf30bab004976',
    messagingSenderId: '709245560259',
    projectId: 'findit-lostfound',
    authDomain: 'findit-lostfound.firebaseapp.com',
    storageBucket: 'findit-lostfound.firebasestorage.app',
    measurementId: 'G-RX1NRLHPNZ',
  );
}