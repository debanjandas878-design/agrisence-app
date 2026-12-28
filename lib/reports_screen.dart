import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';

// 🔑 এখানে Google AI Studio থেকে নেওয়া আপনার API Key বসান
// ⚠️ GitHub-এ পুশ করার আগে এটি মুছে 'YOUR_GEMINI_API_KEY' লিখে সেভ করবেন!
const String geminiApiKey = 'YOUR_GEMINI_API_KEY';

class ReportsAIScreen extends StatefulWidget {
  const ReportsAIScreen({super.key});
  @override
  State<ReportsAIScreen> createState() => _ReportsAIScreenState();
}

class _ReportsAIScreenState extends State<ReportsAIScreen> {
  final _qCtrl = TextEditingController();
  final _picker = ImagePicker();
  XFile? _img;
  String _res = 'Upload a leaf photo or ask a farming question to get advice from Gemini AI.';
  bool _loading = false;

  Future<void> _pick() async {
    final f = await _picker.pickImage(source: ImageSource.gallery);
    if (f != null) setState(() { _img = f; _res = 'Selected: '; });
  }

  Future<void> _askAI() async {
    if (geminiApiKey == 'YOUR_GEMINI_API_KEY' || geminiApiKey.isEmpty) {
      setState(() => _res = '⚠️ Please add your Gemini API Key in reports_screen.dart first.');
      return;
    }
    setState(() { _loading = true; _res = 'Analyzing with Gemini AI...'; });
    try {
      final url = Uri.https('https://googleapis.com', '/v1beta/models/gemini-2.5-flash:generateContent', {'key': geminiApiKey});
      final prompt = _qCtrl.text.trim().isEmpty ? 'Analyze this crop leaf for disease/pests and give treatment advice.' : _qCtrl.text.trim();
      final parts = <Map<String, dynamic>>[{'text': prompt}];
      if (_img != null) {
        parts.add({'inline_data': {'mime_type': 'image/jpeg', 'data': base64Encode(await _img!.readAsBytes())}});
      }
      final r = await http.post(url, headers: {'Content-Type': 'application/json'}, body: jsonEncode({'contents': [{'parts': parts}]}));
      if (r.statusCode == 200) {
        setState(() => _res = jsonDecode(r.body)['candidates'][0]['content']['parts'][0]['text']);
      } else {
        setState(() => _res = 'Error : ');
      }
    } catch (e) {
      setState(() => _res = 'Error: ');
    } finally {
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('AI Crop Health & Reports', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF1B5E20))),
        const SizedBox(height: 12),
        OutlinedButton.icon(onPressed: _pick, icon: const Icon(Icons.photo), label: Text(_img == null ? 'Select Leaf Image' : _img!.name)),
        const SizedBox(height: 8),
        TextField(controller: _qCtrl, decoration: const InputDecoration(hintText: 'Ask crop question (e.g., gache ki sar debo)...', border: OutlineInputBorder())),
        const SizedBox(height: 10),
        ElevatedButton.icon(onPressed: _loading ? null : _askAI, icon: const Icon(Icons.auto_awesome), label: const Text('Analyze with Gemini AI')),
        const SizedBox(height: 16),
        Container(padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)), child: _loading ? const Center(child: CircularProgressIndicator()) : Text(_res)),
      ],
    );
  }
}
