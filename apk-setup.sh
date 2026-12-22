#!/data/data/com.termux/files/usr/bin/bash
set -e
cd ~/canteen/pune-pg-canteen-app
sed -i -E 's#"url": *"[^"]*"#"url": "https://pune-pg-canteen.onrender.com"#' capacitor.config.json
mkdir -p .github/workflows
cat > .github/workflows/apk.yml <<'YML'
name: Build APK
on:
  push:
    branches: [main]
  workflow_dispatch:
jobs:
  apk:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-node@v4
        with:
          node-version: 20
      - uses: actions/setup-java@v4
        with:
          distribution: temurin
          java-version: 17
      - run: npm ci
      - run: npx cap sync android
      - run: chmod +x gradlew && ./gradlew assembleDebug
        working-directory: android
      - uses: actions/upload-artifact@v4
        with:
          name: pune-pg-canteen-apk
          path: android/app/build/outputs/apk/debug/app-debug.apk
YML
git config user.name >/dev/null || git config user.name "skfashion142"
git config user.email >/dev/null || git config user.email "skfashion142@users.noreply.github.com"
git add capacitor.config.json .github
git diff --cached --quiet || git commit -m "Add live URL and APK build"
git push -u origin main
echo "HO GAYA"
