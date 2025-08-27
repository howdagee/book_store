import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:book_store/core/ui/constants/border_radius.dart';
import 'package:book_store/core/ui/constants/breakpoints.dart';
import 'package:book_store/core/ui/constants/kit_colors_extension.dart';
import 'package:book_store/core/ui/constants/shadows.dart';
import 'package:book_store/core/ui/constants/spacing.dart';
import 'package:book_store/core/ui/constants/text_styles.dart';

/// AppTheme is a class that builds a theme for the app.
/// By default this will support light and dark mode.
///
/// you can access different theme extensions from the context
///
/// ```dart
/// context.textStyles.standard
/// context.neutralColors.neutral50
/// context.borderRadius.md
/// context.spacing.md
/// context.durations.duration200
/// context.shadows.sm
/// ```
///
/// Some are also just instances of the class, so you can access them directly
/// without context:
///
/// ```dart
/// CustomSpacing.instance.md
/// CustomDurations.instance.duration200
/// ```
class AppTheme {
  static ThemeData buildTheme(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    const textStyles = CustomTextStyles();
    const borderRadius = CustomBorderRadius();
    const breakpoints = CustomBreakpoints();
    const shadows = CustomShadows();
    const kitColors = KitColorsExtension();

    return ThemeData(
      brightness: brightness,
      colorScheme: ColorScheme(
        brightness: brightness,
        surface: isDark ? kitColors.neutral900 : kitColors.neutral100,
        primary: isDark ? kitColors.neutral50 : kitColors.neutral950,
        onPrimary: isDark ? kitColors.neutral950 : kitColors.neutral50,
        secondary: isDark ? kitColors.neutral50 : kitColors.neutral950,
        onSecondary: isDark ? kitColors.neutral950 : kitColors.neutral50,
        error: kitColors.red400,
        onError: kitColors.neutral50,
        onSurface: isDark ? kitColors.neutral50 : kitColors.neutral950,
        surfaceTint: isDark ? kitColors.neutral900 : kitColors.neutral100,
      ),
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: <TargetPlatform, PageTransitionsBuilder>{
          // Set the predictive back transitions for Android.
          TargetPlatform.android: PredictiveBackPageTransitionsBuilder(),
        },
      ),
      scaffoldBackgroundColor: isDark
          ? kitColors.neutral900
          : kitColors.neutral100,
      appBarTheme: AppBarTheme(
        elevation: 0,
        backgroundColor: isDark ? Colors.transparent : kitColors.darkBlue,
        foregroundColor: isDark ? kitColors.neutral50 : kitColors.neutral950,
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          // For iOS: dark icons in light mode, light icons in dark mode
          statusBarBrightness: isDark ? Brightness.dark : Brightness.light,
          // For Android: dark icons in light mode, light icons in dark mode
          statusBarIconBrightness: isDark ? Brightness.light : Brightness.light,
        ),
      ),
      dividerTheme: DividerThemeData(
        color: isDark ? kitColors.neutral800 : kitColors.neutral200,
      ),
      textTheme: TextTheme(
        bodyLarge: textStyles.lg.copyWith(
          color: isDark ? kitColors.neutral50 : kitColors.neutral950,
        ),
        bodyMedium: textStyles.standard.copyWith(
          color: isDark ? kitColors.neutral50 : kitColors.neutral950,
        ),
        titleMedium: textStyles.standard.copyWith(
          color: isDark ? kitColors.neutral50 : kitColors.neutral950,
        ),
        headlineLarge: textStyles.xxl.copyWith(
          color: kitColors.neutral950,
          fontWeight: FontWeight.bold,
        ),
      ),
      iconTheme: IconThemeData(
        color: isDark ? kitColors.neutral50 : kitColors.neutral950,
      ),
      extensions: const [
        textStyles,
        borderRadius,
        breakpoints,
        shadows,
        kitColors,
      ],
      useMaterial3: true,
      splashFactory: NoSplash.splashFactory,
      highlightColor: Colors.white.withValues(alpha: .1),
      dropdownMenuTheme: DropdownMenuThemeData(
        textStyle: TextStyle(
          color: isDark ? kitColors.neutral50 : kitColors.neutral950,
        ),
        menuStyle: MenuStyle(
          backgroundColor: WidgetStatePropertyAll(
            isDark ? kitColors.neutral900 : kitColors.neutral100,
          ),
          surfaceTintColor: const WidgetStatePropertyAll(Colors.transparent),
        ),
        inputDecorationTheme: InputDecorationTheme(
          hintStyle: TextStyle(
            color: isDark ? kitColors.neutral500 : kitColors.neutral500,
            fontSize: textStyles.lg.fontSize,
          ),
          filled: true,
          fillColor: isDark ? kitColors.neutral900 : kitColors.desertWhite,
          border: OutlineInputBorder(
            borderSide: BorderSide(
              color: isDark ? kitColors.neutral800 : kitColors.sandYellow,
            ),
            borderRadius: borderRadius.md,
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: isDark ? kitColors.neutral800 : kitColors.neutral200,
            ),
            borderRadius: borderRadius.md,
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: isDark ? kitColors.neutral800 : kitColors.neutral200,
            ),
            borderRadius: borderRadius.md,
          ),
          contentPadding: EdgeInsets.symmetric(
            horizontal: CustomSpacing.instance.md,
            vertical: CustomSpacing.instance.sm,
          ),
        ),
      ),
      popupMenuTheme: PopupMenuThemeData(
        color: isDark ? kitColors.neutral900 : kitColors.neutral100,
        textStyle: TextStyle(
          color: isDark ? kitColors.neutral50 : kitColors.neutral950,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(borderRadius: borderRadius.md),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          shape: RoundedRectangleBorder(borderRadius: borderRadius.md),
          side: BorderSide(
            color: isDark ? kitColors.neutral800 : kitColors.neutral200,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          shape: RoundedRectangleBorder(borderRadius: borderRadius.md),
        ),
      ),
      searchBarTheme: SearchBarThemeData(
        backgroundColor: WidgetStateProperty.all(
          isDark ? kitColors.neutral800 : kitColors.desertWhite,
        ),
        elevation: WidgetStateProperty.all(0),
        side: WidgetStateProperty.resolveWith<BorderSide?>(
          (Set<WidgetState> states) {
            if (states.contains(WidgetState.focused)) {
              return BorderSide(
                color: isDark ? kitColors.neutral50 : kitColors.sandYellow,
                width: 1.5,
              );
            }
            return null;
          },
        ),
        hintStyle: WidgetStateProperty.all(
          textStyles.standard.copyWith(color: kitColors.neutral500),
        ),
        // Style the input text.
        textStyle: WidgetStateProperty.all(
          textStyles.standard.copyWith(
            color: isDark ? kitColors.neutral50 : kitColors.neutral950,
          ),
        ),
        textCapitalization: TextCapitalization.sentences,
      ),
      listTileTheme: ListTileThemeData(
        textColor: isDark ? kitColors.neutral50 : kitColors.neutral950,
        iconColor: isDark ? kitColors.neutral50 : kitColors.neutral950,
        shape: RoundedRectangleBorder(borderRadius: borderRadius.md),
        tileColor: isDark ? kitColors.neutral800 : kitColors.sky300,
      ),
    );
  }
}
