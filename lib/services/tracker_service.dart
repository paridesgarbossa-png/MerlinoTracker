import 'dart:async';
import 'dart:math';

import '../models/tracker_model.dart';

class TrackerService {
  TrackerService({Random? random}) : _random = random ?? Random();

  final Random _random;
  Timer? _liveTimer;
  TrackerModel _tracker = TrackerModel(
    deviceId: 'merlino-collar-001',
    trackerName: 'Merlino',
    latitude: 45.6486,
    longitude: 11.7862,
    battery: 87,
    signal: 4,
    accuracy: 6,
    speed: 1.8,
    online: true,
    liveMode: false,
    geofenceEnabled: true,
    firmwareVersion: '0.3.0',
    lastUpdate: DateTime.now(),
  );

  TrackerModel get tracker => _tracker;

  TrackerModel simulatePositionUpdate() {
    _tracker = _tracker.copyWith(
      latitude: _tracker.latitude + (_random.nextDouble() - 0.5) / 7000,
      longitude: _tracker.longitude + (_random.nextDouble() - 0.5) / 7000,
      lastUpdate: DateTime.now(),
      accuracy: 3 + _random.nextDouble() * 5,
      speed: 0.5 + _random.nextDouble() * 4,
      signal: 3 + _random.nextInt(3),
      battery:
          _tracker.battery > 5 && _random.nextInt(7) == 0
              ? _tracker.battery - 1
              : _tracker.battery,
    );
    return _tracker;
  }

  TrackerModel setLiveMode(bool value, void Function() onTick) {
    _liveTimer?.cancel();
    _tracker = _tracker.copyWith(liveMode: value);

    if (value) {
      onTick();
      _liveTimer = Timer.periodic(const Duration(seconds: 3), (_) => onTick());
    }

    return _tracker;
  }

  TrackerModel setGeofenceEnabled(bool value) {
    _tracker = _tracker.copyWith(geofenceEnabled: value);
    return _tracker;
  }

  Future<void> ringCollar({
    required void Function(bool ringing) onRingingChanged,
  }) async {
    onRingingChanged(true);
    await Future<void>.delayed(const Duration(seconds: 2));
    onRingingChanged(false);
  }

  void dispose() {
    _liveTimer?.cancel();
  }
}
