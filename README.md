# 🛡️ Ethical Notifications Guard

A privacy-first, carbon-aware notification filter that protects your attention — fully on-device.

---

## 📌 Introduction

Mobile devices receive hundreds of notifications per day — alerts, offers, nudges, pushes, promos, reminders, warnings. Most of them are noise, not value.

This constant stream damages:
- Your attention
- Your battery life
- Your digital wellbeing
- The environmental footprint of your device

**Ethical Notifications Guard** is a Flutter-based, Responsible AI project designed to protect users from notification overload by filtering messages intelligently and ethically.

All filtering is done locally on your device, respecting your:
- Privacy
- Autonomy
- Consent
- Energy usage
- Personal preferences

**The result:** You only receive the notifications that truly matter. Nothing else.

---

## 💡 What This App Does

Ethical Notifications Guard acts as a smart shield between you and the apps on your phone.

### Features

- **Read** incoming notifications from all apps (e.g., WhatsApp, Gmail, Instagram)
- **Process** everything on-device only
- **Classify** notifications as:
    - **Urgent** (OTP codes, calls, emergencies)
    - **Important**
    - **Noise** (offers, ads, discounts, spam)
- **Filter** out irrelevant or manipulative notifications
- **Prioritize** only the ones you care about
- **Display** insights through a Digital Wellbeing Dashboard

The more you use it, the better it guards your:
- Focus
- Battery
- Data privacy
- Mental calm

---

## 🔐 Privacy by Design (No Cloud, No Tracking)

Ethical Notifications Guard follows strict Responsible AI principles:

- ❌ No cloud servers
- ❌ No data uploads
- ❌ No analytics
- ❌ No third-party tracking

Every decision — urgent, suppress, or deliver — is computed using:
- A small rule-based engine
- Optionally, a tiny on-device TFLite classifier
- Battery-friendly Green AI techniques

The app clearly explains what data it accesses (Title, Message, App Name) before you grant permission — **full transparency, always**.

---

## 🌱 Green Software Aligned

Ethical Notifications Guard contributes to a greener digital experience by:

- Avoiding unnecessary notification wake-ups
- Minimizing CPU cycles & frequent attention switches
- Reducing screen-on time via OLED-friendly Dark Mode
- Using compact, quantized ML models for classification
- Eliminating server-side carbon footprints

This reflects a practical implementation of sustainable software engineering.

---

🧠 Mobile + AI + Ethics, Working Together

This project blends:

Mobile system-level engineering (notification listener service)

Responsible AI (transparent, consent-based filtering)

On-device ML (TFLite)

Ethical UX design

Green Software practices

## 🚀 Why This Project Exists

Because users deserve:
- Less noise
- More clarity
- Real control
- Privacy that's built-in, not promised
- Technology that respects attention, wellbeing, and the planet

**Ethical Notifications Guard embodies the belief:**

> "AI should empower people, not exploit them — and software should be both ethical and sustainable."

---

## 🛠️ Getting Started

### Prerequisites
- Flutter SDK installed
- Android Studio / Xcode for platform-specific builds
- A physical or virtual device for testing

### Installation

1. Clone the repository:
   ```bash
   git clone https://github.com/yourusername/notifications_guard.git
   cd notifications_guard
   ```

2. Install dependencies:
   ```bash
   flutter pub get
   ```

3. Run the app:
   ```bash
   flutter run
   ```

### Resources

If this is your first Flutter project, here are some helpful resources:
- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)
- [Flutter documentation](https://docs.flutter.dev/) - tutorials, samples, and full API reference

---

## 📄 License

This project is licensed under the MIT License.

---

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

---

**Built with 💚 for a better, more ethical digital future.**


lib/
├── main.dart                     # Entry point (initializes background services)
├── core/
│   ├── constants/
│   │   └── app_constants.dart    # Configs (e.g., "Eco Mode" thresholds)
│   ├── theme/
│   │   └── app_theme.dart        # OLED-friendly Dark Mode (Green UI)
│   ├── database/
│   │   └── app_database.dart     # Drift/SQLite setup for Transparency Logs
│   └── services/
│       ├── background_service.dart  # Handles the Android background process
│       └── notification_handler.dart # Bridges native events to Dart
│
├── features/
│   ├── dashboard/                # The UI where users see stats
│   │   ├── screens/
│   │   │   └── home_screen.dart
│   │   ├── widgets/
│   │   │   └── carbon_saved_card.dart
│   │   └── providers/
│   │       └── stats_provider.dart
│   │
│   ├── intelligence/             # The AI Brain
│   │   ├── models/
│   │   │   └── classifier_model.dart # Wrapper for TFLite interpreter
│   │   ├── logic/
│   │   │   └── filter_rules.dart     # Hardcoded rules (keywords)
│   │   └── repositories/
│   │       └── ml_repository.dart    # Handles loading the .tflite file
│   │
│   └── settings/
│       └── screens/
│           └── transparency_log.dart # Shows WHY a notification was blocked
│
├── assets/
│   └── models/
│       └── text_classification.tflite # Your on-device AI model
│
└── test/                         # Write at least one test to prove Seniority!