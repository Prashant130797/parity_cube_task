# Flutter Application

A production-ready Flutter application built using **Clean Architecture**, **BLoC state management**, and **offline-first principles**, focusing on performance, scalability, and maintainability.

---

## 🚀 Features

### 1. Pagination
- Implemented efficient server-side pagination to load data incrementally.
- Improves performance and reduces memory usage when handling large datasets.

### 2. Navigation Drawer
- Integrated a responsive navigation drawer for smooth navigation across application screens.

### 3. Data & Image Caching
- Cached API responses using **SQFlite (SQLite)** to enable offline access and faster data loading.
- Implemented image caching using **CachedNetworkImage** to reduce network calls and improve scroll performance.

### 4. API Integration & Error Handling
- Used **Dio** for API communication.
- Implemented centralized error handling, request/response interceptors, and timeout configuration.

### 5. Material UI Design
- Followed **Material Design guidelines** to create a clean, consistent, and user-friendly interface.

### 6. Pull-to-Refresh
- Added pull-to-refresh functionality to allow users to manually refresh content and fetch updated data.

### 7. Clean Architecture
- Structured the application using **Clean Architecture** principles:
  - **Presentation Layer** – UI & BLoC
  - **Domain Layer** – Business logic & use cases
  - **Data Layer** – API, database, and repositories
- Improves scalability, testability, and maintainability.

### 8. State Management
- Implemented **BLoC (Business Logic Component)** for predictable and reactive state management.
- Ensures separation of UI and business logic.

### 9. Offline Support
- Enabled offline viewing of previously fetched data using **SQFlite**.
- Provides a seamless user experience without internet connectivity.

### 10. App Icon Configuration
- Configured **flutter_launcher_icons** to generate platform-specific app icons for:
  - Android
  - iOS

---

## 🛠️ Tech Stack

- **Flutter**
- **Dart**
- **BLoC**
- **Dio**
- **SQFlite**
- **CachedNetworkImage**
- **Material UI**

---

## 📂 Project Architecture

