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
- **Session Management:** Centralized in `AppRouter` using `CacheHelper` for fast redirects.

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

### Localization (Multi-language Support)
- **Library:** `easy_localization`.
- **System:** JSON-based translations found in `assets/translations/`.
- **Rule:** All UI strings must be placed in `AppStrings` as getters that call the `.tr()` extension.

### Authentication & Profile Sync
- **OAuth Providers:** For Google Sign-In, the repository must retrieve both `idToken` and `accessToken` (via `authorizationClient`).
- **Profile Synchronization:** Upon any successful login (Email or OAuth), the system must ensure a corresponding user document exists in the `users` Firestore collection.

### Data Persistence (Cache)
- **Library:** `flutter_secure_storage` via `CacheHelper`.
- **Rule:** Use `AppKeys` for all storage keys.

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

## 5. Design System
- **Philosophy:** "Sakeena" (tranquility) - Minimalist Modern Luxury.
- **Visual Identity:** 
  - **Dark Mode:** Deep Navy background (#0B1C2E) with Gold accents (#C9A84C).
  - **Light Mode:** Creamy/Beige background (#F7F2EA) with Dark Gold accents (#B8892A).
