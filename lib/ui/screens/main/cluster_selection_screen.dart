// import 'package:material_ui/material_ui.dart';
// import 'package:mobile_sales_app/business_logic/models/cluster.dart';
// import 'package:mobile_sales_app/theme/apptheme.dart';

// class ClusterSelectionScreen extends StatefulWidget {
//   final List<Cluster> clusters;

//   const ClusterSelectionScreen({
//     super.key,
//     required this.clusters,
//   });

//   @override
//   State<ClusterSelectionScreen> createState() => _ClusterSelectionScreenState();
// }

// class _ClusterSelectionScreenState extends State<ClusterSelectionScreen> {
//   final TextEditingController _searchController = TextEditingController();
//   Cluster? _selectedCluster;
//   String _searchQuery = '';

//   @override
//   void initState() {
//     super.initState();
//     if (widget.clusters.length == 1) {
//       _selectedCluster = widget.clusters.first;
//     }
//   }

//   @override
//   void dispose() {
//     _searchController.dispose();
//     super.dispose();
//   }

//   List<Cluster> get _filteredClusters {
//     if (_searchQuery.trim().isEmpty) return widget.clusters;
//     final q = _searchQuery.trim().toLowerCase();
//     return widget.clusters.where((cluster) {
//       return cluster.code.toLowerCase().contains(q) ||
//           cluster.description.toLowerCase().contains(q);
//     }).toList();
//   }

//   void _confirmSelection() {
//     if (_selectedCluster != null) {
//       Navigator.of(context).pop(_selectedCluster);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final filtered = _filteredClusters;

//     return PopScope(
//       canPop: false,
//       child: Scaffold(
//         backgroundColor: AppTheme.getBackgroundColor(context),
//         body: Column(
//           children: [
//             // Modern Gradient Header
//             Container(
//               width: double.infinity,
//               padding: EdgeInsets.fromLTRB(
//                 20,
//                 MediaQuery.of(context).padding.top + 20,
//                 20,
//                 24,
//               ),
//               decoration: const BoxDecoration(
//                 gradient: LinearGradient(
//                   begin: Alignment.topLeft,
//                   end: Alignment.bottomRight,
//                   colors: [AppTheme.primaryBlue, AppTheme.primaryBlueDark],
//                 ),
//                 borderRadius: BorderRadius.only(
//                   bottomLeft: Radius.circular(28),
//                   bottomRight: Radius.circular(28),
//                 ),
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(
//                     children: [
//                       Container(
//                         padding: const EdgeInsets.all(12),
//                         decoration: BoxDecoration(
//                           color: Colors.white.withValues(alpha: 0.18),
//                           borderRadius: BorderRadius.circular(14),
//                         ),
//                         child: const Icon(
//                           Icons.hub_outlined,
//                           color: Colors.white,
//                           size: 28,
//                         ),
//                       ),
//                       const SizedBox(width: 14),
//                       const Expanded(
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               'Select Your Cluster',
//                               style: TextStyle(
//                                 fontSize: 22,
//                                 fontWeight: FontWeight.bold,
//                                 color: Colors.white,
//                               ),
//                             ),
//                             SizedBox(height: 4),
//                             Text(
//                               'Choose your territory to sync routes & activate device',
//                               style: TextStyle(
//                                 fontSize: 13,
//                                 color: Colors.white70,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 18),

//                   // Search Field
//                   TextField(
//                     controller: _searchController,
//                     onChanged: (value) => setState(() => _searchQuery = value),
//                     style: TextStyle(
//                       color: AppTheme.getPrimaryTextColor(context),
//                       fontSize: 14,
//                     ),
//                     decoration: InputDecoration(
//                       hintText: 'Search cluster by code or name...',
//                       hintStyle: TextStyle(
//                         color: AppTheme.getSecondaryTextColor(context),
//                         fontSize: 13.5,
//                       ),
//                       prefixIcon: Icon(
//                         Icons.search,
//                         color: AppTheme.getSecondaryTextColor(context),
//                       ),
//                       suffixIcon:
//                           _searchQuery.isNotEmpty
//                               ? IconButton(
//                                 icon: const Icon(Icons.clear, size: 18),
//                                 onPressed: () {
//                                   _searchController.clear();
//                                   setState(() => _searchQuery = '');
//                                 },
//                               )
//                               : null,
//                       filled: true,
//                       fillColor: AppTheme.getCardColor(context),
//                       contentPadding: const EdgeInsets.symmetric(
//                         horizontal: 16,
//                         vertical: 12,
//                       ),
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(14),
//                         borderSide: BorderSide.none,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//             // Cluster List
//             Expanded(
//               child:
//                   filtered.isEmpty
//                       ? Center(
//                         child: Padding(
//                           padding: const EdgeInsets.all(24),
//                           child: Column(
//                             mainAxisSize: MainAxisSize.min,
//                             children: [
//                               Icon(
//                                 Icons.search_off,
//                                 size: 52,
//                                 color: AppTheme.getSecondaryTextColor(context),
//                               ),
//                               const SizedBox(height: 12),
//                               Text(
//                                 'No matching clusters found',
//                                 style: TextStyle(
//                                   fontSize: 16,
//                                   fontWeight: FontWeight.w600,
//                                   color: AppTheme.getPrimaryTextColor(context),
//                                 ),
//                               ),
//                               const SizedBox(height: 6),
//                               Text(
//                                 'Try searching with a different cluster code or name.',
//                                 textAlign: TextAlign.center,
//                                 style: TextStyle(
//                                   fontSize: 13,
//                                   color: AppTheme.getSecondaryTextColor(
//                                     context,
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       )
//                       : ListView.separated(
//                         padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
//                         itemCount: filtered.length,
//                         separatorBuilder: (_, _) => const SizedBox(height: 10),
//                         itemBuilder: (context, index) {
//                           final cluster = filtered[index];
//                           final isSelected =
//                               _selectedCluster?.code == cluster.code;

