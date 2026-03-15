import 'package:book_me/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (e) {
    // Firebase pas encore configure — l'app continue sans auth
    debugPrint('Firebase init skipped: $e');
  }
  runApp(const ProviderScope(child: BookMeApp()));
}
