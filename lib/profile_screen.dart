import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget {
  final String name, location, landArea, crops;
  final Function(String, String, String, String) onSave;
  const ProfileScreen({super.key, required this.name, required this.location, required this.landArea, required this.crops, required this.onSave});
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late final _n = TextEditingController(text: widget.name);
  late final _l = TextEditingController(text: widget.location);
  late final _a = TextEditingController(text: widget.landArea);
  late final _c = TextEditingController(text: widget.crops);
  bool _edit = false;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const CircleAvatar(radius: 40, backgroundColor: Color(0xFF1B5E20), child: Icon(Icons.person, size: 45, color: Colors.white)),
        const SizedBox(height: 10),
        Center(child: Text(widget.name, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold))),
        Center(child: Text(widget.location, style: const TextStyle(color: Colors.black54))),
        const SizedBox(height: 12),
        ElevatedButton.icon(
          onPressed: () {
            if (_edit) widget.onSave(_n.text, _l.text, _a.text, _c.text);
            setState(() => _edit = !_edit);
          },
          icon: Icon(_edit ? Icons.save : Icons.edit),
          label: Text(_edit ? 'Save Farmer Profile' : 'Create / Edit Farmer Account'),
        ),
        const SizedBox(height: 16),
        if (_edit) ...[
          TextField(controller: _n, decoration: const InputDecoration(labelText: 'Farmer Name', border: OutlineInputBorder())),
          const SizedBox(height: 10),
          TextField(controller: _l, decoration: const InputDecoration(labelText: 'Location', border: OutlineInputBorder())),
          const SizedBox(height: 10),
          TextField(controller: _a, decoration: const InputDecoration(labelText: 'Land Area', border: OutlineInputBorder())),
          const SizedBox(height: 10),
          TextField(controller: _c, decoration: const InputDecoration(labelText: 'Primary Crops', border: OutlineInputBorder())),
        ] else ...[
          Card(child: ListTile(title: const Text('Total Land Area'), trailing: Text(widget.landArea))),
          Card(child: ListTile(title: const Text('Primary Crops'), trailing: Text(widget.crops))),
        ]
      ],
    );
  }
}
