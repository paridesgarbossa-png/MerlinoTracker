# Merlino Tracker v0.2

Progetto Android Flutter del tracker GPS per Merlino, riordinato dalla v0.1 in una struttura Flutter standard e pronto per la compilazione Android.

## Cosa funziona nella v0.2

Le funzioni visibili del prototipo v0.1 sono mantenute senza cambiamenti intenzionali di comportamento:

- schermata principale nativa Flutter in `lib/main.dart`;
- mappa OpenStreetMap;
- posizione simulata;
- geofence simulato da 250 metri;
- indicatori batteria, LTE e precisione GNSS;
- pulsante **Trova ora**;
- modalità live simulata;
- comando buzzer simulato.

Non è ancora collegata a un tracker reale e non include notifiche Firebase, credenziali o segreti.

## Struttura del progetto

- `lib/main.dart`: entrypoint dell'app e widget `MerlinoTrackerApp`.
- `test/widget_test.dart`: test widget sui controlli principali della schermata.
- `android/`: progetto Android Flutter con package `it.paride.merlino_tracker` e nome visibile **Merlino Tracker**.
- `.github/workflows/build-android.yml`: pipeline CI per analisi, test e build APK release ARM64.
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

L'APK ARM64 atteso si trova in:

```text
build/app/outputs/flutter-apk/app-arm64-v8a-release.apk
```

## Generare l'APK con GitHub Actions

1. Apri la scheda **Actions** del repository.
2. Seleziona **Build Android APK**.
3. Premi **Run workflow** oppure esegui un push su `main`.
4. La pipeline esegue `flutter pub get`, `flutter analyze` e `flutter test`.
5. La pipeline compila con `flutter build apk --release --split-per-abi`.
6. Al termine scarica l'artifact `MerlinoTracker-v0.2-ARM64`, che contiene `app-arm64-v8a-release.apk`.

## Modifiche dalla v0.1 alla v0.2

- Ricreata la struttura Flutter standard con cartelle `lib/`, `test/` e `android/` versionate.
- Spostato `app_main.dart` in `lib/main.dart`.
- Aggiunto un test widget basato su `MerlinoTrackerApp`.
- Configurato Android con application id e namespace `it.paride.merlino_tracker`.
- Impostato il nome visibile Android **Merlino Tracker**.
- Aggiornata GitHub Actions per build release separate per ABI e pubblicazione dell'APK ARM64.
- Aggiunte regole progetto in `AGENTS.md`.

## Correzioni test widget

- Il test widget scorre la `ListView` prima di verificare i controlli della sezione sicurezza non inizialmente visibili.
- Le schede dell'app usano una superficie `Material` interna per mantenere visivamente lo stesso sfondo e consentire a `SwitchListTile` di gestire correttamente ink e background nei test.

## Firma APK v0.2

- La build release v0.2 usa temporaneamente la firma debug di Android per consentire l'installazione manuale dell'APK fuori dal Play Store durante i test.
- La pipeline genera sia APK separati per ABI sia un APK universale `app-release.apk`, verifica la firma con `apksigner verify` e pubblica l'artifact `MerlinoTracker-v0.2-Universal`.
- Non sono stati aggiunti keystore, password o segreti al repository.
