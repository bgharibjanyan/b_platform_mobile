# B Platform mobile

Native Flutter app for B Platform (Android first). The plan is in
[docs/mobile-app-plan.md](docs/mobile-app-plan.md) and is the source of truth.

## Run

`API_URL` and `SITE_URL` are required origins (the app fails fast without them).
On the Android emulator the local web dev server is reachable at `10.0.2.2`:

```
flutter run --dart-define=API_URL=http://10.0.2.2:3000 --dart-define=SITE_URL=http://10.0.2.2:3000
```

The web dev server must listen on `0.0.0.0` for the emulator to reach it.

## Checks

```
flutter analyze
flutter test
```

After changing freezed / json models or ARB files:

```
dart run build_runner build
flutter gen-l10n
```

Golden files live under `test/**/goldens/ci/`; refresh them with
`flutter test --update-goldens`.

## Layout

- `lib/app` router, shell, theme (tokens from the web's `src/styles/tokens.css`)
- `lib/core` api, config, storage, l10n (ARB for en, hy, ru), logging, security
- `lib/features/<name>/{data,domain,ui}` one folder per feature
- `lib/shared/widgets` loading / empty / error / offline views, paged list, images
