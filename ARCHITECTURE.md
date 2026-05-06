# Architecture Documentation - Sakeena App

This document serves as the single source of truth for the project's architecture, conventions, and technical decisions.

## 1. Tech Stack
- **Framework:** Flutter
- **Language:** Dart
- **Backend/Auth:** Firebase (Auth, Firestore)
- **State Management:** BLoC / Cubit
  - *Decision:* Use Cubit for simple flows and BLoC for complex event handling.
  - *Rule:* UI must not contain business logic. Cubits/BLoCs interact only with UseCases.
  - *State Design:* Use `BaseState<T>` sealed class for UI states.

## 2. Architecture Pattern: Clean Architecture
We follow a feature-based Clean Architecture structure.

### Layering Rules:
- **Presentation:** UI Widgets, Cubits/BLoCs, and UI State.
- **Domain:** Entities, UseCases, and Repository Interfaces (**Contracts**).
  - *Constraint:* Use `abstract interface class` for Repository contracts.
- **Data:** Repository Implementations, Data Sources (Remote/Local), and Models (DTOs).
  - *Constraint:* Use `abstract interface class` for Data Source contracts.

### Dependency Injection (DI):
- **Library:** `get_it` with `injectable`.
- **Constraint:** Always inject contracts (Interfaces) into UseCases/Repositories, not concrete implementations.
- **Initialization:** Some singletons (like `GoogleSignIn`) require explicit `initialize()` with configuration (e.g., `serverClientId` for Android) before usage.

## 3. Core Systems

### Navigation & Routing
- **Library:** `GoRouter`
- **Session Management:** Centralized in `AppRouter` using `CacheHelper` for fast redirects.
- **Rules:**
  - `redirect` logic must be asynchronous and depend on `CacheHelper` to avoid "flash" loading screens during authentication checks.
  - Root transitions (Login <-> Home) use `context.go()`, sub-screens use `context.push()`.

### Authentication & Profile Sync
- **OAuth Providers:** For Google Sign-In, the repository must retrieve both `idToken` and `accessToken` (via `authorizationClient`).
- **Profile Synchronization:** Upon any successful login (Email or OAuth), the system must ensure a corresponding user document exists in the `users` Firestore collection.
- **Logout Strategy:** A complete logout must invalidate three layers:
  1. Firebase Auth session (`signOut()`).
  2. OAuth Provider session (e.g., `GoogleSignIn().signOut()`).
  3. Local Session Cache (`CacheHelper.clearAllData()`).

### Data Persistence (Cache)
- **Library:** `flutter_secure_storage` via `CacheHelper`.
- **Rule:** Use `AppKeys` for all storage keys.
- **Auth Flow:** Save `isLoggedIn: 'true'` in cache upon successful login/register; clear it on logout.

### Error Handling & API Responses
- **Failure System:** Unified system (`ServerFailure`, `AuthFailure`, etc.).
- **ErrorHandler:** Maps technical exceptions (Firebase, Dio, etc.) to user-friendly messages.
- **BaseResponse<T>:** Used for all Repository/UseCase returns.

## 4. Coding & Git Standards

### Code Style:
- **Contracts First:** Always define `abstract interface class` for any external or internal service (DataSource, Repository).
- **No Hardcoding:** All strings in `AppStrings`, all colors in `AppColors`, all keys in `AppKeys`.

### Git Workflow:
- **Commits:** Follow Conventional Commits (e.g., `feat:`, `fix:`, `chore:`, `style:`).
- **Clean Commits Rule:** 
  - Never commit generated files (`.g.dart`, `.config.dart`, `.freezed.dart`). These should be in `.gitignore`.
  - Do not commit environment-specific files or IDE-specific files (`.idea`, `.vscode`).
  - Commits should be atomic and grouped by functionality (e.g., Domain layer changes in one commit, Presentation in another).

