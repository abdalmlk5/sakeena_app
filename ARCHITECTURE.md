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

