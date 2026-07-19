import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/app.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // NOTE: Firebase / AdMob initialization will be wired up here once the
  // platform config files (google-services.json / GoogleService-Info.plist)
  // and the AdMob application IDs are added. See requirements §7 and §9.

  runApp(
    const ProviderScope(
      child: PictureHelperApp(),
    ),
  );
}
