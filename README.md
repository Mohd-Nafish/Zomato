# Zomato Home Screen (SwiftUI)

A SwiftUI clone of the Zomato home screen with a custom tab bar, food categories, restaurant cards, and an animated Healthy Mode flow.

## Requirements

- Xcode 26+
- iOS 26.5+

## Run

1. Open `Zomato.xcodeproj` in Xcode
2. Select an iPhone simulator
3. Press **⌘R**

## Features

- **Home header** — location, search bar, VEG toggle
- **Promo banner** — Healthy Subscriptions section
- **Gold card** — membership status
- **Food categories** — horizontal scroll (All, Burger, Pizza, etc.)
- **Filter chips** — Filters, Near & Fast, and more
- **Recommended restaurants** — horizontal restaurant cards
- **Custom tab bar** — Home, Under ₹250, Dining + Healthy Mode pill
- **Healthy Mode** — slides in from the right; green pill morphs to a Home button via `matchedGeometryEffect`

## Project structure

```
Zomato/
├── ContentView.swift       # Main app shell & navigation
├── HomeHeaderView.swift    # Top header & search
├── PromoBannerView.swift   # Healthy Subscriptions banner
├── GoldCardView.swift      # Gold membership card
├── FoodCategoryView.swift  # Category icons row
├── FilterChipsView.swift   # Filter chips
├── RecommendedSection.swift
├── RestaurantCardView.swift
├── HealthyScreen.swift     # Healthy Mode screen
├── ZTabBar.swift           # Custom bottom tab bar
├── LocationManager.swift   # Core Location helper
└── Assets.xcassets         # Images & colors
```

## Note

This is a UI learning project with mock data. It is not affiliated with Zomato.
