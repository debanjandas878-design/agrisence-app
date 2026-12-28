import 'package:flutter/material.dart';

class FarmScreen extends StatefulWidget {
  const FarmScreen({super.key});
  @override
  State<FarmScreen> createState() => _FarmScreenState();
}

class _FarmScreenState extends State<FarmScreen> {
  bool _pumpOn = false;
  bool _droneActive = true;
  bool _ultrasonic = true;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('Farm & Device Control', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF1B5E20))),
        const SizedBox(height: 12),
        Card(child: SwitchListTile(title: const Text('Smart Water Pump'), subtitle: Text(_pumpOn ? 'Irrigating (24 L/min)' : 'Standby'), value: _pumpOn, onChanged: (v) => setState(() => _pumpOn = v))),
        Card(child: SwitchListTile(title: const Text('Solar Drone Patrol'), subtitle: Text(_droneActive ? 'Battery 88% • Active' : 'Docked'), value: _droneActive, onChanged: (v) => setState(() => _droneActive = v))),
        Card(child: SwitchListTile(title: const Text('Ultrasonic Pest Repellent'), subtitle: Text(_ultrasonic ? 'Active (22 kHz)' : 'Off'), value: _ultrasonic, onChanged: (v) => setState(() => _ultrasonic = v))),
      ],
    );
  }
}
