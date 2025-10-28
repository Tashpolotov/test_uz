# AI Image Generator - Flutter Test Project

A Flutter application that simulates AI image generation with a modern, clean UI and state management using `flutter_bloc`.

## Features

- 🎨 **Modern UI/UX** - Clean, professional design with smooth animations
- 🔄 **State Management** - Powered by flutter_bloc
- ⚡ **Mock API** - Simulates image generation with realistic delays and error handling
- 🎭 **Error Handling** - Graceful error states with retry functionality
- 📱 **Responsive Design** - Works beautifully on different screen sizes

## Screens

### 1. Prompt Screen
- Input field for describing what you want to see
- "Generate" button (disabled when input is empty)
- Saves and restores the last prompt when returning from Result screen

### 2. Result Screen
- **Loading State**: Shows an animated loader for 2-3 seconds during generation
- **Success State**: Displays the generated image with smooth fade-in animation
- **Error State**: Shows error message with retry option (~50% chance of error in mock API)
- **Try Another** button: Regenerates with the same prompt
- **New Prompt** button: Returns to Prompt screen with saved text

## Requirements

- Flutter 3.0 or higher
- Dart SDK with null-safety support
- iOS Simulator/Device or Android Emulator/Device

## Installation & Running

1. **Clone the repository**
   ```bash
   git clone <your-repo-url>
   cd test_uz
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   
   For iOS:
   ```bash
   flutter run -d ios
   ```
   
   For Android:
   ```bash
   flutter run -d android
   ```
   
   Or simply:
   ```bash
   flutter run
   ```
   (This will prompt you to select an available device)

## Project Structure

```
lib/
├── main.dart                         # App entry point with BLoC provider setup
├── bloc/
│   ├── generation_bloc.dart          # Main BLoC managing generation state
│   ├── generation_event.dart         # Events (Generate, Retry, Reset)
│   └── generation_state.dart         # States (Initial, Loading, Success, Error)
├── router/
│   └── app_router.dart               # go_router configuration and routes
├── screens/
│   ├── prompt_screen.dart            # First screen with input field
│   └── result_screen.dart            # Second screen with results
├── widgets/                          # Reusable UI components
│   ├── prompt_input_field.dart       # Custom text field for prompt input
│   ├── generate_button.dart          # Generate button with enabled/disabled states
│   ├── loading_state_widget.dart     # Loading animation during generation
│   ├── success_state_widget.dart     # Success view with image and buttons
│   └── error_state_widget.dart       # Error view with retry option
└── services/
    └── mock_api_service.dart         # Mock API simulating image generation

assets/
└── images/                           # Add your placeholder images here
    ├── image1.jpg                    # (Example filenames)
    ├── image2.jpg
    ├── image3.jpg
    ├── image4.jpg
    └── image5.jpg
```

## Technologies Used

- **Flutter 3.9.2** - UI framework
- **flutter_bloc 8.1.6** - State management
- **equatable 2.0.5** - Value equality for BLoC states/events
- **go_router 14.8.1** - Declarative routing (Navigator 2.0)

## Mock API Behavior

The `MockApiService.generate()` method:
- Simulates a delay of 2-3 seconds
- Has ~50% chance of throwing an error
- Returns one of 5 placeholder images from `assets/images/` folder
- Supported formats: jpg, png, jpeg, webp

### Adding Images

Add your images to the `assets/images/` folder with these filenames:
- `image1.jpg`
- `image2.jpg`
- `image3.jpg`
- `image4.jpg`
- `image5.jpg`

You can use any image format (jpg, png, etc.), just update the filenames in `lib/services/mock_api_service.dart` accordingly.

## UI/UX Highlights

- ✨ Smooth animations for state transitions
- 🎨 Placeholder images from assets folder
- 📐 Consistent spacing and typography
- 🌈 Material Design 3 with custom color scheme
- 💫 Loading states with animated indicators
- ⚠️ User-friendly error messages
- ⚡ Instant image display from local assets!

## Demo Scenario

1. Open app → See Prompt screen
2. Enter a description (e.g., "A sunset over mountains")
3. Press "Generate" → Navigate to Result screen
4. See loading animation for 2-3 seconds
5. Result appears:
   - **Success**: Image shows with fade-in animation
   - **Error**: Error message appears (retry or go back)
6. Press "Try Another" → Regenerate with same prompt
7. Press "New Prompt" → Return to Prompt screen (text is saved)

## Notes

- All UI text is in English as per requirements
- The app uses placeholder images from picsum.photos
- No actual AI generation - this is a UI/UX demonstration
- Designed for B2C user experience

## License

This is a test project created for demonstration purposes.
