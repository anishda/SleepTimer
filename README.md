# SleepTimer 🌙

A minimal iOS app that exposes a **"Stop Music"** action in iOS Shortcuts.

Built to solve a simple problem: the native iOS timer can't stop music without manually changing the end sound each time. SleepTimer works around this by exposing a dedicated Shortcuts action, usable in scheduled automations.

---

## How it works

The app has no complex interface — intentionally. It exposes an iOS Shortcuts action (`AppIntents`) that stops any ongoing audio playback via `MPMusicPlayerController`.

You create two automations in Shortcuts:
- **At 10:00 PM** → Play your playlist (Spotify, Apple Music, etc.)
- **At 10:40 PM** → **"Stop Music"** action (SleepTimer)

---

## Requirements

- iPhone with iOS 16 or later
- Xcode 15 or later
- An Apple account (free account is enough for personal use)

---

## Installation

### 1. Clone the project

```bash
git clone https://github.com/your-username/SleepTimer.git
cd SleepTimer
```

### 2. Open in Xcode

```bash
open SleepTimer.xcodeproj
```

### 3. Configure signing

1. In Xcode, click on the `SleepTimer` project in the left panel
2. Select the `SleepTimer` target
3. Go to the **Signing & Capabilities** tab
4. Under **Team**, select your Apple account
5. Change the **Bundle Identifier** to something unique, e.g. `com.yourname.sleeptimer`

### 4. Install on iPhone

1. Plug in your iPhone with a cable
2. Select your iPhone as the destination at the top of Xcode
3. **Product → Run** (`⌘R`)
4. On your iPhone: **Settings → General → VPN & Device Management → your account → Trust**

> **Note:** With a free Apple account, the app expires after 7 days. You'll need to re-run from Xcode to renew. An Apple Developer account ($99/year) removes this limitation.

---

## Shortcuts Setup

### Step 1 — Allow music library access

Launch the SleepTimer app once on your iPhone. An alert will ask for access to your music library — accept it.

### Step 2 — "Play music" automation

1. Open **Shortcuts** → **Automation** tab → `+`
2. Choose **Time of Day** → e.g. `10:00 PM`, every day
3. Add your preferred action:
   - Spotify: **"Open Spotify"** action
   - Apple Music: **"Play Music"** action
4. Disable **"Ask Before Running"**

### Step 3 — "Stop music" automation

1. Create a new automation → **Time of Day** → e.g. `10:40 PM`
2. Search for the **"Stop Music"** action → select the one under **SleepTimer**
3. Disable **"Ask Before Running"**

> **Why two separate automations?**
> The "Wait" action in iOS Shortcuts is limited to seconds and unreliable beyond a few minutes. Two fixed-time automations is the most stable solution.

---

## Project structure

```
SleepTimerProject/
├── SleepTimer/
│   ├── SleepTimerApp.swift        # App entry point
│   ├── ContentView.swift          # Minimal UI + permission request
│   ├── StopMusicIntent.swift      # "Stop Music" Shortcuts action
│   ├── Assets.xcassets/           # Icon and colors
│   └── Info.plist                 # Permissions and background modes
└── SleepTimer.xcodeproj
```

---

## Customization

### Change the action name in Shortcuts

In `StopMusicIntent.swift`:

```swift
static var title: LocalizedStringResource = "Stop Music"
```

### Add a "Play Music" action (bundled MP3)

The app can be extended to play a local MP3 file via `AVAudioPlayer` and expose a `PlayMusicIntent` action in Shortcuts. Contributions welcome.

---

## Known limitations

- Does not work with **iOS Background Sounds** (no public API)
- Spotify may take a few extra seconds to fully stop
- The app must be launched at least once for the action to appear in Shortcuts

---

## License

MIT — free to use, modify and distribute.

---

---

# SleepTimer 🌙

Une application iOS minimaliste qui expose une action **"Arrêter la musique"** dans Raccourcis iOS.

Conçue pour résoudre un problème simple : le minuteur natif iOS ne permet pas d'arrêter la musique sans changer manuellement la sonnerie de fin. SleepTimer contourne ce problème en exposant une action Raccourcis dédiée, utilisable dans des automatisations planifiées.

---

## Fonctionnement

