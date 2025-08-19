# TCG Card Grader App Demo

## 🎯 App Overview

The TCG Card Grader app is a Flutter application designed for AI-powered trading card grading, specifically for Pokemon and other TCG cards. The app features a modern, clean design with three main pages accessible via a bottom navigation bar.

## 📱 App Structure

### Bottom Navigation Bar
The app has three main tabs:
- **🏠 Home** - Card collection and search
- **📷 Scan** - Camera scanning functionality  
- **⚙️ Settings** - App preferences and user settings

## 🚀 How to Run the App

### Prerequisites
- Flutter SDK (3.9.0 or higher)
- Dart SDK
- A device or emulator

### Running the App

1. **Navigate to the project directory:**
   ```bash
   cd tcg_grader_app
   ```

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

3. **Run the app:**
   ```bash
   # For web (Chrome)
   flutter run -d chrome
   
   # For macOS
   flutter run -d macos
   
   # For iOS Simulator
   flutter run -d ios
   
   # For Android Emulator
   flutter run -d android
   ```

## 🎮 Demo Walkthrough

### Home Page Features
1. **Search Bar**: Type to search cards by name, set, grade, or owner
2. **Statistics Cards**: View total cards, PSA 10 count, and total value
3. **Card List**: Browse all graded cards with beautiful card layouts
4. **Card Actions**: Tap the three-dot menu on any card for options

### Scan Page Features
1. **Camera View**: Real-time camera preview (requires camera permission)
2. **Card Frame**: White border overlay to help position cards
3. **Scan Button**: Large blue button to capture and analyze cards
4. **Gallery Option**: Tap the gallery icon in the app bar to select from photos
5. **Results Modal**: View AI analysis results with confidence scores

### Settings Page Features
1. **Profile Section**: User profile with edit option
2. **App Settings**: Toggle notifications, dark mode, and auto-save
3. **Preferences**: Language and currency selection
4. **Support & About**: Help, contact support, and app information
5. **Danger Zone**: Clear all data option

## 🎨 UI/UX Highlights

### Modern Design
- Material Design 3 components
- Rounded corners and subtle shadows
- Consistent color scheme (blue primary)
- Responsive layout

### Interactive Elements
- Smooth animations and transitions
- Haptic feedback (on supported devices)
- Loading states and progress indicators
- Error handling with user-friendly dialogs

### Card Display
- Beautiful card thumbnails
- Color-coded grade badges (PSA 10 = Green, PSA 9 = Blue, etc.)
- Estimated values with currency symbols
- Owner information and grading dates

## 🔧 Technical Features

### Camera Integration
- Real-time camera preview
- Permission handling
- Image capture and processing
- Gallery fallback option

### Data Management
- SharedPreferences for settings persistence
- Mock data for demonstration
- Search and filtering functionality
- Card model with JSON serialization

### State Management
- Local state management with setState
- Loading states and error handling
- Form validation and user feedback

## 📊 Sample Data

The app includes sample cards for demonstration:
- **Charizard** (Base Set, PSA 10, $1,500)
- **Pikachu** (Base Set, PSA 9, $800)
- **Blastoise** (Base Set, PSA 8, $600)
- **Venusaur** (Base Set, PSA 10, $1,200)

## 🎯 Demo Scenarios

### Scenario 1: Browse Cards
1. Open the app (starts on Home page)
2. Scroll through the card list
3. Try the search functionality
4. Tap on a card to see details

### Scenario 2: Scan a Card
1. Navigate to the Scan page
2. Grant camera permission if prompted
3. Position a card within the frame
4. Tap "Scan Card" button
5. View the analysis results

### Scenario 3: Adjust Settings
1. Navigate to the Settings page
2. Toggle different settings
3. Change language or currency
4. View profile information

## 🔮 Future Enhancements

The app is designed to be easily extensible with:
- Real AI integration for card recognition
- Cloud storage and synchronization
- Social features and card sharing
- Advanced filtering and sorting
- Price tracking and market data
- Multiple grading company support

## 🐛 Known Limitations

- Camera functionality requires physical device (not available in web)
- AI analysis is currently simulated
- Data is not persisted between app sessions
- Some features show "coming soon" placeholders

## 📝 Notes

- The app is fully functional for demonstration purposes
- All UI components are responsive and accessible
- Code follows Flutter best practices
- Comprehensive error handling is implemented
- The app is ready for production deployment with real backend integration
