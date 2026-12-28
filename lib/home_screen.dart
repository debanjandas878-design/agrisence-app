import 'package:flutter/material.dart';
import 'drone_screen.dart';

class HomeScreen extends StatelessWidget {
  final String farmerName, location;
  final bool droneMotorIssue;
  final Function(int) onNavigateTab;
  final Function(bool) onToggleDroneIssue;

  const HomeScreen({super.key, required this.farmerName, required this.location, required this.droneMotorIssue, required this.onNavigateTab, required this.onToggleDroneIssue});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('AgriSense', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF1B5E20))),
            Row(children: [
              IconButton(icon: const Icon(Icons.map, color: Color(0xFF1B5E20)), onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DroneAndMapScreen(hasIssue: droneMotorIssue, onToggleIssue: onToggleDroneIssue)))),
              GestureDetector(onTap: () => onNavigateTab(3), child: const CircleAvatar(backgroundColor: Color(0xFF2E7D32), child: Icon(Icons.person, color: Colors.white))),
            ]),
          ],
        ),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(16), gradient: const LinearGradient(colors: [Color(0xFF1B5E20), Color(0xFF43A047)])),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Good morning,  👨‍🌾', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
              Text(' • 29°C • Soil Moisture 42% • Humidity 68%', style: const TextStyle(color: Colors.white70)),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: Card(
                color: const Color(0xFFFFEBEE),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    const Text('🚨 Theft Alert!', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
                    const Text('North Field 7:42 PM', style: TextStyle(fontSize: 12)),
                    TextButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SimpleSubScreen(title: 'Security Alerts', items: ['Motion detected at North Field (7:42 PM)', 'Ultrasonic alarm triggered automatically']))), child: const Text('View →')),
                  ]),
                ),
              ),
            ),
            Expanded(
              child: Card(
                color: const Color(0xFFE8F5E9),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    const Text('🛸 Drone Patrol', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1B5E20))),
                    Text(droneMotorIssue ? '⚠️ Motor Warning' : '✅ Healthy • Online', style: TextStyle(fontSize: 12, color: droneMotorIssue ? Colors.red : Colors.green)),
                    TextButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DroneAndMapScreen(hasIssue: droneMotorIssue, onToggleIssue: onToggleDroneIssue))), child: const Text('Drone & Map →')),
                  ]),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Card(
          color: const Color(0xFFC8E6C9),
          child: ListTile(
            leading: const Icon(Icons.auto_awesome, color: Color(0xFF1B5E20), size: 32),
            title: const Text('AI Crop Health Advisor', style: TextStyle(fontWeight: FontWeight.bold)),
            subtitle: const Text('Scan leaf photo with Gemini AI'),
            trailing: ElevatedButton(onPressed: () => onNavigateTab(2), child: const Text('Open')),
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            ActionChip(avatar: const Icon(Icons.tips_and_updates), label: const Text('Smart Tips'), onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SimpleSubScreen(title: 'Smart Farming Tips', items: ['Water crops between 6–8 AM to save 30% water.', 'Use Neem cake + Vermicompost for pest resistance.'])))),
            ActionChip(avatar: const Icon(Icons.history), label: const Text('Previous Day History'), onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SimpleSubScreen(title: 'Farm History', items: ['Dec 27: Moisture 38%, Temp 27°C, Rain 2mm', 'Dec 26: Moisture 41%, Temp 28°C, Rain 0mm'])))),
            ActionChip(avatar: const Icon(Icons.settings_remote), label: const Text('Device Control'), onPressed: () => onNavigateTab(1)),
            ActionChip(avatar: const Icon(Icons.support_agent), label: const Text('Help & Support'), onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SimpleSubScreen(title: 'Farmer Support', items: ['Kisan Call Center: 1800-180-1551', 'AgriSense Support: support@agrisense.in'])))),
          ],
        ),
      ],
    );
  }
}
