import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lansend_app/gen/strings.g.dart';
import 'package:lansend_app/model/persistence/color_mode.dart';
import 'package:lansend_app/provider/device_info_provider.dart';
import 'package:lansend_app/util/native/platform_check.dart';
import 'package:lansend_app/util/ui/dynamic_colors.dart';
import 'package:refena_flutter/refena_flutter.dart';
import 'package:yaru/yaru.dart' as yaru;

/// Central LANSend visual tokens. Keep product colors out of page widgets.
abstract final class LANSendColors {
  static const background = Color(0xFF06040C);
  static const secondaryBackground = Color(0xFF0B0812);
  static const card = Color(0xFF13101C);
  static const raisedSurface = Color(0xFF1C1728);
  static const primary = Color(0xFF8B5CF6);
  static const brightPurple = Color(0xFFA855F7);
  static const electricBlue = Color(0xFF22D3EE);
  static const hotPink = Color(0xFFF472B6);
  static const softLavender = Color(0xFFC4B5FD);
  static const primaryText = Color(0xFFF8F7FC);
  static const secondaryText = Color(0xFFAAA2B5);
  static const mutedText = Color(0xFF746D7D);
  static const border = Color(0xFF322B41);
  static const success = Color(0xFF22C55E);
  static const warning = Color(0xFFF59E0B);
  static const error = Color(0xFFEF4444);
  static const information = electricBlue;

  static const lightBackground = Color(0xFFF8F7FC);
  static const lightSecondaryBackground = Color(0xFFF1EDF7);
  static const lightCard = Color(0xFFFFFFFF);
  static const lightRaisedSurface = Color(0xFFF8F5FC);
  static const lightPrimaryText = Color(0xFF160D20);
  static const lightSecondaryText = Color(0xFF62596C);
  static const lightBorder = Color(0xFFDED6E7);
  static const lightPrimary = Color(0xFF6D28D9);
}

abstract final class LANSendRadii {
  static const card = 20.0;
  static const dialog = 24.0;
  static const button = 14.0;
  static const control = 10.0;
  static const input = 12.0;
}

final _inputBorderRadius = BorderRadius.circular(LANSendRadii.input);

/// On desktop, add padding so controls retain a comfortable 44 px target.
double get desktopPaddingFix => checkPlatformIsDesktop() ? 8 : 0;

