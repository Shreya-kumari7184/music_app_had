# 🎵 Mood Music App

A beautiful Flutter mobile application that recommends and plays music based on your current mood using the iTunes Search API.

---

## ✨ Features

- 🎭 **4 Mood Categories** — Happy, Sad, Focus, Party
- 🎵 **30-Second Previews** — Powered by iTunes Search API
- 🎨 **Beautiful Dark UI** — Spotify-inspired design
- 🔍 **Custom Search** — Search any mood or genre
- ⚡ **Smart Caching** — Last fetched songs cached locally
- 🎧 **Mini Player** — Fixed bottom player with progress bar
- 🌈 **Mood Gradients** — Dynamic colors based on selected mood
- 💫 **Smooth Animations** — Fade, scale, and equalizer animations

---

## 🛠️ Tech Stack

- **Flutter** — UI Framework
- **Dart** — Programming Language
- **iTunes Search API** — Music Data & Previews (Free, No Auth)
- **audioplayers** — Audio Playback
- **cached_network_image** — Album Art Caching
- **Google Fonts (Poppins)** — Typography

---

## 📁 Project Structure

```
lib/
├── main.dart
├── models/
│   └── song_model.dart
├── services/
│   ├── api_service.dart
│   └── audio_service.dart
├── screens/
│   ├── mood_screen.dart
│   └── song_list_screen.dart
└── widgets/
    ├── mood_button.dart
    ├── song_tile.dart
    └── equalizer_icon.dart
```

---

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (latest stable)
- Android Studio or VS Code
- Android/iOS device or emulator

### Installation

1. **Clone the repository**
```bash
git clone https://github.com/yourusername/mood_music_app.git
cd mood_music_app
```

2. **Install dependencies**
```bash
flutter pub get
```

3. **Run the app**
```bash
flutter run
```

---

## 📦 Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  http: ^1.1.0
  audioplayers: ^5.2.1
  cached_network_image: ^3.3.0
  google_fonts: ^6.1.0
```

---

## 🔌 API Reference

This app uses the **iTunes Search API** — completely free, no authentication required.

```
GET https://itunes.apple.com/search?term={mood}&media=music&entity=song&limit=20
```

---

## 🎨 Mood Color Themes

- **Happy 😄** — Yellow → Orange
- **Sad 😢** — Blue → Indigo
- **Focus 😌** — Green → Teal
- **Party 🥳** — Pink → Purple

---

## 🧠 Architecture

- **State Management** — Simple setState()
- **Audio** — Singleton AudioService (one song at a time)
- **Caching** — Static Map cache in ApiService
- **Error Handling** — Graceful fallbacks for network failures


---

## 👨‍💻 Author

Built with ❤️ using Flutter and iTunes Search API
