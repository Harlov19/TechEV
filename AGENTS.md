# TechEv Workspace Rules

These rules apply to all work inside the TechEv repository.

## 1. Product Scope (v1 Minimal)
- v1 is a **minimal** Ethiopian tech event discovery platform (Discover + Search/Filter, Event Details + Source Link, Saved/Calendar + Local Reminders, Organizer Submission, Admin Moderation).
- Do **not** introduce automated scraping, Celery, Redis, or in-app payment checkout unless explicitly requested.
- Keep `source_url` and `source_type` fields intact in models so v2 aggregation can plug in cleanly later.

## 2. Feature-Based Clean Architecture (Strict)
All mobile code under `mobile/lib/` must follow `docs/architecture.md`:
1. **Feature-first folders:** Each feature lives under `mobile/lib/features/<feature>/` with `data/`, `domain/`, and `presentation/` layers.
2. **Pure `domain/` layer:** Files inside `features/*/domain/**` must be pure Dart—never import `package:flutter/*`, `core/ui/*`, or `data/*`.
3. **No `data/` imports in `presentation/`:** Pages, widgets, and controllers call `domain/usecases/*` and receive `domain/entities/*`. They never import `data/datasources/*`, `data/models/*`, or `data/repositories/*`.
4. **DTOs stay in `data/models/`:** API/JSON serialization lives in `data/models/*_dto.dart` with explicit `toEntity()` mapping.
5. **Composition root in `mobile/lib/app/di.dart`:** Wire data sources, repositories, use cases, and controllers in `AppDependencies`.

## 3. Flutter Design System Enforcement (Strict)
All UI work under `mobile/` must follow the Modern WhatsApp-inspired design system documented in `docs/design-system.md`.

### Mandatory Rules for `mobile/lib/features/**`
1. **No hardcoded colors:** Never write `Color(0x...)` or `Colors.*` inside feature screens or feature widgets. Always use `context.colors.*` (`AppSemanticColors`) or `Theme.of(context).colorScheme.*`.
2. **No hardcoded text styles:** Never construct raw `TextStyle(...)` in feature screens. Always use `context.text.*` (`AppTextStyles`) or `Theme.of(context).textTheme.*`.
3. **No magic spacing or radii:** Use `AppSpacing.*` (`xxs`, `xs`, `sm`, `md`, `lg`, `xl`, `xxl`) and `AppRadii.*` (`sm`, `iconBox`, `md`, `lg`, `pill`) from `mobile/lib/core/theme/tokens.dart`.
4. **No heavy shadows:** Keep `elevation: 0` on cards, buttons, and app bars. Separate surfaces with `bgCanvas` / `bgSurface` and `1px` `borderSubtle` borders.
5. **Compose from `core/ui/`:** Build screens using `AppCard`, `EventListCard`, `IconInfoRow`, `StatusPill`, `CategoryChip`, `AppPrimaryButton`, `AppSecondaryButton`, `OrganizerRow`, and `AppSearchBar` from `mobile/lib/core/ui/`.
6. **New shared UI goes in `core/ui/` first:** If a UI pattern is reusable across 2+ screens, implement it in `mobile/lib/core/ui/` using theme tokens before using it in a feature.
7. **Support Light & Dark mode:** Every screen must look clean in both Light and Dark themes (`ThemeMode.system` / toggleable).