ThemeData getTheme(ColorMode colorMode, Brightness brightness, DynamicColors? dynamicColors) {
  if (colorMode == ColorMode.yaru) {
    return _getYaruTheme(brightness);
  }

  final colorScheme = _determineColorScheme(colorMode, brightness, dynamicColors);
  final isDark = colorScheme.brightness == Brightness.dark;
  final inputBorder = OutlineInputBorder(
    borderSide: BorderSide(color: colorScheme.outline),
    borderRadius: _inputBorderRadius,
  );
  final focusedInputBorder = inputBorder.copyWith(
    borderSide: BorderSide(color: colorScheme.primary, width: 2),
  );

  // Keep locale-appropriate system fonts; no runtime font download is needed.
  final String? fontFamily;
  if (checkPlatform([TargetPlatform.windows])) {
    fontFamily = switch (LocaleSettings.currentLocale) {
      AppLocale.ja => 'Yu Gothic UI',
      AppLocale.ko => 'Malgun Gothic',
      AppLocale.zhCn => 'Microsoft YaHei UI',
      AppLocale.zhHk || AppLocale.zhTw => 'Microsoft JhengHei UI',
      _ => 'Segoe UI Variable Display',
    };
  } else if (checkPlatform([TargetPlatform.linux])) {
    fontFamily = switch (LocaleSettings.currentLocale) {
      AppLocale.ja => 'Noto Sans CJK JP',
      AppLocale.ko => 'Noto Sans CJK KR',
      AppLocale.zhCn => 'Noto Sans CJK SC',
      AppLocale.zhHk || AppLocale.zhTw => 'Noto Sans CJK TC',
      _ => 'Noto Sans',
    };
  } else {
    fontFamily = null;
  }

  final baseTextTheme = ThemeData(brightness: brightness, useMaterial3: true).textTheme.apply(
    bodyColor: colorScheme.onSurface,
    displayColor: colorScheme.onSurface,
  );

  return ThemeData(
    colorScheme: colorScheme,
    brightness: brightness,
    useMaterial3: true,
    scaffoldBackgroundColor: isDark ? LANSendColors.background : LANSendColors.lightBackground,
    canvasColor: isDark ? LANSendColors.secondaryBackground : LANSendColors.lightSecondaryBackground,
    cardColor: isDark ? LANSendColors.card : LANSendColors.lightCard,
    dividerColor: colorScheme.outline,
    focusColor: colorScheme.primary.withValues(alpha: 0.22),
    hoverColor: colorScheme.primary.withValues(alpha: 0.08),
    splashColor: colorScheme.primary.withValues(alpha: 0.12),
    fontFamily: fontFamily,
    textTheme: baseTextTheme.copyWith(
      displaySmall: baseTextTheme.displaySmall?.copyWith(fontWeight: FontWeight.w700, letterSpacing: -1),
      headlineMedium: baseTextTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w700, letterSpacing: -0.5),
      titleLarge: baseTextTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
      titleMedium: baseTextTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
      bodyMedium: baseTextTheme.bodyMedium?.copyWith(color: isDark ? LANSendColors.secondaryText : LANSendColors.lightSecondaryText),
    ),
    cardTheme: CardThemeData(
      color: isDark ? LANSendColors.card : LANSendColors.lightCard,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(LANSendRadii.card),
        side: BorderSide(color: colorScheme.outline.withValues(alpha: 0.78)),
      ),
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: isDark ? LANSendColors.raisedSurface : LANSendColors.lightRaisedSurface,
      elevation: 16,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(LANSendRadii.dialog)),
    ),
    navigationBarTheme: NavigationBarThemeData(
      height: 72,
      backgroundColor: isDark ? LANSendColors.secondaryBackground : LANSendColors.lightCard,
      indicatorColor: colorScheme.primaryContainer,
      iconTheme: WidgetStateProperty.resolveWith((states) {
        return IconThemeData(color: states.contains(WidgetState.selected) ? colorScheme.onPrimaryContainer : colorScheme.onSurfaceVariant);
      }),
      labelTextStyle: WidgetStateProperty.resolveWith((states) {
        return TextStyle(
          color: states.contains(WidgetState.selected) ? colorScheme.onSurface : colorScheme.onSurfaceVariant,
          fontWeight: states.contains(WidgetState.selected) ? FontWeight.w700 : FontWeight.w500,
        );
      }),
    ),
    navigationRailTheme: NavigationRailThemeData(
      backgroundColor: isDark ? LANSendColors.secondaryBackground : LANSendColors.lightCard,
      indicatorColor: colorScheme.primaryContainer,
      selectedIconTheme: IconThemeData(color: colorScheme.onPrimaryContainer),
      unselectedIconTheme: IconThemeData(color: colorScheme.onSurfaceVariant),
      selectedLabelTextStyle: TextStyle(color: colorScheme.onSurface, fontWeight: FontWeight.w700),
      unselectedLabelTextStyle: TextStyle(color: colorScheme.onSurfaceVariant, fontWeight: FontWeight.w500),
    ),
    chipTheme: ChipThemeData(
      backgroundColor: isDark ? LANSendColors.raisedSurface : LANSendColors.lightRaisedSurface,
      selectedColor: colorScheme.primaryContainer,
      side: BorderSide(color: colorScheme.outline),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
      labelStyle: TextStyle(color: colorScheme.onSurface, fontWeight: FontWeight.w600),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: isDark ? LANSendColors.raisedSurface : LANSendColors.lightRaisedSurface,
      border: inputBorder,
      focusedBorder: focusedInputBorder,
      enabledBorder: inputBorder,
      errorBorder: inputBorder.copyWith(borderSide: BorderSide(color: colorScheme.error)),
      contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        foregroundColor: colorScheme.onPrimary,
        backgroundColor: colorScheme.primary,
        disabledBackgroundColor: colorScheme.surfaceContainerHighest,
        disabledForegroundColor: colorScheme.onSurfaceVariant,
        elevation: 0,
        minimumSize: const Size(44, 44),
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10 + desktopPaddingFix),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(LANSendRadii.button)),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size(44, 44),
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10 + desktopPaddingFix),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(LANSendRadii.button)),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(44, 44),
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10 + desktopPaddingFix),
        side: BorderSide(color: colorScheme.outline),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(LANSendRadii.button)),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        minimumSize: const Size(44, 44),
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8 + desktopPaddingFix),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(LANSendRadii.control)),
      ),
    ),
    segmentedButtonTheme: SegmentedButtonThemeData(
      style: ButtonStyle(
        minimumSize: const WidgetStatePropertyAll(Size(44, 44)),
        shape: WidgetStatePropertyAll(RoundedRectangleBorder(borderRadius: BorderRadius.circular(LANSendRadii.control))),
        side: WidgetStatePropertyAll(BorderSide(color: colorScheme.outline)),
      ),
    ),
    popupMenuTheme: PopupMenuThemeData(
      color: isDark ? LANSendColors.raisedSurface : LANSendColors.lightCard,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(LANSendRadii.control),
        side: BorderSide(color: colorScheme.outline),
      ),
    ),
    dividerTheme: DividerThemeData(color: colorScheme.outline, thickness: 1, space: 1),
  );
}

Future<void> updateSystemOverlayStyle(BuildContext context) async {
  await updateSystemOverlayStyleWithBrightness(Theme.of(context).brightness);
}

