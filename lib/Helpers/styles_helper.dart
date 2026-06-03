import 'package:find_medicine/Consts/app_color.dart';
import 'package:flutter/material.dart';

// --- Extensions ---
// Extension to easily change the opacity of a color
extension OpacityExtension on Color {
  Color changeOpacity(double opacity) => withValues(alpha: opacity);
}

// Extension to create a ColorFilter from a Color
extension ColorFilterExtension on Color {
  ColorFilter toColorFilter() {
    return ColorFilter.mode(this, BlendMode.srcIn);
  }
}

// Extension for custom colors on the color scheme
extension ColorSchemeExtension on ColorScheme {
  Color get subTitle => onSurface.changeOpacity(0.6);
  Color get disabled => onSurface.changeOpacity(0.38);
  Color get hint => onSurface.changeOpacity(0.5);
}

// --- Main Style Helper Class ---
class AppStyles {
  // Private constructor to prevent class instantiation
  AppStyles._();

  // --- Shadows ---
  static const BoxShadow appBoxShadow = BoxShadow(
    color: Color(
      0x4DE8E8F7,
    ), // Equivalent to Color(0xffE8E8F7).withOpacity(0.3)
    offset: Offset(0, 3),
    blurRadius: 14,
  );

  static List<BoxShadow> primaryShadow({
    Color color = Colors.black,
    double opacity = 0.15,
    double blur = 8,
    Offset offset = const Offset(0, 4),
  }) {
    return [
      BoxShadow(
        color: color.changeOpacity(opacity),
        blurRadius: blur,
        offset: offset,
      ),
    ];
  }

  static List<BoxShadow> appElevation({double opacity = .07}) {
    return [
      BoxShadow(
        color: const Color(0xffEFA5AB).changeOpacity(opacity),
        offset: const Offset(0, -3),
        blurRadius: 16,
      ),
    ];
  }

  // --- Gradients ---
  static List<Color> get secondaryGradientColors => [
    const Color(0xffFDF3F6),
    const Color(0xffEEFBF5),
  ];

  static LinearGradient appLinearGradient(
    BuildContext context, {
    double opacity = 1,
    Axis axis = Axis.vertical,
    List<Color>? colors,
  }) {
    return LinearGradient(
      begin: axis == Axis.vertical
          ? AlignmentDirectional.topCenter
          : AlignmentDirectional.centerStart,
      end: axis == Axis.vertical
          ? AlignmentDirectional.bottomCenter
          : AlignmentDirectional.centerEnd,
      colors:
          colors ??
          [
            Theme.of(context).primaryColor.changeOpacity(opacity),
            Theme.of(context).colorScheme.secondary.changeOpacity(opacity),
          ],
    );
  }

  static LinearGradient warmPrimaryGradient({
    double opacity = 1,
    Axis axis = Axis.vertical,
    List<Color>? colors,
  }) {
    return LinearGradient(
      begin: axis == Axis.vertical
          ? AlignmentDirectional.topCenter
          : AlignmentDirectional.centerStart,
      end: axis == Axis.vertical
          ? AlignmentDirectional.bottomCenter
          : AlignmentDirectional.centerEnd,
      colors:
          colors ??
          [
            AppColor.primaryColor.changeOpacity(opacity),
            const Color(0xFFF8F4F9).changeOpacity(opacity),
          ],
    );
  }

  // --- Utility Methods ---
  static Color convertHexadecimalStringToColor({required String hexadecimal}) {
    String newHexadecimal = hexadecimal.startsWith('#')
        ? hexadecimal.substring(1)
        : hexadecimal;
    int newIntHexadecimal = int.parse('0xff$newHexadecimal');
    return Color(newIntHexadecimal);
  }

  static Color sessionDelayStatusColor(BuildContext context, String status) {
    switch (status) {
      case 'NEW':
        return Theme.of(context).canvasColor;
      case 'COMPLETED':
        return Theme.of(context).primaryColor;
      case 'CANCELED':
        return const Color(0xffCB3E1E);
      default:
        return Colors.black;
    }
  }
}
