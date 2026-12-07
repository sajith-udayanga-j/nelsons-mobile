import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile_sales_app/business_logic/models/return_type.dart';

final returnTypeProvider = StateNotifierProvider<ReturnTypeNotifier, ReturnTypeState>((ref) {
  return ReturnTypeNotifier();
});

class ReturnTypeState {
  final List<ReturnTypeModel> returnTypes;
  final bool isLoading;
  final String? error;

  const ReturnTypeState({
    this.returnTypes = const [],
    this.isLoading = false,
    this.error,
  });

  ReturnTypeState copyWith({
    List<ReturnTypeModel>? returnTypes,
    bool? isLoading,
    String? error,
  }) {
    return ReturnTypeState(
      returnTypes: returnTypes ?? this.returnTypes,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

class ReturnTypeNotifier extends StateNotifier<ReturnTypeState> {
  ReturnTypeNotifier() : super(const ReturnTypeState()) {
    _loadDefaultReturnTypes();
  }

  void _loadDefaultReturnTypes() {
    state = state.copyWith(
      returnTypes: ReturnTypeModel.defaultTypes,
      isLoading: false,
      error: null,
    );
  }

  ReturnTypeModel? getReturnTypeByCode(String code) {
    return ReturnTypeModel.getByCode(code);
  }

  ReturnTypeModel? getReturnTypeByDisplayName(String displayName) {
    return ReturnTypeModel.getByDisplayName(displayName);
  }

  // Get default return type (first active one)
  ReturnTypeModel get defaultReturnType => ReturnTypeModel.defaultReturnType;

  // Refresh return types (useful for future database integration)
  void refresh() {
    _loadDefaultReturnTypes();
  }
}