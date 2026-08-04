import 'package:flutter/material.dart';

/// One shared, app-wide light/dark switch. The Settings screen writes to
/// it; app.dart listens and rebuilds the whole MaterialApp when it changes.
final ValueNotifier<ThemeMode> themeModeNotifier = ValueNotifier(ThemeMode.light);