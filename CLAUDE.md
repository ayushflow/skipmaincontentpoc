# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is a Flutter application demonstrating accessibility patterns, specifically the "Skip to Main Content" feature for keyboard navigation. The app simulates an e-Filing portal UI with multiple pages.

## Commands

```bash
# Run the app
flutter run

# Run on specific platform
flutter run -d macos
flutter run -d chrome

# Analyze code
flutter analyze

# Run tests
flutter test

# Run a single test file
flutter test test/widget_test.dart

# Get dependencies
flutter pub get
```

## Architecture

### Routing

Uses `go_router` for navigation. Router configuration is in `lib/router/app_router.dart`.

- Routes use `NoTransitionPage` for instant page transitions
- Each page receives `currentLocation` from router state to track active nav item

### Component Structure

**AppHeader** (`lib/components/app_header.dart`)
- Top header with branding, language selector, font controls, and auth buttons

**AppNavBar** (`lib/components/app_navbar.dart`)
- Horizontal navigation bar with route links
- Highlights active route based on `currentLocation` prop

**SectionCard** (`lib/components/section_card.dart`)
- Reusable card component with title, optional trailing widget, and content area

### Page Layout Pattern

Each page independently composes the layout:
```
Scaffold
└── Column
    ├── AppHeader
    ├── AppNavBar(currentLocation)
    └── Expanded(SingleChildScrollView with page content)
```

### State Management

Uses local `StatefulWidget` state. No external state management package.

## Key Patterns

- Theme defined in `lib/app.dart` using Material 3 with `ColorScheme.fromSeed`
- Navigation state tracked via `currentLocation` passed to each page
