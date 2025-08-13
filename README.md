# 👨‍💻 ME Documentation – TaskMate App

This document summarizes the development process of the TaskMate Flutter app, highlighting the tools used, time invested, challenges faced, and future scalability considerations.

---

## 🧰 Tools & Technologies

### 🔧 Frameworks & Languages
- **Flutter** – Cross-platform UI toolkit
- **Dart** – Primary programming language

### 📦 Packages Used
- `flutter_bloc` – State management (Cubit/Bloc)
- `flutter_screenutil` – Responsive UI across devices
- `get_it` – Service locator for dependency injection
- `firebase_core` – Firebase initialization
- `firebase_auth` – User authentication
- `cloud_firestore` – NoSQL database for user data
- `firebase_storage` – Media and file storage
- `shared_preferences` – Local storage for theme persistence

---

## ⏱️ Time Spent on Implementation

**Total Development Time:** ~6 hours

| Task                          | Time |
|-------------------------------|------|
| Project setup & architecture | 1 hr |
| Authentication (Login/Register) | 1 hr |
| Profile management           | 1 hr |
| Theme switching              | 0.5 hr |
| User list integration        | 1 hr |
| Firebase setup & integration | 1 hr |
| Testing & debugging          | 0.5 hr |

---

## 🧩 Key Challenges & Solutions

### 1. **Firebase Initialization & Auth Flow**
- **Challenge:** Ensuring smooth setup and avoiding async race conditions.
- **Solution:** Used `firebase_core` with proper initialization and Bloc to manage auth state transitions.

### 2. **Responsive UI Across Devices**
- **Challenge:** Maintaining layout consistency across screen sizes.
- **Solution:** Integrated `flutter_screenutil` for adaptive sizing and spacing.

### 3. **Theme Persistence**
- **Challenge:** Saving user’s theme preference across sessions.
- **Solution:** Used `shared_preferences` to store and retrieve theme mode on app start.

---

## 📈 Notes on Future Scalability

### 🔮 Planned Features
- **Real-time Chat**
  - Firebase Firestore for message storage
  - Firebase Cloud Messaging for push notifications
  - Dedicated messaging Cubit and UI module

- **Friend Requests**
  - Firestore-based relationship model
  - Request status tracking and filtering

### ⚡ Performance Strategies
- **Pagination with Firestore**
  - Use `startAfterDocument` and `limit` for batch loading
- **Modular Architecture**
  - Clean separation of UI, logic, and data layers using Bloc and GetIt
- **Optimized Firebase Reads**
  - Query only necessary fields and use indexing for fast lookups

---

## 📌 Final Thoughts

TaskMate was built with scalability in mind. Despite the short development window, the use of Clean Architecture, Firebase services, and modular state management ensures the app is ready for future expansion—whether it's chat, social features, or advanced user interactions.

