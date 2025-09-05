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
    apiKey: 'AIzaSyBSdkPaJ4G8eGU1CTdLHNAJ0JgQ1ehM7ao',
    appId: '1:417588312490:web:e6746875f0d5e97a1493d3',
    messagingSenderId: '417588312490',
    projectId: 'studeal-618a2',
    authDomain: 'studeal-618a2.firebaseapp.com',
    storageBucket: 'studeal-618a2.firebasestorage.app',
    measurementId: 'G-QRLQK9PTCM',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyCLhWg2rOfj4JkKaz3YvaVc8LynWR_PSbE',
    appId: '1:417588312490:android:a50bc9194c3d04a11493d3',
    messagingSenderId: '417588312490',
    projectId: 'studeal-618a2',
    storageBucket: 'studeal-618a2.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyDFw6crDHB9eVHFeO-hjdrVKQeO8xl9o90',
    appId: '1:417588312490:ios:11f10a8c63d41dd81493d3',
    messagingSenderId: '417588312490',
    projectId: 'studeal-618a2',
    storageBucket: 'studeal-618a2.firebasestorage.app',
    iosBundleId: 'com.example.studeal',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyDFw6crDHB9eVHFeO-hjdrVKQeO8xl9o90',
    appId: '1:417588312490:ios:11f10a8c63d41dd81493d3',
    messagingSenderId: '417588312490',
    projectId: 'studeal-618a2',
    storageBucket: 'studeal-618a2.firebasestorage.app',
    iosBundleId: 'com.example.studeal',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyBSdkPaJ4G8eGU1CTdLHNAJ0JgQ1ehM7ao',
    appId: '1:417588312490:web:34888247472a18231493d3',
    messagingSenderId: '417588312490',
    projectId: 'studeal-618a2',
    authDomain: 'studeal-618a2.firebaseapp.com',
    storageBucket: 'studeal-618a2.firebasestorage.app',
    measurementId: 'G-4Y0K5ZS89Y',
  );
}
