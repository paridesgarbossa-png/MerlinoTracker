class TrackerModel {
  const TrackerModel({
    required this.deviceId,
    required this.trackerName,
    required this.latitude,
    required this.longitude,
    required this.battery,
    required this.signal,
    required this.accuracy,
    required this.speed,
    required this.online,
    required this.liveMode,
    required this.geofenceEnabled,
    required this.firmwareVersion,
    required this.lastUpdate,
  });

  final String deviceId;
  final String trackerName;
  final double latitude;
  final double longitude;
  final int battery;
  final int signal;
  final double accuracy;
  final double speed;
  final bool online;
  final bool liveMode;
  final bool geofenceEnabled;
  final String firmwareVersion;
  final DateTime lastUpdate;

  TrackerModel copyWith({
    String? deviceId,
    String? trackerName,
    double? latitude,
    double? longitude,
    int? battery,
    int? signal,
    double? accuracy,
    double? speed,
    bool? online,
    bool? liveMode,
    bool? geofenceEnabled,
    String? firmwareVersion,
    DateTime? lastUpdate,
  }) {
    return TrackerModel(
      deviceId: deviceId ?? this.deviceId,
      trackerName: trackerName ?? this.trackerName,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      battery: battery ?? this.battery,
      signal: signal ?? this.signal,
      accuracy: accuracy ?? this.accuracy,
      speed: speed ?? this.speed,
      online: online ?? this.online,
      liveMode: liveMode ?? this.liveMode,
      geofenceEnabled: geofenceEnabled ?? this.geofenceEnabled,
      firmwareVersion: firmwareVersion ?? this.firmwareVersion,
      lastUpdate: lastUpdate ?? this.lastUpdate,
    );
  }
}
