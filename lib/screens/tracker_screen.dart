import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';

import '../providers/tracker_controller.dart';
import '../utils/tracker_constants.dart';
import '../widgets/tracker_widgets.dart';

class TrackerScreen extends StatefulWidget {
  const TrackerScreen({super.key});

  @override
  State<TrackerScreen> createState() => _TrackerScreenState();
}

class _TrackerScreenState extends State<TrackerScreen> {
  final MapController _mapController = MapController();
  late final TrackerController _controller = TrackerController();

  @override
  void initState() {
    super.initState();
    _controller.addListener(_handleTrackerChanged);
  }

  @override
  void dispose() {
    _controller.removeListener(_handleTrackerChanged);
    _controller.dispose();
    super.dispose();
  }

  void _handleTrackerChanged() {
    if (mounted) setState(() {});
  }

  void _simulatePositionUpdate() {
    _controller.simulatePositionUpdate();
    _mapController.move(
      _controller.catPosition,
      _controller.tracker.liveMode ? 18 : 17,
    );
  }

  void _toggleLiveMode() {
    _controller.toggleLiveMode();
  }

  Future<void> _ringCollar() => _controller.ringCollar();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final tracker = _controller.tracker;
    final insideSafeZone = _controller.insideSafeZone;
    final updateLabel = _controller.updateLabel;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
              children: [
                Header(updateLabel: updateLabel),
                const SizedBox(height: 14),
                MapCard(
                  mapController: _mapController,
                  home: homePosition,
                  catPosition: _controller.catPosition,
                  geofenceEnabled: tracker.geofenceEnabled,
                  liveMode: tracker.liveMode,
                  battery: tracker.battery,
                  signalBars: tracker.signal,
                  accuracy: tracker.accuracy,
                ),
                const SizedBox(height: 14),
                SectionCard(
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
                                  tracker.liveMode
                                      ? Icons.stop_circle
                                      : Icons.bolt,
                                ),
                                label: Text(
                                  tracker.liveMode
                                      ? 'Ferma live'
                                      : 'Modalità live',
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
                            onPressed:
                                _controller.collarRinging ? null : _ringCollar,
                            icon: Icon(
                              _controller.collarRinging
                                  ? Icons.volume_up
                                  : Icons.notifications_active,
                            ),
                            label: Text(
                              _controller.collarRinging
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
                SectionCard(
                  title: 'Sicurezza',
                  child: Column(
                    children: [
                      SwitchListTile.adaptive(
                        value: tracker.geofenceEnabled,
                        onChanged: _controller.setGeofenceEnabled,
                        title: const Text(
                          'Geofence casa',
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                        subtitle: const Text('Raggio 250 metri'),
                      ),
                      const Divider(height: 1),
                      InfoRow(
                        label: 'Stato',
                        value: !tracker.geofenceEnabled
                            ? 'Geofence disattivato'
                            : insideSafeZone
                                ? 'Dentro zona sicura'
                                : 'Fuori zona sicura',
                        valueColor: !tracker.geofenceEnabled
                            ? const Color(0xFFFFD166)
                            : insideSafeZone
                                ? const Color(0xFF87E5A9)
                                : const Color(0xFFFF7B7B),
                      ),
                      InfoRow(
                        label: 'Ultimo movimento',
                        value: updateLabel.replaceFirst('Aggiornato ', ''),
                      ),
                      InfoRow(
                        label: 'Velocità',
                        value: '${tracker.speed.toStringAsFixed(1)} km/h',
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                const SectionCard(
                  title: 'Attività recente',
                  child: Column(
                    children: [
                      EventRow(
                        icon: Icons.location_on,
                        title: 'Posizione aggiornata',
                        subtitle: 'Precisione GNSS disponibile',
                        color: Color(0xFF68D391),
                      ),
                      EventRow(
                        icon: Icons.directions_run,
                        title: 'Movimento rilevato',
                        subtitle: 'Attività leggera',
                        color: Color(0xFFFFD166),
                      ),
                      EventRow(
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
