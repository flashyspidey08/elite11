# Elite11 Development Guide

## Project Setup

### 1. Clone the Repository
```bash
git clone https://github.com/flashyspidey08/elite11.git
cd elite11
```

### 2. Install Dependencies
```bash
flutter pub get
```

### 3. Configure Firebase
- Follow the Firebase setup guide in `firebase_setup.md`
- Add `google-services.json` to `android/app/`
- Add `GoogleService-Info.plist` to iOS project
- Update `lib/firebase_options.dart` with your credentials

### 4. Run the App
```bash
flutter run
```

## Project Structure

```
lib/
├── main.dart                    # App entry point
├── config/
│   ├── firebase_config.dart     # Firebase setup
│   ├── routes.dart              # Navigation routes
│   └── theme.dart               # App theme & colors
├── models/                      # Data models
├── screens/                     # UI screens
├── providers/                   # State management
├── services/                    # Business logic
└── widgets/                     # Reusable components
```

## Development Sprints

### Sprint 1 (Week 1): Foundation
- [x] Project setup
- [ ] Firebase authentication
- [ ] Onboarding flow
- [ ] Home screen UI

### Sprint 2 (Week 2): Core Features
- [ ] Daily drills
- [ ] Workout player
- [ ] XP system
- [ ] Streak tracking

### Sprint 3 (Week 3): Analytics
- [ ] Progress dashboard
- [ ] Skill ratings
- [ ] Achievements
- [ ] User profile

### Sprint 4 (Week 4): Release
- [ ] Firebase integration
- [ ] Push notifications
- [ ] Testing
- [ ] Play Store beta

## Naming Conventions

- **Files:** snake_case (e.g., `user_model.dart`)
- **Classes:** PascalCase (e.g., `UserModel`)
- **Variables:** camelCase (e.g., `userName`)
- **Constants:** camelCase with leading underscore if private (e.g., `_primaryColor`)

## Commit Messages

Follow conventional commits:
- `feat:` New feature
- `fix:` Bug fix
- `docs:` Documentation
- `style:` Code style
- `refactor:` Code refactoring
- `test:` Testing

Example: `feat: add daily drill screen`

## Testing

```bash
flutter test
```

## Code Quality

Run static analysis:
```bash
flutter analyze
```

Format code:
```bash
flutter format .
```

## Debugging

Run with verbose output:
```bash
flutter run -v
```

Use DevTools:
```bash
flutter pub global activate devtools
devtools
```

## Building for Release

### Android
```bash
flutter build apk --release
```

### iOS
```bash
flutter build ios --release
```

## Useful Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [Firebase Documentation](https://firebase.google.com/docs)
- [Provider Documentation](https://pub.dev/packages/provider)
- [Dart Style Guide](https://dart.dev/guides/language/effective-dart)
