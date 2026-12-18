// import 'package:material_ui/material_ui.dart';
// import 'package:mobile_sales_app/theme/apptheme.dart';

// /// Constants for button style types.
// ///
// /// Used to specify the visual style of [CustomButton].
// class ButtonType {
//   /// Creates a filled button with solid background color.
//   static const String filled = 'filled';

//   /// Creates an outlined button with a border and transparent background.
//   static const String outlined = 'outlined';
// }

// /// A highly customizable button widget with multiple style options.
// ///
// /// This widget extends Flutter's standard buttons with additional features
// /// like gradients, icons, custom styling, and flexible content placement.
// ///
// /// Example:
// /// ```dart
// /// CustomButton(
// ///   label: 'Submit',
// ///   onPressed: () => submitForm(),
// ///   backgroundColor: Colors.blue,
// ///   prefixIcon: Icons.send,
// ///   style: ButtonType.filled,
// /// )
// /// ```
// class CustomButton extends StatelessWidget {
//   /// The text displayed on the button.
//   final String label;

//   /// Callback function when the button is pressed.
//   /// If null or if [isDisabled] is true, the button will be disabled.
//   final VoidCallback? onPressed;

//   /// The background color of the button.
//   /// Only applied when [style] is [ButtonType.filled] and [gradient] is null.
//   final Color backgroundColor;

//   /// The color of the button text and icons (unless [iconColor] is specified).
//   final Color textColor;

//   /// The size of the button text in logical pixels.
//   final double fontSize;

//   /// The radius of the button's corners.
//   final double borderRadius;

//   /// The internal padding between the button's content and its borders.
//   final EdgeInsetsGeometry padding;

//   /// Optional fixed width for the button.
//   /// Ignored if [fullWidth] is true.
//   final double? width;

//   /// The height of the button.
//   final double height;

//   /// Whether the button should expand to fill the available width.
//   final bool fullWidth;

//   /// The button style type - either [ButtonType.filled] or [ButtonType.outlined].
//   final String style;

//   /// The color of the button border.
//   /// Only applied when [style] is [ButtonType.outlined].
//   /// Defaults to [backgroundColor] if not specified.
//   final Color? borderColor;

//   /// Whether the button is disabled.
//   /// When true, the button becomes non-interactive and visually indicates its disabled state.
//   final bool isDisabled;

//   /// Optional gradient to apply to the button background.
//   /// Only applied when [style] is [ButtonType.filled].
//   /// Takes precedence over [backgroundColor] when provided.
//   final Gradient? gradient;

//   /// Optional widget to display before the button label.
//   /// Takes precedence over [prefixIcon] if both are provided.
//   final Widget? prefix;

//   /// Optional widget to display after the button label.
//   /// Takes precedence over [suffixIcon] if both are provided.
//   final Widget? suffix;

//   /// Optional icon to display before the button label.
//   /// Ignored if [prefix] is provided.
//   final IconData? prefixIcon;

//   /// Optional icon to display after the button label.
//   /// Ignored if [suffix] is provided.
//   final IconData? suffixIcon;

//   /// The color of the icons.
//   /// Defaults to [textColor] if not specified.
//   final Color? iconColor;

//   /// The size of the icons in logical pixels.
//   final double iconSize;

//   /// Creates a custom button.
//   ///
//   /// The [label] and [onPressed] parameters are required.
//   /// Other parameters have sensible defaults for a standard button.
//   const CustomButton({
//     super.key,
//     required this.label,
//     required this.onPressed,
//     this.backgroundColor = AppTheme.primaryBlue, // updated to use app theme
//     this.textColor = AppTheme.backgroundWhite, // updated to use app theme
//     this.fontSize = 16.0,
//     this.borderRadius = 8.0,
//     this.padding = const EdgeInsets.symmetric(vertical: 12.0, horizontal: 24.0),
//     this.width,
//     this.height = 48.0,
//     this.fullWidth = false,
//     this.style = ButtonType.filled,
//     this.borderColor,
//     this.isDisabled = false,
//     this.gradient,
//     this.prefix,
//     this.suffix,
//     this.prefixIcon,
//     this.suffixIcon,
//     this.iconColor,
//     this.iconSize = 20.0,
//   });

//   @override
//   Widget build(BuildContext context) {
//     // Don't allow button press when disabled
//     final effectiveOnPressed = isDisabled ? null : onPressed;

//     return SizedBox(
//       width: fullWidth ? double.infinity : width,
//       height: height,
//       child:
//           style == ButtonType.filled
//               ? _buildFilledButton(effectiveOnPressed)
//               : _buildOutlinedButton(effectiveOnPressed),
//     );
//   }

