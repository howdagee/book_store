import 'package:flutter/material.dart';
import 'package:book_store/core/navigation/url_strategy/url_strategy.dart';
import 'package:book_store/startup/startup_view.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  configureUrlStrategy();
  runApp(const StartupView());
}
