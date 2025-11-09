# 🚀 Flutter Experiments

A collection of Flutter projects exploring different features and functionalities.

## 📱 Projects Overview

### 1. 🍎 **Fruit Shopping App** (`flutter_application_1`)
- **Description:** Interactive e-commerce app with fruit catalog
- **Features:** 
  - Product listing with images and prices (₹)
  - Material Design UI
  - Responsive layout
- **Key Learning:** ListView, Card widgets, Currency formatting

### 2. 🚗 **Car Mileage Calculator** (`flutter_application_4/statefulwidgetdemo`)
- **Description:** Calculate vehicle fuel efficiency
- **Features:**
  - Input fields for distance and fuel consumption
  - Real-time mileage calculation
  - Performance rating (Excellent/Good/Poor)
- **Key Learning:** StatefulWidget, Form validation, TextEditingController

### 3. 📚 **Student Database App** (`flutter_application_6/using_db`)
- **Description:** Student records management with local database
- **Features:**
  - CRUD operations (Create, Read, Update, Delete)
  - SQLite database integration
  - Student info: Name, Registration No, CGPA
- **Key Learning:** Database operations, State management

### 4. 🔥 **Google Firebase Demo** (`flutter_application_7/google_firebase_demo`)
- **Description:** Firebase integration demonstration
- **Features:**
  - Cloud database connectivity
  - Real-time data synchronization
- **Key Learning:** Firebase setup, Cloud integration

### 5. 🧪 **Practice Experiments** (`prac_flutter_exp5/prac_exp5`)
- **Description:** Various Flutter widget and feature experiments
- **Key Learning:** General Flutter development patterns

## 🛠️ Setup Instructions

### Prerequisites
- Flutter SDK (3.8.1+)
- Dart SDK
- VS Code with Flutter extension
- Git

### Installation

1. **Clone the repository:**
   \`\`\`bash
   git clone https://github.com/shon123123/Flutter.git
   cd Flutter
   \`\`\`

2. **Install Flutter dependencies for each project:**
   \`\`\`bash
   # For Fruit Shopping App
   cd flutter_application_1
   flutter pub get
   
   # For Car Mileage Calculator
   cd ../flutter_application_4/statefulwidgetdemo
   flutter pub get
   
   # For Student Database
   cd ../../flutter_application_6/using_db
   flutter pub get
   
   # For Firebase Demo
   cd ../../flutter_application_7/google_firebase_demo
   flutter pub get
   \`\`\`

3. **Run any project:**
   \`\`\`bash
   flutter run -d chrome    # Run in web browser
   flutter run -d windows   # Run as desktop app (if enabled)
   \`\`\`

## 🚀 Quick Start

### Run Fruit Shopping App
\`\`\`bash
cd flutter_application_1
flutter pub get
flutter run -d chrome
\`\`\`

### Run Car Mileage Calculator
\`\`\`bash
cd flutter_application_4/statefulwidgetdemo
flutter pub get
flutter run -d chrome
\`\`\`

### Run Student Database App
\`\`\`bash
cd flutter_application_6/using_db
flutter pub get
flutter run -d chrome
\`\`\`

## 📦 Dependencies

Common dependencies across projects:
- \`flutter/material.dart\` - Material Design components
- \`intl\` - Internationalization and formatting
- \`sqflite\` - SQLite database (Student app)
- \`firebase_core\` - Firebase integration (Firebase demo)

## 🎯 Learning Objectives

- ✅ **Widget Fundamentals:** StatelessWidget, StatefulWidget
- ✅ **UI Components:** ListView, Card, AppBar, Forms
- ✅ **State Management:** setState, TextEditingController
- ✅ **Database Integration:** SQLite with sqflite
- ✅ **Cloud Services:** Firebase integration
- ✅ **Responsive Design:** Material Design principles
- ✅ **Data Formatting:** Currency, numbers, validation

## 📱 Supported Platforms

- ✅ **Web** (Chrome, Firefox, Safari)
- ✅ **Windows** (Desktop)
- ✅ **Android** (with setup)
- ✅ **iOS** (with Xcode setup)

## 🔧 Development Tools

- **IDE:** VS Code with Flutter extension
- **Debugging:** Flutter DevTools
- **Hot Reload:** Real-time code updates
- **Testing:** Flutter test framework

## 📝 Project Structure

\`\`\`
Flutter/
├── flutter_application_1/          # Fruit Shopping App
├── flutter_application_2/          # Additional experiments
├── flutter_application_3/          # Additional experiments  
├── flutter_application_4/
│   └── statefulwidgetdemo/         # Car Mileage Calculator
├── flutter_application_6/
│   └── using_db/                   # Student Database App
├── flutter_application_7/
│   └── google_firebase_demo/       # Firebase Demo
├── prac_flutter_exp5/
│   └── prac_exp5/                  # Practice experiments
├── .gitignore
└── README.md
\`\`\`

## 🤝 Contributing

Feel free to contribute by:
1. Forking the repository
2. Creating a feature branch
3. Making your changes
4. Submitting a pull request

## 📄 License

This project is open source and available under the [MIT License](LICENSE).

## 🔗 Resources

- [Flutter Documentation](https://docs.flutter.dev/)
- [Dart Language Guide](https://dart.dev/guides)
- [Flutter Widget Catalog](https://docs.flutter.dev/development/ui/widgets)
- [Firebase for Flutter](https://firebase.flutter.dev/)

---

**Happy Coding! 🎉**