import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart' show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) throw UnsupportedError('Web Firebase options are not configured.');
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      default:
        throw UnsupportedError('Firebase is configured for Android only.');
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyC2yxQGWIhvMYQp6ruT06de9-q2VH6-Ssc',
    appId: '1:890049862474:android:dfd86ba44924c9e2e47fb3',
    messagingSenderId: '890049862474',
    projectId: 'ff-max-headshot-pro',
    storageBucket: 'ff-max-headshot-pro.firebasestorage.app',
  );
}
