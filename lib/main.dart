import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

void main() {
  runApp(const MerlinoTrackerApp());
}

class MerlinoTrackerApp extends StatelessWidget {
  const MerlinoTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Merlino Tracker',
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.dark,
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFF0D1014),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF68D391),
          brightness: Brightness.dark,
          surface: const Color(0xFF161B22),
        ),
      ),
      home: const TrackerHomePage(),
    );
  }
}

class TrackerHomePage extends StatefulWidget {
  const TrackerHomePage({super.key});

  @override
  State<TrackerHomePage> createState() => _TrackerHomePageState();
}

class _TrackerHomePageState extends State<TrackerHomePage> {
  final MapController _mapController = MapController();
  final Random _random = Random();

  final LatLng _home = const LatLng(45.6481, 11.7849);
  LatLng _catPosition = const LatLng(45.6486, 11.7862);

  bool _liveMode = false;
  bool _geofenceEnabled = true;
  bool _collarRinging = false;
  int _battery = 87;
  int _signalBars = 4;
  double _accuracy = 6;
  double _speed = 1.8;
  DateTime _lastUpdate = DateTime.now();

  Timer? _liveTimer;

  @override
  void dispose() {
    _liveTimer?.cancel();
    super.dispose();
  }

  void _simulatePositionUpdate() {
    final next = LatLng(
      _catPosition.latitude + (_random.nextDouble() - 0.5) / 7000,
      _catPosition.longitude + (_random.nextDouble() - 0.5) / 7000,
    );

    setState(() {
      _catPosition = next;
      _lastUpdate = DateTime.now();
      _accuracy = 3 + _random.nextDouble() * 5;
      _speed = 0.5 + _random.nextDouble() * 4;
      _signalBars = 3 + _random.nextInt(3);
      if (_battery > 5 && _random.nextInt(7) == 0) _battery--;
    });

    _mapController.move(_catPosition, _liveMode ? 18 : 17);
  }

  void _toggleLiveMode() {
    setState(() => _liveMode = !_liveMode);
    _liveTimer?.cancel();

    if (_liveMode) {
      _simulatePositionUpdate();
      _liveTimer = Timer.periodic(
        const Duration(seconds: 3),
        (_) => _simulatePositionUpdate(),
      );
    }
  }

  Future<void> _ringCollar() async {
    setState(() => _collarRinging = true);
    await Future<void>.delayed(const Duration(seconds: 2));
    if (mounted) setState(() => _collarRinging = false);
  }

  String get _updateLabel {
    final now = DateTime.now();
    final difference = now.difference(_lastUpdate);
    if (difference.inSeconds < 10) return 'Aggiornato ora';
    if (difference.inMinutes < 1) return 'Aggiornato ${difference.inSeconds}s fa';
    return 'Aggiornato ${difference.inMinutes} min fa';
  }