//                           return AnimatedContainer(
//                             duration: const Duration(milliseconds: 200),
//                             decoration: BoxDecoration(
//                               color:
//                                   isSelected
//                                       ? AppTheme.primaryBlue.withValues(
//                                         alpha: 0.08,
//                                       )
//                                       : AppTheme.getCardColor(context),
//                               borderRadius: BorderRadius.circular(16),
//                               border: Border.all(
//                                 color:
//                                     isSelected
//                                         ? AppTheme.primaryBlue
//                                         : AppTheme.getBorderColor(context),
//                                 width: isSelected ? 2 : 1,
//                               ),
//                               boxShadow: [
//                                 BoxShadow(
//                                   color: Colors.black.withValues(alpha: 0.04),
//                                   blurRadius: 8,
//                                   offset: const Offset(0, 2),
//                                 ),
//                               ],
//                             ),
//                             child: InkWell(
//                               onTap: () {
//                                 setState(() => _selectedCluster = cluster);
//                               },
//                               borderRadius: BorderRadius.circular(16),
//                               child: Padding(
//                                 padding: const EdgeInsets.all(16),
//                                 child: Row(
//                                   children: [
//                                     Container(
//                                       padding: const EdgeInsets.symmetric(
//                                         horizontal: 10,
//                                         vertical: 8,
//                                       ),
//                                       decoration: BoxDecoration(
//                                         color:
//                                             isSelected
//                                                 ? AppTheme.primaryBlue
//                                                 : AppTheme.primaryBlue
//                                                     .withValues(alpha: 0.1),
//                                         borderRadius: BorderRadius.circular(10),
//                                       ),
//                                       child: Text(
//                                         cluster.code,
//                                         style: TextStyle(
//                                           fontWeight: FontWeight.bold,
//                                           fontSize: 13,
//                                           color:
//                                               isSelected
//                                                   ? Colors.white
//                                                   : AppTheme.primaryBlue,
//                                         ),
//                                       ),
//                                     ),
//                                     const SizedBox(width: 14),
//                                     Expanded(
//                                       child: Column(
//                                         crossAxisAlignment:
//                                             CrossAxisAlignment.start,
//                                         children: [
//                                           Text(
//                                             cluster.description,
//                                             style: TextStyle(
//                                               fontSize: 15.5,
//                                               fontWeight: FontWeight.w600,
//                                               color:
//                                                   AppTheme.getPrimaryTextColor(
//                                                     context,
//                                                   ),
//                                             ),
//                                           ),
//                                           const SizedBox(height: 2),
//                                           Text(
//                                             'Cluster Code: ${cluster.code}',
//                                             style: TextStyle(
//                                               fontSize: 12,
//                                               color:
//                                                   AppTheme.getSecondaryTextColor(
//                                                     context,
//                                                   ),
//                                             ),
//                                           ),
//                                         ],
//                                       ),
//                                     ),
//                                     Icon(
//                                       isSelected
//                                           ? Icons.check_circle
//                                           : Icons.radio_button_unchecked,
//                                       color:
//                                           isSelected
//                                               ? AppTheme.primaryBlue
//                                               : AppTheme.getTertiaryTextColor(
//                                                 context,
//                                               ),
//                                       size: 24,
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                           );
//                         },
//                       ),
//             ),

