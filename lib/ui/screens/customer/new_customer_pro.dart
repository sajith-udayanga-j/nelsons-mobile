import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile_sales_app/business_logic/providers/master_data_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/new_customer_provider.dart';
import 'package:mobile_sales_app/core/database/app_database.dart';
import 'package:mobile_sales_app/theme/apptheme.dart';
import 'package:mobile_sales_app/ui/widgets/custom_button.dart';
import 'package:mobile_sales_app/ui/widgets/custom_searchable_dropdown.dart';
import 'package:mobile_sales_app/ui/widgets/custom_sri_lankan_phone_field.dart';
import 'package:mobile_sales_app/ui/widgets/custom_textfield.dart';
import 'package:mobile_sales_app/ui/widgets/app_dialogs.dart';

class NewCustomerPro extends ConsumerStatefulWidget {
  const NewCustomerPro({super.key});

  @override
  ConsumerState<NewCustomerPro> createState() => _NewCustomerProState();
}

class _NewCustomerProState extends ConsumerState<NewCustomerPro>
    with TickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _scrollController = ScrollController();
  
  // Form controllers for TextFormField integration
  final _titleController = TextEditingController();
  final _fullNameController = TextEditingController();
  final _addressController = TextEditingController();
  final _areaController = TextEditingController();
  final _townController = TextEditingController();
  final _telephoneController = TextEditingController();
  final _mobileController = TextEditingController();

  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
    _animationController.forward();
    
    // Add listener to update UI when tab changes
    _tabController.addListener(() {
      setState(() {}); // Refresh to update app bar title and progress
    });

    // Load local roots data for route selection
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(masterDataProvider.notifier).loadLocalRoots();
    });
  }

  @override
  void dispose() {
    _titleController.dispose();
    _fullNameController.dispose();
    _addressController.dispose();
    _areaController.dispose();
    _townController.dispose();
    _telephoneController.dispose();
    _mobileController.dispose();
    _scrollController.dispose();
    _tabController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  Future<void> _saveCustomer() async {
    if (!_formKey.currentState!.validate()) {
      _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
      return;
    }

    final success = await ref.read(newCustomerProvider.notifier).saveCustomer();

    if (mounted && success) {
      AppDialogs.showSuccess(
        context: context,
        title: 'Success',
        message: 'Customer "${_fullNameController.text}" has been added successfully!',
      );
      
      _clearFormControllers();
    }
  }

  void _clearForm() {
    ref.read(newCustomerProvider.notifier).clearForm();
    _clearFormControllers();
    _formKey.currentState?.reset();
  }

  void _clearFormControllers() {
    _titleController.clear();
    _fullNameController.clear();
    _addressController.clear();
    _areaController.clear();
    _townController.clear();
    _telephoneController.clear();
    _mobileController.clear();
  }

  Future<bool> _onWillPop() async {
    final customerState = ref.read(newCustomerProvider);
    if (customerState.hasUnsavedChanges) {
      final shouldLeave = await AppDialogs.showConfirm(
        context: context,
        title: 'Discard Changes?',
        message: 'You have unsaved changes. Are you sure you want to leave?',
        confirmText: 'Discard',
        cancelText: 'Stay',
      );
      return shouldLeave ?? false;
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final masterDataState = ref.watch(masterDataProvider);
    final customerState = ref.watch(newCustomerProvider);
    final customerNotifier = ref.read(newCustomerProvider.notifier);
    final titles = ref.watch(customerTitlesProvider);

    // Update controllers with current state values
    if (_titleController.text != customerState.title) {
      _titleController.text = customerState.title;
    }
    if (_fullNameController.text != customerState.fullName) {
      _fullNameController.text = customerState.fullName;
    }
    if (_addressController.text != customerState.address) {
      _addressController.text = customerState.address;
    }
    if (_areaController.text != customerState.area) {
      _areaController.text = customerState.area;
    }
    if (_townController.text != customerState.town) {
      _townController.text = customerState.town;
    }
    if (_telephoneController.text != customerState.telephone) {
      _telephoneController.text = customerState.telephone;
    }
    if (_mobileController.text != customerState.mobile) {
      _mobileController.text = customerState.mobile;
    }

    // Listen for errors
    ref.listen<NewCustomerState>(newCustomerProvider, (previous, next) {
      if (next.error != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                Icon(Icons.error_outline, color: Colors.white),
                SizedBox(width: 8),
                Expanded(child: Text(next.error!)),
              ],
            ),
            backgroundColor: AppTheme.errorRed,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
        );
        customerNotifier.clearError();
      }
    });

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        final shouldPop = await _onWillPop();
        if (shouldPop && context.mounted) {
          Navigator.of(context).pop();
        }
      },
      child: Scaffold(
        backgroundColor: AppTheme.getBackgroundColor(context),
        appBar: _buildAppBar(customerState),
        body: FadeTransition(
          opacity: _fadeAnimation,
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                _buildProgressIndicator(),
                Expanded(
                  child: TabBarView(
                    controller: _tabController,
                    physics: const NeverScrollableScrollPhysics(), // Disable swipe
                    children: [
                      _buildPersonalInfoTab(customerState, customerNotifier, titles),
                      _buildContactInfoTab(customerState, customerNotifier),
                      _buildAddressInfoTab(customerState, customerNotifier, masterDataState),
                    ],
                  ),
                ),
                _buildBottomActions(customerState),
              ],
            ),
          ),
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(NewCustomerState customerState) {
    final stepNames = ['Personal Info', 'Contact Info', 'Address Info'];
    return AppBar(
      elevation: 0,
      backgroundColor: AppTheme.primaryBlue,
      foregroundColor: Colors.white,
      title: Text(
        stepNames[_tabController.index],
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
      ),
      centerTitle: true,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back),
        onPressed: () async {
          final shouldPop = await _onWillPop();
          if (shouldPop && mounted) {
            Navigator.of(context).pop();
          }
        },
      ),
      actions: [
        if (customerState.isLoading)
          const Padding(
            padding: EdgeInsets.only(right: 16),
            child: Center(
              child: SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              ),
            ),
          ),
      ],
    );
  }



  Widget _buildProgressIndicator() {
    final currentStep = _tabController.index;
    const totalSteps = 3;
    
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.getCardColor(context),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Icon(Icons.assignment, color: AppTheme.primaryBlue, size: 20),
              const SizedBox(width: 8),
              Text(
                'Step ${currentStep + 1} of $totalSteps',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.primaryBlue,
                ),
              ),
              const Spacer(),
              Text(
                '${((currentStep + 1) / totalSteps * 100).round()}%',
                style: TextStyle(
                  fontSize: 14,
                  color: AppTheme.primaryBlue,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          LinearProgressIndicator(
            value: (currentStep + 1) / totalSteps,
            backgroundColor: AppTheme.primaryBlue.withValues(alpha: 0.1),
            valueColor: AlwaysStoppedAnimation<Color>(AppTheme.primaryBlue),
            minHeight: 6,
          ),
        ],
      ),
    );
  }

  Widget _buildPersonalInfoTab(
    NewCustomerState customerState,
    NewCustomerNotifier customerNotifier,
    List<String> titleList,
  ) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title Field
          CustomSearchableDropdown<String>(
            labelText: 'Title *',
            value: customerState.title.isEmpty ? null : customerState.title,
            items: titleList,
            onChanged: (value) {
              if (value != null) {
                customerNotifier.updateTitle(value);
                _titleController.text = value;
              }
            },
            hintText: 'Select Title',
            searchHintText: 'Search titles...',
            errorMsg: customerState.title.isEmpty ? 'Please select a title' : null,
          ),
          const SizedBox(height: 20),

          // Full Name Field
          CustomTextfield(
            labelText: 'Full Name *',
            hintText: 'Enter full name',
            controller: _fullNameController,
            onChanged: customerNotifier.updateFullName,
            prefixIcon: Icons.person_outline,
            errorMsg: customerState.fullName.trim().isEmpty ? 'Please enter full name' : null,
          ),
        ],
      ),
    );
  }

  Widget _buildContactInfoTab(
    NewCustomerState customerState,
    NewCustomerNotifier customerNotifier,
  ) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          CustomSriLankaPhoneField(
            labelText: 'Mobile Number *',
            controller: _mobileController,
            onChanged: customerNotifier.updateMobile,
            errorMsg: customerState.mobile.isEmpty ? 'Please enter mobile number' : null,
          ),
          const SizedBox(height: 20),
          CustomTextfield(
            labelText: 'Telephone',
            hintText: 'Enter telephone number',
            controller: _telephoneController,
            onChanged: customerNotifier.updateTelephone,
            prefixIcon: Icons.phone,
            type: TextInputType.phone,
          ),
        ],
      ),
    );
  }

  Widget _buildAddressInfoTab(
    NewCustomerState customerState,
    NewCustomerNotifier customerNotifier,
    MasterDataState masterData,
  ) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          CustomTextfield(
            labelText: 'Address *',
            hintText: 'Enter address',
            controller: _addressController,
            onChanged: customerNotifier.updateAddress,
            prefixIcon: Icons.home,
            maxline: 3,
            errorMsg: customerState.address.trim().isEmpty ? 'Please enter address' : null,
          ),
          const SizedBox(height: 20),
          CustomTextfield(
            labelText: 'Area',
            hintText: 'Enter area',
            controller: _areaController,
            onChanged: customerNotifier.updateArea,
            prefixIcon: Icons.location_city,
          ),
          const SizedBox(height: 20),
          CustomTextfield(
            labelText: 'Town',
            hintText: 'Enter town',
            controller: _townController,
            onChanged: customerNotifier.updateTown,
            prefixIcon: Icons.location_on,
          ),
          const SizedBox(height: 20),
          CustomSearchableDropdown<String>(
            labelText: 'Route *',
            value: customerState.selectedRouteId,
            items: masterData.localRoots.map((route) => route.code).toList(),
            itemToString: (code) {
              final route = masterData.localRoots.firstWhere(
                (r) => r.code == code,
                orElse: () => RootTableData(code: code),
              );
              return route.description?.isNotEmpty == true 
                  ? '${route.code} - ${route.description}' 
                  : route.code;
            },
            onChanged: customerNotifier.updateSelectedRoute,
            hintText: 'Select Route',
            searchHintText: 'Search routes...',
            errorMsg: customerState.selectedRouteId == null ? 'Please select a route' : null,
          ),
        ],
      ),
    );
  }


  Widget _buildBottomActions(NewCustomerState customerState) {
    final currentStep = _tabController.index;
    final isFirstStep = currentStep == 0;
    final isLastStep = currentStep == 2;
    
    return Container(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 16,
        bottom: 16 + MediaQuery.of(context).viewPadding.bottom,
      ),
      decoration: BoxDecoration(
        color: AppTheme.getCardColor(context),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            // Previous/Clear button
            Expanded(
              child: CustomButton(
                label: isFirstStep ? 'Clear' : 'Previous',
                onPressed: isFirstStep 
                    ? (customerState.hasUnsavedChanges ? _clearForm : null)
                    : _previousStep,
                style: ButtonType.outlined,
                prefixIcon: isFirstStep ? Icons.refresh : Icons.arrow_back,
                height: 52,
                textColor: AppTheme.primaryBlue,
              ),
            ),
            
            SizedBox(width: 16),
            
            // Next/Save button
            Expanded(
              // flex: 1,
              child: CustomButton(
                label: customerState.isLoading 
                    ? 'Saving...' 
                    : isLastStep 
                        ? 'Save' 
                        : 'Next',
                onPressed: customerState.isLoading 
                    ? null 
                    : isLastStep 
                        ? _saveCustomer 
                        : _nextStep,
                isDisabled: customerState.isLoading,
                prefixIcon: customerState.isLoading 
                    ? null 
                    : isLastStep 
                        ? Icons.save 
                        : Icons.arrow_forward,
                height: 52,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _nextStep() {
    if (_tabController.index < 2) {
      setState(() {
        _tabController.animateTo(_tabController.index + 1);
      });
    }
  }

  void _previousStep() {
    if (_tabController.index > 0) {
      setState(() {
        _tabController.animateTo(_tabController.index - 1);
      });
    }
  }
}
