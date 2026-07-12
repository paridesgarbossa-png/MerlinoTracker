import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class Header extends StatelessWidget {
  const Header({super.key, required this.updateLabel});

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

class MapCard extends StatelessWidget {
  const MapCard({
    super.key,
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
    return CardShell(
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
                  child: Metric(
                    label: 'Batteria',
                    value: '$battery%',
                    subtitle: 'circa 4 giorni',
                  ),
                ),
                const SizedBox(width: 9),
                Expanded(
                  child: Metric(
                    label: 'Segnale',
                    value: 'LTE $signalBars/5',
                    subtitle: 'SIM attiva',
                  ),
                ),
                const SizedBox(width: 9),
                Expanded(
                  child: Metric(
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

class Metric extends StatelessWidget {
  const Metric({
    super.key,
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

class SectionCard extends StatelessWidget {
  const SectionCard({super.key, required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return CardShell(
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

class CardShell extends StatelessWidget {
  const CardShell({super.key, required this.child});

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

class InfoRow extends StatelessWidget {
  const InfoRow({
    super.key,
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

class EventRow extends StatelessWidget {
  const EventRow({
    super.key,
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
