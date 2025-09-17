
#!/usr/bin/env bash
set -euo pipefail
# Usage: ./scripts/bump_version.sh 0.1.0 2
VER=${1:?Version required e.g. 0.1.0}
BUILD=${2:?Build number required e.g. 2}
sed -i.bak "s/^version:.*/version: ${VER}+${BUILD}/" pubspec.yaml
git add pubspec.yaml
git commit -m "chore: bump version to v${VER}+${BUILD}"
git tag "v${VER}"
echo "Bumped to v${VER}+${BUILD}"
