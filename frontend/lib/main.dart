import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() => runApp(const MyApp());

class MyApp extends StatefulWidget {
  const MyApp({super.key});
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _isDark = false;
  final String url = "http://localhost:3000"; // Emulator ke liye 10.0.2.2 use karein

  @override
  void initState() {
    super.initState();
    _loadThemeFromServer(); // App khulte hi purani setting lao
  }

  // Backend se data mangwana (GET)
  Future<void> _loadThemeFromServer() async {
    try {
      final response = await http.get(Uri.parse('$url/get-theme'));
      if (response.statusCode == 200) {
        setState(() {
          _isDark = json.decode(response.body)['isDarkMode'];
        });
      }
    } catch (e) {
      print("Error loading theme: $e");
    }
  }

  // Backend mein data bhejna (POST)
  Future<void> _toggleTheme(bool value) async {
    setState(() => _isDark = value);
    try {
      await http.post(
        Uri.parse('$url/save-theme'),
        headers: {"Content-Type": "application/json"},
        body: json.encode({"isDarkMode": value}),
      );
    } catch (e) {
      print("Error saving theme: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: _isDark ? ThemeData.dark() : ThemeData.light(),
      home: Scaffold(
        appBar: AppBar(title: const Text('Flutter + Node.js Integration')),
        body: Center(
          child: Switch(
            value: _isDark,
            onChanged: (value) => _toggleTheme(value),
          ),
        ),
      ),
    );
  }
}