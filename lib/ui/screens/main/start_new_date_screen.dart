import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:mobile_sales_app/theme/apptheme.dart';
import 'package:mobile_sales_app/ui/widgets/custom_button.dart';
import 'package:mobile_sales_app/ui/widgets/custom_searchable_dropdown.dart';
import 'package:mobile_sales_app/ui/widgets/app_dialogs.dart';

class StartNewDateScreen extends StatefulWidget {
  const StartNewDateScreen({super.key});

  @override
  State<StartNewDateScreen> createState() => _StartNewDateScreenState();
}

class _StartNewDateScreenState extends State<StartNewDateScreen> {
  final _formKey = GlobalKey<FormState>();
  
  String? _selectedStore;
  String? _selectedRoute;
  bool _isLoading = false;
  
  // Mock data - replace with actual data from your providers
  final List<String> _stores = [
    'Main Store - Colombo',
    'Branch Store - Kandy',
    'Outlet Store - Galle',
    'Express Store - Negombo',
    'Super Store - Kurunegala',
  ];
  
  final List<String> _routes = [
    'Route A - Colombo Central',
    'Route B - Colombo North',
    'Route C - Colombo South',
    'Route D - Suburban Areas',
    'Route E - Industrial Zone',
  ];

  Future<void> _handleStartNewDay() async {
    if (_selectedStore == null) {
      AppDialogs.showError(
        context: context,
        title: 'Validation Error',
        message: 'Please select a store to continue',
      );
      return;
    }
    
    if (_selectedRoute == null) {
      AppDialogs.showError(
        context: context,
        title: 'Validation Error',
        message: 'Please select a route to continue',
      );
      return;
    }

    setState(() => _isLoading = true);
    
    try {
      // Simulate start new day process
      await Future.delayed(const Duration(seconds: 2));
      
      if (mounted) {
        setState(() => _isLoading = false);
        
        // Show success dialog
        await AppDialogs.showSuccess(
          context: context,
          title: 'New Day Started',
          message: 'Your new sales day has been initialized successfully. Good luck with your sales!',
        );
        
        // Navigate back or to main screen
        if (!mounted) return;
        Navigator.of(context).pop();
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isLoading = false);
        AppDialogs.showError(
          context: context,
          title: 'Start Day Failed',
          message: 'Failed to start new day. Please try again.',
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.getBackgroundColor(context),
      appBar: AppBar(
        title: const Text('Start New Date'),
        elevation: 0,
        backgroundColor: AppTheme.primaryBlue,
        foregroundColor: AppTheme.cardWhite,
        systemOverlayStyle: SystemUiOverlayStyle.light,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Card
              Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    gradient: AppTheme.primaryGradient,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      Icon(
                        Icons.today,
                        size: 48,
                        color: Colors.white,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Start Your Sales Day',
                        style: context.textTheme.titleLarge?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Configure your store and route to begin today\'s sales activities',
                        style: context.textTheme.bodyMedium?.copyWith(
                          color: Colors.white.withValues(alpha: 0.9),
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 32),

              // Today's Date Info
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppTheme.successGreen.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: AppTheme.successGreen.withValues(alpha: 0.3),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.calendar_today,
                      color: AppTheme.successGreen,
                      size: 20,
                    ),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Today\'s Date',
                          style: context.textTheme.bodySmall?.copyWith(
                            color: AppTheme.successGreen,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          '${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}',
                          style: context.textTheme.titleMedium?.copyWith(
                            color: AppTheme.successGreen,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Store Selection
              Text(
                'Store Configuration',
                style: context.textTheme.titleMedium?.copyWith(
                  color: AppTheme.getPrimaryTextColor(context),
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              CustomSearchableDropdown<String>(
                labelText: "Select Store",
                hintText: "Choose your working store",
                prefixIcon: Icons.store,
                items: _stores,
                value: _selectedStore,
                onChanged: (value) {
                  setState(() {
                    _selectedStore = value;
                  });
                },
                isSearchEnabled: true,
                searchHintText: "Search stores...",
                errorMsg: "Please select a store",
              ),
              const SizedBox(height: 24),

              // Route Selection
              Text(
                'Route Assignment',
                style: context.textTheme.titleMedium?.copyWith(
                  color: AppTheme.getPrimaryTextColor(context),
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              CustomSearchableDropdown<String>(
                labelText: "Select Route",
                hintText: "Choose your sales route",
                prefixIcon: Icons.route,
                items: _routes,
                value: _selectedRoute,
                onChanged: (value) {
                  setState(() {
                    _selectedRoute = value;
                  });
                },
                isSearchEnabled: true,
                searchHintText: "Search routes...",
                errorMsg: "Please select a route",
              ),
              const SizedBox(height: 32),

              // Summary Card (when both selected)
              if (_selectedStore != null && _selectedRoute != null) ...[
                Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: AppTheme.primaryBlue.withValues(alpha: 0.3),
                        width: 1,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.summarize,
                              color: AppTheme.primaryBlue,
                              size: 24,
                            ),
                            const SizedBox(width: 12),
                            Text(
                              'Configuration Summary',
                              style: context.textTheme.titleMedium?.copyWith(
                                color: AppTheme.primaryBlue,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        
                        // Store info
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.store,
                              color: AppTheme.textSecondary,
                              size: 16,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Store',
                                    style: context.textTheme.bodySmall?.copyWith(
                                      color: AppTheme.getSecondaryTextColor(context),
                                    ),
                                  ),
                                  Text(
                                    _selectedStore!,
                                    style: context.textTheme.bodyMedium?.copyWith(
                                      color: AppTheme.getPrimaryTextColor(context),
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        
                        // Route info
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.route,
                              color: AppTheme.textSecondary,
                              size: 16,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Route',
                                    style: context.textTheme.bodySmall?.copyWith(
                                      color: AppTheme.getSecondaryTextColor(context),
                                    ),
                                  ),
                                  Text(
                                    _selectedRoute!,
                                    style: context.textTheme.bodyMedium?.copyWith(
                                      color: AppTheme.getPrimaryTextColor(context),
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
              ],

              // Action Buttons
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _isLoading ? null : () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.close),
                      label: const Text('Cancel'),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        side: BorderSide(color: AppTheme.getBorderColor(context)),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    flex: 2,
                    child: CustomButton(
                      label: _isLoading ? 'Starting Day...' : 'Start New Day',
                      onPressed: _isLoading ? null : _handleStartNewDay,
                      isDisabled: _isLoading,
                      prefix: Icon(
                        _isLoading ? Icons.hourglass_empty : Icons.play_arrow,
                        color: Colors.white,
                      ),
                      fullWidth: true,
                      gradient: AppTheme.primaryGradient,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Info Card
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppTheme.primaryBlue.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: AppTheme.primaryBlue.withValues(alpha: 0.3),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.info_outline,
                      color: AppTheme.primaryBlue,
                      size: 20,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Make sure to select the correct store and route for today\'s sales activities. This configuration will be used throughout the day.',
                        style: context.textTheme.bodySmall?.copyWith(
                          color: AppTheme.primaryBlue,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}