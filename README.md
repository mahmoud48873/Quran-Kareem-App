# وِرد – Quran Kareem Flutter App

## Flutter
- Flutter + BLoC + Dio + AlQuran Cloud API.
- Dark mode preference and last opened surah/page are stored locally using shared_preferences.
- Bottom navigation includes Quran, Adhkar, Qibla and Settings. Adhkar/Qibla are visual placeholders, as requested.

Run from this folder:
```bash
flutter create --project-name quran_app --platforms=android,ios,web .
flutter pub get
flutter run
```

## Web preview
Open `web/index.html` in Chrome. It uses AlQuran Cloud API directly and stores dark mode and last reading location in browser localStorage. Internet is required. Adhkar and Qibla are placeholders; notifications are intentionally inactive.
