import 'package:flutter/foundation.dart';
import 'package:latlong2/latlong.dart';

import '../models/tracker_model.dart';
import '../services/tracker_service.dart';
import '../utils/tracker_constants.dart';

class TrackerController extends ChangeNotifier {
  TrackerController({TrackerService? service})
    : _service = service ?? TrackerService() {
    _tracker = _service.tracker;
  }

  final TrackerService _service;
  late TrackerModel _tracker;
  bool _collarRinging = false;

  TrackerModel get tracker => _tracker;
  bool get collarRinging => _collarRinging;
  LatLng get catPosition => LatLng(_tracker.latitude, _tracker.longitude);

  String get updateLabel {
    final now = DateTime.now();
    final difference = now.difference(_tracker.lastUpdate);
    if (difference.inSeconds < 10) return 'Aggiornato ora';
    if (difference.inMinutes < 1) {
      return 'Aggiornato ${difference.inSeconds}s fa';
    }
    return 'Aggiornato ${difference.inMinutes} min fa';
  }

  bool get insideSafeZone {
    const distance = Distance();
    return distance(homePosition, catPosition) <= safeZoneRadiusMeters;
  }

  void simulatePositionUpdate() {
    _tracker = _service.simulatePositionUpdate();
    notifyListeners();
  }

  void toggleLiveMode() {
    final enabled = !_tracker.liveMode;
    _tracker = _service.setLiveMode(enabled, simulatePositionUpdate);
    notifyListeners();
  }

  void setGeofenceEnabled(bool value) {
    _tracker = _service.setGeofenceEnabled(value);
    notifyListeners();
  }

  Future<void> ringCollar() async {
    await _service.ringCollar(
      onRingingChanged: (ringing) {
        _collarRinging = ringing;
        notifyListeners();
      },
    );
  }

  @override
  void dispose() {
    _service.dispose();
    super.dispose();
  }
}
