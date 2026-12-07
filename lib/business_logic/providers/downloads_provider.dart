import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_sales_app/business_logic/models/root.dart';
import 'package:mobile_sales_app/business_logic/models/store.dart';
import 'package:mobile_sales_app/core/routing/route_names.dart';

class DownloadsState {
  final Store? selectedSalesStore;
  final Store? selectedCollectionStore;
  final Root? selectedRoot;
  final bool isSalesStoreSelectionExpanded;
  final bool isCollectionStoreSelectionExpanded;

  const DownloadsState({
    this.selectedSalesStore,
    this.selectedCollectionStore,
    this.selectedRoot,
    this.isSalesStoreSelectionExpanded = false,
    this.isCollectionStoreSelectionExpanded = false,
  });

  DownloadsState copyWith({
    Store? selectedSalesStore,
    Store? selectedCollectionStore,
    Root? selectedRoot,
    bool? isSalesStoreSelectionExpanded,
    bool? isCollectionStoreSelectionExpanded,
  }) {
    return DownloadsState(
      selectedSalesStore: selectedSalesStore ?? this.selectedSalesStore,
      selectedCollectionStore: selectedCollectionStore ?? this.selectedCollectionStore,
      selectedRoot: selectedRoot ?? this.selectedRoot,
      isSalesStoreSelectionExpanded: isSalesStoreSelectionExpanded ?? this.isSalesStoreSelectionExpanded,
      isCollectionStoreSelectionExpanded: isCollectionStoreSelectionExpanded ?? this.isCollectionStoreSelectionExpanded,
    );
  }
}

class DownloadsNotifier extends StateNotifier<DownloadsState> {
  DownloadsNotifier() : super(const DownloadsState());

  void selectSalesStore(Store? store) {
    state = state.copyWith(selectedSalesStore: store);
  }

  void selectCollectionStore(Store? store) {
    state = state.copyWith(selectedCollectionStore: store);
  }

  void selectRoot(Root? root) {
    state = state.copyWith(selectedRoot: root);
  }

  void toggleSalesStoreExpansion() {
    state = state.copyWith(
      isSalesStoreSelectionExpanded: !state.isSalesStoreSelectionExpanded,
    );
  }

  void toggleCollectionStoreExpansion() {
    state = state.copyWith(
      isCollectionStoreSelectionExpanded: !state.isCollectionStoreSelectionExpanded,
    );
  }

  void closeSalesStoreSelection() {
    state = state.copyWith(isSalesStoreSelectionExpanded: false);
  }

  void closeCollectionStoreSelection() {
    state = state.copyWith(isCollectionStoreSelectionExpanded: false);
  }

  void navigateToHome(GoRouter router) {
    router.go(RouteNames.home);
  }

  void resetSelections() {
  state = const DownloadsState(
    selectedSalesStore: null,
    selectedCollectionStore: null,
    selectedRoot: null,
    isSalesStoreSelectionExpanded: false,
    isCollectionStoreSelectionExpanded: false,
  );
}
}

final downloadsProvider = StateNotifierProvider<DownloadsNotifier, DownloadsState>((ref) {
  return DownloadsNotifier();
});