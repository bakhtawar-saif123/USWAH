# USWAH — Complete Flutter UI Project

Yeh project tumhare bheje hue 5 Figma screens ki visual theme ko baqi app screens par continue karta hai. Har screen ki separate Dart file hai.

## 1) Run karne ka tareeqa
Prerequisite: Flutter SDK installed/configured, Android Studio/Android SDK ya Chrome target available.

Terminal:
```bash
flutter pub get
flutter run
```
`google_fonts` dependency pubspec.yaml mein already declared hai. `flutter pub get` usay automatically download karega.

## 2) Screens included
### Existing five visual screens
- Splash
- Welcome
- Onboarding 01
- Onboarding 02
- Onboarding 03

### Authentication
- Sign Up
- Login
- Forgot Password

### Assessment
- Assessment Intro
- Screening Questions
- Adaptive Deepening
- Root-Cause Identification
- Assessment Results / Priority Profile

### Main app
- Dashboard
- Journey Overview
- Current Trait Details
- Qur'an Learning
- Hadith Learning
- Seerah Learning
- Journey Reflection
- 7-Day Challenge Overview
- Daily Challenge
- Daily Challenge Check-in
- Final Journey Assessment
- Journey Completion / Progress Review

### Seerah Explorer
- Explorer Home
- Category Stories
- Story Detail

### Scenarios
- Scenarios Home
- Scenario Detail
- Choose Response
- Scenario Outcome / Role Model Lens

### Journal & Analytics
- Journal Home
- New Entry
- Entry Detail
- Analytics

### Settings
- Settings Home
- Account Details
- Priority List

## 3) Updated app requirements applied
Latest App Architecture v1.4 is used:
- Traits: Anger, Impatience, Stress, Anxiety.
- Four core sub-issues per trait.
- Adaptive assessment identifies and ranks sub-issues; user does not manually choose a sub-issue.
- Journey: approved Qur'an + Hadith + Seerah, reflection, then seven-day practice.
- Exactly two formal Journey assessments: before Day 1 and after Day 7.
- Daily check-ins are journal measurements, not formal assessments.
- Seerah Explorer uses the same approved corpus and has no AI generation.
- Scenarios are optional and do not block Journey.
- Bottom navigation: Journey, Seerah, Scenarios, Journal, Analytics.

## 4) Where to change colours/fonts
`lib/widgets/uswah_theme.dart`
- Cream: #F8F3EA
- Forest Green: #124C43
- Deep Purple: #29213F
- Muted Gold: #C9A66B
- Soft Sage: #B9D9B5
- Playfair Display headings; Inter body.

## 5) Where to change images
Put image files in `assets/images/`.
See `assets/images/IMAGE_ASSET_GUIDE.txt` for the exact filenames, what kind of image is needed and which screens use it.
Shared image widget: `lib/widgets/image_panel.dart`.
Logo asset path: `assets/images/uswah_logo.png`.

If you use a different filename or extension, update the matching `assetPath` in the relevant Dart file and make sure the folder remains declared in `pubspec.yaml`.

## 6) Important: what is UI prototype vs connected functionality?
This ZIP is a complete multi-screen Flutter UI/navigation prototype, not a production backend.
Still needs real integrations:
- Authentication provider and account storage.
- Approved assessment question bank, adaptive branching and scoring.
- AI classification limited to the approved four sub-issue labels (with safety checks first).
- Scholar-reviewed Qur'an/Hadith/Seerah corpus and verified references.
- Approved seven-day challenge records.
- Pre-written approved scenario records and consequences.
- Secure journal storage, safety workflow and emotion classification.
- Analytics calculations from stored records.
- Admin content approval/versioning.

Religious text and scenarios are deliberately shown as placeholders in the UI rather than inventing Qur'an, Hadith, Seerah, or scenario references. Replace them only with your team's verified, approved records.
