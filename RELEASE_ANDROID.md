# Android Release Checklist

## 1) Configure signing
1. Create your keystore (example):
   keytool -genkey -v -keystore upload-keystore.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload
2. Place the keystore in a safe location (for example `keystore/upload-keystore.jks`).
3. Copy `android/key.properties.example` to `android/key.properties` and fill all values.
4. Make sure `android/key.properties` is never committed.

## 2) Verify identifiers and name
- Application ID: `com.n8nguide.app`
- Android label: `n8n Guide`

## 3) Build release artifacts
- APK:
  flutter build apk --release
- App Bundle (recommended for Play Store):
  flutter build appbundle --release

## 4) Validate before publishing
- flutter analyze
- flutter test
- Install release locally and sanity-check main screens.

