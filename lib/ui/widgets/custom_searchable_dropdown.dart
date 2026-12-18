// import 'package:material_ui/material_ui.dart';
// import 'package:mobile_sales_app/theme/apptheme.dart';

// /// Compact, modern searchable dropdown.
// ///
// /// - 44 px trigger height (same as CustomTextfield)
// /// - Floating label animates up when open or value selected
// /// - Icon tints to error red on validation fail
// /// - Menu opens inline (no overlay) — safe inside SingleChildScrollView
// class CustomSearchableDropdown<T> extends StatefulWidget {
//   final String labelText;
//   final String? hintText;
//   final String? errorMsg;
//   final IconData? prefixIcon;
//   final List<T> items;
//   final String Function(T)? itemToString;
//   final T? value;
//   final ValueChanged<T?>? onChanged;
//   final bool isSearchEnabled;
//   final bool isEnabled;
//   final FocusNode? focusNode;
//   final String searchHintText;
//   final double? maxHeight;
//   final bool Function(T item, String query)? searchMatcher;

//   const CustomSearchableDropdown({
//     super.key,
//     required this.labelText,
//     this.hintText,
//     this.errorMsg,
//     this.prefixIcon,
//     required this.items,
//     this.itemToString,
//     this.value,
//     this.onChanged,
//     this.isSearchEnabled = true,
//     this.isEnabled = true,
//     this.focusNode,
//     this.searchHintText = 'Search...',
//     this.maxHeight = 260,
//     this.searchMatcher,
//   });

//   @override
//   State<CustomSearchableDropdown<T>> createState() =>
//       _CustomSearchableDropdownState<T>();
// }

// class _CustomSearchableDropdownState<T>
//     extends State<CustomSearchableDropdown<T>>
//     with SingleTickerProviderStateMixin {
//   final _searchController = TextEditingController();
//   late AnimationController _chevronController;

//   bool _isOpen = false;
//   List<T> _filtered = [];
//   String? _errorText;

//   @override
//   void initState() {
//     super.initState();
//     _filtered = List.from(widget.items);
//     _chevronController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 180),
//     );
//   }

//   @override
//   void dispose() {
//     _searchController.dispose();
//     _chevronController.dispose();
//     super.dispose();
//   }

//   String _label(T item) => widget.itemToString?.call(item) ?? item.toString();

//   bool _matches(T item, String q) =>
//       widget.searchMatcher?.call(item, q) ??
//       _label(item).toLowerCase().contains(q.toLowerCase());

//   void _filter(String q) {
//     setState(() {
//       _filtered =
//           q.isEmpty
//               ? List.from(widget.items)
//               : widget.items.where((i) => _matches(i, q)).toList();
//     });
//   }

//   void _open() {
//     if (!widget.isEnabled || _isOpen) return;
//     _filtered = List.from(widget.items);
//     _searchController.clear();
//     _errorText = null;
//     setState(() => _isOpen = true);
//     _chevronController.forward();
//   }

//   void _close() {
//     if (!_isOpen) return;
//     _errorText =
//         widget.value == null && widget.errorMsg != null
//             ? widget.errorMsg
//             : null;
//     setState(() => _isOpen = false);
//     _chevronController.reverse();
//   }

//   // ── Trigger field ───────────────────────────────────────────────
//   Widget _buildTrigger() {
//     final bool hasValue = widget.value != null;
//     final bool showFloating = hasValue || _isOpen;

//     Color borderColor;
//     double borderWidth;
//     if (_errorText != null) {
//       borderColor = AppTheme.errorRed;
//       borderWidth = 1.5;
//     } else if (_isOpen) {
//       borderColor = AppTheme.primaryBlue;
//       borderWidth = 1.5;
//     } else if (hasValue) {
//       borderColor = AppTheme.primaryBlue.withValues(alpha: 0.35);
//       borderWidth = 1;
//     } else {
//       borderColor = AppTheme.borderGray;
//       borderWidth = 1;
//     }

//     Color iconColor =
//         _errorText != null
//             ? AppTheme.errorRed
//             : widget.isEnabled
//             ? AppTheme.primaryBlue
//             : AppTheme.textDisabled;

