# TCG Card Grader App

A Flutter application for AI-powered trading card grading, specifically designed for Pokemon and other TCG cards.

## Features

### 🏠 Home Page
- **Card Collection**: View all graded cards from you and other users
- **Search Functionality**: Search cards by name, set, grade, or owner
- **Statistics Dashboard**: See total cards, PSA 10 count, and total collection value
- **Beautiful Card Display**: Modern card layout with grade badges and estimated values
- **Card Actions**: View details, edit, share, or delete cards

### 📷 Scan Page
- **Camera Integration**: Real-time camera view for card scanning
- **AI Analysis**: Simulated AI-powered card recognition and grading
- **Gallery Upload**: Option to select images from gallery
- **Scan Results**: Detailed analysis with confidence scores
- **Save to Collection**: Easy integration with your card collection

### ⚙️ Settings Page
- **User Profile**: Manage your profile information
- **App Preferences**: Toggle notifications, dark mode, and auto-save
- **Language & Currency**: Support for multiple languages and currencies
- **Support & About**: Access help, contact support, and app information
- **Data Management**: Clear all data with confirmation

## Screenshots

The app features a modern, clean design with:
- Bottom navigation bar with Home, Scan, and Settings tabs
- Material Design 3 components
- Responsive layout for different screen sizes
- Beautiful card animations and transitions

## Getting Started

### Prerequisites
- Flutter SDK (3.9.0 or higher)
- Dart SDK
- Android Studio / VS Code
- iOS Simulator (for iOS development)
- Android Emulator (for Android development)

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd tcg_grader_app
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

### Platform Setup

#### Android
- Ensure you have Android Studio installed
- Set up an Android emulator or connect a physical device
- The app requires camera permissions for the scan functionality

#### iOS
- Ensure you have Xcode installed (macOS only)
- Set up an iOS simulator or connect a physical device
- Camera permissions will be requested when using the scan feature

## Dependencies

The app uses the following key dependencies:

- **camera**: For camera functionality and image capture
- **permission_handler**: For managing camera permissions
- **image_picker**: For selecting images from gallery
- **shared_preferences**: For storing app settings and preferences
- **http**: For future API integrations

## Project Structure

```
lib/
├── main.dart              # App entry point and navigation
├── models/
│   └── card_model.dart    # Card data model
├── pages/
│   ├── home_page.dart     # Home page with card collection
│   ├── scan_page.dart     # Camera scanning functionality
│   └── settings_page.dart # App settings and preferences
└── widgets/
    └── card_item.dart     # Reusable card display widget
```

## Features in Detail

### Card Grading System
- Supports PSA grading scale (1-10)
- Color-coded grade badges for easy identification
- Estimated value calculations
- Confidence scores for AI predictions

### Search & Filter
- Real-time search across multiple card properties
- Filter by grade, set, owner, and more
- Empty state handling with helpful messages

### Camera Integration
- Real-time camera preview
- Card frame overlay for optimal positioning
- Permission handling with user-friendly dialogs
- Fallback to gallery selection

### Settings Management
- Persistent settings using SharedPreferences
- Profile management
- App customization options
- Support and help resources

## Future Enhancements

- [ ] Real AI integration for card recognition
- [ ] Cloud storage for card collections
- [ ] Social features and card sharing
- [ ] Advanced filtering and sorting options
- [ ] Card trading functionality
- [ ] Price tracking and market data
- [ ] Multiple grading company support
- [ ] Offline mode support

## Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Support

For support and questions:
- Create an issue in the repository
- Contact the development team
- Check the Help & FAQ section in the app

## Version History

- **v1.0.0**: Initial release with basic functionality
  - Home page with card collection
  - Scan page with camera integration
  - Settings page with preferences
  - Bottom navigation
  - Search functionality
  - Modern UI design
