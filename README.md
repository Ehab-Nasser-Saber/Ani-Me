# Ani-Me

A Flutter app for browsing top anime & manga (powered by the [Jikan API](https://docs.api.jikan.moe/)),
searching titles, and managing personal watch/read lists with Firebase auth & Firestore.

## Features
- Top anime & top manga with pagination
- Anime / manga search (debounced, rate-limit aware)
- Watch list & read list (Firebase)
- Light / dark theme (persisted), English & Arabic localization

## Getting started
```bash
flutter pub get
flutter run
```

> Note: the Android `applicationId` and iOS bundle id remain
> `com.animeniac.animeniac` so the existing Firebase project keeps working.
