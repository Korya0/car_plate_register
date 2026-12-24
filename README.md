<div align="center">

<!-- Typing Logo -->
<img src="https://readme-typing-svg.herokuapp.com/?font=Inter&weight=800&size=50&center=true&vCenter=true&width=600&height=100&duration=4000&color=D91B21&lines=Car+Register+App"/>

<p>
  <img src="https://img.shields.io/badge/Flutter-3.47-091E30?style=flat-square&logo=flutter&logoColor=white" alt="Flutter" />
  <img src="https://img.shields.io/badge/Dart-3.13-091E30?style=flat-square&logo=dart&logoColor=white" alt="Dart" />
  <img src="https://img.shields.io/badge/Platform-Android-D91B21?style=flat-square&logo=android&logoColor=white" alt="Android" />
  <img src="https://img.shields.io/badge/Version-1.0.0-D91B21?style=flat-square" alt="Version" />
</p>

<!-- Links Section -->
<p>
  <a href="https://korya0.github.io/app-previews/car-register/">
    <img src="https://img.shields.io/badge/Live_Preview-D91B21?style=for-the-badge" alt="Live Preview"/>
  </a>
  <a href="https://mostaql.com/u/Korya/reviews/9091624">
    <img src="https://img.shields.io/badge/Client_Review-091E30?style=for-the-badge" alt="Client Review"/>
  </a>
  <a href="https://www.linkedin.com/in/mahmoudk25/">
    <img src="https://img.shields.io/badge/LinkedIn-091E30?style=for-the-badge&logo=linkedin&logoColor=white" alt="LinkedIn"/>
  </a>
</p>

</div>

<img src="https://img.shields.io/badge/-%20-C8CBCD?style=flat-square" width="100%" height="2" alt="" />

<div align="center">
  <img src="https://img.shields.io/badge/App_Preview-091E30?style=for-the-badge" alt="App Preview" />
</div>

<div align="center">

<img src="assets/native/app_icon.png" width="220" alt="App Icon" />

<br/>
<br/>

| Access Control | Home | Search | Delete |
|:---:|:---:|:---:|:---:|
| <img src="screenshots/access_control.jpeg" width="180"/> | <img src="screenshots/home.jpeg" width="180"/> | <img src="screenshots/search.jpeg" width="180"/> | <img src="screenshots/delete.jpeg" width="180"/> |

<br/>

<a href="https://korya0.github.io/app-previews/car-register/"><b>▶ Open Live Preview</b></a>

</div>

<img src="https://img.shields.io/badge/-%20-C8CBCD?style=flat-square" width="100%" height="2" alt="" />

<div align="center">
  <img src="https://img.shields.io/badge/Key_Features-091E30?style=for-the-badge" alt="Key Features" />
</div>

<details>
<summary><b>📋 Brochure Numbers</b></summary>
<br>

- **Add & Save**: Record car brochure numbers from 1 to 4 digits.
- **Leading Zeros**: Numbers are stored as `String`, so `007` stays `007`.
- **Validation**: Digits only, no all-zeros value, and duplicate numbers are rejected.
- **Search & Count**: Search by number and see the total registered count.
- **Delete**: Delete a single number after a confirmation dialog.
- **Multi-Select & Bulk Delete**: Long-press to select multiple numbers, select/clear all, then delete the selected items after confirmation.
- **Optimistic UI**: Add/delete updates the list immediately with loading skeleton feedback while the request completes.

</details>

<details>
<summary><b>☁️ Cloud Data (Firestore)</b></summary>
<br>

- **Firestore Only**: All data lives in `Cloud Firestore` under `access_codes/{code}/plates`; every read and write needs a connection.
- **Access Code Check**: The shared access code is validated by reading its `access_codes/{code}` document and checking its active flag.
- **Session Access**: The validated access code is kept for the current session; if the code becomes invalid/disabled, the app returns to the access screen.
- **Session Cache Only**: Brochures are cached in memory per session — there is no local database or offline sync yet.
- **Secure Code Storage**: `flutter_secure_storage` is used for the access code only; brochure data is not stored locally.

</details>

<details>
<summary><b>🔒 App Lock / Device Auth</b></summary>
<br>

- **Built on `local_auth`**: The app delegates authentication to the package — it does not implement its own PIN or biometric system.
- **Device Credentials**: Authentication uses the device's existing screen lock (PIN/pattern) and fingerprint when enrolled.
- **Delete Protection**: `runWithLocalAuth` prompts device authentication before delete actions.
- **Result Mapping**: `local_auth` errors are mapped into a typed `LocalAuthResult` (success, cancelled, unavailable, not enrolled, locked out, busy, error).
- **Availability Check**: `isDeviceSupported()` is verified before prompting.

</details>

<details>
<summary><b>🎨 UI / UX</b></summary>
<br>

- **Arabic UI**: The app interface is Arabic with RTL layout.
- **Light Theme**: Material 3 light theme with the Cairo font.
- **Real States**: Skeleton loading, empty states, no-matches state, and error dialogs.
- **Responsive Input**: Keyboard/focus handling and clear confirmation dialogs for destructive actions.

</details>

<img src="https://img.shields.io/badge/-%20-C8CBCD?style=flat-square" width="100%" height="2" alt="" />

<div align="center">
  <img src="https://img.shields.io/badge/Tech_Stack-091E30?style=for-the-badge" alt="Tech Stack" />
</div>

- **Framework**: `Flutter`
- **Language**: `Dart`
- **State Management**: `Riverpod`
- **Routing**: `go_router`
- **Cloud Database**: `Cloud Firestore`
- **Local Storage**: `flutter_secure_storage` (access code only)
- **Device Auth**: `local_auth` (delegates to the device's screen lock and biometrics)
- **UI**: `flutter_animate`, `skeletonizer`
- **Architecture**: `Feature-First Clean Architecture`
- **Testing**: `flutter_test`, `mocktail` (unit & widget tests)

<img src="https://img.shields.io/badge/-%20-C8CBCD?style=flat-square" width="100%" height="2" alt="" />

<div align="center">
  <a href="https://korya0.github.io/app-previews/car-register/">Live Preview</a> •
  <a href="https://mostaql.com/u/Korya/reviews/9091624">Client Review</a> •
  <a href="https://www.linkedin.com/in/mahmoudk25/">LinkedIn</a>
  <br/>
  <br/>
  Made with ❤️ by Korya
  <br/>
  <b>© 2026 Car Register App</b>
</div>
