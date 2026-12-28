import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class DroneAndMapScreen extends StatefulWidget {
  final bool hasIssue;
  final Function(bool) onToggleIssue;
  const DroneAndMapScreen({super.key, required this.hasIssue, required this.onToggleIssue});
  @override
  State<DroneAndMapScreen> createState() => _DroneAndMapScreenState();
}

class _DroneAndMapScreenState extends State<DroneAndMapScreen> {
  late bool _issue;
  bool _isSatellite = true;
  double _zoom = 16.0;
  final MapController _mapController = MapController();
  String _pinInfo = '📍 Haldia Farm Zone: Tap any pin on the map to see live status.';

  @override
  void initState() {
    super.initState();
    _issue = widget.hasIssue;
  }

  void _changeZoom(double delta) {
    setState(() {
      _zoom = (_zoom + delta).clamp(10.0, 19.0);
    });
    _mapController.move(_mapController.camera.center, _zoom);
  }

  @override
  Widget build(BuildContext context) {
    final String tileUrl = _isSatellite ? 'https:https://arcgisonline.com{z}/{y}/{x}' : 'https:https://cartocdn.com{z}/{x}/{y}.png';

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.arrow_back, color: Colors.white), onPressed: () => Navigator.pop(context)),
        title: const Text('Farm Satellite Map & Drone Health', style: TextStyle(color: Colors.white, fontSize: 18)),
        backgroundColor: const Color(0xFF1B5E20),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            color: _issue ? const Color(0xFFFFEBEE) : Colors.white,
            child: ListTile(
              leading: Icon(_issue ? Icons.warning : Icons.check_circle, color: _issue ? Colors.red : Colors.green, size: 32),
              title: Text(_issue ? 'Drone Fault: Rotor #3 Overheating!' : 'Drone Systems Healthy (Battery 88%)', style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(_issue ? 'Returning to Solar Dock automatically.' : 'GPS Locked (Haldia) • Ultrasonic Active'),
              trailing: TextButton(
                onPressed: () {
                  setState(() => _issue = !_issue);
                  widget.onToggleIssue(_issue);
                },
                child: Text(_issue ? 'Fix' : 'Test Fault'),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Haldia Farm Map', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Color(0xFF1B5E20))),
              SegmentedButton<bool>(
                segments: const [
                  ButtonSegment(value: true, label: Text('Satellite'), icon: Icon(Icons.satellite_alt, size: 16)),
                  ButtonSegment(value: false, label: Text('Street Map'), icon: Icon(Icons.map, size: 16)),
                ],
                selected: {_isSatellite},
                onSelectionChanged: (val) => setState(() => _isSatellite = val.first),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Container(
            height: 340,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: const Color(0xFF1B5E20), width: 2),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Stack(
                children: [
                  FlutterMap(
                    mapController: _mapController,
                    options: MapOptions(
                      initialCenter: const LatLng(22.0667, 88.0698),
                      initialZoom: _zoom,
                    ),
                    children: [
                      TileLayer(
                        urlTemplate: tileUrl,
                        userAgentPackageName: 'com.agrisense.app',
                      ),
                      MarkerLayer(
                        markers: [
                          Marker(
                            point: const LatLng(22.0680, 88.0682),
                            width: 155,
                            height: 45,
                            child: GestureDetector(
                              onTap: () => setState(() => _pinInfo = '🚨 North Field (Theft Alert): Intruder detected at 7:42 PM. Camera recording saved.'),
                              child: const Chip(
                                backgroundColor: Colors.red,
                                label: Text('Theft Alert', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
                                avatar: Icon(Icons.warning, color: Colors.white, size: 15),
                              ),
                            ),
                          ),
                          Marker(
                            point: const LatLng(22.0667, 88.0710),
                            width: 155,
                            height: 45,
                            child: GestureDetector(
                              onTap: () => setState(() => _pinInfo = '🛸 Drone Live GPS: Scanning Paddy Crop at 15m altitude (Battery 88%).'),
                              child: const Chip(
                                backgroundColor: Colors.blue,
                                label: Text('Drone Live', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
                                avatar: Icon(Icons.flight, color: Colors.white, size: 15),
                              ),
                            ),
                          ),
                          Marker(
                            point: const LatLng(22.0652, 88.0695),
                            width: 165,
                            height: 45,
                            child: GestureDetector(
                              onTap: () => setState(() => _pinInfo = '☀️ Solar Dock & Water Pump: 100% Charged • Irrigation Ready.'),
                              child: Chip(
                                backgroundColor: Colors.green.shade900,
                                label: const Text('Solar Dock', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
                                avatar: const Icon(Icons.solar_power, color: Colors.white, size: 15),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  // Google Maps Style Zoom + / - Buttons
                  Positioned(
                    right: 10,
                    bottom: 15,
                    child: Column(
                      children: [
                        FloatingActionButton.small(
                          heroTag: 'zoom_in',
                          backgroundColor: Colors.white,
                          onPressed: () => _changeZoom(1.0),
                          child: const Icon(Icons.add, color: Colors.black87),
                        ),
                        const SizedBox(height: 6),
                        FloatingActionButton.small(
                          heroTag: 'zoom_out',
                          backgroundColor: Colors.white,
                          onPressed: () => _changeZoom(-1.0),
                          child: const Icon(Icons.remove, color: Colors.black87),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
          Card(
            color: Colors.white,
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Text(_pinInfo, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
            ),
          ),
        ],
      ),
    );
  }
}

class SimpleSubScreen extends StatelessWidget {
  final String title;
  final List<String> items;
  const SimpleSubScreen({super.key, required this.title, required this.items});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.arrow_back, color: Colors.white), onPressed: () => Navigator.pop(context)),
        title: Text(title, style: const TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF1B5E20),
      ),
      body: ListView(padding: const EdgeInsets.all(16), children: items.map((e) => Card(child: ListTile(title: Text(e)))).toList()),
    );
  }
}