//   /// Builds a filled button with either a solid color or gradient background.
//   Widget _buildFilledButton(VoidCallback? effectiveOnPressed) {
//     // If gradient is provided, we need to use a container with a gradient
//     if (gradient != null) {
//       return Container(
//         decoration: BoxDecoration(
//           gradient: isDisabled ? null : gradient,
//           color: isDisabled ? Colors.grey.shade300 : null,
//           borderRadius: BorderRadius.circular(borderRadius),
//         ),
//         child: ElevatedButton(
//           onPressed: effectiveOnPressed,
//           style: ElevatedButton.styleFrom(
//             backgroundColor: Colors.transparent,
//             shadowColor: Colors.transparent,
//             padding: padding,
//             minimumSize: Size(0, height),
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(borderRadius),
//             ),
//             tapTargetSize: MaterialTapTargetSize.shrinkWrap,
//           ),
//           child: _buildButtonContent(),
//         ),
//       );
//     }

//     // Standard filled button without gradient
//     return ElevatedButton(
//       onPressed: effectiveOnPressed,
//       style: ElevatedButton.styleFrom(
//         backgroundColor: isDisabled ? Colors.grey.shade300 : backgroundColor,
//         padding: padding,
//         minimumSize: Size(0, height),
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(borderRadius),
//         ),
//         tapTargetSize: MaterialTapTargetSize.shrinkWrap,
//       ),
//       child: _buildButtonContent(),
//     );
//   }

//   /// Builds an outlined button with a border and transparent background.
//   Widget _buildOutlinedButton(VoidCallback? effectiveOnPressed) {
//     return OutlinedButton(
//       onPressed: effectiveOnPressed,
//       style: OutlinedButton.styleFrom(
//         foregroundColor: isDisabled ? Colors.grey : textColor,
//         padding: padding,
//         minimumSize: Size(0, height),
//         side: BorderSide(
//           color:
//               isDisabled
//                   ? Colors.grey.shade300
//                   : (borderColor ?? backgroundColor),
//         ),
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(borderRadius),
//         ),
//         tapTargetSize: MaterialTapTargetSize.shrinkWrap,
//       ),
//       child: _buildButtonContent(),
//     );
//   }

//   /// Creates the internal content layout of the button.
//   ///
//   /// Arranges the label text with optional prefix and suffix widgets.
//   // Extract common button content to avoid duplication
//   Widget _buildButtonContent() {
//     // Determine effective icon color
//     final effectiveIconColor = iconColor ?? textColor;

//     // Get prefix widget (either from prefix or build from prefixIcon)
//     Widget? prefixWidget = prefix;
//     if (prefixWidget == null && prefixIcon != null) {
//       prefixWidget = Icon(
//         prefixIcon,
//         color: isDisabled ? Colors.grey : effectiveIconColor,
//         size: iconSize,
//       );
//     }

//     // Get suffix widget (either from suffix or build from suffixIcon)
//     Widget? suffixWidget = suffix;
//     if (suffixWidget == null && suffixIcon != null) {
//       suffixWidget = Icon(
//         suffixIcon,
//         color: isDisabled ? Colors.grey : effectiveIconColor,
//         size: iconSize,
//       );
//     }

//     return Row(
//       mainAxisSize: MainAxisSize.min,
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         if (prefixWidget != null) ...[prefixWidget, SizedBox(width: 8)],
//         Text(
//           label,
//           style: TextStyle(
//             color:
//                 style == ButtonType.filled
//                     ? (isDisabled ? Colors.grey.shade600 : textColor)
//                     : null,
//             fontSize: fontSize,
//           ),
//         ),
//         if (suffixWidget != null) ...[SizedBox(width: 8), suffixWidget],
//       ],
//     );
//   }
// }

import 'package:material_ui/material_ui.dart';
import 'package:mobile_sales_app/theme/apptheme.dart';

/// Constants for button style types used by [CustomButton].
class ButtonType {
  static const String filled = 'filled';
  static const String outlined = 'outlined';
  static const String tonal = 'tonal';
}

