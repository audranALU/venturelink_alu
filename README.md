# venturelink_alu

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

# VentureLink ALU

A Flutter and Firebase mobile application designed to connect African Leadership University (ALU) students with verified student-led startups offering internship and experiential learning opportunities.

---

## Overview

Many ALU students struggle to gain practical work experience while student startups often need talented contributors. VentureLink ALU bridges this gap by enabling startups to publish opportunities and students to discover, apply, and track internship applications.

---

## Features

### Student

- User Registration
- Login
- Complete Profile
- Browse Opportunities
- Search & Filter
- Save Opportunities
- Apply for Internships
- Track Application Status
- Receive Notifications

### Startup

- Startup Registration
- Verified Startup Profile
- Create Opportunities
- Edit Opportunities
- Delete Opportunities
- Review Applicants
- Accept or Reject Applications

---

## Tech Stack

- Flutter
- Dart
- Firebase Authentication
- Cloud Firestore
- Firebase Storage
- Cubit (BLoC State Management)

---

## Architecture

```
Presentation Layer
        │
Cubit State Management
        │
Repository Layer
        │
Firebase Services
        │
Cloud Firestore
Firebase Authentication
Firebase Storage
```

---

## Project Structure

```
lib/
│
├── core/
├── models/
├── repositories/
├── services/
├── features/
│   ├── auth/
│   ├── home/
│   ├── opportunities/
│   ├── applications/
│   ├── startup/
│   ├── profile/
│   └── notifications/
│
├── widgets/
│
└── main.dart
```

---

## Firebase Collections

- users
- startups
- opportunities
- applications
- notifications
- saved_jobs

---

## Future Improvements

- Interview Scheduling
- In-app Messaging
- Push Notifications
- AI-based Opportunity Recommendation
- Analytics Dashboard
- Resume Builder

---

## Author

Audran Ndayisenga

African Leadership University

Software Engineering