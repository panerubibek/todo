# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project

`ncmt_college` is a Flutter application (Dart SDK `^3.11.1`). It is an early-stage learning project currently consisting of a login screen and a registration screen. There is no state management, networking, or persistence layer yet — the login button and form validation are unimplemented stubs.

## Commands

```bash
flutter pub get                      # install dependencies (run after changing pubspec.yaml)
flutter run                          # run on the default connected device/emulator
flutter run -d chrome                # run in the browser (web is configured)
flutter run -d windows               # run as a Windows desktop app
flutter analyze                      # static analysis / lint (uses flutter_lints via analysis_options.yaml)
flutter test                         # run all tests
flutter test test/widget_test.dart   # run a single test file
flutter build apk                    # release build (android/, ios/, web/, windows/, macos/, linux/ all present)
```

## Architecture

Entry point is `lib/main.dart` → `MyApp` (a `MaterialApp` with no theme) → `LoginScreen` as home. Navigation is imperative via `Navigator.push(MaterialPageRoute(...))`; `LoginScreen` pushes `RegistrationScreen`, passing the typed email through the constructor.

Directory layout under `lib/`:
- `screens/` — full-page widgets (`login_screen.dart`, `registration_screen.dart`), each a `StatefulWidget` using a `GlobalKey<FormState>` + `TextEditingController`s.
- `widgets/` — reusable UI pieces. `CustomTextFormField` is the shared input field; set `isPassword: true` to get obscured text with a visibility-toggle suffix icon.
- `constants/colors.dart` — shared color values (`scaffoldColor`, `whiteColor`, `primaryColor`) referenced across screens. Add shared design tokens here rather than hardcoding.

Imports use the package path form (`package:ncmt_college/...`), not relative paths.

Assets are declared in `pubspec.yaml` under `flutter: assets:` — new image files must be listed there before `Image.asset('assets/images/...')` will resolve.

## Notes

- `lib/main.dart` contains large blocks of commented-out scratch code (earlier exercises) above the active `main()`. The live code is only the final ~20 lines. Leave the commented history unless asked to clean it up.
- In `login_screen.dart` the first email `CustomTextFormField` is wired to `emailController` with placeholder label/hint (`'email'`) — this is unfinished scaffolding, not a bug to preserve.
