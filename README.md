<p align="center">
  <img src="screenshots/banner.svg" width="100%" alt="SpaceNews, a Flutter app with live space news and a mission planner"/>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white"/>
  <img src="https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white"/>
  <img src="https://img.shields.io/badge/Material_Design-0f9488?style=for-the-badge&logo=materialdesign&logoColor=white"/>
  <img src="https://img.shields.io/badge/REST_API-134e4a?style=for-the-badge&logo=postman&logoColor=white"/>
</p>

**SpaceNews** is a Flutter mobile app for space enthusiasts. It shows the latest space news in real time from the [Spaceflight News API](https://api.spaceflightnewsapi.net/v4/docs/), and includes a **mission planner** that tells you whether an astronaut's oxygen reserve is enough for a trip.

The interface is in French.

## 📱 Screenshots

<p align="center">
  <img src="screenshots/actualites.jpg" width="200" alt="News screen with a search for NASA"/>
  &nbsp;
  <img src="screenshots/mission.jpg" width="200" alt="Mission planner with results and history"/>
  &nbsp;
  <img src="screenshots/profil.jpg" width="200" alt="Astronaut profile screen"/>
  &nbsp;
  <img src="screenshots/menu.jpg" width="200" alt="Side menu"/>
</p>
<p align="center"><sub>News · Mission planner · Profile · Side menu</sub></p>

## ✨ Features

### 📰 Live space news (*Actualités*)
- Fetches the **20 latest articles** from the Spaceflight News API (`/v4/articles`)
- Each article is shown as a card with its **image, title, source and publication date**
- **Instant search**: the list filters by title as you type
- Clear states for every situation: loading spinner, *"Aucun article trouvé"* when nothing matches, and an error message with a **Retry** button when there is no connection or the server fails
- A placeholder icon replaces any image that cannot be loaded

### 🚀 Mission planner (*Mission*)
Enter the **distance** (km), the **speed** (km/h), the **oxygen used per day** (kg) and the **oxygen reserve** (kg). The app computes:

| Result | Formula |
|---|---|
| Travel time (hours) | distance ÷ speed |
| Travel time (days) | hours ÷ 24 |
| Oxygen needed (kg) | days × oxygen per day |
| Verdict | **Mission possible** if oxygen needed ≤ reserve, otherwise **Réserve insuffisante** |

- **Input validation**: empty or non-numeric fields, negative values, and a distance or speed of zero each get their own error message
- **History** of the last 5 calculations, with a button to clear it

> Example from the screenshot: Earth to Moon (384,400 km) at 5,000 km/h takes 76.9 hours (3.2 days) and needs 2.7 kg of oxygen at 0.84 kg/day, so a 10 kg reserve is enough.

### 👩‍🚀 Profile (*Profil*)
- An astronaut profile card with a space banner, an avatar and mission details
- The name uses a custom font (**Orbitron**) loaded from the app's assets

### 🧭 Navigation
- A **bottom navigation bar** and a **side drawer** that stay in sync on the current page
- An **About** dialog with the app name and version

## 🛠️ Tech stack

| | |
|---|---|
| Framework | Flutter (Material 3, teal color scheme) |
| Language | Dart |
| Networking | [`http`](https://pub.dev/packages/http) package, JSON parsing into an `Article` model |
| Data source | [Spaceflight News API v4](https://api.spaceflightnewsapi.net/v4/docs/) (free, no API key) |
| Assets | Custom font (Orbitron) and local images |
| Platforms | Android, iOS |

## 📂 Project structure

```
lib/
├── main.dart                 # App entry point and theme
├── models/
│   └── article.dart          # Article model + fromJson
├── screens/
│   ├── home.dart             # Scaffold, bottom navigation and drawer
│   ├── actualites.dart       # Live news list, search, loading and error states
│   ├── mission.dart          # Mission planner, validation and history
│   └── profil.dart           # Astronaut profile
└── widgets/
    ├── article_card.dart     # Reusable news card
    └── drawer.dart           # Side menu and About dialog
assets/
├── fonts/Orbitron.ttf
└── images/                   # avatar.png, space.jpg
```

## ▶️ Getting started

You need the [Flutter SDK](https://docs.flutter.dev/get-started/install) and an Android emulator, an iOS simulator or a phone.

```bash
git clone https://github.com/elmirghita/Spacenews.git
cd Spacenews
flutter pub get
flutter run
```

The news screen needs an internet connection; the rest of the app works offline.

## 👩‍💻 Author

**Ghita EL MIR**, CS engineering student at Mundiapolis University

[![Portfolio](https://img.shields.io/badge/Portfolio-0b1f2e?style=flat-square&logo=githubpages&logoColor=5eead4)](https://elmirghita.github.io)
[![GitHub](https://img.shields.io/badge/GitHub-0b1f2e?style=flat-square&logo=github&logoColor=white)](https://github.com/elmirghita)
[![LinkedIn](https://img.shields.io/badge/LinkedIn-0b1f2e?style=flat-square&logo=linkedin&logoColor=5eead4)](https://www.linkedin.com/in/ghita-el-mir-7aa7b9332/)
