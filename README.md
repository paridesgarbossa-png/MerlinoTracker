# Merlino Tracker v0.3

Progetto Android Flutter del tracker GPS per Merlino. La v0.3 prepara il prototipo con un refactoring interno della struttura Flutter, mantenendo invariati aspetto e comportamento visibile della v0.2.

## Cosa funziona nella v0.3

Le funzioni visibili del prototipo v0.2 sono mantenute senza cambiamenti intenzionali di comportamento:

- mappa OpenStreetMap;
- posizione simulata;
- geofence simulato da 250 metri;
- indicatori batteria, LTE e precisione GNSS;
- pulsante **Trova ora**;
- modalità live simulata;
- comando buzzer simulato;
- dati simulati mostrati nella schermata principale.

Non è collegata a un tracker reale e non include barra inferiore, schermata impostazioni, Firebase, backend, richieste HTTP applicative, credenziali o segreti.

## Struttura del progetto

- `lib/main.dart`: entrypoint minimo dell'app con `runApp`.
- `lib/app.dart`: widget `MerlinoTrackerApp`, tema e configurazione Material.
- `lib/models/tracker_model.dart`: modello immutabile `TrackerModel` con `copyWith`.
- `lib/services/tracker_service.dart`: simulazione di posizione, batteria, segnale, precisione, velocità, timestamp, modalità live, buzzer e timer.
- `lib/providers/tracker_controller.dart`: controller `ChangeNotifier` che collega servizio e schermata senza pacchetti esterni di state management.
- `lib/screens/tracker_screen.dart`: schermata principale del tracker, visivamente identica alla v0.2.
- `lib/widgets/tracker_widgets.dart`: widget riutilizzabili della UI.
- `lib/utils/tracker_constants.dart`: costanti condivise, inclusa la posizione casa e il raggio geofence.
- `test/widget_test.dart`: test widget sui controlli principali della schermata.
- `android/`: progetto Android Flutter con package `it.paride.merlino_tracker` e nome visibile **Merlino Tracker**.
- `.github/workflows/build-android.yml`: pipeline CI per analisi, test, APK release separati per ABI, APK release universale, verifica firma e pubblicazione artifact.
- `AGENTS.md`: regole operative per le modifiche future.

## Sviluppo locale

Esegui questi comandi prima di consegnare modifiche:

```bash
flutter pub get
flutter analyze
flutter test
```

Per generare APK release separati per ABI:

```bash
flutter build apk --release --split-per-abi
```

Per generare l'APK release universale:

```bash
flutter build apk --release
```

L'APK ARM64 atteso si trova in:

```text
build/app/outputs/flutter-apk/app-arm64-v8a-release.apk
```

L'APK universale atteso si trova in:

```text
build/app/outputs/flutter-apk/app-release.apk
```

## Generare l'APK con GitHub Actions

1. Apri la scheda **Actions** del repository.
2. Seleziona **Build Android APK**.
3. Premi **Run workflow** oppure esegui un push su `main`.
4. La pipeline esegue `flutter pub get`, `flutter analyze` e `flutter test`.
5. La pipeline compila con `flutter build apk --release --split-per-abi`.
6. La pipeline compila anche l'APK universale con `flutter build apk --release`.
7. La pipeline verifica la firma dell'APK universale con `apksigner verify`.
8. Al termine scarica gli artifact `MerlinoTracker-v0.3-ARM64` e `MerlinoTracker-v0.3-Universal`.

## Modifiche dalla v0.2 alla v0.3

- Aggiornata la versione Flutter a `0.3.0+3` senza modificare package Dart, namespace, application id o nome visibile.
- Ridotto `lib/main.dart` al solo avvio dell'app.
- Spostato `MerlinoTrackerApp` in `lib/app.dart`.
- Introdotto `TrackerModel` immutabile con `copyWith`.
- Spostata la simulazione in `TrackerService`.
- Introdotto `TrackerController` basato su `ChangeNotifier`.
- Spostata la schermata principale in `lib/screens/tracker_screen.dart`.
- Spostati i widget riutilizzabili in `lib/widgets/tracker_widgets.dart`.
- Aggiornati i test widget per importare l'app dalla nuova struttura.
- Aggiornati i nomi degli artifact GitHub Actions da v0.2 a v0.3 mantenendo invariato il workflow.

## Firma APK v0.3

- La build release v0.3 usa temporaneamente la firma debug di Android per consentire l'installazione manuale dell'APK fuori dal Play Store durante i test.
- La pipeline genera sia APK separati per ABI sia un APK universale `app-release.apk`, verifica la firma con `apksigner verify` e pubblica gli artifact `MerlinoTracker-v0.3-ARM64` e `MerlinoTracker-v0.3-Universal`.
- Non sono stati aggiunti keystore, password o segreti al repository.
