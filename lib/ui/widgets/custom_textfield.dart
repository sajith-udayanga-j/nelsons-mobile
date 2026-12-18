// import 'package:material_ui/material_ui.dart';
// import 'package:flutter/services.dart';
// import 'package:mobile_sales_app/theme/apptheme.dart';

// /// A customizable text field widget with built-in validation and styling.
// ///
// /// This widget extends Flutter's standard TextFormField with additional features
// /// like password visibility toggle, custom icons, error handling, and styling
// /// consistent with the app theme.
// ///
// /// Example:
// /// ```dart
// /// CustomTextfield(
// ///   labelText: 'Email',
// ///   hintText: 'Enter your email',
// ///   prefixIcon: Icons.email,
// ///   controller: emailController,
// ///   errorMsg: 'Please enter a valid email',
// /// )
// /// ```
// class CustomTextfield extends StatefulWidget {
//   /// Text label displayed above the text field.
//   final String labelText;

//   /// Optional placeholder text shown when the field is empty.
//   final String? hintText;

//   /// Custom error message shown when validation fails.
//   /// If not provided, defaults to "This field is required".
//   final String? errorMsg;

//   /// Icon displayed at the start of the text field.
//   final IconData? prefixIcon;

//   /// Icon displayed at the end of the text field (not used when isPassword is true).
//   final IconData? suffixIcon;

//   /// Callback triggered when suffix icon is pressed.
//   final VoidCallback? onSuffixIconPressed;

//   /// Whether this field is for password entry, enabling visibility toggle.
//   final bool isPassword;

//   /// Maximum number of lines to display (for multiline input).
//   final int maxline;

//   /// Maximum number of characters allowed. defaults to 1000.
//   final int maxLength; // Default max length

//   /// Controller to manage the text entry.
//   final TextEditingController controller;

//   /// Keyboard type to display when editing.
//   final TextInputType type;

//   /// Whether the field is editable.
//   final bool isEnable;

//   /// Optional focus node to control the focus behavior.
//   final FocusNode? focusNode;

//   /// Callback triggered when editing is completed (e.g., pressing Enter).
//   final VoidCallback? onEditingComplete;

//   /// Callback triggered whenever the text changes.
//   final Function(String)? onChanged; // Add onChanged callback

//   /// Whether to show the character counter below the field.
//   final bool showCounter;

//   /// Whether to allow all languages or restrict to English only.
//   /// Defaults to true (English only).
//   final bool englishOnly;

//   /// Creates a custom text field.
//   ///
//   /// The [labelText] and [controller] parameters are required.
//   /// Other parameters are optional with sensible defaults.
//   const CustomTextfield({
//     super.key,
//     required this.labelText,
//     this.hintText,
//     this.errorMsg,
//     this.prefixIcon,
//     this.suffixIcon,
//     this.onSuffixIconPressed,
//     this.isPassword = false,
//     this.maxline = 1,
//     this.maxLength = 1000,
//     required this.controller,
//     this.type = TextInputType.text,
//     this.isEnable = true,
//     this.focusNode,
//     this.onEditingComplete,
//     this.onChanged,
//     this.showCounter = false,
//     this.englishOnly = true, // Default to English only
//   });

//   @override
//   State<CustomTextfield> createState() => _CustomTextfieldState();
// }

// class _CustomTextfieldState extends State<CustomTextfield> {
//   bool _obscureText = true;

//   @override
//   void initState() {
//     super.initState();
//     _obscureText = widget.isPassword;
//   }

//   /// Creates input formatters based on widget configuration
//   List<TextInputFormatter> _getInputFormatters() {
//     List<TextInputFormatter> formatters = [];

//     // Add length limiter
//     formatters.add(LengthLimitingTextInputFormatter(widget.maxLength));

//     // Add English-only filter by default
//     if (widget.englishOnly) {
//       formatters.add(
//         FilteringTextInputFormatter.allow(
//           RegExp(r'[a-zA-Z0-9\s.,!?@#$%^&*()_+\-=\[\]{};:"\\|<>/?`~]'),
//         ),
//       );
//     }

