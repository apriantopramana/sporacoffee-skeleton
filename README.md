# Spora Coffee - Flutter Firebase Auth Skeleton

This project is a ready-to-use Flutter skeleton for mobile applications that require a complete authentication flow. It's designed to be a quick starter, allowing you to focus on your core app features instead of rebuilding authentication from scratch. All authentication logic is powered by **Firebase Authentication**.

### Features Included:
-   **Email & Password:**
    -   User Registration
    -   User Login
    -   Forgot Password (Password Reset)
    -   Email Verification
-   **Social Login:**
    -   Sign in with Google (SSO)
-   **State Management:**
    -   Built with GetX for efficient and simple state management.
-   **Modern UI:**
    -   Clean, animated UI for all authentication screens.

---

## Getting Started After Cloning

To get this skeleton project up and running with your own Firebase backend, follow these steps carefully.

### Step 0: Change the App Icon

1.  Prepare your app icon as a **PNG** file (e.g., `icon.png`). A resolution of 1024x1024 is recommended.
2.  Replace the placeholder icon located at `assets/icons/icon.png` with your new icon file. Make sure the new file has the same name (`icon.png`).
3.  Run the following command in your terminal to automatically generate all the necessary icon sizes for Android and iOS:
    ```bash
    flutter pub run flutter_launcher_icons
    ```

### Step 1: Create a New Firebase Project

1.  Go to the [Firebase Console](https://console.firebase.google.com/).
2.  Create a **new Firebase project**.
3.  In your new project, go to the **Authentication** section (under "Build").
4.  Click on the **"Sign-in method"** tab.
5.  Enable both **"Email/Password"** and **"Google"** as sign-in providers.

### Step 2: Configure Your Android App in Firebase

1.  In your Firebase project settings, click the **Android icon** to add a new Android app.
2.  **Package name:** Enter `com.sporacoffee.spora_coffee`. (You can change this later, but you'll need to update it in the Android build files).
3.  **App nickname:** Give your app a name (e.g., "My Awesome App").
4.  **Debug signing certificate SHA-1:** This is crucial for Google Sign-In.
    -   Open a terminal in the project's `android` directory.
    -   Run the command `./gradlew signingReport`.
    -   Copy the **SHA-1** key from the `debug` variant.
    -   Paste this SHA-1 key into the Firebase form.
5.  Click **"Register app"** and **download the `google-services.json` file**.
6.  Place the downloaded `google-services.json` file into the `android/app/` directory of your Flutter project.

### Step 3: Configure the Google Cloud OAuth Consent Screen

This is required for Google Sign-In to work.

1.  Go to the [Google Cloud Platform Console](https://console.cloud.google.com/).
2.  Make sure your new Firebase project is selected at the top.
3.  Search for and navigate to **"OAuth consent screen"**.
4.  Configure the screen:
    -   **User Type:** Select **External**.
    -   Fill in the required app name, user support email, and developer contact information.
    -   Click through the "Scopes" and "Optional Info" steps.
5.  Add your test users:
    -   While the publishing status is **"Testing"**, go to the **"Test users"** section.
    -   Click **"+ ADD USERS"** and add the Google account(s) you will use to test Google Sign-In on your device.

### Step 4: Create OAuth 2.0 Client IDs

1.  In the Google Cloud Console, navigate to **"Credentials"**.
2.  Ensure two clients are present under **"OAuth 2.0 Client IDs"**:
    -   An **Android client** (usually created automatically when you add the SHA-1 to Firebase).
    -   A **Web application client**. If it doesn't exist, create one (`+ CREATE CREDENTIALS` > `OAuth client ID` > `Web application`).
3.  Copy the **Client ID** from the **Web application** client. It will look like `[YOUR-ID].apps.googleusercontent.com`.

### Step 5: Update the Code

The final step is to update one line in the source code.

1.  Open the file `lib/app/data/services/auth_service.dart`.
2.  Find the line that initializes `GoogleSignIn`.
3.  Replace the existing `serverClientId` with the **Web Client ID** you copied from the Google Cloud Console.

```dart
// lib/app/data/services/auth_service.dart

final GoogleSignIn _googleSignIn = GoogleSignIn(
  serverClientId: '[PASTE-YOUR-WEB-CLIENT-ID-HERE]',
);
```

### Step 6: Run the App

You are all set! Run the following commands in your terminal:

```bash
# Get all the dependencies
flutter pub get

# Run the app
flutter run
```

Your app should now be fully connected to your new Firebase project.