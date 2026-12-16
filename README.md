# BudsPop — Native HyperOS-Style Pop-Up & ANC Controller for Anker Soundcore R50i NC

A lightweight native Android app (Kotlin) built for Redmi / Xiaomi phones running HyperOS or MIUI to give your **Anker Soundcore R50i NC** earbuds native-like ecosystem integration:

1. **Instant HyperOS-Style Pop-Up Card:** Automatically slides up at the bottom of your screen the moment your R50i NC connects over Bluetooth.
2. **Live Battery Readout:** Reads Left, Right, and Case battery levels via Soundcore's RFCOMM channel (with automatic fallback to Android's Bluetooth battery level if the official Soundcore app holds the socket).
3. **1-Tap Noise Control:** Switch between **ANC**, **Transparency**, and **Normal** right from the pop-up card.
4. **HyperOS Control Center Quick Settings Tile:** Adds an **R50i ANC** tile to your pull-down Control Center so you can cycle ANC modes anytime without opening an app.

---

## Option 1: Build the APK in the Cloud via GitHub Actions (No Android Studio Needed)
1. Create a new repository on GitHub (public or private) and upload the contents of this folder.
2. Open the **Actions** tab on GitHub -> select **Build Debug APK** -> click **Run workflow**.
3. Wait ~90 seconds for the build to finish, then download **BudsPop-debug-apk** under **Artifacts** at the bottom of the run summary.
4. Transfer `app-debug.apk` to your Redmi phone and install it.

## Option 2: Build Locally on Windows 11
1. Run `build_apk.bat` in Command Prompt (installs JDK 17, Gradle, and Android SDK command-line tools via `winget` if missing, then compiles `app-debug.apk`).
2. Or open this folder directly in **Android Studio** and click **Build > Build Bundle(s) / APK(s) > Build APK(s)**.
3. Output path: `app\build\outputs\apk\debug\app-debug.apk`.