//     return formatters;
//   }

//   @override
//   Widget build(BuildContext context) {
//     return TextFormField(
//       minLines: 1,
//       maxLines: widget.maxline,
//       maxLength: widget.maxLength,
//       keyboardType: widget.type,
//       focusNode: widget.focusNode,
//       controller: widget.controller,
//       onEditingComplete: widget.onEditingComplete,
//       onChanged: widget.onChanged, // Add onChanged handler
//       enabled: widget.isEnable,
//       obscureText: widget.isPassword ? _obscureText : false,
//       inputFormatters: _getInputFormatters(),
//       validator: (value) {
//         if (value!.isEmpty) {
//           return widget.errorMsg ?? "This field is required";
//         }
//         return null;
//       },
//       style: TextStyle(
//         color: widget.isEnable ? AppTheme.textPrimary : AppTheme.textDisabled,
//         fontSize: 16,
//         fontWeight: FontWeight.w500,
//       ),
//       decoration: InputDecoration(
//         labelText: widget.labelText,
//         hintText: widget.hintText,
//         filled: true,
//         fillColor: widget.isEnable ? AppTheme.cardWhite : AppTheme.surfaceGray,
//         counterText: widget.showCounter ? null : '',

//         // Label Style
//         labelStyle: TextStyle(
//           color:
//               widget.isEnable ? AppTheme.textSecondary : AppTheme.textDisabled,
//           fontSize: 16,
//           fontWeight: FontWeight.w500,
//         ),

//         // Hint Style
//         hintStyle: TextStyle(
//           color: AppTheme.textTertiary,
//           fontSize: 16,
//           fontWeight: FontWeight.w400,
//         ),

//         // Prefix Icon
//         prefixIcon:
//             widget.prefixIcon != null
//                 ? Icon(
//                   widget.prefixIcon,
//                   color:
//                       widget.isEnable
//                           ? AppTheme.primaryBlue
//                           : AppTheme.textDisabled,
//                   size: 22,
//                 )
//                 : null,

//         // Suffix Icon - Updated to handle clickable suffix icon
//         suffixIcon: widget.isPassword
//             ? IconButton(
//                 icon: Icon(
//                   _obscureText ? Icons.visibility_off : Icons.visibility,
//                   color:
//                       widget.isEnable
//                           ? AppTheme.primaryBlue
//                           : AppTheme.textDisabled,
//                   size: 22,
//                 ),
//                 onPressed:
//                     widget.isEnable
//                         ? () {
//                           setState(() {
//                             _obscureText = !_obscureText;
//                           });
//                         }
//                         : null,
//               )
//             : (widget.suffixIcon != null
//                 ? (widget.onSuffixIconPressed != null
//                     ? IconButton(
//                         icon: Icon(
//                           widget.suffixIcon,
//                           color:
//                               widget.isEnable
//                                   ? AppTheme.primaryBlue
//                                   : AppTheme.textDisabled,
//                           size: 22,
//                         ),
//                         onPressed: widget.isEnable ? widget.onSuffixIconPressed : null,
//                       )
//                     : Icon(
//                         widget.suffixIcon,
//                         color:
//                             widget.isEnable
//                                 ? AppTheme.primaryBlue
//                                 : AppTheme.textDisabled,
//                         size: 22,
//                       ))
//                 : null),

//         // Border Styles
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12),
//           borderSide: BorderSide(color: AppTheme.borderGray, width: 1.5),
//         ),

//         enabledBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12),
//           borderSide: BorderSide(color: AppTheme.borderGray, width: 1.5),
//         ),

//         focusedBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12),
//           borderSide: BorderSide(color: AppTheme.primaryBlue, width: 2),
//         ),

//         errorBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12),
//           borderSide: BorderSide(color: AppTheme.errorRed, width: 1.5),
//         ),

//         focusedErrorBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12),
//           borderSide: BorderSide(color: AppTheme.errorRed, width: 2),
//         ),

