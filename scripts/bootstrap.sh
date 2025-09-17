
#!/usr/bin/env bash
set -euo pipefail

echo "==> Bootstrapping Habit Quitter scaffold"

if ! command -v flutter >/dev/null 2>&1; then
  echo "Flutter is not installed or not in PATH."
  exit 1
fi

# Initialize Flutter project if missing major files
if [ ! -f "lib/main.dart" ]; then
  echo "==> Creating Flutter skeleton in current directory"
  flutter create .
fi

echo "==> Fetching pub packages"
flutter pub get

echo "==> Adding core dependencies (idempotent)"
flutter pub add home_widget hive hive_flutter intl || true
flutter pub add --dev build_runner hive_generator || true

echo "==> Creating Hive directory structure (placeholders)"
mkdir -p lib/{core,domain,data,services,features,l10n,gen}
mkdir -p lib/core/{config,constants,error,routing,theme,utils,widgets}
mkdir -p lib/domain/{entities,services,usecases}
mkdir -p lib/data/{models,sources,repositories}
mkdir -p lib/data/sources/{local,remote}
mkdir -p lib/services/{notifications,widget_sync,quotes,storage,localization}
mkdir -p lib/features/{onboarding,dashboard,habits,settings}
mkdir -p test/{unit,widget,integration,golden/{baselines,scenarios}}

echo "==> Done. Open in VS Code and run."
