# CelestView

CelestView is a Flutter-based mobile application that allows users to explore space content using NASA’s public APIs. The application provides access to NASA’s Astronomy Picture of the Day (APOD) and NASA Image & Video Library, allowing users to discover, save, and revisit space-related content.

The application was developed with a focus on clean UI design, usability principles, and a structured MVC architecture.

---

## Features

### NASA Astronomy Picture of the Day (APOD)

* View NASA’s daily astronomy image
* Browse APOD content by selecting different dates
* View image title, date, and description
* Save favourite discoveries for later viewing

### Explore NASA Media

* Browse NASA images and videos
* Switch between image and video content
* Open NASA media links externally
* Save interesting discoveries

### User Authentication

* User registration and login using Firebase Authentication
* Logout functionality
* Delete account option
* Display personalised user information

### User Profile

* View username and email
* Edit username
* Personalised welcome message
* User avatar generated using initials

### Saved Content

* Save APOD and Explore content
* Access saved items offline
* View saved items in detail
* Remove saved content

### App Customisation

* Light and dark mode support
* NASA-inspired Deep Space colour theme
* Material Design based UI

### Additional Screens

* Help Center
* Privacy & Policies
* About Us section

---

## Technologies Used

* Flutter
* Dart
* Firebase Authentication
* NASA Open APIs
* MVC Architecture
* Material Design

### Packages Used

* `http` - API requests
* `cached_network_image` - Image caching
* `firebase_auth` - Authentication
* `flutter_dotenv` - Environment variable management
* `path_provider` - Local storage
* `table_calendar` - Calendar functionality
* `url_launcher` - Opening external links

---

## Project Structure

The project follows an MVC architecture:

```text
lib/
│
├── models/
│   └── Data models for API responses
│
├── controllers/
│   └── API calls and application logic
│
├── views/
│   └── Application screens and UI
│
└── main.dart
```

---

## APIs Used

### NASA Astronomy Picture of the Day (APOD)

Provides daily astronomy images along with related information such as title, date, and description.

### NASA Image and Video Library

Provides access to NASA’s collection of images and videos for exploration.

---

## Setup Instructions

### 1. Clone the repository

```bash
git clone https://github.com/yourusername/celestviewapp.git
```

### 2. Install dependencies

```bash
flutter pub get
```

### 3. Configure environment variables

Create a `.env` file in the project root:

```text
NASA_API_KEY=your_api_key_here
```

### 4. Firebase Setup

Add your Firebase configuration file:

```text
android/app/google-services.json
```

### 5. Run the application

```bash
flutter run
```

---

## Testing

The application includes:

* Unit tests for API models and JSON parsing
* Widget tests for key application screens

Run tests using:

```bash
flutter test
```

---

## Future Improvements

Potential future improvements include:

* Restore NASA EPIC API integration when available
* Add Explore search functionality
* Improve dark mode persistence
* Add image download functionality
* Add push notifications for APOD updates
* Expand user profile features

---

## Developer

Developed as a Flutter mobile application project.
