import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class AppColors {
  static const primaryColor = Color(0xFF1F6B45);
  static const onPrimaryColor = Color(0xFFFFFFFF);
  static const onPrimaryContainerColor = Color(0xFFD9F8E1);
  static const backgroundColor = Color(0xFFF6F8F5);
  static const surfaceColor = Color(0xFFFFFFFF);
  static const onSurfaceColor = Color(0xFF17231C);
  static const onSurfaceVariantColor = Color(0xFF55635A);
  static const surfaceContainerColor = Color(0xFFE9F3E9);
  static const onSurfaceContainerColor = Color(0xFF17231C);
  static const outlineColor = Color(0xFFD5DED7);
  static const outlineVariantColor = Color(0xFFE5F5E9);
  static const errorColor = Color(0xFFBA1A1A);
  static const onErrorColor = Color(0xFFFFFFFF);
}

class AppSpacing {
  static const xs = 4.0, sm = 8.0, cardGap = 12.0, md = 16.0;
  static const page = 20.0, lg = 24.0, xl = 32.0;
}

class AppRadius {
  static const sm = 8.0, control = 14.0, card = 18.0, full = 9999.0;
}

class AppMotion {
  static const stateChange = Duration(milliseconds: 120);
  static const surfaceEnter = Duration(milliseconds: 240);
  static const enterCurve = Cubic(0.2, 0, 0, 1);
}

class AppTheme {
  static ThemeData get lightTheme {
    const scheme = ColorScheme.light(
      primary: AppColors.primaryColor,
      onPrimary: AppColors.onPrimaryColor,
      onPrimaryContainer: AppColors.onPrimaryContainerColor,
      surface: AppColors.surfaceColor,
      onSurface: AppColors.onSurfaceColor,
      onSurfaceVariant: AppColors.onSurfaceVariantColor,
      surfaceContainerHighest: AppColors.surfaceContainerColor,
      surfaceContainer: AppColors.surfaceContainerColor,
      outline: AppColors.outlineColor,
      outlineVariant: AppColors.outlineVariantColor,
      error: AppColors.errorColor,
      onError: AppColors.onErrorColor,
    );

    final text = TextTheme(
      headlineLarge: _font(28, FontWeight.w700, 34, -0.4),
      titleLarge: _font(18, FontWeight.w600, 24, -0.2),
      labelLarge: _font(15, FontWeight.w600, 20, 0),
      bodyLarge: _font(15, FontWeight.w400, 22, 0),
      bodyMedium: _font(15, FontWeight.w400, 22, 0),
      labelMedium: _font(13, FontWeight.w500, 18, 0.1),
      bodySmall: _font(13, FontWeight.w400, 18, 0),
    ).apply(displayColor: scheme.onSurface, bodyColor: scheme.onSurface);

    final controlShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppRadius.control),
    );

    OutlineInputBorder inputBorder(Color color, [double width = 1.0]) =>
        OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.control),
          borderSide: BorderSide(color: color, width: width),
        );

    return ThemeData(
      colorScheme: scheme,
      textTheme: text,
      scaffoldBackgroundColor: AppColors.backgroundColor,
      materialTapTargetSize: MaterialTapTargetSize.padded,

      cardTheme: CardThemeData(
        color: AppColors.surfaceColor,
        elevation: 0,
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias, // rounds the food photo too
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.card),
          side: const BorderSide(color: AppColors.outlineColor),
        ),
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surfaceColor,
        enabledBorder: inputBorder(AppColors.outlineColor),
        focusedBorder: inputBorder(AppColors.primaryColor, 2),
      ),

      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(48, 48),
          shape: controlShape,
        ),
      ),

      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(minimumSize: const Size(48, 48)),
      ),

      chipTheme: ChipThemeData(
        color: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? AppColors.primaryColor
              : AppColors.surfaceColor,
        ),
        labelStyle: text.labelMedium!.copyWith(
          color: WidgetStateColor.resolveWith(
            (states) => states.contains(WidgetState.selected)
                ? AppColors.onPrimaryColor
                : AppColors.onSurfaceColor,
          ),
        ),
        checkmarkColor: AppColors.onPrimaryColor,
        side: const BorderSide(color: AppColors.outlineColor),
        shape: controlShape,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AppColors.surfaceColor,
        indicatorColor: AppColors.primaryColor,
        elevation: 3,
        iconTheme: WidgetStateProperty.resolveWith(
          (states) => IconThemeData(
            color: states.contains(WidgetState.selected)
                ? AppColors.onPrimaryColor
                : AppColors.onSurfaceVariantColor,
          ),
        ),
        labelTextStyle: WidgetStateProperty.resolveWith(
          (states) => text.labelMedium!.copyWith(
            color: states.contains(WidgetState.selected)
                ? AppColors.primaryColor
                : AppColors.onSurfaceVariantColor,
          ),
        ),
      ),
    );
  }

  static TextStyle _font(
    double size,
    FontWeight weight,
    double height,
    double letterSpacing,
  ) => GoogleFonts.inter(
    fontSize: size,
    fontWeight: weight,
    height: height / size,
    letterSpacing: letterSpacing,
  );
}
