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

## 3. Core Systems

### Navigation & Routing
- **Library:** `GoRouter`
- **Initial Flow:** The app starts at `AppRoutes.splash` which handles the initial delay and logic check.
- **Session Management:** Centralized in `AppRouter` using `CacheHelper` and `SharedPreferences` for complex redirection logic (Splash -> Onboarding -> Auth -> Home).

### Splash & Initialization System
- **Pattern:** Managed by `SplashCubit` to handle startup logic (e.g., config loading, minimum delay for branding).
- **Navigation Logic:** The Splash screen acts as a gatekeeper, checking if onboarding is completed via `SharedPreferences` before moving the user forward.

### Theming System (Dynamic Modern Luxury)
- **Library:** `flutter_bloc` (via `ThemeCubit`).
- **Persistence:** `SharedPreferences` for saving user preference (Light/Dark/System).
- **Implementation:**
  - `AppColors`: A dynamic bridge class that automatically returns the correct color token based on the active theme (`isDark`).
  - `AppDarkColors` & `AppLightColors`: Housing the specific HEX codes for each theme.
  - `AppTheme`: Centralized `ThemeData` factory for Light and Dark modes.
- **Rules:**
  - UI components must use `AppColors.colorName` for dynamic switching.
  - `MaterialApp.router` uses `ValueKey(themeMode)` to ensure a clean UI rebuild on switch.

### Main Navigation & Application Shell (Main Layout)
- **Feature Name:** `main_layout`
- **Pattern:** Uses a centralized `MainNavigationPage` as a Scaffold shell.
- **State Management:** `MainNavigationCubit` manages the active tab index.
- **State Preservation:** Uses `IndexedStack` to preserve the state and scroll position of each tab (Home, Quran, Hadith, Adhkar, Profile), preventing unnecessary rebuilds when switching.
- **UI Components:**
  - **Bottom Navigation:** A custom floating premium navbar with rounded corners and smooth icon animations.
  - **Placeholders:** All pending features use a unified `NavigationPlaceholderBody` that maintains the "Sakeena" visual identity (geometric patterns, elegant icons, and subtle gold accents).

### Localization (Multi-language Support)
- **Library:** `easy_localization`.
- **System:** JSON-based translations found in `assets/translations/`.
- **Rules:**
  - All UI strings must be placed in `AppStrings` as getters that call the `.tr()` extension.
  - **Reactivity:** UI components in complex flows (like Onboarding) must be wrapped in `BlocBuilder` reacting to `selectedLanguage` to ensure instant visual updates of text and font styles without waiting for a full app rebuild.

### Onboarding System
- **Pattern:** Managed by `OnboardingCubit` (marked as `@lazySingleton`).
- **Persistence:** User choices (Theme, Language, Notifications, Location) are persisted to `SharedPreferences` via `AppKeys`.
- **State Preservation:** The Cubit is injected into `AppRouter` and provided via `BlocProvider.value` to ensure state is maintained even when the `MaterialApp` refreshes due to theme or language changes.
- **UI Interaction:** Uses `PageController` synced with Cubit state; `initialPage` is derived from the current state to prevent resets.

### Authentication & Profile Sync
- **OAuth Providers:** For Google Sign-In, the repository must retrieve both `idToken` and `accessToken` (via `authorizationClient`).
- **Profile Synchronization:** Upon any successful login (Email or OAuth), the system must ensure a corresponding user document exists in the `users` Firestore collection.
- **Persistence:** Auth status and tokens are managed via `CacheHelper` using `flutter_secure_storage`.

### Data Persistence (Cache)
- **Library:** `flutter_secure_storage` (Auth) and `shared_preferences` (Settings).
- **Rule:** Use `AppKeys` for all storage and cache keys. NO hardcoded string keys allowed in DataSources or Cubits.

### Error Handling & API Responses
- **Failure System:** Unified system (`ServerFailure`, `AuthFailure`, etc.).
- **ErrorHandler:** Maps technical exceptions (Firebase, Dio, etc.) to user-friendly messages.
- **BaseResponse<T>:** Used for all Repository/UseCase returns.

## 4. Coding & Git Standards

### Code Style:
- **Contracts First:** Always define `abstract interface class` for any external or internal service (DataSource, Repository).
- **No Hardcoding:** All strings in `AppStrings`, all colors in `AppColors`, all keys in `AppKeys`, all icons in `AppIcons`.
- **SDK Compatibility:** Always use `.withValues(alpha: ...)` for color transparency; strictly avoid `.withOpacity()`.
- **Localization Helpers:** Utilize `NumberHelper` for all localized digit formatting to ensure consistent AR/EN support.

### Git Workflow:
- **Commits:** Follow Conventional Commits (e.g., `feat:`, `fix:`, `chore:`, `style:`).

## 5. Design System
- **Philosophy:** "Sakeena" (tranquility) - Minimalist Modern Luxury.
- **Visual Identity:** 
  - **Dark Mode:** Deep Navy background (#0B1C2E) with Gold accents (#C9A84C).
  - **Light Mode:** Creamy/Beige background (#F7F2EA) with Dark Gold accents (#B8892A).
- **Iconography Strategy:**
  - **Single Source of Truth:** All icons (Material or Custom SVG) must be defined in `AppIcons` within `app_assets.dart`.
  - **Rule:** Never use `Icons.name` or raw SVG paths directly in UI widgets. Always reference `AppIcons.iconName`.
