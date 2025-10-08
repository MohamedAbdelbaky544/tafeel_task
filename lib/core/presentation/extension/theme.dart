import 'package:flutter/material.dart';
import 'package:tafeel_task/core/presentation/themes/app_color_scheme.dart';
import 'package:tafeel_task/core/presentation/themes/app_theme.dart';

extension ThemeApp on BuildContext {
  bool get isDarkMode => Theme.of(this).brightness == Brightness.dark;

  ThemeData get theme => Theme.of(this);

  AppColorScheme get appColor => Theme.of(this).appColors;

  ColorScheme get colorScheme => Theme.of(this).colorScheme;

  /// Gets the current text theme
  TextTheme get textTheme => Theme.of(this).textTheme;

  /// Quick access to primary colors
  Color get primaryColor => Theme.of(this).colorScheme.primary;
  Color get secondaryColor => Theme.of(this).colorScheme.secondary;
  Color get backgroundColor => Theme.of(this).scaffoldBackgroundColor;
  Color get surface => Theme.of(this).scaffoldBackgroundColor;
  Color get surfaceColor => Theme.of(this).colorScheme.surface;
}
