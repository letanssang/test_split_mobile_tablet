# Flutter Adaptive Split View Demo

A Flutter demo application showcasing an **adaptive split-view layout** that seamlessly transitions between **mobile** (single-pane) and **tablet** (dual-pane) modes based on screen width.

## ✨ Features

- **Adaptive Layout** — Automatically switches between mobile and tablet layouts using a configurable breakpoint (default: 600px)
- **Split View on Tablet** — Side-by-side list + detail layout with a fixed-width menu panel and an expanded detail panel
- **Full-screen Navigation on Mobile** — Standard push navigation to a detail screen when in single-pane mode
- **Seamless Mode Transitions** — Automatically handles navigation state (push/pop) when the device is rotated or the window is resized
- **BLoC/Cubit State Management** — Clean separation of concerns using `flutter_bloc` with `ListCubit` and `SelectionCubit`
- **Mock Repository** — Simulated data layer for easy prototyping

## 🏗️ Architecture
<img width="1280" height="714" alt="image" src="https://github.com/user-attachments/assets/beeaf8f3-fc3c-4414-8ef6-40ee4082ba00" />


```
lib/
├── main.dart                           # App entry point, providers setup
├── models/
│   └── item_models.dart                # ItemListModel, ItemDetailModel
├── repositories/
│   └── mock_repository.dart            # Simulated data source
├── shared/
│   └── widgets/
│       └── adaptive_split_layout.dart  # ⭐ Core reusable adaptive widget
└── features/
    ├── home/
    │   └── views/
    │       └── home_page.dart          # Orchestrator page with layout callbacks
    ├── item_list/
    │   ├── cubits/
    │   │   └── list_cubit.dart         # Loads list items from repository
    │   └── views/
    │       └── item_list_view.dart     # List UI with selection highlighting
    └── item_detail/
        ├── cubits/
        │   └── selection_cubit.dart    # Manages selected item state
        └── views/
            ├── item_detail_view.dart   # Detail content (embedded in split)
            ├── detail_screen.dart      # Full-screen wrapper for mobile
            └── widgets/
                ├── item_header.dart    # Detail header widget
                └── item_body.dart      # Detail body widget
```

## 🧩 Key Component: `AdaptiveSplitLayout`

A reusable widget that encapsulates the responsive layout logic:

```dart
AdaptiveSplitLayout(
  breakpoint: 600,           // Width threshold for split mode
  menuWidth: 300,            // Fixed width of the list panel
  menuBuilder: (context, isSplit) => ItemListView(...),
  detailBuilder: (context) => ItemDetailView(),
  onLayoutModeChanged: (isSplit) {
    // Handle navigation state on layout transitions
  },
)
```

| Parameter              | Description                                          |
|------------------------|------------------------------------------------------|
| `menuBuilder`          | Builds the list/menu panel. Receives `isSplit` flag  |
| `detailBuilder`        | Builds the detail panel (only visible in split mode) |
| `breakpoint`           | Screen width threshold to toggle split mode          |
| `menuWidth`            | Fixed width of the menu panel in split mode          |
| `onLayoutModeChanged`  | Callback when layout mode switches                   |

## 📦 Dependencies

| Package         | Purpose                  |
|-----------------|--------------------------|
| `flutter_bloc`  | State management (Cubit) |
| `equatable`     | Value equality for states |

## 🚀 Getting Started

### Prerequisites

- Flutter SDK `^3.10.4`
- Dart SDK `^3.10.4`

### Run the app

```bash
# Clone the repository
git clone https://github.com/letanssang/test_split_mobile_tablet.git
cd test_split_mobile_tablet

# Install dependencies
flutter pub get

# Run on your device/emulator
flutter run
```

> **Tip:** Resize the window or rotate the device to see the adaptive layout in action!

## 📄 License

This project is for demonstration and learning purposes.
