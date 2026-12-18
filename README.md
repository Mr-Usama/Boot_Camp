# Flutter Boot Camp App

A feature-rich Flutter application featuring modern UI clones, interactive screens, and API integration.

## 🚀 Features & Screens Built So Far

### 1. Portfolio Home Hub (`portfolio_home.dart`)
- **Central Navigation**: A polished home screen dashboard allowing easy navigation across all screens in the application (Restaurant Menu, Facebook Signup, Instagram Login, and Snapchat Login).

### 2. Restaurant / Food Menu & Details (`menu_screen.dart` & `item_details.dart`)
- **Menu Screen**: Displays a scrollable list of food/menu items complete with icons, titles, prices, and subtitles.
- **Item Details Screen**: A detail view showing item icons, ratings, item descriptions, and an "Add to Cart" action with feedback notifications.

### 3. Facebook Signup Screen (`facebook_signup.dart`)
- **Signup UI**: Replicates Facebook's Meta Account registration flow.
- **Form Fields & Dropdowns**: First Name, Surname, Date of Birth (Day, Month, Year dropdowns), Gender selection, Email address, Password, and Confirm Password.
- **Sequential Form Validation**: Strict sequence-wise form validation where each field depends logically on the successful completion of preceding fields.
- **Interactive Feedback**: Validation messages and success dialog upon account creation.

### 4. Instagram Login Screen (`instagram_login.dart`)
- **Asset Integration**: Configured with custom local asset images for Instagram branding.

### 5. Snapchat Login UI Clone (`snapchat_login.dart`)
- **Login Screen UI**: Replicates Snapchat's clean login interface.
- **Form Fields**: Username/Email and Password inputs with custom styling, borders, and cursor colors.
- **Action Buttons**: 
  - Primary Log In button with custom rounded shape and color styling.
  - "Continue with Google" button with Google logo.
  - "Sign in with passkey" button.
- **Links & Options**: "Use phone number instead" and "Forgot your password?" navigation text links.

### 6. API Authentication Integration
- **DummyJSON Auth**: Integrated HTTP POST requests (`https://dummyjson.com/auth/login`) for authenticating users with username and password.

---

## 🛠️ Tech Stack & Packages
- **Framework**: Flutter / Dart
- **Networking**: `http` (`^1.7.0`)
- **State Management**: Stateful & Stateless Widgets
