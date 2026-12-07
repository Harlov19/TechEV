# TechEv Mobile Architecture (Feature-Based Clean Architecture)

`mobile/lib/` is organized by **feature first**, with strict **Clean Architecture** layers inside every feature.

---

## 1. Directory Structure

```text
mobile/lib/
├── app/
│   ├── app.dart                 # MaterialApp, theme mode, root navigation shell
│   ├── app_shell.dart           # Bottom navigation across top-level features
│   └── di.dart                  # Composition root (datasources -> repos -> usecases -> controllers)
├── core/
│   ├── error/
│   │   └── failures.dart        # Typed Failure hierarchy
│   ├── theme/                   # Design tokens, AppSemanticColors, AppTextStyles, AppTheme
│   ├── ui/                      # Shared Luma-inspired UI primitives
│   └── usecase/
│       └── usecase.dart         # Result<T> & UseCase<Output, Params>
├── features/
│   ├── events/                  # Discover feed & event details
│   │   ├── data/
│   │   │   ├── datasources/     # Local seed/cache & future remote FastAPI datasource
│   │   │   ├── models/          # JSON DTOs + toEntity() mappers
│   │   │   └── repositories/    # Repository implementations
│   │   ├── domain/
│   │   │   ├── entities/        # Pure Dart entities & enums (zero Flutter imports)
│   │   │   ├── repositories/    # Abstract repository contracts
│   │   │   └── usecases/        # Single-responsibility business actions
│   │   └── presentation/
│   │       ├── controllers/     # State holders calling domain use cases
│   │       ├── mappers/         # Maps domain enums -> UI icons / StatusPillTone
│   │       └── pages/           # Screens built from core/ui/
│   ├── saved/                   # Bookmarked events & reminders
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   └── dev/
│       └── presentation/        # Design System Gallery
└── main.dart
```

---

## 2. Dependency Rules (Strict)

1. **`domain/` is pure Dart:** Never import `package:flutter/...`, `core/ui/`, or `data/` inside any `domain/` folder.
2. **`data/` depends only on `domain/` and `core/error/`:** DTOs (`*_dto.dart`) live here and map JSON payloads to pure `domain/entities/`.
3. **`presentation/` depends only on `domain/` (entities & use cases) and `core/theme/` + `core/ui/`:** Screens and controllers must never import `data/` implementations directly.
4. **Composition happens in `app/di.dart`:** Concrete data sources and repository implementations are wired once in `AppDependencies` and injected via constructors.
5. **Cross-feature communication:** Features interact through `domain/` contracts/use cases or shared controllers provided at `app/` level—never by reaching into another feature's `data/` layer.