//             // Sticky Bottom Continue Bar
//             Container(
//               padding: EdgeInsets.fromLTRB(
//                 16,
//                 12,
//                 16,
//                 16 + MediaQuery.of(context).padding.bottom,
//               ),
//               decoration: BoxDecoration(
//                 color: AppTheme.getCardColor(context),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.black.withValues(alpha: 0.06),
//                     blurRadius: 10,
//                     offset: const Offset(0, -2),
//                   ),
//                 ],
//               ),
//               child: SizedBox(
//                 width: double.infinity,
//                 height: 52,
//                 child: ElevatedButton.icon(
//                   onPressed:
//                       _selectedCluster == null ? null : _confirmSelection,
//                   icon: const Icon(Icons.arrow_forward),
//                   label: Text(
//                     _selectedCluster == null
//                         ? 'Select a Cluster to Continue'
//                         : 'Continue with ${_selectedCluster!.description}',
//                     overflow: TextOverflow.ellipsis,
//                     style: const TextStyle(
//                       fontSize: 15.5,
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: AppTheme.primaryBlue,
//                     foregroundColor: Colors.white,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(14),
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:material_ui/material_ui.dart';
import 'package:mobile_sales_app/business_logic/models/cluster.dart';
import 'package:mobile_sales_app/theme/apptheme.dart';

class ClusterSelectionScreen extends StatefulWidget {
  final List<Cluster> clusters;

  const ClusterSelectionScreen({super.key, required this.clusters});

  @override
  State<ClusterSelectionScreen> createState() => _ClusterSelectionScreenState();
}

