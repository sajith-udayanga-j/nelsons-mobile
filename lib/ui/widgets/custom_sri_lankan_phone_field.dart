import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:mobile_sales_app/theme/apptheme.dart';

/// A customizable phone number field widget specifically designed for Sri Lankan phone numbers.
///
/// This widget provides automatic formatting, validation, and consistent styling
/// with your app theme. It supports both mobile and landline formats.
///
/// Supported formats:
/// - Mobile: +94 77 123 4567, +94 71 123 4567, etc.
/// - Landline: +94 11 234 5678, +94 81 234 5678, etc.
///
/// Example:
/// ```dart
/// CustomSriLankaPhoneField(
///   labelText: 'Phone Number',
///   controller: phoneController,
///   onChanged: (phone) => print('Phone: $phone'),
/// )
/// ```
class CustomSriLankaPhoneField extends StatefulWidget {
  /// Text label displayed above the phone field.
  final String labelText;

  /// Optional placeholder text shown when the field is empty.
  final String? hintText;

  /// Custom error message shown when validation fails.
  final String? errorMsg;

  /// Controller to manage the phone number entry.
  final TextEditingController controller;

  /// Whether the field is editable.
  final bool isEnabled;

  /// Optional focus node to control the focus behavior.
  final FocusNode? focusNode;

  /// Callback triggered when editing is completed.
  final VoidCallback? onEditingComplete;

  /// Callback triggered whenever the phone number changes.
  final Function(String)? onChanged;

  /// Whether to show the country flag icon.
  final bool showFlag;

  /// Whether to auto-format the phone number as user types.
  final bool autoFormat;

  /// Creates a custom Sri Lankan phone field.
  ///
  /// The [labelText] and [controller] parameters are required.
  const CustomSriLankaPhoneField({
    super.key,
    required this.labelText,
    this.hintText,
    this.errorMsg,
    required this.controller,
    this.isEnabled = true,
    this.focusNode,
    this.onEditingComplete,
    this.onChanged,
    this.showFlag = true,
    this.autoFormat = true,
  });

  @override
  State<CustomSriLankaPhoneField> createState() => _CustomSriLankaPhoneFieldState();
}

class _CustomSriLankaPhoneFieldState extends State<CustomSriLankaPhoneField> {
  late TextEditingController _controller;
  String _previousText = '';

  @override
  void initState() {
    super.initState();
    _controller = widget.controller;
    _previousText = _controller.text;
    _controller.addListener(_handleTextChange);
  }

  @override
  void dispose() {
    _controller.removeListener(_handleTextChange);
    super.dispose();
  }

  /// Handles text changes for auto-formatting
  void _handleTextChange() {
    if (!widget.autoFormat) return;

    final String currentText = _controller.text;
    if (currentText != _previousText) {
      final String formatted = _formatPhoneNumber(currentText);
      if (formatted != currentText) {
        _controller.value = TextEditingValue(
          text: formatted,
          selection: TextSelection.collapsed(
            offset: formatted.length,
          ),
        );
      }
      _previousText = formatted;
      widget.onChanged?.call(formatted);
    }
  }

  /// Formats the phone number as user types
  String _formatPhoneNumber(String input) {
    // Remove all non-digit characters
    String digitsOnly = input.replaceAll(RegExp(r'[^\d]'), '');
    
    // Don't add +94, just format the local number
    if (digitsOnly.isEmpty) return digitsOnly;

    // Ensure it starts with 0 for local format
    if (!digitsOnly.startsWith('0')) {
      digitsOnly = '0$digitsOnly';
    }

    if (digitsOnly.length <= 3) return digitsOnly;

    // Format as 0XX XXX XXXX
    String formatted = digitsOnly.substring(0, 3);
    String remaining = digitsOnly.substring(3);

    if (remaining.length >= 3) {
      formatted += ' ${remaining.substring(0, 3)}';
      remaining = remaining.substring(3);
    }

    if (remaining.isNotEmpty) {
      formatted += ' $remaining';
    }

    return formatted;
  }

  /// Validates Sri Lankan phone number
  String? _validatePhoneNumber(String? value) {
    if (value == null || value.isEmpty) {
      return widget.errorMsg ?? 'Phone number is required';
    }

    // Remove formatting for validation
    String digitsOnly = value.replaceAll(RegExp(r'[^\d]'), '');
    
    // Should start with 07 and have 10 digits total
    if (!digitsOnly.startsWith('07') || digitsOnly.length != 10) {
      return 'Please enter a valid mobile number (07X XXX XXXX)';
    }

    return null;
  }

