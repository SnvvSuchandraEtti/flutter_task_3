<p align="center">
  <img src="assets/hero-banner.svg" alt="LinguaPath — Interactive Spanish Course Progress Demo" width="100%" />
</p>

# LinguaPath — Spanish Course Progress Demo (`flutter_task_3`)

**Type:** Interactive Mobile UI Demo · Flutter / Dart

An interactive language-learning course progress screen built with **Flutter & Material 3** (upgraded from a static Spanish course profile mockup). Tap any module card to review a sample Spanish phrase, increment/undo completed lessons, and watch the circular progress ring and milestone counter update live.

## Screenshots

| LinguaPath Course Dashboard | Practice Card Dialog |
| :---: | :---: |
| ![LinguaPath Home](screenshots/linguapath-home.png) | ![LinguaPath Practice Card](screenshots/linguapath-card.png) |

## What Was Improved

- Fixed original UI typos (`'Curse'` → **`Course`**, `'Begginer'` → **`Beginner`**).
- Replaced fixed-pixel `Stack`/`Positioned` coordinates (which caused overflows on narrow screens) with responsive `LayoutBuilder` grids and `ConstrainedBox`.
- Made all 6 module cards interactive (`Basics`, `Occupations`, `Conversation`, `Places`, `Family Members`, `Foods`) with phrase practice cards, lesson completion `+1` / undo, and live circular progress recalculation.
- Added level selector (`Beginner`, `Intermediate`, `Advanced`), milestone counter, reset button, and dark/light theme toggle.
- Cleaned up analyzer warnings (`useInheritedMediaQuery`, unused import, `super.key`, `const` constructors) — **`flutter analyze` passes with 0 issues**.

## Project Structure

```text
flutter_task_3/
├── lib/
│   ├── main.dart       # LinguaPath Material 3 entrypoint (DevicePreview in debug)
│   ├── navbar.dart     # Bottom navigation bar (defaults to Course tab)
│   ├── profile.dart    # Interactive Spanish course dashboard & module quiz dialogs
│   └── widgets.dart    # Home tab placeholder
└── pubspec.yaml        # flutter + dropdown_button2 + iconsax + device_preview
```

## Run Locally

```bash
flutter pub get
flutter run
```

For web preview:

```bash
flutter run -d chrome
```