//     return GestureDetector(
//       onTap: _isOpen ? _close : _open,
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 150),
//         height: 44,
//         decoration: BoxDecoration(
//           color: widget.isEnabled ? AppTheme.cardWhite : AppTheme.surfaceGray,
//           borderRadius: BorderRadius.circular(10),
//           border: Border.all(color: borderColor, width: borderWidth),
//         ),
//         padding: const EdgeInsets.symmetric(horizontal: 12),
//         child: Row(
//           children: [
//             if (widget.prefixIcon != null) ...[
//               Icon(widget.prefixIcon, color: iconColor, size: 18),
//               const SizedBox(width: 8),
//             ],
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   // Floating label
//                   AnimatedSwitcher(
//                     duration: const Duration(milliseconds: 150),
//                     child:
//                         showFloating
//                             ? Text(
//                               widget.labelText,
//                               key: const ValueKey('label-float'),
//                               style: TextStyle(
//                                 fontSize: 10,
//                                 fontWeight: FontWeight.w500,
//                                 color:
//                                     _errorText != null
//                                         ? AppTheme.errorRed
//                                         : _isOpen
//                                         ? AppTheme.primaryBlue
//                                         : AppTheme.textSecondary,
//                                 height: 1.1,
//                               ),
//                             )
//                             : const SizedBox.shrink(
//                               key: ValueKey('label-hidden'),
//                             ),
//                   ),
//                   // Value / placeholder
//                   Text(
//                     hasValue
//                         ? _label(widget.value as T)
//                         : showFloating
//                         ? (widget.hintText ?? '')
//                         : widget.labelText,
//                     style: TextStyle(
//                       fontSize: 13,
//                       fontWeight: FontWeight.w500,
//                       color:
//                           hasValue
//                               ? (widget.isEnabled
//                                   ? AppTheme.textPrimary
//                                   : AppTheme.textDisabled)
//                               : AppTheme.textTertiary,
//                       height: 1.2,
//                     ),
//                     maxLines: 1,
//                     overflow: TextOverflow.ellipsis,
//                   ),
//                 ],
//               ),
//             ),
//             const SizedBox(width: 4),
//             RotationTransition(
//               turns: Tween(begin: 0.0, end: 0.5).animate(
//                 CurvedAnimation(
//                   parent: _chevronController,
//                   curve: Curves.easeOut,
//                 ),
//               ),
//               child: Icon(
//                 Icons.keyboard_arrow_down_rounded,
//                 color: iconColor,
//                 size: 20,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // ── Dropdown menu ───────────────────────────────────────────────
//   Widget _buildMenu() {
//     return Container(
//       margin: const EdgeInsets.only(top: 4),
//       constraints: BoxConstraints(maxHeight: widget.maxHeight ?? 260),
//       decoration: BoxDecoration(
//         color: AppTheme.cardWhite,
//         borderRadius: BorderRadius.circular(10),
//         border: Border.all(color: AppTheme.borderGray),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withValues(alpha: 0.06),
//             blurRadius: 12,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           // Search field
//           if (widget.isSearchEnabled)
//             Container(
//               padding: const EdgeInsets.all(8),
//               decoration: BoxDecoration(
//                 color: AppTheme.getBackgroundColor(
//                   // ignore: use_build_context_synchronously
//                   context,
//                 ),
//                 border: Border(bottom: BorderSide(color: AppTheme.borderGray)),
//               ),
//               child: Row(
//                 children: [
//                   Icon(Icons.search, size: 16, color: AppTheme.textTertiary),
//                   const SizedBox(width: 6),
//                   Expanded(
//                     child: TextField(
//                       controller: _searchController,
//                       onChanged: _filter,
//                       autofocus: true,
//                       style: const TextStyle(fontSize: 13),
//                       decoration: InputDecoration(
//                         hintText: widget.searchHintText,
//                         hintStyle: TextStyle(
//                           fontSize: 13,
//                           color: AppTheme.textTertiary,
//                         ),
//                         border: InputBorder.none,
//                         isDense: true,
//                         contentPadding: EdgeInsets.zero,
//                         suffixIcon:
//                             _searchController.text.isNotEmpty
//                                 ? GestureDetector(
//                                   onTap: () {
//                                     _searchController.clear();
//                                     _filter('');
//                                   },
//                                   child: Icon(
//                                     Icons.close,
//                                     size: 14,
//                                     color: AppTheme.textTertiary,
//                                   ),
//                                 )
//                                 : null,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//           // Items list
//           Flexible(
//             child:
//                 _filtered.isEmpty
//                     ? Padding(
//                       padding: const EdgeInsets.symmetric(vertical: 16),
//                       child: Text(
//                         'No results',
//                         style: TextStyle(
//                           fontSize: 13,
//                           color: AppTheme.textTertiary,
//                         ),
//                         textAlign: TextAlign.center,
//                       ),
//                     )
//                     : ListView.separated(
//                       padding: EdgeInsets.zero,
//                       shrinkWrap: true,
//                       itemCount: _filtered.length,
//                       separatorBuilder:
//                           (_, _) =>
//                               Divider(height: 1, color: AppTheme.borderGray),
//                       itemBuilder: (context, i) {
//                         final item = _filtered[i];
//                         final selected = item == widget.value;
//                         return InkWell(
//                           onTap: () {
//                             widget.onChanged?.call(item);
//                             _close();
//                           },
//                           child: Container(
//                             padding: const EdgeInsets.symmetric(
//                               horizontal: 12,
//                               vertical: 10,
//                             ),
//                             color:
//                                 selected
//                                     ? AppTheme.primaryBlue.withValues(
//                                       alpha: 0.07,
//                                     )
//                                     : null,
//                             child: Row(
//                               children: [
//                                 Expanded(
//                                   child: Text(
//                                     _label(item),
//                                     style: TextStyle(
//                                       fontSize: 13,
//                                       fontWeight:
//                                           selected
//                                               ? FontWeight.w500
//                                               : FontWeight.w400,
//                                       color:
//                                           selected
//                                               ? AppTheme.primaryBlue
//                                               : AppTheme.textPrimary,
//                                     ),
//                                   ),
//                                 ),
//                                 if (selected)
//                                   Icon(
//                                     Icons.check_rounded,
//                                     color: AppTheme.primaryBlue,
//                                     size: 16,
//                                   ),
//                               ],
//                             ),
//                           ),
//                         );
//                       },
//                     ),
//           ),
//         ],
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         _buildTrigger(),
//         if (_isOpen) _buildMenu(),
//         if (_errorText != null)
//           Padding(
//             padding: const EdgeInsets.only(left: 4, top: 4),
//             child: Text(
//               _errorText!,
//               style: TextStyle(
//                 fontSize: 11,
//                 color: AppTheme.errorRed,
//                 fontWeight: FontWeight.w500,
//               ),
//             ),
//           ),
//       ],
//     );
//   }
// }

