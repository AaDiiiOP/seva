# Seva — AI-Powered Health Companion

A Flutter mobile application that brings AI-powered medical assistance to Indian users. Built with Firebase, Google Gemini, and Google Maps.

## Features

- **AI Triage** — Describe symptoms in your own words; Google Gemini analyses them and suggests possible conditions, home remedies, things to avoid, and the right specialist
- **Rx Reader** — Photograph any prescription or lab report; AI extracts medicines, dosages, doctor notes, and lab values, explained in simple language
- **Order Medicine** — Browse a curated pharmacy catalogue, add to cart, choose delivery address, place order with Cash on Delivery
- **Get Insured** — AI-powered insurance recommendations realistically priced by income tier, coverage amount, and age
- **SafePulse** — A 24-hour safety check-in for people who live alone. If a check-in is missed for 48 hours, an automated email + SMS goes to the chosen emergency contact
- **Find Nearby Doctors** — Pick state and city; get realistic doctor cards with timings, fees, ratings, and specialty matching
- **Email OTP Verification** — Real 6-digit code sent on signup via Gmail SMTP
- **Google Sign-In** — One-tap authentication

## Tech Stack

| Layer | Technology |
|---|---|
| App framework | Flutter |
| Authentication | Firebase Authentication (Email/Password + Google) |
| Database | Cloud Firestore |
| AI / NLP / Vision | Google Gemini API |
| Email | Gmail SMTP via mailer package |
| SMS | Fast2SMS API (free tier for India) |
| Voice input | speech_to_text |
| Notifications | flutter_local_notifications |
| Location | Geolocator |

## Project Structure

```
seva/
├── android/                 Android-specific config + manifest
├── ios/                     iOS-specific config + Info.plist
├── assets/                  Images and fonts
├── lib/
│   ├── main.dart           Entry point with Firebase init
│   ├── firebase_options.dart  Auto-generated Firebase config
│   ├── index.dart          Page barrel exports
│   ├── services/           Business logic
│   │   ├── auth_service.dart            Email/password + Google + OTP
│   │   ├── firestore_service.dart       Medicines, orders, activity
│   │   ├── gemini_service.dart          AI calls (symptoms, Rx, insurance, doctors)
│   │   ├── safe_pulse_service.dart      Check-in + email + SMS alerts
│   │   ├── notification_service.dart    Local push notifications
│   │   ├── diagnosis_history_service.dart  Stores AI diagnosis history
│   │   └── user_name.dart               Reactive user name widget
│   ├── pages/              UI screens
│   │   ├── login_flow/     Sign in, Sign up, OTP verify
│   │   ├── home_flow/      Home, notifications, search
│   │   ├── bottom_flow/    Bottom-nav tabs
│   │   ├── ai_flow/        AI triage entry
│   │   ├── ai_symptom_result/   Diagnosis result page
│   │   ├── prescription_reader/ Rx Reader
│   │   ├── medicine_store/      Pharmacy catalogue
│   │   ├── insurance_finder/    Get Insured
│   │   ├── safe_pulse/          24-hour check-in
│   │   ├── safe_pulse_setup/    Emergency contact setup
│   │   ├── checkout_address/    Cart checkout
│   │   ├── order_success/       Order confirmation
│   │   ├── profile_flow/        Profile, settings, FAQ, About, etc.
│   │   ├── otp_verify/          Email OTP screen
│   │   └── more_flow/           My orders, transaction history
│   └── flutter_flow/       Theming and routing helpers
├── firebase.json           Firebase CLI config
├── firestore.rules         Firestore security rules
└── pubspec.yaml            Flutter dependencies
```

## Setup

### Prerequisites

- Flutter SDK installed
- Android Studio with Android SDK
- A Google account (for Firebase + Maps)

### 1. Clone and install dependencies

```
flutter pub get
```

### 2. Firebase configuration

The project is pre-configured for `seva-app-1720a`. To use your own Firebase project:

```
dart pub global activate flutterfire_cli
flutterfire configure --project=YOUR_PROJECT_ID
```

This auto-fills `lib/firebase_options.dart` and downloads `google-services.json`.

### 3. Apply Firestore security rules

In Firebase Console → Firestore → Rules tab, paste the contents of `firestore.rules` and publish.

### 4. Enable authentication providers

Firebase Console → Authentication → Sign-in method:
- Enable Email/Password
- Enable Google (requires SHA-1 fingerprint added under Project Settings → Your Android App → Add Fingerprint)

### 5. Run

```
flutter run
```

## Database Schema

| Collection | Purpose |
|---|---|
| `users/{uid}` | User profile (name, email, phone) |
| `users/{uid}/diagnoses/` | AI diagnosis history |
| `users/{uid}/activity/` | Recent activity log |
| `medicines/{id}` | 18 seeded medicines (auto-populated on first sign-in) |
| `orders/{id}` | User orders with items + delivery details |
| `safepulse/{uid}` | Emergency contact + last check-in timestamp |

## Important Notes

- Seva is an **informational tool only**. AI suggestions are not a substitute for professional medical advice.
- All AI outputs are paired with a "consult a doctor" disclaimer.
- The SafePulse 48-hour alert only fires when the user opens the app (a Cloud Function for true scheduled alerts is planned for the next iteration).
