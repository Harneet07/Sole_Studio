# 👟 SOLE STUDIO — Premium Shoe E-Commerce App

A beautifully crafted Flutter shoe store app with a sophisticated **black, white & grey** aesthetic. Features smooth animations, custom shoe illustrations, and a complete shopping experience.

---

## ✨ Features

- **Splash Screen** — Animated logo reveal with staggered text entrance
- **Explore Screen** — Featured carousel, category filters, search, shoe grid
- **Shoe Detail Screen** — Floating shoe animation, color/size selector, add to bag
- **Cart Screen** — Swipe-to-delete, quantity controls, order summary, checkout
- **Wishlist Screen** — Saved shoes list with easy management
- **Profile Screen** — Account stats, settings menu

## 🎨 Design System

| Token | Value |
|-------|-------|
| Background | `#0A0A0A` |
| Surface | `#141414` |
| Elevated | `#1A1A1A` |
| Border | `rgba(255,255,255,0.06)` |
| Primary Text | `#FFFFFF` |
| Secondary Text | `rgba(255,255,255,0.4)` |
| Accent | `#FFFFFF` (inverted) |

## 🚀 Setup

### Prerequisites
- Flutter SDK ≥ 3.0.0
- Dart SDK ≥ 3.0.0

### Run the App

```bash
# Navigate to project
cd shoe_store

# Install dependencies
flutter pub get

# Run on device/emulator
flutter run

# Build APK
flutter build apk --release

# Build iOS
flutter build ios --release
```

## 📁 Project Structure

```
lib/
├── main.dart                    # App entry, theme config
├── models/
│   └── shoe_model.dart          # Shoe & CartItem data models
├── data/
│   └── shoe_data.dart           # Sample shoe catalog (8 shoes)
├── providers/
│   └── cart_provider.dart       # Cart + Wishlist state management
├── screens/
│   ├── splash_screen.dart       # Animated splash
│   ├── home_screen.dart         # Bottom nav shell
│   ├── explore_screen.dart      # Main shop screen
│   ├── shoe_detail_screen.dart  # Product detail
│   ├── cart_screen.dart         # Shopping bag
│   ├── wishlist_screen.dart     # Saved items
│   └── profile_screen.dart      # User profile
└── widgets/
    ├── shoe_card.dart           # Grid card component
    ├── shoe_visual.dart         # Custom painted shoe illustrations
    └── featured_banner.dart     # Auto-scrolling carousel
```

## 🎯 Key Technical Highlights

- **Custom Shoe Painter** — All shoe visuals are drawn with Flutter's `CustomPainter`, no image assets needed. 4 unique shoe silhouettes (sneaker, running, high-top, slipper) that respond to color selection.
- **Floating Animation** — Shoes in detail view float with a sine-wave animation using `AnimationController.repeat(reverse: true)`
- **Provider State** — Cart and wishlist state managed with `ChangeNotifier` + `Provider`
- **Physics** — `BouncingScrollPhysics` throughout for iOS-feel on all platforms
- **Page Transitions** — Custom slide transitions between screens
- **Dismissible** — Swipe-to-remove in cart with `Dismissible` widget

## 📦 Dependencies

| Package | Purpose |
|---------|---------|
| `provider ^6.1.1` | State management for cart & wishlist |
| `cupertino_icons ^1.0.6` | Icon set |

No heavy dependencies — keeps the app lean and fast.

---

*Built with Flutter 3.x • Designed for iOS & Android*