  /// Gets the phone type (Mobile/Landline)
  String _getPhoneType() {
    String digitsOnly = _controller.text.replaceAll(RegExp(r'[^\d]'), '');
    if (digitsOnly.length >= 3 && digitsOnly.startsWith('07')) {
      return 'Mobile';
    }
    return '';
  }

  /// Creates input formatters for the phone field
  List<TextInputFormatter> _getInputFormatters() {
    List<TextInputFormatter> formatters = [];
    
    // Limit to reasonable phone number length
    formatters.add(LengthLimitingTextInputFormatter(12)); // 0XX XXX XXXX format
    
    if (!widget.autoFormat) {
      // Allow digits, spaces, + and - for manual formatting
      formatters.add(
        FilteringTextInputFormatter.allow(RegExp(r'[\d\s\+\-]')),
      );
    }

    return formatters;
  }

  @override
  Widget build(BuildContext context) {
    final phoneType = _getPhoneType();
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFormField(
          controller: _controller,
          focusNode: widget.focusNode,
          onEditingComplete: widget.onEditingComplete,
          enabled: widget.isEnabled,
          keyboardType: TextInputType.phone,
          inputFormatters: _getInputFormatters(),
          validator: _validatePhoneNumber,
          style: TextStyle(
            color: widget.isEnabled ? AppTheme.textPrimary : AppTheme.textDisabled,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
          decoration: InputDecoration(
            labelText: widget.labelText,
            hintText: widget.hintText ?? 'Enter phone number',
            filled: true,
            fillColor: widget.isEnabled ? AppTheme.cardWhite : AppTheme.surfaceGray,

            // Label Style
            labelStyle: TextStyle(
              color: widget.isEnabled ? AppTheme.textSecondary : AppTheme.textDisabled,
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),

            // Hint Style
            hintStyle: TextStyle(
              color: AppTheme.textTertiary,
              fontSize: 16,
              fontWeight: FontWeight.w400,
            ),

            // Prefix Icon - Phone Icon (simplified)
            prefixIcon: Icon(
              Icons.phone,
              color: widget.isEnabled ? AppTheme.primaryBlue : AppTheme.textDisabled,
              size: 22,
            ),

            // Suffix Icon - Phone type indicator
            suffixIcon: phoneType.isNotEmpty
                ? Padding(
                    padding: const EdgeInsets.all(8),
                    child: Container(
                      width: 50,
                      height: 24,
                      decoration: BoxDecoration(
                        color: phoneType == 'Mobile' 
                            ? AppTheme.successGreen.withValues(alpha: 0.1)
                            : AppTheme.primaryBlue.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: phoneType == 'Mobile' 
                              ? AppTheme.successGreen
                              : AppTheme.primaryBlue,
                          width: 1,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          phoneType,
                          style: TextStyle(
                            color: phoneType == 'Mobile' 
                                ? AppTheme.successGreen
                                : AppTheme.primaryBlue,
                            fontSize: 9,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  )
                : null,

            // Border Styles
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: AppTheme.borderGray, width: 1.5),
            ),

            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: AppTheme.borderGray, width: 1.5),
            ),

            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: AppTheme.primaryBlue, width: 2),
            ),

            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: AppTheme.errorRed, width: 1.5),
            ),

            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: AppTheme.errorRed, width: 2),
            ),

            disabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: AppTheme.textDisabled.withValues(alpha:  0.3),
                width: 1,
              ),
            ),

            // Content Padding
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 16,
            ),

            // Error Style
            errorStyle: TextStyle(
              color: AppTheme.errorRed,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),

        // Helper text showing supported formats
        if (widget.isEnabled && _controller.text.isEmpty)
          Padding(
            padding: const EdgeInsets.only(left: 12, top: 4),
            child: Text(
              'Format: 07X XXX XXXX (mobile only)',
              style: TextStyle(
                color: AppTheme.textTertiary,
                fontSize: 11,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
      ],
    );
  }
}

// Extension to get clean phone number without formatting
extension PhoneNumberExtension on String {
  /// Returns the phone number with only digits and country code
  String get cleanPhoneNumber {
    return replaceAll(RegExp(r'[^\d]'), '');
  }

  /// Returns the phone number without country code
  String get localPhoneNumber {
    return cleanPhoneNumber;
  }

  /// Checks if the phone number is a valid Sri Lankan number
  bool get isValidSriLankanPhone {
    String digitsOnly = replaceAll(RegExp(r'[^\d]'), '');
    return digitsOnly.startsWith('07') && digitsOnly.length == 10;
  }
}