/// Modern, theme-aware button widget supporting filled, outlined, tonal,
/// gradient, icon, and loading states while remaining 100% backward-compatible.
class CustomButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;

  /// Optional override; defaults to [AppTheme.getPrimaryActionColor(context)].
  final Color? backgroundColor;

  /// Optional override; defaults to white on filled buttons, or theme primary text on outlined/tonal.
  final Color? textColor;

  final double fontSize;
  final double borderRadius;
  final EdgeInsetsGeometry padding;
  final double? width;
  final double height;
  final bool fullWidth;
  final String style;
  final Color? borderColor;
  final bool isDisabled;
  final bool isLoading;
  final Gradient? gradient;
  final Widget? prefix;
  final Widget? suffix;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final Color? iconColor;
  final double iconSize;

  const CustomButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.backgroundColor,
    this.textColor,
    this.fontSize = 14.5,
    this.borderRadius = AppTheme.radiusMd,
    this.padding = const EdgeInsets.symmetric(vertical: 12.0, horizontal: 20.0),
    this.width,
    this.height = 48.0,
    this.fullWidth = false,
    this.style = ButtonType.filled,
    this.borderColor,
    this.isDisabled = false,
    this.isLoading = false,
    this.gradient,
    this.prefix,
    this.suffix,
    this.prefixIcon,
    this.suffixIcon,
    this.iconColor,
    this.iconSize = 18.0,
  });

  @override
  Widget build(BuildContext context) {
    final disabled = isDisabled || isLoading || onPressed == null;
    final effectiveOnPressed = disabled ? null : onPressed;

    return SizedBox(
      width: fullWidth ? double.infinity : width,
      height: height,
      child: switch (style) {
        ButtonType.outlined => _buildOutlinedButton(
          context,
          effectiveOnPressed,
          disabled,
        ),
        ButtonType.tonal => _buildTonalButton(
          context,
          effectiveOnPressed,
          disabled,
        ),
        _ => _buildFilledButton(context, effectiveOnPressed, disabled),
      },
    );
  }

  Widget _buildFilledButton(
    BuildContext context,
    VoidCallback? effectiveOnPressed,
    bool disabled,
  ) {
    final fill = backgroundColor ?? AppTheme.getPrimaryActionColor(context);
    final fg = disabled
        ? AppTheme.getDisabledTextColor(context)
        : (textColor ?? Colors.white);

    if (gradient != null) {
      return Container(
        decoration: BoxDecoration(
          gradient: disabled ? null : gradient,
          color: disabled ? AppTheme.getSurfaceColor(context) : null,
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        child: ElevatedButton(
          onPressed: effectiveOnPressed,
          style: ElevatedButton.styleFrom(
            elevation: 0,
            backgroundColor: Colors.transparent,
            disabledBackgroundColor: Colors.transparent,
            shadowColor: Colors.transparent,
            foregroundColor: fg,
            padding: padding,
            minimumSize: Size(0, height),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(borderRadius),
            ),
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          child: _buildButtonContent(context, fg, FontWeight.w700),
        ),
      );
    }

    return ElevatedButton(
      onPressed: effectiveOnPressed,
      style: ElevatedButton.styleFrom(
        elevation: 0,
        backgroundColor: fill,
        disabledBackgroundColor: AppTheme.getSurfaceColor(context),
        foregroundColor: fg,
        disabledForegroundColor: AppTheme.getDisabledTextColor(context),
        padding: padding,
        minimumSize: Size(0, height),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      child: _buildButtonContent(context, fg, FontWeight.w700),
    );
  }

  Widget _buildOutlinedButton(
    BuildContext context,
    VoidCallback? effectiveOnPressed,
    bool disabled,
  ) {
    final resolvedBorder = disabled
        ? AppTheme.getBorderColor(context).withValues(alpha: 0.6)
        : (borderColor ??
              (backgroundColor != null
                  ? backgroundColor!
                  : AppTheme.getBorderColor(context)));

    final fg = disabled
        ? AppTheme.getDisabledTextColor(context)
        : (textColor ??
              (backgroundColor != null
                  ? backgroundColor!
                  : AppTheme.getPrimaryTextColor(context)));

    return OutlinedButton(
      onPressed: effectiveOnPressed,
      style: OutlinedButton.styleFrom(
        foregroundColor: fg,
        padding: padding,
        minimumSize: Size(0, height),
        side: BorderSide(color: resolvedBorder, width: 1),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      child: _buildButtonContent(context, fg, FontWeight.w600),
    );
  }

  Widget _buildTonalButton(
    BuildContext context,
    VoidCallback? effectiveOnPressed,
    bool disabled,
  ) {
    final tint = backgroundColor ?? AppTheme.getPrimaryColor(context);
    final fg = disabled
        ? AppTheme.getDisabledTextColor(context)
        : (textColor ?? tint);

    return TextButton(
      onPressed: effectiveOnPressed,
      style: TextButton.styleFrom(
        backgroundColor: disabled
            ? AppTheme.getSurfaceColor(context)
            : tint.withValues(alpha: 0.12),
        foregroundColor: fg,
        padding: padding,
        minimumSize: Size(0, height),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      child: _buildButtonContent(context, fg, FontWeight.w600),
    );
  }

  Widget _buildButtonContent(
    BuildContext context,
    Color resolvedFg,
    FontWeight weight,
  ) {
    if (isLoading) {
      return SizedBox(
        width: 18,
        height: 18,
        child: CircularProgressIndicator(strokeWidth: 2, color: resolvedFg),
      );
    }

    final effectiveIconColor = (isDisabled || onPressed == null)
        ? AppTheme.getDisabledTextColor(context)
        : (iconColor ?? resolvedFg);

    final prefixWidget =
        prefix ??
        (prefixIcon != null
            ? Icon(prefixIcon, color: effectiveIconColor, size: iconSize)
            : null);

    final suffixWidget =
        suffix ??
        (suffixIcon != null
            ? Icon(suffixIcon, color: effectiveIconColor, size: iconSize)
            : null);

    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (prefixWidget != null) ...[prefixWidget, const SizedBox(width: 8)],
        Flexible(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: resolvedFg,
              fontSize: fontSize,
              fontWeight: weight,
            ),
          ),
        ),
        if (suffixWidget != null) ...[const SizedBox(width: 8), suffixWidget],
      ],
    );
  }
}
