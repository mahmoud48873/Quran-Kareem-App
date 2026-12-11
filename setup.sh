#!/usr/bin/env bash
set -e
echo "===== Quran App setup ====="
flutter create --project-name quran_app --platforms=android,ios,web .
flutter pub get
flutter run
