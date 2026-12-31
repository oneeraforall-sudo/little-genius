import 'package:flutter/material.dart';

import 'app_state.dart';
import 'screens.dart';

export 'app_state.dart' show AppState;
export 'screens.dart' show LittleGeniusApp;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final state = await AppState.load();
  runApp(LittleGeniusApp(state: state));
}
