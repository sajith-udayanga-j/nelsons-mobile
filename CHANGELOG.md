# Changelog

All notable technical changes to the **Nelsons Mobile Sales App** (`com.softmaster.nelsons.mobile_sales_app`) are documented in this file.

## [1.0.0+1] - 2026-12-15

### Added
- **Direct-to-Products POS Sales Flow**: Tapping the **Sales** tab opens `AddProductsScreen` directly with live `- [Qty] +` stepper auto-syncing to the cart, an inline searchable Customer Picker bar/sheet, and a sticky **View Cart** checkout bar.
- **Live Stock Verification (`POST /mobile/check-item-stock`)**: Validates real-time warehouse stock before saving or uploading sales orders, surfacing an Insufficient Stock breakdown on HTTP `422`.
- **Sales Order Upload Flag**: `SaleOrderRequest` always sends `is_mobile_sale: true` on sales order uploads.
- **Bluetooth Thermal Printing (`58mm` & `80mm`)**:
  - Added Bluetooth printer discovery, pairing/connection, saved preferences, and automatic Test Print from Settings.
  - Added **ESC/POS Text** and **Universal PDF-to-Image** (203 DPI rasterized chunked) print modes.
  - Added **Immediate Print (Skip Preview)** toggle and Print Preview dialog.
  - Added support for **Sales Order** receipts (in addition to Sales Invoices and Collection Receipts).
- **Print History Screen (`/print-history`)**: Dedicated 2-tab history for **Sales Orders** and **Collection Receipts** with search and `*** DUPLICATE COPY ***` reprinting.
- **Reports & Store Stock Enhancements**:
  - **Sales Summary**: From/To date range picker, Payment Method breakdown, Item breakdown (with FOC), and Customer-Wise Analysis filter + expandable cards.
  - **Stock in Hand**: Store selector dropdown refreshing item-wise balances per store.
- **Customer Receipt Improvements**: Auto-navigates to pending receipts for a selected customer and hides fully paid (`0.00` balance) customers by default (`PaymentFilter.pending`).
- **Help & Support (`/help`)**: Added support contact details screen with tap-to-call (`tel:`), tap-to-email (`mailto:`), clipboard fallback, App Tour replay, and Diagnostic Logs links.
- **Onboarding & Branding**:
  - Added 4-slide SVG onboarding flow on first launch (with Settings replay option).
  - Applied **Nelsons** Navy (`#1B2A6B`) & Red (`#D9262C`) theme palette, Android Adaptive & Monochrome launcher icons, and migrated UI imports to `package:material_ui/material_ui.dart`.
- **Observability & Release Signing**:
  - Integrated **Firebase Crashlytics** and in-app rotating **Diagnostic Logs** viewer (`CRASH`, `API`, `PRINT`, `APP`).
  - Configured dedicated release keystore (`nelsons-release.jks`) via `android/key.properties` for direct APK distribution.

### Changed
- **Startup & Logout Flow**: `SplashScreen` skips redundant route downloads when local routes are already cached or before login; `logout()` clears only session keys while preserving `onboarding_completed`, saved cluster, theme, and printer configuration.
- **Login & Cluster Selection**: Redesigned `ClusterSelectionScreen`, auto-loaded branches for the saved cluster on responsive `LoginScreen`, added cluster (`cl`) to `activate-mobile`, and fixed soft keyboard focus behavior on dropdowns.
- **Background Location Tracking**: Disabled `AutoLocationTrackingService` calls without removing the underlying service code.

### Fixed
- Fixed `BoxConstraints forces an infinite width` crash on `HomeScreen` when both Sale Orders & Collections Day End complete.
- Fixed `StateError: Cannot use "ref" after the widget was disposed` when rapidly searching products in `AddProductsScreen`.
- Fixed `TextEditingController` disposal crash when selecting a customer from the checkout picker bottom sheet.
- Fixed checkout confirmation errors (`checkOrderStock` / `uploadOrder`) being hidden behind the bottom sheet by displaying `AppDialogs.showError` on top of the sheet.
- Fixed `CartScreen` processing lock, retry duplicate prevention, and post-order navigation back to a clean state.
- Fixed `esc_pos_utils_plus` fixed-length list crash by aligning raster widths to multiples of 8.
