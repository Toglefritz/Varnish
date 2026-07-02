# Varnish App

The Flutter mobile application for Varnish, a living owner's manual for the home.

## Architecture

The app is built on two structural principles that shape how code is organized and how responsibilities are distributed.

### MVC Pattern

Each screen is split into three files with distinct roles:

- **Route** (`*_route.dart`): A `StatefulWidget` that serves as the screen's entry point. Its only job is to create the controller via `createState()`.
- **Controller** (`*_controller.dart`): Extends `State<RouteWidget>` and owns all business logic, state variables, and event handlers. Passes itself to the view for rendering.
- **View** (`*_view.dart`): A `StatelessWidget` that receives the controller and builds the UI declaratively. Contains no logic beyond presentation.

This separation keeps UI code free of business decisions and makes each layer independently readable.

### Service-Oriented Architecture

Reusable capabilities (networking, storage, platform APIs) are structured as services. Services encapsulate a single domain of behavior and are injected into controllers that need them. This keeps controllers focused on screen-level orchestration rather than implementation details of lower-level operations.

## State Management

The app uses `setState()` as the primary state management mechanism. Controllers call `setState()` to trigger view rebuilds. This keeps state flow predictable and avoids the indirection of heavier state management frameworks.

## Localization

All user-facing strings are defined in `lib/l10n/app_en.arb` and accessed through the generated `AppLocalizations` class. No strings are hard-coded in widgets.

To regenerate localization files after editing the ARB:

```bash
flutter gen-l10n
```

### Linting

The project uses `very_good_analysis` for static analysis:

```bash
flutter analyze
```
