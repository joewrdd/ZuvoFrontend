<div align="center">
  <img src="assets/app/zuvoAppLogo.png" alt="Zuvo Logo" width="120" height="120">
  
  # Zuvo
  
  ### The Next Generation Social Media Platform
  
  <p align="center">
    Connect, Share, and Express Yourself in a Whole New Way
  </p>

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)

![Version](https://img.shields.io/badge/version-1.0.0-blue)
![License](https://img.shields.io/badge/license-MIT-green)
![Platform](https://img.shields.io/badge/platform-iOS%20%7C%20Android-lightgrey)

</div>

---

## 🚀 About Zuvo

Zuvo is a cutting-edge social media application built with Flutter that revolutionizes how people connect and share experiences. With its sleek design and innovative features, Zuvo provides users with a seamless platform to express themselves, discover content, and build meaningful connections.

## ✨ Key Features

### 🔐 **Secure Authentication**

- Google Sign-In integration
- Email/Password authentication
- Secure user verification system
- Password recovery functionality

### 📱 **Social Interactions**

- Create and share posts with multiple images
- Real-time likes and comments system
- Advanced commenting with reply threads
- User following and discovery

### 💬 **Smart Messaging**

- Real-time chat system
- AI-powered bot integration
- Rich media messaging support
- Conversation management

### 👤 **Personalized Profiles**

- Customizable user avatars
- Profile management system
- Post history and statistics
- User preference settings

### 🔍 **Discovery & Search**

- Advanced search functionality
- Content discovery algorithms
- Trending posts and users
- Personalized recommendations

### 🎨 **Modern UI/UX**

- Clean, intuitive interface
- Dark/Light theme support
- Smooth animations and transitions
- Responsive design for all devices

### 📊 **Advanced Features**

- Pull-to-refresh functionality
- Infinite scroll pagination
- Image carousel support
- Giphy integration
- Real-time notifications

## 🛠️ Technical Stack

| Technology               | Purpose                           |
| ------------------------ | --------------------------------- |
| **Flutter**              | Cross-platform mobile development |
| **GetX**                 | State management and routing      |
| **Dio**                  | HTTP client for API calls         |
| **Cached Network Image** | Optimized image loading           |
| **Rive**                 | Interactive animations            |
| **Shimmer**              | Loading placeholders              |

## 📦 Dependencies

### Core Dependencies

```yaml
flutter: sdk
get: ^4.7.2 # State management
firebase_storage: ^12.4.6 # File storage
google_sign_in: ^6.2.2 # Google authentication
```

### UI & Animation

```yaml
lottie: ^3.3.1 # Lottie animations
rive_animated_icon: ^2.0.5 # Rive animations
shimmer: ^3.0.0 # Loading effects
liquid_pull_refresh: ^1.0.6 # Pull to refresh
carousel_slider: ^5.1.1 # Image carousel
```

### Utilities

```yaml
dio: ^5.8.0+1 # HTTP client
cached_network_image: ^3.4.1 # Image caching
flutter_secure_storage: ^9.2.4 # Secure storage
connectivity_plus: ^6.1.4 # Network connectivity
giphy_get: ^3.6.1 # Giphy integration
```

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (>=3.7.2)
- Dart SDK
- Android Studio / Xcode
- Firebase project setup

### Installation

1. **Clone the repository**

   ```bash
   git clone https://github.com/joewrdd/zuvo-frontend.git
   cd zuvo-frontend
   ```

2. **Install dependencies**

   ```bash
   flutter pub get
   ```

3. **Configure Firebase**

   - Create a Firebase project
   - Add your `google-services.json` (Android) and `GoogleService-Info.plist` (iOS)
   - Enable Authentication, Firestore, and Storage

4. **Run the app**
   ```bash
   flutter run
   ```

## 📁 Project Structure

```
lib/
├── bin/                    # Global bindings
├── common/                 # Reusable widgets & components
│   ├── buttons/           # Custom button widgets
│   ├── shapes/            # UI shape components
│   ├── shimmers/          # Loading animations
│   └── styles/            # Common styling widgets
├── data/                  # Data layer
│   ├── api/               # API client & exceptions
│   └── services/          # External services
├── routes/                # App routing configuration
├── ui/                    # User interface layer
│   ├── main/              # Main app screens
│   │   └── views/         # Feature-based views
│   └── navigation/        # Navigation components
└── utils/                 # Utilities & helpers
    ├── constants/         # App constants
    ├── exceptions/        # Custom exceptions
    ├── helpers/           # Helper functions
    └── theme/             # App theming
```

## 🎨 Design System

Zuvo follows a consistent design system with:

- **Typography**: SF Pro Display font family
- **Color Scheme**: Dynamic light/dark themes
- **Spacing**: Consistent spacing scale
- **Components**: Reusable UI components
- **Icons**: Multiple icon sets (Iconsax, Heroicons, Eva Icons)

## 🤝 Contributing

We welcome contributions to Zuvo! Please follow these steps:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 📞 Support

For support and questions:

- 📧 Email: support@zuvo.app
- 🐛 Issues: [GitHub Issues](https://github.com/yourusername/zuvo-frontend/issues)
- 📖 Documentation: [Wiki](https://github.com/yourusername/zuvo-frontend/wiki)

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- Firebase for backend services
- All open-source contributors whose packages make this project possible

---

<div align="center">
  <p>Made with ❤️ by the Zuvo Team</p>
  <p>© 2025 Zuvo. All rights reserved.</p>
</div>
