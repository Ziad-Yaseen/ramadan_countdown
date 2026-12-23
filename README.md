<div align="center">

<img src="android/app/src/main/res/mipmap-xxxhdpi/ic_launcher.png" width="120" alt="Ramadan Countdown icon">

# Ramadan Countdown · عدّاد رمضان

**من رمضان إلى رمضان**

A Flutter app that walks with you through the Islamic seasons, from one Ramadan to the next.

![Flutter](https://img.shields.io/badge/Flutter-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?logo=dart&logoColor=white)
![Platform](https://img.shields.io/badge/Platform-Android-3DDC84?logo=android&logoColor=white)

[Download](../../releases) · [Features](#features) · [Build](#getting-started)

</div>

---

## Table of contents

- [Screenshots](#screenshots)
- [About](#about)
- [Features](#features)
- [The yearly journey](#the-yearly-journey)
- [Scenes](#scenes)
- [About the dates](#about-the-dates)
- [Design](#design)
- [Tech stack](#tech-stack)
- [Architecture](#architecture)
- [Project structure](#project-structure)
- [Getting started](#getting-started)
- [Download](#download)
- [Privacy](#privacy)
- [FAQ](#faq)
- [Known limitations](#known-limitations)
- [Roadmap](#roadmap)
- [Contributing](#contributing)

## Screenshots

<div align="center">
<img src="docs/screenshots/splash.png" width="250" alt="Splash screen">
<img src="docs/screenshots/countdown.png" width="250" alt="Countdown screen">
<img src="docs/screenshots/settings.png" width="250" alt="Settings screen">
</div>

## About

Ramadan Countdown is more than a timer. The screen changes with the Hijri calendar: its illustration, its message and what it is counting down to. The interface is in Arabic with a right-to-left layout and a calm night theme.

Most Ramadan counters stop being useful once the month begins. This one keeps going: during Ramadan it follows the day of the month, then it moves on to Eid al-Fitr, Arafah, Eid al-Adha and back to the next Ramadan. There is nothing to set up. Open it and it already knows where you are in the year.

## Features

- **Live countdown** in days, hours, minutes and seconds.
- **Season-aware screens** for Ramadan, both Eids and the Day of Arafah.
- **Ramadan progress** split into the three tens of the month.
- **Odd nights tracker** for the last ten nights.
- **Moon sighting night** screen on the 29th of Sha'ban, Ramadan and Dhu al-Qi'dah.
- **Hijri date adjustment** of up to ±2 days, saved on the device.
- **Hand-drawn scenes** painted in code with `CustomPainter`.

## The yearly journey

| Period | What you see | Counting down to |
|---|---|---|
| Before Ramadan | Night sky and mosques | Ramadan |
| Last day of Sha'ban (30th) | Lanterns | Ramadan |
| Ramadan, days 1–10 | Sunset, "رحمة" | Eid al-Fitr |
| Ramadan, days 11–20 | Full moon, "مغفرة" | Eid al-Fitr |
| Ramadan, days 21–28 | Last ten nights, "عتق من النار" | Eid al-Fitr |
| Last day of Ramadan (30th) | Eve of Eid | Eid al-Fitr |
| Eid al-Fitr (3 days) | Kahk and confetti | Eid al-Adha |
| Before Eid al-Adha | The Kaaba | Eid al-Adha |
| Day of Arafah | Mount Arafah | Eid al-Adha |
| Eid al-Adha (4 days) | Sheep and festive bunting | Next Ramadan |
| Moon sighting night | Crescent on the horizon | Announcement (no timer) |

## Scenes

Every illustration is drawn with Flutter's canvas, so the scenes stay sharp on any screen size. They share one small drawing kit (`scene_kit.dart`) with reusable shapes: crescents, eight-pointed stars, mosques, hills, lanterns, bunting and kahk.

| Scene | Highlights |
|---|---|
| `beforeRamadan` | Crescent over two mosques |
| `waqfatRamadan` | Three hanging lanterns |
| `firstTen` | Setting sun and birds |
| `middleTen` | Full moon with craters |
| `lastTen` | Beam of light over a mosque |
| `laylatAlRuya` | Thin crescent inside a dashed ring |
| `waqfatFitr` | Bunting, crescent and a lantern |
| `eidFitr` | A plate of kahk with confetti |
| `beforeAdha` | The Kaaba and minarets |
| `arafah` | Mount Arafah at sunrise |
| `eidAdha` | A sheep under festive bunting |

## About the dates

Dates are calculated with the **Umm al-Qura** calendar. The official start of a month in your country depends on its own authority (in Egypt, Dar al-Ifta). If the announcement differs, open **Settings** and move the date by a day.

The countdown targets midnight at the start of the Gregorian day, not sunset.

### Adjusting the date

1. Tap the gear icon on the main screen.
2. Under **تعديل التاريخ الهجري**, tap **+** or **−**.
3. The screen updates immediately and your choice is remembered.

**+** moves the Hijri date forward, so occasions arrive sooner. **−** moves it back.

## Design

A dark navy base with warm gold accents, laid out right to left.

| Role | Color |
|---|---|
| Background | `#0E1630` |
| Surface | `#182247` |
| Accent (gold) | `#F2C14E` |
| Primary text | `#F6F1E4` |
| Muted text | `#A9B4D0` |

| Font | Used for |
|---|---|
| Reem Kufi | Titles |
| Cairo | Body text and numbers |
| Amiri | Subtitles and the dedication |
| El Messiri | Dates |

## Tech stack

| Purpose | Package |
|---|---|
| State management | `flutter_bloc` (Cubit), `equatable` |
| Navigation | `go_router` |
| Hijri calendar | `hijri` |
| Local storage | `shared_preferences` |
| Localization data | `intl` |
| UI | `material_ui`, `google_fonts`, `lucide_icons_flutter`, `gap` |

## Architecture

The code is organized by feature, with Cubit for state.

```mermaid
flowchart LR
    Prefs[(SharedPreferences)] <--> Settings[SettingsCubit]
    Settings -->|day offset| Countdown[CountdownCubit]
    Timer[1-second timer] --> Countdown
    Countdown --> Calc[computeCountdown]
    Calc --> State[CountdownState]
    State --> UI[Countdown screen]
```

- `SettingsCubit` holds the date offset and saves it.
- `CountdownCubit` recalculates every second and whenever the offset changes.
- `computeCountdown` turns a date and an offset into one of the states below.
- `CountdownState` is a `sealed` class hierarchy, one class per season.

States: `LoadingCountdown`, `ErrorCountdown`, `BeforeRamadan`, `WaqfatRamadan`, `RamadanDay`, `LaylatAlRuya`, `WaqfatFitr`, `EidFitr`, `BeforeAdha`, `Arafah`, `EidAdha`.

## Project structure

```
lib/
├── main.dart
├── app.dart
├── core/
│   ├── components/    # Shared widgets
│   ├── constants/     # Colors, icons, keys
│   ├── router/        # Routes
│   ├── scenes/        # CustomPainter illustrations
│   ├── styles/        # Themes
│   └── utils/         # Preferences, Arabic dates, helpers
└── features/
    ├── splash/
    ├── countdown/     # Cubit, date logic, UI
    └── settings/      # Date adjustment, dedication
```

The date logic lives in one pure function, `computeCountdown`, and `CountdownCubit` accepts an injectable clock, which makes any day of the year easy to test.

## Getting started

You need a recent stable Flutter SDK and the Android toolchain.

```bash
git clone https://github.com/YOUR_USERNAME/YOUR_REPO.git
cd YOUR_REPO
flutter pub get
flutter run
```

### Release build

**1. Create a keystore**

```bash
keytool -genkey -v -keystore android/app/release.jks \
  -keyalg RSA -keysize 2048 -validity 10000 -alias release
```

**2. Create `android/key.properties`**

```properties
storePassword=YOUR_PASSWORD
keyPassword=YOUR_PASSWORD
keyAlias=release
storeFile=release.jks
```

**3. Check the signing config** in `android/app/build.gradle.kts` reads this file. Never commit the keystore or `key.properties`.

**4. Build**

```bash
flutter build apk --release --split-per-abi \
  --target-platform android-arm,android-arm64 \
  --obfuscate --split-debug-info=build/symbols
```

## Download

Get the APK from the [Releases](../../releases) page.

| File | Device |
|---|---|
| `app-arm64-v8a-release.apk` | Most phones |
| `app-armeabi-v7a-release.apk` | Older 32-bit phones |

### Installing

1. Download the APK that matches your phone. If unsure, try `arm64-v8a`.
2. Open the file on your phone.
3. If Android asks, allow installing apps from that source.
4. Tap **Install**.

## Privacy

The app has no accounts, ads or analytics. The only setting it saves is your date adjustment, which stays on your device. Fonts are loaded through `google_fonts`, which can download them from Google if they are not bundled with the app.

## FAQ

**Why is the date different from the one announced in my country?**
The app uses Umm al-Qura. Use the date adjustment in Settings.

**Why is there no timer on the sighting night?**
The next day is not certain until the announcement, so the app shows both possible dates.

**Can I use it on an emulator?**
The release APKs target ARM phones only. For development, `flutter run` works on an emulator.

## Known limitations

- The interface is Arabic only.
- Only the dark theme is used.
- Days turn over at midnight rather than at sunset.
- There are no notifications or home screen widgets.

## Roadmap

Ideas for future versions:

- [ ] Light theme
- [ ] Switch between Arabic and Western digits
- [ ] Notifications for special days
- [ ] Home screen widget
- [ ] Unit tests for the date logic

## Contributing

Issues and pull requests are welcome.

1. Fork the repository.
2. Create a branch: `git checkout -b feature/my-feature`
3. Run `dart format .` and `flutter analyze`.
4. Commit, push and open a pull request.

---

<div align="center">

## 🌙 صدقة جارية

**هذا التطبيق صدقة جارية على روح والدتي**

*This app is an ongoing charity (Sadaqah Jariyah) for the soul of my mother.*

**اللهم اغفر لها وارحمها، واجعل قبرها روضة من رياض الجنة**

لا تنسوها من صالح دعائكم

</div>