  bool get _insideSafeZone {
    const distance = Distance();
    return distance(_home, _catPosition) <= 250;
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
              children: [
                _Header(updateLabel: _updateLabel),
                const SizedBox(height: 14),
                _MapCard(
                  mapController: _mapController,
                  home: _home,
                  catPosition: _catPosition,
                  geofenceEnabled: _geofenceEnabled,
                  liveMode: _liveMode,
                  battery: _battery,
                  signalBars: _signalBars,
                  accuracy: _accuracy,
                ),
                const SizedBox(height: 14),
                _SectionCard(
                  title: 'Controlli rapidi',
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(14, 4, 14, 14),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: FilledButton.icon(
                                onPressed: _simulatePositionUpdate,
                                icon: const Icon(Icons.my_location),
                                label: const Text('Trova ora'),
                                style: FilledButton.styleFrom(
                                  backgroundColor: colors.primary,
                                  foregroundColor: colors.onPrimary,
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 15),
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: OutlinedButton.icon(
                                onPressed: _toggleLiveMode,
                                icon: Icon(
                                  _liveMode ? Icons.stop_circle : Icons.bolt,
                                ),
                                label: Text(
                                  _liveMode ? 'Ferma live' : 'Modalità live',
                                ),
                                style: OutlinedButton.styleFrom(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 15),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        SizedBox(
                          width: double.infinity,
                          child: OutlinedButton.icon(
                            onPressed: _collarRinging ? null : _ringCollar,
                            icon: Icon(
                              _collarRinging
                                  ? Icons.volume_up
                                  : Icons.notifications_active,
                            ),
                            label: Text(
                              _collarRinging
                                  ? 'Collare in suoneria…'
                                  : 'Fai suonare il collare',
                            ),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: const Color(0xFFFF9A9A),
                              side: const BorderSide(
                                color: Color(0x55FF6B6B),
                              ),
                              padding: const EdgeInsets.symmetric(vertical: 15),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                _SectionCard(
                  title: 'Sicurezza',
                  child: Column(
                    children: [
                      SwitchListTile.adaptive(
                        value: _geofenceEnabled,
                        onChanged: (value) =>
                            setState(() => _geofenceEnabled = value),
                        title: const Text(
                          'Geofence casa',
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                        subtitle: const Text('Raggio 250 metri'),
                      ),
                      const Divider(height: 1),
                      _InfoRow(
                        label: 'Stato',
                        value: !_geofenceEnabled
                            ? 'Geofence disattivato'
                            : _insideSafeZone
                                ? 'Dentro zona sicura'
                                : 'Fuori zona sicura',
                        valueColor: !_geofenceEnabled
                            ? const Color(0xFFFFD166)
                            : _insideSafeZone
                                ? const Color(0xFF87E5A9)
                                : const Color(0xFFFF7B7B),
                      ),
                      _InfoRow(
                        label: 'Ultimo movimento',
                        value: _updateLabel.replaceFirst('Aggiornato ', ''),
                      ),
                      _InfoRow(
                        label: 'Velocità',
                        value: '${_speed.toStringAsFixed(1)} km/h',
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                const _SectionCard(
                  title: 'Attività recente',
                  child: Column(
                    children: [
                      _EventRow(
                        icon: Icons.location_on,
                        title: 'Posizione aggiornata',
                        subtitle: 'Precisione GNSS disponibile',
                        color: Color(0xFF68D391),
                      ),
                      _EventRow(
                        icon: Icons.directions_run,
                        title: 'Movimento rilevato',
                        subtitle: 'Attività leggera',
                        color: Color(0xFFFFD166),
                      ),
                      _EventRow(
                        icon: Icons.network_cell,
                        title: 'Connessione LTE attiva',
                        subtitle: 'Segnale buono',
                        color: Color(0xFF7BB7FF),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Prototipo Flutter · dati simulati',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Color(0xFF98A4B3), fontSize: 11),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.updateLabel});

  final String updateLabel;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 50,
          height: 50,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(17),
            gradient: const LinearGradient(
              colors: [Color(0xFF2B3647), Color(0xFF111820)],
            ),
          ),
          child: const Text('🐈‍⬛', style: TextStyle(fontSize: 27)),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Merlino',
                style: TextStyle(fontSize: 23, fontWeight: FontWeight.w800),
              ),
              Text(
                updateLabel,
                style: const TextStyle(
                  color: Color(0xFF98A4B3),
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
          decoration: BoxDecoration(
            color: const Color(0x2268D391),
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: const Color(0x4468D391)),
          ),
          child: const Text(
            '● ONLINE',
            style: TextStyle(
              color: Color(0xFF87E5A9),
              fontSize: 12,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ],
    );
  }
}

class _MapCard extends StatelessWidget {
  const _MapCard({
    required this.mapController,
    required this.home,
    required this.catPosition,
    required this.geofenceEnabled,
    required this.liveMode,
    required this.battery,
    required this.signalBars,
    required this.accuracy,
  });

  final MapController mapController;
  final LatLng home;
  final LatLng catPosition;
  final bool geofenceEnabled;
  final bool liveMode;
  final int battery;
  final int signalBars;
  final double accuracy;

  @override
  Widget build(BuildContext context) {
    return _CardShell(
      child: Column(
        children: [
          SizedBox(
            height: 315,
            child: Stack(
              children: [
                FlutterMap(
                  mapController: mapController,
                  options: MapOptions(
                    initialCenter: catPosition,
                    initialZoom: 16.5,
                  ),
                  children: [
                    TileLayer(
                      urlTemplate:
                          'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                      userAgentPackageName: 'it.paride.merlino_tracker',
                    ),
                    if (geofenceEnabled)
                      CircleLayer(
                        circles: [
                          CircleMarker(
                            point: home,
                            radius: 250,
                            useRadiusInMeter: true,
                            color: const Color(0x2268D391),
                            borderColor: const Color(0xFF68D391),
                            borderStrokeWidth: 2,
                          ),
                        ],
                      ),
                    MarkerLayer(
                      markers: [
                        Marker(
                          point: catPosition,
                          width: 48,
                          height: 48,
                          child: Container(
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: const Color(0xFF161B22),
                              border: Border.all(
                                color: const Color(0xFF68D391),
                                width: 3,
                              ),
                              boxShadow: const [
                                BoxShadow(
                                  color: Colors.black45,
                                  blurRadius: 16,
                                  offset: Offset(0, 7),
                                ),
                              ],
                            ),
                            child: const Text(
                              '🐈‍⬛',
                              style: TextStyle(fontSize: 23),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const RichAttributionWidget(
                      attributions: [
                        TextSourceAttribution('OpenStreetMap contributors'),
                      ],
                    ),
                  ],
                ),
                Positioned(
                  left: 14,
                  top: 14,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 11, vertical: 9),
                    decoration: BoxDecoration(
                      color: const Color(0xDD0D1014),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Text(
                      liveMode
                          ? 'Modalità live · 3 sec'
                          : 'Modalità normale · 10 min',
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: _Metric(
                    label: 'Batteria',
                    value: '$battery%',
                    subtitle: 'circa 4 giorni',
                  ),
                ),
                const SizedBox(width: 9),
                Expanded(
                  child: _Metric(
                    label: 'Segnale',
                    value: 'LTE $signalBars/5',
                    subtitle: 'SIM attiva',
                  ),
                ),
                const SizedBox(width: 9),
                Expanded(
                  child: _Metric(
                    label: 'Precisione',
                    value: '± ${accuracy.toStringAsFixed(0)} m',
                    subtitle: 'GNSS fix',
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Metric extends StatelessWidget {
  const _Metric({
    required this.label,
    required this.value,
    required this.subtitle,
  });

  final String label;
  final String value;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minHeight: 88),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF1D2430),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withValues(alpha: 0.07)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label.toUpperCase(),
            style: const TextStyle(
              color: Color(0xFF98A4B3),
              fontSize: 10,
              letterSpacing: 0.7,
            ),
          ),
          const SizedBox(height: 9),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              value,
              style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w800),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: const TextStyle(color: Color(0xFF98A4B3), fontSize: 10),
          ),
        ],
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return _CardShell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 10),
            child: Text(
              title.toUpperCase(),
              style: const TextStyle(
                color: Color(0xFF98A4B3),
                fontSize: 12,
                letterSpacing: 0.8,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          child,
        ],
      ),
    );
  }
}

class _CardShell extends StatelessWidget {
  const _CardShell({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final borderRadius = BorderRadius.circular(22);

    return Container(
      decoration: BoxDecoration(
        borderRadius: borderRadius,
        boxShadow: const [
          BoxShadow(
            color: Colors.black38,
            blurRadius: 28,
            offset: Offset(0, 14),
          ),
        ],
      ),
      child: Material(
        color: const Color(0xFF161B22),
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: borderRadius,
          side: BorderSide(color: Colors.white.withValues(alpha: 0.07)),
        ),
        child: child,
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.label,
    required this.value,
    this.valueColor,
  });

  final String label;
  final String value;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: Colors.white.withValues(alpha: 0.06)),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: const TextStyle(color: Color(0xFF98A4B3)),
            ),
          ),
          Text(
            value,
            style: TextStyle(
              color: valueColor,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _EventRow extends StatelessWidget {
  const _EventRow({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 13, 16, 13),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: Colors.white.withValues(alpha: 0.06)),
        ),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
                const SizedBox(height: 3),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: Color(0xFF98A4B3),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
