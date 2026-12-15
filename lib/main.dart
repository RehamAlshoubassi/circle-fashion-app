import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'app.dart';
import 'core/theme/app_theme.dart';
import 'data/local_storage.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  //white status bar
  SystemChrome.setSystemUIOverlayStyle(AppTheme.statusBar);
  final storage = await LocalStorage.open();
  runApp(CircleApp(storage: storage));
}