class _ClusterSelectionScreenState extends State<ClusterSelectionScreen> {
  final TextEditingController _searchController = TextEditingController();
  Cluster? _selectedCluster;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    if (widget.clusters.length == 1) {
      _selectedCluster = widget.clusters.first;
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Cluster> get _filteredClusters {
    if (_searchQuery.trim().isEmpty) return widget.clusters;
    final q = _searchQuery.trim().toLowerCase();
    return widget.clusters.where((cluster) {
      return cluster.code.toLowerCase().contains(q) ||
          cluster.description.toLowerCase().contains(q);
    }).toList();
  }

  void _clearSearch() {
    _searchController.clear();
    setState(() => _searchQuery = '');
  }

  void _confirmSelection() {
    if (_selectedCluster != null) {
      Navigator.of(context).pop(_selectedCluster);
    }
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filteredClusters;
    final primary = AppTheme.getPrimaryColor(context);
    final actionPrimary = AppTheme.getPrimaryActionColor(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: AppTheme.getBackgroundColor(context),
        body: Column(
          children: [
            // Surface-Adaptive Branded Header + Search
            Container(
              width: double.infinity,
              padding: EdgeInsets.fromLTRB(
                16,
                MediaQuery.of(context).padding.top + 16,
                16,
                14,
              ),
              decoration: BoxDecoration(
                color: AppTheme.getCardColor(context),
                border: Border(
                  bottom: BorderSide(
                    color: AppTheme.getBorderColor(context),
                    width: 1,
                  ),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        padding: const EdgeInsets.all(6),
                        decoration: AppTheme.getTonalIconDecoration(
                          context,
                          primary,
                          radius: 12,
                        ),
                        child: Image.asset(
                          'assets/images/nelsons_logo_icon.png',
                          fit: BoxFit.contain,
                          errorBuilder: (_, _, _) => Icon(
                            Icons.hub_outlined,
                            color: primary,
                            size: 22,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Select Your Cluster',
                              style: TextStyle(
                                fontSize: 19,
                                fontWeight: FontWeight.w800,
                                letterSpacing: -0.3,
                                color: AppTheme.getPrimaryTextColor(context),
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'Choose your territory to sync routes & activate device',
                              style: TextStyle(
                                fontSize: 12.5,
                                color: AppTheme.getSecondaryTextColor(context),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),

                  // Soft-Filled Search Input
                  TextField(
                    controller: _searchController,
                    onChanged: (value) => setState(() => _searchQuery = value),
                    style: TextStyle(
                      color: AppTheme.getPrimaryTextColor(context),
                      fontSize: 14,
                    ),
                    decoration: InputDecoration(
                      hintText: 'Search cluster by code or name...',
                      hintStyle: TextStyle(
                        color: AppTheme.getTertiaryTextColor(context),
                        fontSize: 13.5,
                      ),
                      prefixIcon: Icon(
                        Icons.search_rounded,
                        size: 20,
                        color: AppTheme.getSecondaryTextColor(context),
                      ),
                      suffixIcon: _searchQuery.isNotEmpty
                          ? IconButton(
                              icon: Icon(
                                Icons.close_rounded,
                                size: 18,
                                color: AppTheme.getSecondaryTextColor(context),
                              ),
                              onPressed: _clearSearch,
                            )
                          : null,
                      filled: true,
                      fillColor: AppTheme.getSurfaceColor(context),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 12,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                        borderSide: BorderSide(
                          color: AppTheme.getBorderColor(context),
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                        borderSide: BorderSide(
                          color: AppTheme.getBorderColor(context),
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                        borderSide: BorderSide(color: primary, width: 1.5),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Subtle Count Strip
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: AppTheme.getSurfaceColor(context),
                border: Border(
                  bottom: BorderSide(
                    color: AppTheme.getBorderColor(context),
                    width: 1,
                  ),
                ),
              ),
              child: Text(
                _searchQuery.trim().isNotEmpty
                    ? '${filtered.length} of ${widget.clusters.length} cluster${widget.clusters.length == 1 ? '' : 's'} matching "${_searchQuery.trim()}"'
                    : '${widget.clusters.length} available cluster${widget.clusters.length == 1 ? '' : 's'}',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  fontFeatures: const [FontFeature.tabularFigures()],
                  color: AppTheme.getSecondaryTextColor(context),
                ),
              ),
            ),

            // Cluster List
            Expanded(
              child: filtered.isEmpty
                  ? _buildEmptyState(context, primary)
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(16, 14, 16, 20),
                      itemCount: filtered.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 10),
                      itemBuilder: (context, index) {
                        final cluster = filtered[index];
                        final isSelected =
                            _selectedCluster?.code == cluster.code;

                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 180),
                          decoration: AppTheme.getCardDecoration(
                            context,
                            isSelected: isSelected,
                          ),
                          child: Material(
                            color: Colors.transparent,
                            borderRadius: BorderRadius.circular(
                              AppTheme.radiusCard,
                            ),
                            child: InkWell(
                              onTap: () {
                                setState(() => _selectedCluster = cluster);
                              },
                              borderRadius: BorderRadius.circular(
                                AppTheme.radiusCard,
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(14),
                                child: Row(
                                  children: [
                                    Container(
                                      constraints: const BoxConstraints(
                                        minWidth: 54,
                                      ),
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 8,
                                      ),
                                      decoration: isSelected
                                          ? BoxDecoration(
                                              color: actionPrimary,
                                              borderRadius:
                                                  BorderRadius.circular(
                                                    AppTheme.radiusSm,
                                                  ),
                                            )
                                          : AppTheme.getTonalIconDecoration(
                                              context,
                                              primary,
                                              radius: AppTheme.radiusSm,
                                            ),
                                      child: Text(
                                        cluster.code,
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          fontWeight: FontWeight.w700,
                                          fontSize: 12.5,
                                          fontFeatures: const [
                                            FontFeature.tabularFigures(),
                                          ],
                                          color: isSelected
                                              ? Colors.white
                                              : primary,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            cluster.description,
                                            style: TextStyle(
                                              fontSize: 15,
                                              fontWeight: FontWeight.w700,
                                              color:
                                                  AppTheme.getPrimaryTextColor(
                                                    context,
                                                  ),
                                            ),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                          const SizedBox(height: 2),
                                          Text(
                                            'Cluster Code: ${cluster.code}',
                                            style: TextStyle(
                                              fontSize: 12,
                                              color:
                                                  AppTheme.getSecondaryTextColor(
                                                    context,
                                                  ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Icon(
                                      isSelected
                                          ? Icons.check_circle_rounded
                                          : Icons.radio_button_unchecked,
                                      color: isSelected
                                          ? primary
                                          : AppTheme.getTertiaryTextColor(
                                              context,
                                            ),
                                      size: 22,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
            ),

            // Grounded Sticky Bottom Continue Dock
            Container(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
              decoration: BoxDecoration(
                color: AppTheme.getCardColor(context),
                border: Border(
                  top: BorderSide(
                    color: AppTheme.getBorderColor(context),
                    width: 1,
                  ),
                ),
              ),
              child: SafeArea(
                top: false,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton.icon(
                        onPressed: _selectedCluster == null
                            ? null
                            : _confirmSelection,
                        icon: const Icon(Icons.arrow_forward_rounded, size: 19),
                        label: Text(
                          _selectedCluster == null
                              ? 'Select a Cluster to Continue'
                              : 'Continue with ${_selectedCluster!.description}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 14.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: actionPrimary,
                          foregroundColor: Colors.white,
                          disabledBackgroundColor: AppTheme.getBorderColor(
                            context,
                          ),
                          disabledForegroundColor:
                              AppTheme.getDisabledTextColor(context),
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              AppTheme.radiusMd,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Powered by',
                          style: TextStyle(
                            fontSize: 11,
                            color: AppTheme.getTertiaryTextColor(context),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Container(
                          padding: isDark
                              ? const EdgeInsets.symmetric(
                                  horizontal: 6,
                                  vertical: 2,
                                )
                              : EdgeInsets.zero,
                          decoration: isDark
                              ? BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.92),
                                  borderRadius: BorderRadius.circular(4),
                                )
                              : null,
                          child: Image.asset(
                            'assets/images/soft-master-logo.png',
                            height: 14,
                            fit: BoxFit.contain,
                            errorBuilder: (_, _, _) => Text(
                              'SoftMaster',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: AppTheme.getSecondaryTextColor(context),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context, Color primary) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: AppTheme.getTonalIconDecoration(
                context,
                primary,
                radius: 18,
              ),
              child: Icon(Icons.search_off_rounded, size: 28, color: primary),
            ),
            const SizedBox(height: 14),
            Text(
              'No matching clusters found',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: AppTheme.getPrimaryTextColor(context),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Try searching with a different cluster code or territory name.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                height: 1.4,
                color: AppTheme.getSecondaryTextColor(context),
              ),
            ),
            if (_searchQuery.isNotEmpty) ...[
              const SizedBox(height: 14),
              TextButton.icon(
                onPressed: _clearSearch,
                icon: const Icon(Icons.close_rounded, size: 16),
                label: const Text(
                  'Clear Search',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                style: TextButton.styleFrom(foregroundColor: primary),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
