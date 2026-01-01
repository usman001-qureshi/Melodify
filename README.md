🎵 Melodify
Melodify is a high-performance music streaming application built with Flutter. It provides users access to a library of over 50,000+ tracks, featuring a sleek UI, smooth animations, and robust state management.

🎨 Theme & Brand
The app features a modern, vibrant aesthetic using a custom linear gradient:

Primary Color: #28C1ED (Sky Blue)

Accent Color: #FF3636 (Vivid Red)

🚀 Features
Massive Library: Access to 50k+ music tracks.

Seamless Playback: High-quality audio streaming.

Advanced Search: Find your favorite artists and songs instantly.

Custom UI Components: Shimmer effects and custom animations for a premium feel.

State Handling: Real-time loading states managed via abstract view models.

🏗 Project Structure
The project follows a clean, modular architecture to ensure maintainability:

lib/
├── controllers/
│   ├── services/    # API communication logic
│   ├── providers/   # Riverpod providers
│   └── helper/      # Abstract ViewModel for loading states
├── model/           # Data models and JSON serialization
└── view/
├── ui/
│   ├── auth/    # Splash Screen
│   └── home/    # Music List, Play Screen, Search Screen
├── widgets/     # Reusable Shimmers, Animations, etc.
└── constants/   # App Images and App Colors

🛠 Tech Stack
Framework: Flutter

State Management: Hooks Riverpod (Functional approach with Flutter Hooks)

Architecture: MVC (Model-View-Controller)

Abstract Layer: ViewModels used for managing UI states (Loading, Success, Error).

📥 Installation
Clone the repository:
git clone https://github.com/usman001-qureshi/melodify.git

🧬 How it Works (Logic Flow)
Services: Functions fetch raw data from external APIs.

Providers: Riverpod providers call these services and expose the data to the UI.

View Model (Helper): An abstract class ensures that every screen handles "Loading" and "Data" states consistently.

UI: Hooks are used to consume providers efficiently without the boilerplate of StatefulWidgets.