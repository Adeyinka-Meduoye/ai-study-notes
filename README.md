### README: AI Study Notes Generator Mobile App

Welcome to the **AI Study Notes Generator**, your ultimate study companion! This innovative mobile app leverages cutting-edge AI to transform your notes, PDFs, and text files into concise summaries and interactive flashcards, making learning smarter and faster. Built with Flutter and powered by Firebase, it’s designed for students, professionals, and lifelong learners on the go.

#### Overview
The AI Study Notes Generator empowers you to:
- **Upload Documents**: Seamlessly upload PDFs, images, or text files (e.g., `test.pdf`, `test.txt`).
- **Generate Summaries**: Get AI-crafted summaries of your content with a single tap.
- **Create Flashcards**: Automatically generate flashcards for effective memorization.
- **Track History**: Review your study materials and progress in the History section.
- **Personalize**: Switch themes and manage settings in your Profile.

#### Features
- **Cross-Platform**: Available on Android and iOS via Flutter.
- **Smart AI**: Integrates Gemini API for intelligent summarization and flashcard creation.
- **Cloud Storage**: Securely stores files with Firebase Storage.
- **Authentication**: Sign in or sign up with Firebase Auth for a personalized experience.
- **Analytics**: Tracks usage with Firebase Analytics for insights.

#### Getting Started
1. **Clone the Repository**:
   ```bash
   git clone https://github.com/compilecamp/group-5-project/.git
   cd ai-study-notes-generator
   ```
2. **Install Dependencies**:
   ```bash
   flutter pub get
   ```
3. **Set Up Firebase**:
   - Follow the [Firebase Setup](#firebase-setup) section to configure Firebase.
   - Add `google-services.json` (Android) and `GoogleService-Info.plist` (iOS) to the project.
4. **Run the App**:
   ```bash
   flutter run
   ```

#### Firebase Setup
1. Install FlutterFire CLI:
   ```bash
   dart pub global activate flutterfire_cli
   ```
2. Configure Firebase:
   ```bash
   flutterfire configure
   ```
   - Create a new Firebase project or select an existing one.
   - Add Android (`com.example.studynote`) and iOS (`com.example.studynote`) apps.
3. Update `main.dart` with `firebase_options.dart` as shown in the code.

#### Project Structure
- `lib/models/`: Data models (e.g., `Flashcard`, `Summary`, `HistoryEntry`).
- `lib/services/`: Backend services (e.g., `AuthService`, `FirebaseService`).
- `lib/viewmodels/`: MVVM view models (e.g., `StudyNotesViewModel`).
- `lib/screens/`: UI screens (e.g., `HomeScreen`, `FlashcardStudyScreen`).
- `lib/providers/`: Riverpod providers for state management.

#### Dependencies
- `flutter_riverpod: ^2.5.1`
- `firebase_core: ^3.6.0`
- `firebase_auth: ^5.3.1`
- `firebase_storage: ^12.3.2`
- `firebase_analytics: ^11.3.3`
- `syncfusion_flutter_pdf: ^26.2.7`
- Full list in `pubspec.yaml`.

#### Contributing
We welcome contributions! Fork the repo, create a feature branch, and submit a pull request. Follow our [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines.

#### License
This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

#### Support
- **Contact**: Reach out at [yinkopet@gmail.com](mailto:yinkopet@gmail.com).

---

Unleash your study potential with the AI Study Notes Generator—download, configure, and start learning smarter today! 🚀