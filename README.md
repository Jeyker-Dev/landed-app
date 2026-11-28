# Landed

> Stop searching. Start landing.

Android app (Flutter) for finding remote jobs and tracking applications from forwarded email. The backend lives in [landed-api](https://github.com/Jeyker-Dev/landed-api).

Product docs (vision, architecture, roadmap and design system) are in [docs/](docs/README.md). Tasks and ADRs live in FunWork (project Landed).

## Development

```bash
flutter pub get
flutter run
```

Quality checks (the same ones CI runs):

```bash
dart format --output=none --set-exit-if-changed lib test
flutter analyze
flutter test
```
