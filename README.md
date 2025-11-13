# 🧾 Provider Counter App

A Flutter application demonstrating state management using the **Provider** package. This project showcases best practices for managing and updating shared state across widgets in a reactive UI.

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![Provider](https://img.shields.io/badge/Provider-State%20Management-green?style=for-the-badge)

## 📋 Project Description

The Provider Counter App is a simple yet effective Flutter application that demonstrates the use of the Provider package for state management. The app allows users to increment, decrement, and reset a counter value in real time, showcasing how to efficiently manage and update shared state across widgets in a reactive UI.

## 🎯 Objectives

- ✅ Understand and implement state management in Flutter using the Provider architecture
- ✅ Demonstrate the use of `ChangeNotifier`, `ChangeNotifierProvider`, and `Consumer` widgets
- ✅ Create a clean, scalable structure suitable for larger Flutter applications
- ✅ Showcase proper separation of business logic and UI
- ✅ Implement responsive and minimal UI with Material Design components

## ✨ Key Features

- **Real-time Counter Updates**: Uses `notifyListeners()` for instant UI updates
- **Three Operations**: Increment, Decrement, and Reset functionality
- **Provider Pattern**: Demonstrates modern Flutter state management
- **Clean Architecture**: Proper separation of concerns between UI and business logic
- **Material Design 3**: Beautiful, modern UI with elevated buttons and smooth animations
- **Responsive Layout**: Adapts to different screen sizes
- **Educational Info Card**: Explains the state management concept within the app

## 🏗️ Project Architecture

```
lib/
├── main.dart                 # App entry point with ChangeNotifierProvider
├── providers/
│   └── counter_provider.dart # Business logic and state management
└── screens/
    └── home_screen.dart      # UI implementation with Consumer widget
```

### Architecture Explanation

1. **main.dart**: 
   - Entry point of the application
   - Wraps the app with `ChangeNotifierProvider` to make the counter state available globally

2. **counter_provider.dart**: 
   - Extends `ChangeNotifier` to enable state management
   - Contains the counter value and methods (increment, decrement, reset)
   - Calls `notifyListeners()` to trigger UI updates

3. **home_screen.dart**: 
   - Implements the UI using Material Design components
   - Uses `Consumer` widget to listen to provider changes
   - Demonstrates two ways to access provider: `Provider.of()` and `context.read()`

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (3.0.0 or higher)
- Dart SDK (included with Flutter)
- Android Studio / VS Code / IntelliJ IDEA
- Git

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd flutter-task-2
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

### Alternative: Create from scratch

If you're starting fresh:

```bash
flutter create provider_counter_app
cd provider_counter_app
flutter pub add provider
```

## 📱 How to Use

1. **Launch the app** on your emulator or physical device
2. **View the counter** displayed in the center circle
3. **Press the Increment button** (green) to increase the counter
4. **Press the Decrement button** (red) to decrease the counter
5. **Press the Reset button** to set the counter back to 0
6. **Observe** how the UI updates instantly using Provider

## 🔧 Technologies Used

| Technology | Purpose |
|------------|---------|
| **Flutter** | UI framework for building natively compiled applications |
| **Dart** | Programming language optimized for client development |
| **Provider (^6.1.1)** | State management solution using InheritedWidget |
| **Material Design 3** | Modern design system for beautiful UI |

## 📚 Key Concepts Demonstrated

### 1. ChangeNotifier
```dart
class CounterProvider extends ChangeNotifier {
  int _counter = 0;
  int get counter => _counter;
  
  void increment() {
    _counter++;
    notifyListeners(); // Triggers UI rebuild
  }
}
```

### 2. ChangeNotifierProvider
```dart
ChangeNotifierProvider(
  create: (context) => CounterProvider(),
  child: MaterialApp(...),
)
```

### 3. Consumer Widget
```dart
Consumer<CounterProvider>(
  builder: (context, counterProvider, child) {
    return Text('${counterProvider.counter}');
  },
)
```

### 4. Provider Access Methods
```dart
// Method 1: Provider.of (without listening)
Provider.of<CounterProvider>(context, listen: false).increment();

// Method 2: context.read() (recommended)
context.read<CounterProvider>().increment();

// Method 3: context.watch() (for building UI)
final counter = context.watch<CounterProvider>().counter;
```

## 🎓 Learning Outcomes

After exploring this project, you will understand:

- ✅ How to set up Provider in a Flutter app
- ✅ When to use `ChangeNotifier` for state management
- ✅ The difference between `Provider.of()`, `context.read()`, and `context.watch()`
- ✅ How to structure a Flutter app with separated concerns
- ✅ Best practices for reactive state management
- ✅ How `notifyListeners()` triggers UI updates
- ✅ The benefits of using `Consumer` for optimized rebuilds

## 🔄 State Flow Diagram

```
User Action (Button Press)
    ↓
Provider Method Called (increment/decrement/reset)
    ↓
State Updated (_counter value changes)
    ↓
notifyListeners() Called
    ↓
Consumer Widget Notified
    ↓
UI Rebuilds with New Value
```

## 🎨 UI Preview

The app features:
- **AppBar**: Purple-themed header with app title
- **Counter Display**: Large number in a circular container with shadow
- **Action Buttons**: 
  - Green "Increment" button with + icon
  - Red "Decrement" button with - icon
  - Outlined "Reset" button with refresh icon
- **Info Card**: Blue informational section explaining the state management concept

## 📖 Additional Resources

- [Provider Package Documentation](https://pub.dev/packages/provider)
- [Flutter State Management Guide](https://docs.flutter.dev/data-and-backend/state-mgmt/intro)
- [ChangeNotifier API Reference](https://api.flutter.dev/flutter/foundation/ChangeNotifier-class.html)
- [Flutter Architecture Samples](https://github.com/brianegan/flutter_architecture_samples)

## 🚀 Next Steps

To extend this project, consider:

1. **Add persistence**: Save counter value using SharedPreferences
2. **Multiple providers**: Create separate providers for different features
3. **Complex state**: Implement a todo list or shopping cart
4. **Provider combinations**: Use `MultiProvider` for multiple providers
5. **Selector widget**: Optimize rebuilds with `Selector` instead of `Consumer`
6. **Testing**: Add unit tests for the provider and widget tests for UI

## 📝 License

This project is open source and available for educational purposes.

## 🤝 Contributing

Contributions, issues, and feature requests are welcome! This is a learning project, so feel free to fork and experiment.

## 👨‍💻 Author

Built as a demonstration of Flutter state management best practices using the Provider pattern.

---

**Happy Coding! 🎉**
