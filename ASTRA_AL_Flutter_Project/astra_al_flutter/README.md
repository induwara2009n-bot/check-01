# ASTRA A/L

A Flutter starter project for a premium dark learning and productivity app for Sri Lankan G.C.E. A/L students.

## Current starter features
- Premium dark dashboard
- Core Physical Science subject cards: Combined Mathematics, Chemistry and Physics
- Subject overview screen
- Working 25-minute foreground focus timer
- Basic wellness screen and breathing-break prompt
- GitHub Actions workflow to build and upload an installable debug APK

## Important scope notes
This is the initial foundation build, not the complete production platform. It does not yet include verified complete NIE syllabus content, AI tutoring, authentication, cloud sync, notifications, past-paper content, or production analytics. Those require subsequent development phases and, for some features, service credentials.

## Run locally
Install Flutter stable and Android Studio / Android SDK, then run:

```bash
flutter pub get
flutter analyze
flutter test
flutter run
```

If Android platform files are not present, generate them:

```bash
flutter create --platforms=android --org lk.astraal .
```

## Build APK locally
```bash
flutter build apk --debug
```

APK output:
`build/app/outputs/flutter-apk/app-debug.apk`

## Build APK with GitHub Actions
1. Create a GitHub repository.
2. Upload the extracted project contents to the repository root.
3. Push to the `main` branch, or open Actions and run **ASTRA A-L Android APK** manually.
4. Open the successful workflow run.
5. Download the `astra-al-debug-apk` artifact.
6. Extract the downloaded artifact ZIP to get `app-debug.apk`.

The debug APK is signed for testing and can be installed on an Android phone. A Play Store production release needs a separate release-signing configuration.

## Next development phases
1. Verified official syllabus data and topic progress.
2. Sinhala / English localization throughout the UI.
3. Study planner, persistent timer history and reminders.
4. AI tutor via a secure backend.
5. Supabase authentication, database and storage.
6. Past-paper library, quizzes and flashcards.
7. Offline-first synchronization and production hardening.
