# Smart Farm

A Flutter app for checking soil moisture, temperature and humidity from a phone and switching irrigation on or off. An ESP32 beside the plants exchanges data with the app through Firebase.

<img width="138" alt="Smart Farm on Android" src="https://github.com/user-attachments/assets/5db57922-5c0a-431e-b737-62ce14873dfb" /> <img width="158" alt="Smart Farm on Android, second screen" src="https://github.com/user-attachments/assets/a287b1eb-a244-4954-9814-f937da4b9d24" /> <img width="187" alt="Smart Farm on iOS" src="https://github.com/user-attachments/assets/d6acd454-842b-415b-9c2e-ce98cdfee705" />

## Features

- Live humidity, temperature and soil moisture, each with a small trend chart
- Four switches that control outputs on the ESP32, such as a pump relay
- Email and password accounts with Firebase Authentication
- Eight languages: English, French, Arabic, Persian, Hindi, Yoruba, Hausa and Igbo

## How it works

```
sensors -> ESP32 -> Cloud Firestore <-> Flutter app
relay   <- ESP32 <-
```

The device and the app share one Firestore document in the `EspDatas` collection. The ESP32 writes its readings about every two seconds and applies the switch states it finds there. The app listens to the same document, so changes appear without refreshing.

| Part | Where |
|---|---|
| App | `lib/` |
| Firmware | `Project_2_new.ino` |
| Translations | `lib/l10n/` |

## Hardware

| Part | ESP32 pin |
|---|---|
| DHT11 (for a DHT22, change `DHTTYPE`) | 15 |
| Analogue soil moisture sensor | 34 |
| Outputs 1 to 4, active low | 13, 12, 14, 27 |

## Running it

**App** (tested with Flutter 3.50)

1. Create a Firebase project with Email/Password sign-in and Cloud Firestore.
2. Run `flutterfire configure --out=lib/dart_files/firebase_options.dart` to use your own project.
3. Run `flutter pub get`, then `flutter run`.

**Firmware**

1. Install the Firebase ESP Client, ArduinoJson and DHT sensor libraries in the Arduino IDE.
2. Copy `secrets.example.h` to `secrets.h` and fill in your details. Git ignores `secrets.h`.
3. Upload `Project_2_new.ino` to the ESP32.

## Tests

`flutter test` checks how device values are parsed and that each card shows its own reading. The firmware has no automated tests.

## Known limitations

- The sketch previously sent fixed test values. It now reads the sensors, but this version has not been tested on hardware yet.
- Soil moisture is a rough percentage until you calibrate it for your probe.
- All accounts see the same device.
- Sign-in errors are not shown to the user.
- Yoruba, Hausa and Igbo use the locale codes `bg`, `zh` and `az`, because Flutter's built-in widgets are not translated into those languages.
- Firestore security rules are not in this repository. Restrict access to signed-in users before using it.