import 'package:material_ui/material_ui.dart';
import 'package:mobile_sales_app/theme/apptheme.dart';

/// A customizable searchable dropdown widget with consistent styling.
///
/// This widget provides a dropdown with optional search functionality,
/// maintaining the same design language as CustomTextfield.
///
/// Example:
/// ```dart
/// CustomSearchableDropdown<String>(
///   labelText: 'Select Country',
///   hintText: 'Choose a country',
///   items: ['USA', 'Canada', 'UK', 'Australia'],
///   onChanged: (value) => print('Selected: $value'),
///   isSearchEnabled: true,
/// )
/// ```
class CustomSearchableDropdown<T> extends StatefulWidget {
  /// Text label displayed above the dropdown.
  final String labelText;

  /// Optional placeholder text shown when no item is selected.
  final String? hintText;

  /// Custom error message shown when validation fails.
  final String? errorMsg;

  /// Icon displayed at the start of the dropdown.
  final IconData? prefixIcon;

  /// List of items to display in the dropdown.
  final List<T> items;

  /// Function to convert item to display string.
  final String Function(T)? itemToString;

  /// Currently selected value.
  final T? value;

  /// Callback when selection changes.
  final ValueChanged<T?>? onChanged;

  /// Whether search functionality is enabled.
  final bool isSearchEnabled;

  /// Whether the dropdown is enabled.
  final bool isEnabled;

  /// Optional focus node for the dropdown.
  final FocusNode? focusNode;

  /// Placeholder text for the search field when search is enabled.
  final String searchHintText;

  /// Maximum height of the dropdown menu.
  final double? maxHeight;