Future<void> updateSystemOverlayStyleWithBrightness(Brightness brightness) async {
  if (checkPlatform([TargetPlatform.android])) {
    final darkMode = brightness == Brightness.dark;
    final androidSdkInt = RefenaScope.defaultRef.read(deviceInfoProvider).androidSdkInt ?? 0;
    final edgeToEdge = androidSdkInt >= 29;
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge); // ignore: unawaited_futures
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: darkMode ? Brightness.light : Brightness.dark,
        systemNavigationBarColor: edgeToEdge ? Colors.transparent : (darkMode ? LANSendColors.background : LANSendColors.lightBackground),
        systemNavigationBarContrastEnforced: false,
        systemNavigationBarIconBrightness: darkMode ? Brightness.light : Brightness.dark,
      ),
    );
  } else {
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(statusBarBrightness: brightness, statusBarColor: Colors.transparent));
  }
}

extension ThemeDataExt on ThemeData {
  Color get cardColorWithElevation => ElevationOverlay.applySurfaceTint(cardColor, colorScheme.surfaceTint, 1);
}

extension ColorSchemeExt on ColorScheme {
  Color get warning => LANSendColors.warning;
  Color? get secondaryContainerIfDark => brightness == Brightness.dark ? secondaryContainer : null;
  Color? get onSecondaryContainerIfDark => brightness == Brightness.dark ? onSecondaryContainer : null;
}

extension InputDecorationThemeExt on InputDecorationThemeData {
  BorderRadius get borderRadius => _inputBorderRadius;
}

ColorScheme _determineColorScheme(ColorMode mode, Brightness brightness, DynamicColors? dynamicColors) {
  final defaultColorScheme = _brandColorScheme(brightness);
  return switch (mode) {
    ColorMode.system => (brightness == Brightness.light ? dynamicColors?.light : dynamicColors?.dark) ?? defaultColorScheme,
    // Stored enum name retained to avoid breaking existing preferences.
    ColorMode.localsend => defaultColorScheme,
    ColorMode.oled => defaultColorScheme.copyWith(surface: Colors.black),
    ColorMode.yaru => throw StateError('Yaru is resolved before the color scheme.'),
  };
}

ColorScheme _brandColorScheme(Brightness brightness) {
  final isDark = brightness == Brightness.dark;
  return ColorScheme(
    brightness: brightness,
    primary: isDark ? LANSendColors.primary : LANSendColors.lightPrimary,
    onPrimary: LANSendColors.primaryText,
    primaryContainer: isDark ? LANSendColors.raisedSurface : const Color(0xFFE9DDFB),
    onPrimaryContainer: isDark ? LANSendColors.softLavender : LANSendColors.lightPrimaryText,
    secondary: LANSendColors.brightPurple,
    onSecondary: LANSendColors.primaryText,
    secondaryContainer: isDark ? LANSendColors.card : LANSendColors.lightSecondaryBackground,
    onSecondaryContainer: isDark ? LANSendColors.primaryText : LANSendColors.lightPrimaryText,
    tertiary: LANSendColors.information,
    onTertiary: LANSendColors.background,
    tertiaryContainer: isDark ? const Color(0xFF102B3A) : const Color(0xFFDDF4FF),
    onTertiaryContainer: isDark ? const Color(0xFFBAE6FD) : const Color(0xFF0C4A6E),
    error: LANSendColors.error,
    onError: LANSendColors.primaryText,
    errorContainer: isDark ? const Color(0xFF3A1118) : const Color(0xFFFEE2E2),
    onErrorContainer: isDark ? const Color(0xFFFECACA) : const Color(0xFF7F1D1D),
    surface: isDark ? LANSendColors.secondaryBackground : LANSendColors.lightBackground,
    onSurface: isDark ? LANSendColors.primaryText : LANSendColors.lightPrimaryText,
    onSurfaceVariant: isDark ? LANSendColors.secondaryText : LANSendColors.lightSecondaryText,
    outline: isDark ? LANSendColors.border : LANSendColors.lightBorder,
    outlineVariant: isDark ? LANSendColors.border : LANSendColors.lightBorder,
    shadow: Colors.black,
    scrim: Colors.black,
    inverseSurface: isDark ? LANSendColors.lightCard : LANSendColors.card,
    onInverseSurface: isDark ? LANSendColors.lightPrimaryText : LANSendColors.primaryText,
    inversePrimary: isDark ? LANSendColors.lightPrimary : LANSendColors.softLavender,
    surfaceTint: isDark ? LANSendColors.primary : LANSendColors.lightPrimary,
  );
}

ThemeData _getYaruTheme(Brightness brightness) {
  final baseTheme = brightness == Brightness.light ? yaru.yaruLight : yaru.yaruDark;
  final colorScheme = baseTheme.colorScheme;
  final border = OutlineInputBorder(
    borderSide: BorderSide(color: colorScheme.outline),
    borderRadius: _inputBorderRadius,
  );
  return baseTheme.copyWith(
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: colorScheme.secondaryContainer,
      border: border,
      focusedBorder: border.copyWith(borderSide: BorderSide(color: colorScheme.primary, width: 2)),
      enabledBorder: border,
      contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        minimumSize: const Size(44, 44),
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10 + desktopPaddingFix),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(LANSendRadii.button)),
      ),
    ),
  );
}
