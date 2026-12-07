import 'package:flutter_riverpod/flutter_riverpod.dart';

class NewCustomerState {
  final String title;
  final String fullName;
  final String address;
  final String area;
  final String town;
  final String? selectedRouteId;
  final String telephone;
  final String mobile;
  final bool isLoading;
  final String? error;
  final bool hasUnsavedChanges;

  const NewCustomerState({
    this.title = '',
    this.fullName = '',
    this.address = '',
    this.area = '',
    this.town = '',
    this.selectedRouteId,
    this.telephone = '',
    this.mobile = '',
    this.isLoading = false,
    this.error,
    this.hasUnsavedChanges = false,
  });

  NewCustomerState copyWith({
    String? title,
    String? fullName,
    String? address,
    String? area,
    String? town,
    String? selectedRouteId,
    String? telephone,
    String? mobile,
    bool? isLoading,
    String? error,
    bool? hasUnsavedChanges,
  }) {
    return NewCustomerState(
      title: title ?? this.title,
      fullName: fullName ?? this.fullName,
      address: address ?? this.address,
      area: area ?? this.area,
      town: town ?? this.town,
      selectedRouteId: selectedRouteId ?? this.selectedRouteId,
      telephone: telephone ?? this.telephone,
      mobile: mobile ?? this.mobile,
      isLoading: isLoading ?? this.isLoading,
      error: error,
      hasUnsavedChanges: hasUnsavedChanges ?? this.hasUnsavedChanges,
    );
  }

  bool get isFormValid {
    return fullName.isNotEmpty &&
           address.isNotEmpty &&
           area.isNotEmpty &&
           town.isNotEmpty &&
           selectedRouteId != null &&
           mobile.isNotEmpty;
  }
}

class NewCustomerNotifier extends StateNotifier<NewCustomerState> {
  NewCustomerNotifier() : super(const NewCustomerState());

  void updateTitle(String value) {
    state = state.copyWith(title: value, hasUnsavedChanges: true);
  }

  void updateFullName(String value) {
    state = state.copyWith(fullName: value, hasUnsavedChanges: true);
  }

  void updateAddress(String value) {
    state = state.copyWith(address: value, hasUnsavedChanges: true);
  }

  void updateArea(String value) {
    state = state.copyWith(area: value, hasUnsavedChanges: true);
  }

  void updateTown(String value) {
    state = state.copyWith(town: value, hasUnsavedChanges: true);
  }

  void updateSelectedRoute(String? value) {
    state = state.copyWith(selectedRouteId: value, hasUnsavedChanges: true);
  }

  void updateTelephone(String value) {
    state = state.copyWith(telephone: value, hasUnsavedChanges: true);
  }

  void updateMobile(String value) {
    state = state.copyWith(mobile: value, hasUnsavedChanges: true);
  }

  void clearForm() {
    state = const NewCustomerState();
  }

  void clearError() {
    state = state.copyWith(error: null);
  }

  Future<bool> saveCustomer() async {
    if (!state.isFormValid) {
      state = state.copyWith(error: 'Please fill all required fields');
      return false;
    }

    state = state.copyWith(isLoading: true, error: null);

    try {
      // TODO: Implement actual save logic
      await Future.delayed(const Duration(seconds: 1)); // Simulate API call
      
      // Clear form after successful save
      state = const NewCustomerState();
      return true;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Failed to save customer: ${e.toString()}',
      );
      return false;
    }
  }
}

final newCustomerProvider = StateNotifierProvider<NewCustomerNotifier, NewCustomerState>((ref) {
  return NewCustomerNotifier();
});

// Common title options
final customerTitlesProvider = Provider<List<String>>((ref) {
  return [
    'Mr.',
    'Mrs.',
    'Ms.',
    'Miss',
    'Dr.',
    'Prof.',
    'Rev.',
    'Hon.',
  ];
});