  /// Function to filter items based on search query.
  final bool Function(T item, String query)? searchMatcher;

  /// Creates a custom searchable dropdown.
  ///
  /// The [labelText] and [items] parameters are required.
  const CustomSearchableDropdown({
    super.key,
    required this.labelText,
    this.hintText,
    this.errorMsg,
    this.prefixIcon,
    required this.items,
    this.itemToString,
    this.value,
    this.onChanged,
    this.isSearchEnabled = true,
    this.isEnabled = true,
    this.focusNode,
    this.searchHintText = 'Search...',
    this.maxHeight = 300,
    this.searchMatcher,
  });

  @override
  State<CustomSearchableDropdown<T>> createState() =>
      _CustomSearchableDropdownState<T>();
}

class _CustomSearchableDropdownState<T>
    extends State<CustomSearchableDropdown<T>> {
  final TextEditingController _searchController = TextEditingController();
  final GlobalKey _dropdownKey = GlobalKey();

  bool _isOpen = false;
  List<T> _filteredItems = [];
  String? _errorText;

  @override
  void initState() {
    super.initState();
    _filteredItems = List.from(widget.items);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  /// Converts item to string for display
  String _getItemString(T item) {
    return widget.itemToString?.call(item) ?? item.toString();
  }

  /// Default search matcher
  bool _defaultSearchMatcher(T item, String query) {
    return _getItemString(item).toLowerCase().contains(query.toLowerCase());
  }

  /// Filters items based on search query
  void _filterItems(String query) {
    setState(() {
      if (query.isEmpty) {
        _filteredItems = List.from(widget.items);
      } else {
        final matcher = widget.searchMatcher ?? _defaultSearchMatcher;
        _filteredItems =
            widget.items.where((item) => matcher(item, query)).toList();
      }
    });
  }

  /// Validates the current selection
  String? _validate() {
    if (widget.value == null && widget.errorMsg != null) {
      return widget.errorMsg ?? "This field is required";
    }
    return null;
  }

  /// Opens the dropdown
  void _openDropdown() {
    if (!widget.isEnabled || _isOpen) return;

    // Auto-hide soft keyboard when opening any combo box / dropdown
    FocusScope.of(context).unfocus();

    _filteredItems = List.from(widget.items);
    _searchController.clear();
    _errorText = null;

    setState(() {
      _isOpen = true;
    });
  }

  /// Closes the dropdown
  void _closeDropdown() {
    if (!_isOpen) return;

    // Prevent focus from jumping back to a previously focused text field
    FocusManager.instance.primaryFocus?.unfocus();

    setState(() {
      _isOpen = false;
      _errorText = _validate();
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool hasValue = widget.value != null;
    final bool shouldShowFloatingLabel = hasValue || _isOpen;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Main dropdown field
        GestureDetector(
          key: _dropdownKey,
          onTap: _isOpen ? _closeDropdown : _openDropdown,
          child: Container(
            decoration: BoxDecoration(
              color:
                  widget.isEnabled ? AppTheme.cardWhite : AppTheme.surfaceGray,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color:
                    _errorText != null
                        ? AppTheme.errorRed
                        : _isOpen
                        ? AppTheme.primaryBlue
                        : AppTheme.borderGray,
                width: _isOpen || _errorText != null ? 2 : 1.5,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              child: Row(
                children: [
                  // Prefix Icon
                  if (widget.prefixIcon != null) ...[
                    Icon(
                      widget.prefixIcon,
                      color:
                          widget.isEnabled
                              ? AppTheme.primaryBlue
                              : AppTheme.textDisabled,
                      size: 22,
                    ),
                    const SizedBox(width: 12),
                  ],

                  // Content Column
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Floating Label
                        if (shouldShowFloatingLabel)
                          AnimatedDefaultTextStyle(
                            duration: const Duration(milliseconds: 200),
                            style: TextStyle(
                              color:
                                  _errorText != null
                                      ? AppTheme.errorRed
                                      : _isOpen
                                      ? AppTheme.primaryBlue
                                      : widget.isEnabled
                                      ? AppTheme.textSecondary
                                      : AppTheme.textDisabled,
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                            child: Text(widget.labelText),
                          ),

                        // Spacing between label and value (only when floating label is shown)
                        if (shouldShowFloatingLabel) const SizedBox(height: 4),

                        // Selected Value or Label/Hint
                        Text(
                          hasValue
                              ? _getItemString(widget.value as T)
                              : shouldShowFloatingLabel
                              ? (widget.hintText ?? '')
                              : widget.labelText,
                          style: TextStyle(
                            color:
                                hasValue
                                    ? (widget.isEnabled
                                        ? AppTheme.textPrimary
                                        : AppTheme.textDisabled)
                                    : shouldShowFloatingLabel
                                    ? AppTheme.textTertiary
                                    : (widget.isEnabled
                                        ? AppTheme.textSecondary
                                        : AppTheme.textDisabled),
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Dropdown Arrow
                  Icon(
                    _isOpen
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                    color:
                        widget.isEnabled
                            ? AppTheme.primaryBlue
                            : AppTheme.textDisabled,
                    size: 24,
                  ),
                ],
              ),
            ),
          ),
        ),

        // Dropdown Menu (positioned below the field)
        if (_isOpen)
          Container(
            margin: const EdgeInsets.only(top: 4),
            constraints: BoxConstraints(
              maxHeight:
                  widget.maxHeight ?? 200, // Reduced default height for dialog
            ),
            decoration: BoxDecoration(
              color: AppTheme.cardWhite,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppTheme.borderGray, width: 1.5),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Search field (if enabled)
                if (widget.isSearchEnabled) ...[
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: TextField(
                      controller: _searchController,
                      onChanged: _filterItems,
                      decoration: InputDecoration(
                        hintText: widget.searchHintText,
                        prefixIcon: const Icon(
                          Icons.search,
                          color: AppTheme.textTertiary,
                          size: 20,
                        ),
                        suffixIcon:
                            _searchController.text.isNotEmpty
                                ? IconButton(
                                  icon: const Icon(
                                    Icons.clear,
                                    color: AppTheme.textTertiary,
                                    size: 20,
                                  ),
                                  onPressed: () {
                                    _searchController.clear();
                                    _filterItems('');
                                  },
                                )
                                : null,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(
                            color: AppTheme.borderGray,
                            width: 1,
                          ),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        hintStyle: TextStyle(
                          color: AppTheme.textTertiary,
                          fontSize: 14,
                        ),
                      ),
                      style: const TextStyle(fontSize: 14),
                    ),
                  ),
                  Divider(height: 1, color: AppTheme.borderGray),
                ],

                // Items list
                Flexible(
                  child:
                      _filteredItems.isEmpty
                          ? Padding(
                            padding: const EdgeInsets.all(16),
                            child: Text(
                              'No items found',
                              style: TextStyle(
                                color: AppTheme.textTertiary,
                                fontSize: 14,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          )
                          : ListView.builder(
                            padding: EdgeInsets.zero,
                            shrinkWrap: true,
                            itemCount: _filteredItems.length,
                            itemBuilder: (context, index) {
                              final item = _filteredItems[index];
                              final isSelected = item == widget.value;

                              return InkWell(
                                onTap: () {
                                  widget.onChanged?.call(item);
                                  _closeDropdown();
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 12,
                                  ),
                                  decoration: BoxDecoration(
                                    color:
                                        isSelected
                                            ? AppTheme.primaryBlue.withValues(
                                              alpha: 0.1,
                                            )
                                            : null,
                                  ),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          _getItemString(item),
                                          style: TextStyle(
                                            color:
                                                isSelected
                                                    ? AppTheme.primaryBlue
                                                    : AppTheme.textPrimary,
                                            fontSize: 16,
                                            fontWeight:
                                                isSelected
                                                    ? FontWeight.w600
                                                    : FontWeight.w400,
                                          ),
                                        ),
                                      ),
                                      if (isSelected)
                                        Icon(
                                          Icons.check,
                                          color: AppTheme.primaryBlue,
                                          size: 20,
                                        ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                ),
              ],
            ),
          ),

        // Error message
        if (_errorText != null)
          Padding(
            padding: const EdgeInsets.only(left: 12, top: 6),
            child: Text(
              _errorText!,
              style: TextStyle(
                color: AppTheme.errorRed,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
      ],
    );
  }
}
