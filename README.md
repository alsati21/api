# User Management API - Flutter App

A professional Flutter application demonstrating REST API integration with GoRest API using **Bloc/Cubit** state management, **Retrofit** for API calls, and **Freezed** for type-safe data modeling.

## 📱 Features

### ✅ Fully Implemented
- **GET All Users** - Fetch and display a list of all users with status badges
- **GET Single User** - View detailed information for a specific user
- **POST Create User** - Add new users with validation and error handling
- **DELETE User** - Remove users with confirmation dialog
- **Real-time Error Messages** - Display backend error responses in SnackBars
- **Professional UI** - Material Design with gradient cards and animations
- **Token Authentication** - Secure API calls with bearer token
- **Dependency Injection** - Clean architecture using GetIt
- **State Management** - Cubit-based state for all operations
- **Network Error Handling** - Comprehensive exception mapping and user-friendly messages

## 🏗️ Architecture

### Tech Stack
```
flutter_bloc          - State management
retrofit              - REST API client generation
dio                   - HTTP client
freezed               - Data class generation
get_it                - Service locator/dependency injection
```

### Project Structure
```
lib/
├── main.dart                          # App entry point with multi-provider setup
├── home_screen.dart                   # Main user list UI with add/delete actions
├── ditiles_user.dart                  # User detail screen
├── web_services.dart                  # Retrofit API definitions
├── my_repo.dart                       # Repository layer (API calls)
├── user.dart                          # User data model (generated)
├── user.g.dart                        # Retrofit/JSON serialization (generated)
├── api_result.dart                    # ApiResult<T> sealed class for Success/Failure
├── network_exceptions.dart            # Error mapping and exception handling
├── error_model.dart                   # Backend error response model
├── error_model.g.dart                 # JSON generation (generated)
├── injection.dart                     # Dependency injection setup
│
└── bloc_user/
    ├── bloc_get_all_users/
    │   ├── cubit_get_all_users.dart   # Cubit for fetching all users
    │   └── state_get_all_users.dart   # Freezed state (Intial/Loading/Success/Error)
    │
    ├── bloc_add_user/
    │   ├── cubit_new_user.dart        # Cubit for creating users
    │   └── state_new_user.dart        # Freezed state
    │
    ├── bloc_delete_user/
    │   ├── cubit_delete_user.dart     # Cubit for deleting users
    │   └── state_delete_user.dart     # Freezed state
    │
    └── bloc_detiles_user/
        ├── cubit_user_detiles.dart    # Cubit for fetching single user
        └── state_user_detiles.dart    # Freezed state
```

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (latest stable)
- Dart 3.0+
- A valid GoRest API token from [gorest.co.in](https://gorest.co.in)

### Installation

1. **Clone and install dependencies**
   ```bash
   flutter pub get
   ```

2. **Generate code (Freezed, JSON, Retrofit)**
   ```bash
   flutter pub run build_runner build --delete-conflicting-outputs
   ```

3. **Update API Token**
   - Open [lib/home_screen.dart](lib/home_screen.dart)
   - Replace `YOUR_VALID_GO_REST_TOKEN` with your actual GoRest token

4. **Run the app**
   ```bash
   flutter run
   ```

## 📡 API Integration

### Endpoints Used (GoRest API)
| Method | Endpoint | Purpose |
|--------|----------|---------|
| GET | `/public/v2/users` | Fetch all users |
| GET | `/public/v2/users/{id}` | Fetch single user details |
| POST | `/public/v2/users` | Create new user |
| DELETE | `/public/v2/users/{id}` | Delete user |

### API Request/Response
**User Model:**
```dart
User(
  id: int,
  name: String,
  email: String,
  gender: String,      // "male" or "female"
  status: String,      // "active" or "inactive"
)
```

**Error Response:**
```json
{
  "message": "Validation failed"
}
```

## 🎯 How It Works

### State Flow Example (Get All Users)
```
User taps HomeScreen
  ↓
CubitUser.getAllUser() called
  ↓
Emit Loading state → Show spinner
  ↓
MyRepo.getAllUseres() → Web service call
  ↓
Success: Emit Success<List<User>> → Display list
  ↓
Failure: Emit Error<List<User>> → Show error message via SnackBar
```

### User Actions

**1. View Users List**
- Auto-fetches on screen load
- Shows user cards with name, email, status badge
- Tap card → Navigate to detail screen

**2. Add New User**
- Click + button → Dialog opens
- Enter: Name, Email, Gender, Status
- Submit → POST request with bearer token
- Success → SnackBar + list refreshes
- Failure → Error message displayed

**3. Delete User**
- Click trash icon on user card
- Confirmation dialog appears
- Confirm → DELETE request
- Success → SnackBar + list refreshes
- Failure → Error message displayed

**4. View User Details**
- Tap any user card
- New screen loads with:
  - Full user information
  - Retry button for failed requests
  - Clean error state handling

## 🔐 Error Handling

### Network Exception Types
- **No Internet** → "No Internet Connection"
- **Timeout** → "Request timeout. Please try again."
- **401 Unauthorized** → Backend error message (e.g., "Invalid token")
- **400 Bad Request** → Validation error from server
- **500+ Server Error** → Backend error message

### User Feedback
- ✅ Success: Green SnackBar with message
- ❌ Error: Red SnackBar with backend error text
- ⏳ Loading: Circular progress indicator
- 🔄 Retry: Button to re-attempt failed requests

## ✨ Code Quality

```bash
# Analyze code
flutter analyze

# Format code
dart format lib/

# Run tests
flutter test
```

## 📦 Dependencies

```yaml
dependencies:
  flutter: 3.19.0
  flutter_bloc: ^8.1.0
  dio: ^5.3.0
  retrofit: ^4.0.0
  freezed_annotation: ^2.4.0
  json_annotation: ^4.8.0
  get_it: ^7.6.0

dev_dependencies:
  build_runner: ^2.4.0
  freezed: ^2.4.0
  retrofit_generator: ^7.0.0
  json_serializable: ^6.7.0
```

## 🎓 Learning Resources

- **Bloc Pattern**: [BlocLibrary.dev](https://bloclibrary.dev)
- **Retrofit**: [Retrofit for Dart](https://pub.dev/packages/retrofit)
- **Freezed**: [Freezed Package](https://pub.dev/packages/freezed)
- **GoRest API**: [API Documentation](https://gorest.co.in/docs)

## 🐛 Troubleshooting

### "Invalid token" errors
- Ensure `kGoRestApiToken` is set to a valid GoRest token
- Check token hasn't expired on GoRest website

### Build failures after dependency changes
```bash
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
flutter clean
flutter pub get
```

### State not updating in UI
- Check `MultiBlocListener` is wrapping the body
- Ensure Cubits are provided in `main.dart` via `BlocProvider`
- Verify Freezed code generation ran successfully

---

**Status**: ✅ Production-Ready | **Last Updated**: May 2026