## 5. Design System
- **Philosophy:** "Sakeena" (tranquility) - Minimalist Modern Luxury.
- **Visual Identity:** Dark-mode primary, Gold accent, Deep Navy background.
- **Styling Constraint:** No `.copyWith()` or `.withOpacity()` in UI. All styling must use `AppTextStyles` and `AppColors` tokens.

## History

- **2026-05-06:** Implemented Google Sign-In (Firebase) across the app:
  - Added `GoogleSignIn` provider to DI (`lib/config/di/firebase_module.dart`).
  - Extended `AuthRemoteDataSource` to support `signInWithGoogle()` and to sign out the OAuth provider during logout (`lib/features/auth/data/datasources/auth_remote_data_source.dart`).
  - Added `signInWithGoogle()` to the `AuthRepository` contract and implemented it in `AuthRepositoryImpl` (`lib/features/auth/domain/repositories/auth_repository.dart`, `lib/features/auth/data/repositories/auth_repository_impl.dart`).
  - Wired `SignInWithGoogleUseCase` into `AuthBloc` and added the `GoogleSignInRequested` event and handler (`lib/features/auth/presentation/bloc/*`).
  - Hooked the Google sign-in button on the login screen to dispatch `GoogleSignInRequested` (`lib/features/auth/presentation/pages/login_page.dart`).
  - Ensured user document is created in Firestore after OAuth sign-in and set `isLoggedIn` in cache.
  - Files changed: listed above; follow-up: run `flutter pub get`, rebuild generated DI if needed (`flutter pub run build_runner build --delete-conflicting-outputs`).

  ## 6. Follow-up - 2026-05-06 (client UI & UX fixes)

  - Added a reusable SnackBar helper and widget utilities to standardize success/error feedback:
    - `lib/core/widgets/snack_bars.dart` now exposes `snackBars.showSuccess(...)` and
      `snackBars.showError(...)` to clear existing snackbars and show a consistent floating
      snackbar across the app.
  - Replaced hard-coded success/error strings with `AppStrings` constants and added
    `loginSuccess`, `registerSuccess`, and `logoutSuccess` in `lib/core/utils/app_strings.dart`.
  - Fixed navigation and logout behavior:
    - Removed a local `AuthBloc` provider from `HomePage` so the root `AuthBloc` is used.
    - Home logout now shows a success snackbar and navigates to the login route using
      `context.go(AppRoutes.login)` so the UI updates immediately without manual reload.
  - Google sign-in improvements:
    - Forced account chooser by signing out cached `GoogleSignIn` before `signIn()` to
      allow selecting a different Google account on the client (`lib/features/auth/data/datasources/auth_remote_data_source.dart`).
    - Ensured Firestore user document creation remains part of the OAuth flow.
  - Assets and icons:
    - Login and Register pages use centralized asset constants (`lib/core/utils/app_assets.dart`):
      `AppImages.appImage` for the top logo and `AppIcons.googleIcon` for the Google button.
    - Replaced previous Icon widgets with `Image.asset` / `SvgPicture.asset` referencing `AppAssets`.
  - Misc UI updates:
    - Unified snackbar usage across `login`, `register`, `forgot password`, and `home` pages to use the new helpers.
    - Converted snackbar helpers to an instance API (singleton `snackBars`) per client preference.

  Notes: after these changes run `flutter pub get` and rebuild generated files if needed (`flutter pub run build_runner build --delete-conflicting-outputs`).

## 7. Localization (feat/localization)

- **Integration:** Added `easy_localization` for runtime locale switching and JSON-based translations.
- **Files added/modified:**
  - `pubspec.yaml`: added `easy_localization` dependency and `assets/translations/` asset path.
  - `assets/translations/en.json`, `assets/translations/ar.json`: translation resources.
  - `lib/core/utils/app_strings.dart`: converted string constants to localized getters using `.tr()`.
  - `lib/main.dart`: initialized `EasyLocalization` and wired localization delegates to `MaterialApp.router`.
- **Notes:** Most translation keys were scaffolded; ensure translators fill production copy. Use `flutter pub run easy_localization:generate` to refresh generated keys.

