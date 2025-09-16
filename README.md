# StackOverflow Users App

A Flutter app to explore StackOverflow users, bookmark them, and view their reputation history.

## 📱 Features
- Infinite scrolling of StackOverflow users
- Bookmark/unbookmark users (saved locally)
- Filter by bookmarked users
- User details: avatar, name, location, reputation, badges
- Reputation history with pagination
- Pull-to-refresh on Users and Reputation lists
- Retry button on error states (Users and Reputation)
- Contextual empty states (e.g., "No Bookmarked Users")

## 🏗️ Architecture
Feature-based with Clean Architecture:

```
lib/
├── core/                    # Core functionality
│   ├── di/                  # Dependency injection
│   ├── helpers/             # Utility functions
│   ├── networking/          # API services and models
│   ├── routing/             # Navigation and routing
│   ├── theming/             # App colors and themes
│   └── widgets/             # Reusable UI components
└── features/                # Feature modules
    ├── sof_users/           # StackOverflow users feature
    │   ├── data/            # Models and repositories
    │   ├── logic/           # Business logic (Cubits)
    │   └── ui/              # User interface
    └── sof_user_reputation/ # User reputation feature
        ├── data/            # Models and repositories
        ├── logic/           # Business logic (Cubits)
        └── ui/              # User interface
```

## 🛠️ Tech Stack

- **Framework**: Flutter
- **State Management**: flutter_bloc
- **Dependency Injection**: get_it
- **Networking**: dio + retrofit
- **Code Generation**: freezed + json_serializable
- **Local Storage**: shared_preferences
- **UI**: flutter_screenutil for responsive design
- **Images**: cached_network_image
- **Loading**: shimmer effects

## 📦 Dependencies

### Core Dependencies
```yaml
dependencies:
  flutter_bloc: ^9.0.0          # State management
  freezed: ^2.4.5               # Code generation
  get_it: ^8.0.2               # Dependency injection
  json_serializable: ^6.7.1    # JSON serialization
  dio: ^5.3.3                  # HTTP client
  retrofit: ^4.0.3             # API client generator
  flutter_screenutil: ^5.9.0   # Responsive design
  cached_network_image: ^3.3.1 # Image caching
  shared_preferences: ^2.2.3   # Local storage
  shimmer: ^3.0.0              # Loading effects
  flutter_svg: ^2.0.9          # SVG support
```

### Dev Dependencies
```yaml
dev_dependencies:
  build_runner: ^2.4.7         # Code generation
  retrofit_generator: ^9.1.4   # API client generation
```


### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd oivan_task
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Generate code**
   ```bash
   flutter packages pub run build_runner build
   ```

4. **Run the app**
   ```bash
   flutter run
   ```


## 📊 Data Flow

1. **App Launch** → Initialize dependencies → Load bookmarks → Fetch users
2. **User Scroll** → Trigger pagination → Load more users
3. **Bookmark Toggle** → Update local state → Persist to storage → Update UI
4. **User Tap** → Navigate to reputation screen → Fetch reputation data
5. **Reputation Scroll** → Load more reputation history
6. **Errors** → Show error message with a Retry action
7. **Manual Refresh** → Pull-to-refresh reloads page 1 for both lists

## 🧭 UX Notes

- Empty state in Bookmarked tab shows a tailored message instead of the generic users empty state.
- App bars use responsive titles to avoid overflow on small screens.
- Action button in Users screen provides an animated toggle between All/Bookmarked.


## 👨‍💻 Developer

**Karim Mohamed**
- Flutter Developer

---

**Built with ❤️ using Flutter**