//         disabledBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12),
//           borderSide: BorderSide(
//             color: AppTheme.textDisabled.withOpacity(0.3),
//             width: 1,
//           ),
//         ),

//         // Content Padding
//         contentPadding: const EdgeInsets.symmetric(
//           horizontal: 16,
//           vertical: 16,
//         ),

//         // Error Style
//         errorStyle: TextStyle(
//           color: AppTheme.errorRed,
//           fontSize: 12,
//           fontWeight: FontWeight.w500,
//         ),

//         // Counter Style
//         counterStyle: TextStyle(color: AppTheme.textTertiary, fontSize: 12),
//       ),
//     );
//   }
// }

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:mobile_sales_app/theme/apptheme.dart';

/// A modern, theme-aware text field widget with built-in validation,
/// password visibility toggle, and Light/Dark mode support.
///
/// 100% backward-compatible with all existing constructor parameters.
class CustomTextfield extends StatefulWidget {
  /// Text label displayed inside/above the text field.
  /// Pass an empty string to omit the floating label cleanly.
  final String labelText;

  /// Optional placeholder text shown when the field is empty.
  final String? hintText;

  /// Custom error message shown when validation fails.
  /// If not provided, defaults to "This field is required".
  final String? errorMsg;

  /// Optional custom validator. Falls back to required check when omitted.
  final String? Function(String?)? validator;

  /// Icon displayed at the start of the text field.
  final IconData? prefixIcon;

  /// Icon displayed at the end of the text field (not used when isPassword is true).
  final IconData? suffixIcon;

  /// Callback triggered when suffix icon is pressed.
  final VoidCallback? onSuffixIconPressed;

  /// Whether this field is for password entry, enabling visibility toggle.
  final bool isPassword;

  /// Maximum number of lines to display (for multiline input).
  final int maxline;

  /// Maximum number of characters allowed. Defaults to 1000.
  final int maxLength;

  /// Controller to manage the text entry.
  final TextEditingController controller;

  /// Keyboard type to display when editing.
  final TextInputType type;

  /// Whether the field is editable.
  final bool isEnable;

  /// Optional focus node to control focus behavior.
  final FocusNode? focusNode;

  /// Callback triggered when editing is completed (e.g., pressing Enter).
  final VoidCallback? onEditingComplete;

  /// Callback triggered whenever the text changes.
  final Function(String)? onChanged;

  /// Whether to show the character counter below the field.
  final bool showCounter;

  /// Whether to restrict input to ASCII/English characters.
  final bool englishOnly;

  const CustomTextfield({
    super.key,
    required this.labelText,
    this.hintText,
    this.errorMsg,
    this.validator,
    this.prefixIcon,
    this.suffixIcon,
    this.onSuffixIconPressed,
    this.isPassword = false,
    this.maxline = 1,
    this.maxLength = 1000,
    required this.controller,
    this.type = TextInputType.text,
    this.isEnable = true,
    this.focusNode,
    this.onEditingComplete,
    this.onChanged,
    this.showCounter = false,
    this.englishOnly = true,
  });

  @override
  State<CustomTextfield> createState() => _CustomTextfieldState();
}

