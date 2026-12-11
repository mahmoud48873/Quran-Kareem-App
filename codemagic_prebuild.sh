#!/usr/bin/env bash
set -euo pipefail
if [ ! -f pubspec.yaml ]; then echo "Run from the folder containing pubspec.yaml"; exit 1; fi
rm -rf android
flutter create --project-name quran_app --platforms=android .
python3 - <<'PYCODE'
from pathlib import Path
p = Path('android/app/src/main/AndroidManifest.xml')
s = p.read_text(encoding='utf-8')
permission = '<uses-permission android:name="android.permission.INTERNET" />'
if permission not in s:
    s = s.replace('<application', permission + '\n    <application', 1)
p.write_text(s, encoding='utf-8')
PYCODE
flutter pub get
