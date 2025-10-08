import 'package:flutter/material.dart';
import 'package:tafeel_task/core/presentation/themes/app_color_scheme.dart';

class AppTheme {
  final AppColorScheme _appColorScheme;

  AppTheme(this._appColorScheme);
  AppColorScheme get appColorScheme => _appColorScheme;
  static final Color primaryBlue = AppLightColors().primary;
  static final Color successGreen = AppLightColors().successGreen;
  static final Color errorRed = AppLightColors().errorRed;
  static final Color primaryGreen = AppLightColors().secondary;
  static final AppTheme light = AppTheme(AppLightColors());
  static final AppTheme dark = AppTheme(AppDarkColors());
  static final ThemeData lightTheme = light.getThemeData();
  static final ThemeData darkTheme = dark.getThemeData();

  static final Color backgroundWhite = AppLightColors().background;
  static final Color borderSubtle = AppLightColors().divider;
  static final Color textDark = AppLightColors().darkGrey;
  static final Color textMedium = AppLightColors().mediumGrey;
  static final Color textLight = AppLightColors().lightGrey;
  static final Color surfaceGray = AppLightColors().surfaceGray;

  ThemeData getThemeData() {
    return ThemeData(
      useMaterial3: true,
      brightness: appColorScheme.brightness,
      scaffoldBackgroundColor: appColorScheme.background,
      fontFamily: 'Inter',
      dividerColor: appColorScheme.divider,
      cardColor: appColorScheme.surfaceGray,
      colorScheme: ColorScheme(
        brightness: appColorScheme.brightness,
        primary: appColorScheme.primary,
        onPrimary: appColorScheme.whiteColor,
        primaryContainer: appColorScheme.primary.withValues(alpha: 0.1),
        onPrimaryContainer: appColorScheme.primary,
        secondary: appColorScheme.secondary,
        onSecondary: appColorScheme.darkGrey,
        secondaryContainer: appColorScheme.background.withValues(alpha: 0.1),
        onSecondaryContainer: appColorScheme.background,
        tertiary: appColorScheme.successGreen,
        onTertiary: appColorScheme.background,
        error: appColorScheme.errorRed,
        onError: appColorScheme.background,
        surface: appColorScheme.background,
        onSurface: appColorScheme.darkGrey,
        onSurfaceVariant: appColorScheme.mediumGrey,
        outline: appColorScheme.divider,
        outlineVariant: appColorScheme.divider.withValues(alpha: 0.5),
        shadow: appColorScheme.darkGrey.withValues(alpha: 0.1),
        scrim: appColorScheme.darkGrey.withValues(alpha: 0.5),
        inverseSurface: appColorScheme.darkGrey,
        onInverseSurface: appColorScheme.background,
        inversePrimary: appColorScheme.primary.withValues(alpha: 0.8),
      ),

      appBarTheme: AppBarTheme(
        backgroundColor: appColorScheme.background,
        foregroundColor: appColorScheme.darkGrey,
        elevation: 0,
        shadowColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: appColorScheme.darkGrey,
          letterSpacing: -0.2,
        ),
        iconTheme: IconThemeData(color: appColorScheme.darkGrey, size: 24),
        actionsIconTheme: IconThemeData(
          color: appColorScheme.darkGrey,
          size: 24,
        ),
      ),

      cardTheme: CardThemeData(
        color: appColorScheme.background,
        elevation: 2.0,
        shadowColor: appColorScheme.darkGrey.withValues(alpha: 0.08),
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.0),
        ),
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      ),

      // Bottom navigation for healthcare app
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: appColorScheme.background,
        selectedItemColor: appColorScheme.secondary,
        unselectedItemColor: appColorScheme.mediumGrey,
        type: BottomNavigationBarType.fixed,
        elevation: 8,
        selectedLabelStyle: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.1,
        ),
        unselectedLabelStyle: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w400,
          letterSpacing: 0.1,
        ),
      ),

      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: appColorScheme.primary.withValues(alpha: 0.8),
        foregroundColor: appColorScheme.background,
        elevation: 4,
        focusElevation: 6,
        hoverElevation: 6,
        highlightElevation: 8,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          foregroundColor: appColorScheme.background,
          backgroundColor: appColorScheme.primary.withValues(alpha: 0.8),
          elevation: 0,
          shadowColor: Colors.transparent,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.0),
          ),
          textStyle: TextStyle(
            color: appColorScheme.background,
            fontSize: 16,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.1,
          ),
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: appColorScheme.primary.withValues(alpha: 0.8),
          backgroundColor: Colors.transparent,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          side: BorderSide(
            color: appColorScheme.primary.withValues(alpha: 0.8),
            width: 1.5,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.0),
          ),
          textStyle: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            letterSpacing: 0.1,
          ),
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: appColorScheme.primary.withValues(alpha: 0.8),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.0),
          ),
          textStyle: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            letterSpacing: 0.1,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        fillColor: appColorScheme.surfaceGray,
        filled: true,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide: BorderSide(color: appColorScheme.divider, width: 1),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide: BorderSide(color: appColorScheme.divider, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide: BorderSide(
            color: appColorScheme.primary.withValues(alpha: 0.8),
            width: 2,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide: BorderSide(
            color: appColorScheme.errorRed.withValues(alpha: 0.8),
            width: 1,
          ),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide: BorderSide(
            color: appColorScheme.errorRed.withValues(alpha: 0.8),
            width: 2,
          ),
        ),
        labelStyle: TextStyle(
          color: appColorScheme.mediumGrey,
          fontSize: 14,
          fontWeight: FontWeight.w400,
        ),
        hintStyle: TextStyle(
          color: appColorScheme.lightGrey,
          fontSize: 14,
          fontWeight: FontWeight.w400,
        ),
        errorStyle: TextStyle(
          color: appColorScheme.errorRed.withValues(alpha: 0.8),
          fontSize: 12,
          fontWeight: FontWeight.w400,
        ),
      ),

      textTheme: _buildTextTheme(),
      // Switch theme
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return appColorScheme.primary;
          }
          return appColorScheme.lightGrey;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return appColorScheme.primary.withValues(alpha: 0.3);
          }
          return appColorScheme.divider;
        }),
      ),

      // Checkbox theme
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return appColorScheme.primary;
          }
          return Colors.transparent;
        }),
        checkColor: WidgetStateProperty.all(appColorScheme.whiteColor),
        side: BorderSide(color: appColorScheme.divider, width: 2),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      ),

      // Radio theme
      radioTheme: RadioThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return appColorScheme.primary;
          }
          return appColorScheme.divider;
        }),
      ),

      // Progress indicator theme
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: appColorScheme.primary,
        linearTrackColor: appColorScheme.divider,
        circularTrackColor: appColorScheme.divider,
      ),

      // Slider theme
      sliderTheme: SliderThemeData(
        activeTrackColor: appColorScheme.primary,
        thumbColor: appColorScheme.primary,
        overlayColor: appColorScheme.primary.withValues(alpha: 0.2),
        inactiveTrackColor: appColorScheme.divider,
        trackHeight: 4,
      ),

      // Tab bar theme
      tabBarTheme: TabBarThemeData(
        labelColor: appColorScheme.primary,
        unselectedLabelColor: appColorScheme.mediumGrey,
        indicatorColor: appColorScheme.primary,
        indicatorSize: TabBarIndicatorSize.label,
        labelStyle: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.1,
        ),
        unselectedLabelStyle: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          letterSpacing: 0.1,
        ),
      ),

      // Tooltip theme
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(
          color: appColorScheme.blackColor.withValues(alpha: 0.9),
          borderRadius: BorderRadius.circular(8),
        ),
        textStyle: TextStyle(
          color: appColorScheme.whiteColor,
          fontSize: 12,
          fontWeight: FontWeight.w400,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      ),

      // SnackBar theme
      snackBarTheme: SnackBarThemeData(
        backgroundColor: appColorScheme.whiteColor,
        contentTextStyle: TextStyle(
          color: appColorScheme.blackColor,
          fontSize: 14,
          fontWeight: FontWeight.w400,
        ),
        actionTextColor: appColorScheme.secondary,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.0),
        ),
        elevation: 4,
      ),

      // Expansion tile theme
      expansionTileTheme: ExpansionTileThemeData(
        backgroundColor: appColorScheme.surfaceGray,
        collapsedBackgroundColor: appColorScheme.whiteColor,
        textColor: appColorScheme.blackColor,
        collapsedTextColor: appColorScheme.blackColor,
        iconColor: appColorScheme.mediumGrey,
        collapsedIconColor: appColorScheme.mediumGrey,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        collapsedShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),

      // List tile theme
      listTileTheme: ListTileThemeData(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        tileColor: appColorScheme.whiteColor,
        selectedTileColor: appColorScheme.primary.withValues(alpha: 0.1),
        textColor: appColorScheme.blackColor,
        selectedColor: appColorScheme.primary,
        iconColor: appColorScheme.mediumGrey,
      ),
      dialogTheme: DialogThemeData(backgroundColor: appColorScheme.whiteColor),
    );
  }

  TextTheme _buildTextTheme() {
    final Color textHighEmphasis = appColorScheme.darkGrey;
    final Color textMediumEmphasis = appColorScheme.mediumGrey;
    final Color textDisabled = appColorScheme.lightGrey;

    return TextTheme(
      // Display styles for large headings
      displayLarge: TextStyle(
        fontSize: 57,
        fontWeight: FontWeight.w400,
        color: textHighEmphasis,
        letterSpacing: -0.25,
        height: 1.12,
      ),
      displayMedium: TextStyle(
        fontSize: 45,
        fontWeight: FontWeight.w400,
        color: textHighEmphasis,
        letterSpacing: 0,
        height: 1.16,
      ),
      displaySmall: TextStyle(
        fontSize: 36,
        fontWeight: FontWeight.w400,
        color: textHighEmphasis,
        letterSpacing: 0,
        height: 1.22,
      ),

      // Headline styles for section headers
      headlineLarge: TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.w600,
        color: textHighEmphasis,
        letterSpacing: 0,
        height: 1.25,
      ),
      headlineMedium: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.w600,
        color: textHighEmphasis,
        letterSpacing: 0,
        height: 1.29,
      ),
      headlineSmall: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: textHighEmphasis,
        letterSpacing: 0,
        height: 1.33,
      ),

      // Title styles for cards and components
      titleLarge: TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.w600,
        color: textHighEmphasis,
        letterSpacing: 0,
        height: 1.27,
      ),
      titleMedium: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: textHighEmphasis,
        letterSpacing: 0.15,
        height: 1.5,
      ),
      titleSmall: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: textHighEmphasis,
        letterSpacing: 0.1,
        height: 1.43,
      ),

      // Body styles for main content
      bodyLarge: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: textHighEmphasis,
        letterSpacing: 0.5,
        height: 1.5,
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: textHighEmphasis,
        letterSpacing: 0.25,
        height: 1.43,
      ),
      bodySmall: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: textMediumEmphasis,
        letterSpacing: 0.4,
        height: 1.33,
      ),

      // Label styles for buttons and form elements
      labelLarge: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: textHighEmphasis,
        letterSpacing: 0.1,
        height: 1.43,
      ),
      labelMedium: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: textMediumEmphasis,
        letterSpacing: 0.5,
        height: 1.33,
      ),
      labelSmall: TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w500,
        color: textDisabled,
        letterSpacing: 0.5,
        height: 1.45,
      ),
    );
  }
}

extension GetAppColorTheme on ThemeData {
  AppTheme appTheme([Brightness? brightness]) {
    late AppColorScheme appColorScheme;
    if ((brightness ?? this.brightness) == Brightness.light) {
      appColorScheme = AppLightColors();
    } else {
      appColorScheme = AppDarkColors();
    }
    return AppTheme(appColorScheme);
  }

  Theme datePickerDialogTheme(BuildContext context, Widget? widget) => Theme(
    data: Theme.of(context).copyWith(
      appBarTheme: AppBarTheme(
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),
      dividerColor: Colors.grey,
      colorScheme: Theme.of(context).colorScheme.copyWith(
        primary: Theme.of(context).colorScheme.primary,
        onPrimary: Theme.of(context).appColors.primary,
        onSurface: Theme.of(context).textTheme.bodyLarge!.color,
      ),
    ),
    child: widget!,
  );

  AppColorScheme get appColors {
    return appTheme().appColorScheme;
  }

  Color customColorMode({
    required Color inDarkMode,
    required Color inLightMode,
  }) => brightness == Brightness.light ? inLightMode : inDarkMode;
}
