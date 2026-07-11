# Merlino Tracker v0.1

Prototipo Android Flutter del tracker GPS per Merlino.

## Cosa funziona nella v0.1

- schermata principale nativa Flutter;
- mappa OpenStreetMap;
- posizione simulata;
- geofence simulato da 250 metri;
- indicatori batteria, LTE e precisione GNSS;
- pulsante **Trova ora**;
- modalità live simulata;
- comando buzzer simulato.

Non è ancora collegata a un tracker reale e non include notifiche Firebase.

## Generare l'APK con GitHub Actions

1. Crea su GitHub un repository vuoto, per esempio `MerlinoTracker`.
2. Estrai tutto il contenuto di questo ZIP.
3. Carica **tutti** i file e le cartelle nel repository, inclusa `.github`.
4. Apri la scheda **Actions** del repository.
5. Seleziona **Build Android APK**.
6. Premi **Run workflow**.
7. Al termine apri la build completata.
8. Nella sezione **Artifacts** scarica `MerlinoTracker-v0.1-APK`.
9. Estrai lo ZIP generato da GitHub: dentro trovi `MerlinoTracker-v0.1-debug.apk`.

## Installazione su Android

Invia l'APK al telefono Android. Aprilo e consenti temporaneamente
l'installazione di app sconosciute per l'app usata ad aprirlo
(per esempio Chrome, Drive, WhatsApp o Gestione file).

Android può mostrare un avviso perché è una build debug non pubblicata sul Play Store.
Non disattivare Play Protect globalmente.

## Come lavora la build

GitHub Actions:

- installa Java 17;
- installa Flutter stable;
- genera automaticamente la cartella Android;
- esegue `flutter pub get`;
- esegue `flutter analyze`;
- compila con `flutter build apk --debug`;
- pubblica l'APK come artefatto.
