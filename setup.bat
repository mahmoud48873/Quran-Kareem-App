@echo off
echo ===== Quran App setup =====
call flutter create --project-name quran_app --platforms=android,ios,web .
call flutter pub get
call flutter run
