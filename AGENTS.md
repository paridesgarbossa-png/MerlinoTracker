# Regole del progetto MerlinoTracker

- Non rompere le funzioni già verificate del prototipo: mappa OpenStreetMap, posizione simulata, geofence, Trova ora, Modalità live e buzzer simulato.
- Eseguire `flutter analyze` e `flutter test` prima di ogni consegna.
- Non inserire segreti, credenziali Firebase, token o chiavi private nel repository.
- Documentare ogni modifica rilevante nel `README.md`.

## Struttura Flutter v0.3

- `lib/main.dart` resta limitato all'avvio dell'app con `runApp`.
- `lib/app.dart` contiene `MerlinoTrackerApp` e la configurazione Material.
- `lib/models/` contiene modelli immutabili come `TrackerModel`.
- `lib/services/` contiene la simulazione del tracker e dei timer.
- `lib/providers/` contiene controller `ChangeNotifier` senza pacchetti esterni.
- `lib/screens/` contiene le schermate, inclusa `tracker_screen.dart`.
- `lib/widgets/` contiene widget riutilizzabili senza cambiare l'aspetto.
- `lib/utils/` contiene costanti e utilità condivise.
