import 'package:flutter/material.dart';
import 'package:tafeel_task/app.dart';
import 'package:tafeel_task/injection.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureInjection();
  runApp(const App());
}
