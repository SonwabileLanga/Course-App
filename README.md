# Udemy Free Courses App

A Flutter application that helps users discover Udemy paid courses available for free using valid coupon codes. The app integrates with the Udemy Paid Courses for Free API to provide an up-to-date database of free educational resources.

## Features

- **Course Discovery**: Browse through a curated list of Udemy paid courses available for free
- **Search Functionality**: Search for specific courses by keywords (e.g., "Python", "React", "Machine Learning")
- **Detailed Course Information**: View comprehensive details including:
  - Course title and description
  - Instructor information
  - Course rating and student count
  - Category and language
  - Coupon code and expiration date
  - Direct enrollment link
- **Modern UI**: Clean, intuitive interface with Material Design
- **Pagination**: Efficient data loading with pagination support
- **Error Handling**: Robust error handling with retry functionality
- **Loading States**: Smooth loading animations and skeleton screens

## API Integration

This app uses the Udemy Paid Courses for Free API from RapidAPI:
- **Base URL**: `https://udemy-paid-courses-for-free.p.rapidapi.com`
- **API Key**: Included in the app (for demo purposes)
- **Endpoints**:
  - `GET /courses` - List available courses with pagination
  - `GET /courses/search` - Search courses by keyword

## Getting Started

### Prerequisites

- Flutter SDK (3.0.0 or higher)
- Dart SDK
- Android Studio / VS Code with Flutter extensions
- Android device/emulator or iOS device/simulator

### Installation

1. Clone or download this repository
2. Navigate to the project directory:
   ```bash
   cd flutter
   ```

3. Install dependencies:
   ```bash
   flutter pub get
   ```

4. Run the app:
   ```bash
   flutter run
   ```

### Building for Production

#### Android
```bash
flutter build apk --release
```

#### iOS
```bash
flutter build ios --release
```

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── models/
│   └── course.dart          # Course data models
├── providers/
│   └── course_provider.dart # State management
├── services/
│   └── api_service.dart     # API integration
├── screens/
│   ├── home_screen.dart     # Main navigation
│   ├── course_list_screen.dart # Course listing
│   ├── search_screen.dart   # Search functionality
│   └── course_detail_screen.dart # Course details
└── widgets/
    ├── course_card.dart     # Course card component
    ├── loading_widget.dart  # Loading animations
    └── error_widget.dart    # Error handling UI
```

## Dependencies

- `http`: For API calls
- `provider`: State management
- `cached_network_image`: Image caching
- `url_launcher`: Opening external links
- `shimmer`: Loading animations
- `flutter_staggered_grid_view`: Grid layouts

## Usage

1. **Browse Courses**: The app opens to the course listing screen where you can browse available free courses
2. **Search**: Use the search tab to find specific courses by keywords
3. **View Details**: Tap on any course card to see detailed information
4. **Enroll**: Use the provided coupon code to enroll in the course for free

## API Rate Limits

Please note that the API may have rate limits. The app includes proper error handling for rate limit scenarios.

## Contributing

Feel free to contribute to this project by:
- Reporting bugs
- Suggesting new features
- Submitting pull requests

## License

This project is for educational purposes. Please respect Udemy's terms of service when using the API.

## Disclaimer

This app is not affiliated with Udemy. It simply aggregates publicly available coupon codes for educational purposes. Always verify coupon validity before enrolling in courses.
