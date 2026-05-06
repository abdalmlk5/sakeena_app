# Architecture Documentation - Sakeena App

This document serves as the single source of truth for the project's architecture, conventions, and technical decisions.

## 1. Tech Stack
- **Framework:** Flutter
- **Language:** Dart
- **State Management:** BLoC / Cubit
  - *Decision:* Use Cubit for simple flows and BLoC for complex event handling.
  - *Rule:* UI must not contain business logic. Cubits/BLoCs interact only with UseCases.
  - *State Design:* Use `BaseState<T>` sealed class for UI states:
    - `InitialState`: Initial idle state.
    - `LoadingState`: Active async operation.
    - `SuccessState<T>`: Holds data of type `T`.
    - `ErrorState`: Holds a `Failure` object.

## 2. Architecture Pattern: Clean Architecture
We follow a feature-based Clean Architecture structure.

### Error Handling & API Responses
- **Failure System:** A unified system used across Domain and Presentation layers.
  - Types: `ServerFailure`, `CacheFailure`, `NetworkFailure`, `ValidationFailure`, `AuthFailure`.
- **ErrorHandler:** Centralized utility that maps technical exceptions (e.g., `DioException`) to `Failure` objects.
- **BaseResponse<T>:** A sealed class used for API/Data layer results:
  - `SuccessBaseResponse<T>`: Contains the successful data.
  - `ErrorBaseResponse<T>`: Contains a `Failure` object.
- **Decision:** We use a custom `BaseResponse` instead of external functional libraries like `dartz` to maintain simplicity and full control over the data flow.

### Layers:
- **Presentation:** UI Widgets, Cubits/BLoCs, and UI State.
- **Domain:** Entities, UseCases, and Repository Interfaces (Contracts).
- **Data:** Repository Implementations, Data Sources (Remote/Local), and Models (DTOs).

### Structure:
```text
lib/
  ├── config/        # Dependency Injection, App Config, Dio setup
  ├── core/          # Shared logic, base classes, utilities, network logic, theme
  │   ├── base/      # BaseResponse, BaseState
  │   ├── error/     # ErrorHandler, Failure classes
  │   ├── network/   # Interceptors, API Clients
  │   ├── cache/     # Local storage (CacheHelper)
  │   ├── utils/     # Constants, Colors, TextStyles, Strings
  │   └── validation/# Validation system
  └── features/      # Feature-based modules
```

### Design System
- **Philosophy:** "Sakeena" (tranquility) - Minimalist Modern Luxury, Dark-mode primary.
- **Colors:** strictly defined in `AppColors`. 
  - Background: `#0B1C2E` (Deep Navy)
  - Accent: `#C9A84C` (Gold)
  - Secondary: `#D9E4F0` (Silver/Light Blue)
- **Typography:** Dual-font strategy in `AppTextStyles`.
  - *Spiritual/Reading:* `Noto Serif` (Line height 1.8).
  - *UI/Navigation:* `Manrope`.
- **Responsiveness:** Managed via `ScreenUtil` (Base size: 390x844).
- **Theming:** Centralized in `AppTheme`. Supports Dark mode as the primary visual identity.

### Navigation & Routing
- **Library:** `GoRouter`
- **Configuration:** Centralized in `lib/config/routes/app_router.dart`.
- **Rules:**
  - Standardized routing using `GoRouter` for better stability and simpler integration.
  - Route paths are defined as static constants within the `AppRouter` or a dedicated class.
  - Routing logic is separated from UI and Business Logic, accessed via DI (`getIt<AppRouter>()`).
  - No code generation required for basic routing, ensuring faster development and fewer dependency conflicts.

## 4. Rules and Constraints
- Strictly follow SOLID and Clean Code principles.
- No duplication.
- Every decision must be documented here before implementation.
- **Styling Rules:**
  - Do NOT use `.copyWith()` on TextStyles in the UI layer. All styles must be predefined in `AppTextStyles`.
  - Do NOT use color modifications like `.withOpacity()`, `.withAlpha()`, or `.withValues()` in the UI layer. Use only predefined colors in `AppColors`.
  - Prefer using existing design system tokens over hardcoded values.
- **Localization:** All strings must come from `AppStrings`. Arabic support will be added via a formal localization system later.