L'app n'a pas d'interface complexe — c'est intentionnel. Elle expose une action Raccourcis iOS (`AppIntents`) qui arrête toute lecture audio en cours via `MPMusicPlayerController`.

Tu crées deux automatisations dans Raccourcis :
- **À 22h00** → Lance ta playlist (Spotify, Apple Music, etc.)
- **À 22h40** → Action **"Arrêter la musique"** (SleepTimer)

---

## Prérequis

- iPhone avec iOS 16 ou supérieur
- Xcode 15 ou supérieur
- Un compte Apple (gratuit suffisant pour usage personnel)

---

## Installation

### 1. Cloner le projet

```bash
git clone https://github.com/ton-username/SleepTimer.git
cd SleepTimer
```

### 2. Ouvrir dans Xcode

```bash
open SleepTimer.xcodeproj
```

### 3. Configurer la signature

1. Dans Xcode, clique sur le projet `SleepTimer` dans le panneau gauche
2. Sélectionne la target `SleepTimer`
3. Onglet **Signing & Capabilities**
4. Dans **Team**, sélectionne ton compte Apple
5. Change le **Bundle Identifier** en quelque chose d'unique, ex : `com.tonnom.sleeptimer`

### 4. Installer sur l'iPhone

1. Branche ton iPhone avec un câble
2. Sélectionne ton iPhone comme destination en haut de Xcode
3. **Product → Run** (`⌘R`)
4. Sur l'iPhone : **Réglages → Général → VPN et gestion de l'appareil → ton compte → Faire confiance**

> **Note :** Avec un compte Apple gratuit, l'app expire après 7 jours. Il faudra relancer depuis Xcode pour renouveler. Un compte développeur Apple (99$/an) supprime cette limitation.

---

## Configuration des Raccourcis iOS

### Étape 1 — Autoriser l'accès à la bibliothèque musicale

Lance l'app SleepTimer une fois sur ton iPhone. Une alerte demande l'accès à ta bibliothèque musicale — accepte.

### Étape 2 — Automatisation "Lancer la musique"

1. Ouvre **Raccourcis** → onglet **Automatisation** → `+`
2. Choisis **Heure de la journée** → ex : `22:00`, tous les jours
3. Ajoute l'action de ton choix :
   - Spotify : action **"Lancer Spotify"**
   - Apple Music : action **"Lire la musique"**
4. Désactive **"Demander avant d'exécuter"**

### Étape 3 — Automatisation "Arrêter la musique"

1. Crée une nouvelle automatisation → **Heure de la journée** → ex : `22:40`
2. Cherche l'action **"Arrêter la musique"** → sélectionne celle sous **SleepTimer**
3. Désactive **"Demander avant d'exécuter"**

> **Pourquoi deux automatisations séparées ?**
> L'action "Attendre" dans Raccourcis iOS est limitée aux secondes et peu fiable au-delà de quelques minutes. Deux automatisations à heure fixe est la solution la plus stable.

---

## Structure du projet

```
SleepTimerProject/
├── SleepTimer/
│   ├── SleepTimerApp.swift        # Point d'entrée de l'app
│   ├── ContentView.swift          # Interface minimaliste + demande de permission
│   ├── StopMusicIntent.swift      # Action Raccourcis "Arrêter la musique"
│   ├── Assets.xcassets/           # Icône et couleurs
│   └── Info.plist                 # Permissions et background modes
└── SleepTimer.xcodeproj
```

---

## Personnalisation

### Changer le nom de l'action dans Raccourcis

Dans `StopMusicIntent.swift` :

```swift
static var title: LocalizedStringResource = "Arrêter la musique"
```

### Ajouter une action "Lancer la musique" (MP3 embarqué)

Il est possible d'étendre l'app pour lire un fichier MP3 local via `AVAudioPlayer` et exposer une action `LancerMusiqueIntent` dans Raccourcis. Contributions bienvenues.

---

## Limitations connues

- Ne fonctionne pas avec les **Sons d'ambiance iOS** (API non publique)
- Spotify peut nécessiter quelques secondes supplémentaires avant de s'arrêter complètement
- L'app doit avoir été lancée au moins une fois pour que l'action apparaisse dans Raccourcis

---

## Licence

MIT — libre d'utilisation, modification et distribution.
