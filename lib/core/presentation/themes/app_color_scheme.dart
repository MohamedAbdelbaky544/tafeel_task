import 'package:flutter/material.dart';
import 'package:tafeel_task/core/presentation/themes/material_colors.dart';

abstract class AppColorScheme {
  Brightness get brightness;
  MaterialTextColor get textColor;
  Color get primary => const Color(0xFF0E69AA);
  Color get infoBlue => const Color(0xFF0E69AA);
  Color get secondary => const Color(0xFF92CD92);
  Color get background => const Color(0xFFFFFFFF);
  Color get darkGrey => const Color(0xFF2A2F39);
  Color get mediumGrey => const Color(0xFF6B7280);
  Color get lightGrey => const Color(0xFF9CA3AF);
  Color get surfaceGray => const Color(0xFFF9FAFB);
  Color get divider => const Color(0xFFE5E7EB);
  Color get successGreen => const Color(0xFF10B981);
  Color get errorRed => const Color(0xFFEF4444);
  Color get warningOrange => const Color(0xFFCD6E00);
  Color get surface => background;
  Color get whiteColor => Colors.white;
  Color get blackColor => Colors.black;

  // get warningOrange => null;
}

class AppLightColors extends AppColorScheme {
  @override
  Brightness get brightness => Brightness.light;

  @override
  MaterialTextColor get textColor =>
      const MaterialTextColor(0xFF2A2F39, <TextColor, Color>{
        TextColor.black: Color(0xFF2A2F39),
        TextColor.white: Colors.white,
        TextColor.blue: Color(0xFF0E69AA),
        TextColor.darkGrey: Color(0xFF6B7280),
        TextColor.grey: Color(0xFF9CA3AF),
      });
}

class AppDarkColors extends AppColorScheme {
  @override
  Brightness get brightness => Brightness.dark;

  @override
  Color get background => const Color(0xFF121212);
  @override
  Color get darkGrey => const Color(0xDEFFFFFF);
  @override
  Color get mediumGrey => const Color(0x99FFFFFF);
  @override
  Color get lightGrey => const Color(0x61FFFFFF);
  @override
  Color get surfaceGray => const Color(0xFF121212);
  @override
  Color get divider => const Color(0x1FFFFFFF);

  @override
  MaterialTextColor get textColor =>
      const MaterialTextColor(0xffffffffff, <TextColor, Color>{
        TextColor.black: Colors.black,
        TextColor.white: Colors.white,
        TextColor.blue: Color(0xffFFC268),
        TextColor.darkGrey: Color(0x99FFFFFF),
        TextColor.grey: Color(0x61FFFFFF),
      });
}
