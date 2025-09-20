import 'package:external_display/external_display.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const DisplayApp());
}

class DisplayApp extends StatelessWidget {
  const DisplayApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: DisplayListScreen(),
    );
  }
}

class DisplayListScreen extends StatefulWidget {
  const DisplayListScreen({super.key});

  @override
  State<DisplayListScreen> createState() => _DisplayListScreenState();
}

class _DisplayListScreenState extends State<DisplayListScreen> {
  final ExternalDisplay externalDisplay = ExternalDisplay();
  List<String> _screens = [];

  @override
  void initState() {
    super.initState();
    _loadScreens();

    // Auto-refresh when plug/unplug
    externalDisplay.addStatusListener((_) => _loadScreens());
  }

  Future<void> _loadScreens() async {
    final screens = await externalDisplay.getScreen();
    setState(() {
      _screens = screens;
    });
  }

  Future<void> _connectToScreen(int index) async {
    await externalDisplay.connect(
      targetScreen: index,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Available Displays")),
      body: _screens.isEmpty
          ? const Center(child: Text("No screens detected"))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _screens.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.only(bottom: 16),
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Screen $index",
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(_screens[index]),
                        const SizedBox(height: 12),
                        Align(
                          alignment: Alignment.centerRight,
                          child: ElevatedButton(
                            onPressed: () => _connectToScreen(index),
                            child: const Text("Connect"),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}

/// 👉 Entry point for external display
@pragma('vm:entry-point')
void externalDisplayMain() {
  runApp(const DisplayApp()); // SAME app again
}