class _CustomTextfieldState extends State<CustomTextfield> {
  bool _obscureText = true;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.isPassword;
  }

  List<TextInputFormatter> _getInputFormatters() {
    final List<TextInputFormatter> formatters = [
      LengthLimitingTextInputFormatter(widget.maxLength),
    ];

    if (widget.englishOnly) {
      formatters.add(
        FilteringTextInputFormatter.allow(
          RegExp(r'[a-zA-Z0-9\s.,!?@#$%^&*()_+\-=\[\]{};:"\\|<>/?`~]'),
        ),
      );
    }

    return formatters;
  }

  OutlineInputBorder _buildBorder(Color color, {double width = 1.0}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppTheme.radiusMd),
      borderSide: BorderSide(color: color, width: width),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final Color primaryColor = AppTheme.getPrimaryColor(context);
    final Color errorColor = AppTheme.getErrorColor(context);
    final Color textPrimary = AppTheme.getPrimaryTextColor(context);
    final Color textSecondary = AppTheme.getSecondaryTextColor(context);
    final Color borderColor = AppTheme.getBorderColor(context);

    final Color disabledText = textSecondary.withValues(alpha: 0.65);
    final Color fillColor = widget.isEnable
        ? AppTheme.getSurfaceColor(context)
        : (isDark
              ? AppTheme.surfaceDark.withValues(alpha: 0.5)
              : AppTheme.surfaceGray.withValues(alpha: 0.7));

    final Color iconColor = widget.isEnable
        ? primaryColor
        : textSecondary.withValues(alpha: 0.55);

    final bool hasLabel = widget.labelText.trim().isNotEmpty;

    return TextFormField(
      minLines: 1,
      maxLines: widget.isPassword ? 1 : widget.maxline,
      maxLength: widget.maxLength,
      keyboardType: widget.type,
      focusNode: widget.focusNode,
      controller: widget.controller,
      onEditingComplete: widget.onEditingComplete,
      onChanged: widget.onChanged,
      enabled: widget.isEnable,
      obscureText: widget.isPassword ? _obscureText : false,
      inputFormatters: _getInputFormatters(),
      cursorColor: primaryColor,
      validator:
          widget.validator ??
          (value) {
            if (value == null || value.trim().isEmpty) {
              return widget.errorMsg ?? 'This field is required';
            }
            return null;
          },
      style: TextStyle(
        color: widget.isEnable ? textPrimary : disabledText,
        fontSize: 15,
        fontWeight: FontWeight.w500,
      ),
      decoration: InputDecoration(
        labelText: hasLabel ? widget.labelText : null,
        hintText: widget.hintText,
        filled: true,
        fillColor: fillColor,
        counterText: widget.showCounter ? null : '',
        isDense: false,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 15,
        ),
        labelStyle: TextStyle(
          color: widget.isEnable ? textSecondary : disabledText,
          fontSize: 14.5,
          fontWeight: FontWeight.w500,
        ),
        floatingLabelStyle: TextStyle(
          color: primaryColor,
          fontSize: 13.5,
          fontWeight: FontWeight.w600,
        ),
        hintStyle: TextStyle(
          color: textSecondary.withValues(alpha: 0.7),
          fontSize: 14.5,
          fontWeight: FontWeight.w400,
        ),
        prefixIcon: widget.prefixIcon != null
            ? Icon(widget.prefixIcon, color: iconColor, size: 20)
            : null,
        suffixIcon: _buildSuffixIcon(iconColor),
        border: _buildBorder(borderColor),
        enabledBorder: _buildBorder(borderColor),
        focusedBorder: _buildBorder(primaryColor, width: 1.5),
        errorBorder: _buildBorder(errorColor, width: 1.25),
        focusedErrorBorder: _buildBorder(errorColor, width: 1.75),
        disabledBorder: _buildBorder(borderColor.withValues(alpha: 0.6)),
        errorStyle: TextStyle(
          color: errorColor,
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
        counterStyle: TextStyle(color: textSecondary, fontSize: 11.5),
      ),
    );
  }

  Widget? _buildSuffixIcon(Color iconColor) {
    if (widget.isPassword) {
      return IconButton(
        tooltip: _obscureText ? 'Show password' : 'Hide password',
        icon: Icon(
          _obscureText
              ? Icons.visibility_off_rounded
              : Icons.visibility_rounded,
          color: iconColor,
          size: 20,
        ),
        onPressed: widget.isEnable
            ? () => setState(() => _obscureText = !_obscureText)
            : null,
      );
    }

    if (widget.suffixIcon == null) return null;

    if (widget.onSuffixIconPressed != null) {
      return IconButton(
        icon: Icon(widget.suffixIcon, color: iconColor, size: 20),
        onPressed: widget.isEnable ? widget.onSuffixIconPressed : null,
      );
    }

    return Icon(widget.suffixIcon, color: iconColor, size: 20);
  }
}
