
#!/usr/bin/env bash
set -euo pipefail
flutter pub get
flutter analyze
flutter test
# Smoke builds (may fail without full native configs)
flutter build apk --debug || true
flutter build ios --debug || true
