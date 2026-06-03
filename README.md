# Sol & Sage — Her Space
### Flutter App

A women's lifestyle sanctuary app. Sip. Create. Read. Glow. Connect.

---

## Project Structure

```
sol_sage/
├── lib/
│   ├── main.dart                          ← App entry point
│   ├── theme/
│   │   └── app_theme.dart                 ← ALL design tokens (colours, fonts, spacing, shadows)
│   ├── models/
│   │   └── space_model.dart               ← Space data — edit content/features here
│   ├── widgets/
│   │   └── shared_widgets.dart            ← Reusable UI components
│   └── screens/
│       ├── landing_screen.dart            ← Full-viewport landing with logo + Explore button
│       ├── home_screen.dart               ← Home with 6 space tiles + all content sections
│       └── spaces/
│           └── space_detail_screen.dart   ← Detail screen per space (data-driven)
├── assets/
│   ├── images/
│   │   └── logo.jpeg                      ← Sol & Sage logo
│   └── fonts/                             ← Cormorant Garamond (add .ttf files here)
└── pubspec.yaml
```

---

## Setup

### 1. Install Flutter
Make sure Flutter 3.x is installed: https://docs.flutter.dev/get-started/install

### 2. Get fonts
Download **Cormorant Garamond** from Google Fonts:
https://fonts.google.com/specimen/Cormorant+Garamond

Place these files in `assets/fonts/`:
- `CormorantGaramond-Light.ttf`
- `CormorantGaramond-Regular.ttf`
- `CormorantGaramond-SemiBold.ttf`
- `CormorantGaramond-LightItalic.ttf`
- `CormorantGaramond-Italic.ttf`

### 3. Install dependencies
```bash
flutter pub get
```

### 4. Run
```bash
flutter run
```

---

## Adding Your Own Photos

Each space tile shows a gradient placeholder until you add a real photo.

**To add a photo to a space:**

1. Add your image to `assets/images/` e.g. `coffee_bar.jpg`
2. Register it in `pubspec.yaml` under `assets:`
3. Open `lib/models/space_model.dart`
4. Find the space and set `imagePath: 'assets/images/coffee_bar.jpg'`

That's it — the image will appear on both the tile card and the detail screen.

---

## Changing Colours, Fonts, or Spacing

Everything is in `lib/theme/app_theme.dart`. Never hardcode values elsewhere.

```dart
// Change the gold colour everywhere:
static const Color gold = Color(0xFFC9A055);  ← edit this

// Change body font size:
static TextStyle bodyLarge(...) => GoogleFonts.jost(fontSize: 16, ...)  ← edit this
```

---

## Adding a New Space

1. Open `lib/models/space_model.dart`
2. Add a new `SpaceModel(...)` to the `allSpaces` list
3. It will automatically appear in the home grid and get its own detail screen

---

## Dependencies

| Package | Purpose |
|---|---|
| `google_fonts` | Jost body font (loaded automatically) |
| `flutter_animate` | Entrance animations & micro-interactions |
| `phosphor_flutter` | Thin-line icons (optional — Material icons used by default) |
| `go_router` | Navigation (ready for when more screens are added) |

---

## Screens

| Screen | File | Route |
|---|---|---|
| Landing | `landing_screen.dart` | `/` (default) |
| Home | `home_screen.dart` | Pushed from landing |
| Space Detail | `space_detail_screen.dart` | Pushed from home tile |