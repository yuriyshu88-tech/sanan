import 'package:flutter/material.dart';
import '../config.dart';
import '../services/llm_service.dart';
import '../models/puzzle.dart';
import 'puzzle_screen.dart';

class SceneScreen extends StatefulWidget {
  const SceneScreen({super.key});

  @override
  State<SceneScreen> createState() => _SceneScreenState();
}

class _SceneScreenState extends State<SceneScreen> {
  bool _loading = false;
  String? _selectedScene;

  final Map<String, String> _sceneIcons = {
    '现代都市': '🌃',
    '古代中国': '🏯',
    '校园': '🎓',
    '西方庄园': '🏰',
  };

  Future<void> _start(String scene) async {
    setState(() { _loading = true; _selectedScene = scene; });
    try {
      final cases = await generatePuzzles(scene);
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => PuzzleScreen(cases: cases, scene: scene),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      setState(() { _loading = false; _selectedScene = null; });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('生成失败，请重试：$e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF0D0D0D), Color(0xFF1A1008)],
          ),
        ),
        child: _loading
            ? const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(color: Color(0xFFC9A84C)),
                    SizedBox(height: 24),
                    Text(
                      'AI 正在生成案件...',
                      style: TextStyle(color: Color(0xFF888070), fontSize: 16, letterSpacing: 2),
                    ),
                  ],
                ),
              )
            : SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back, color: Color(0xFFC9A84C)),
                onPressed: _loading ? null : () => Navigator.pop(context),
              ),
              const SizedBox(height: 32),
              const Text(
                '选择场景',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFC9A84C),
                  letterSpacing: 4,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                '同样的谜题，不同的世界',
                style: TextStyle(color: Color(0xFF888070), fontSize: 14),
              ),
              const SizedBox(height: 40),
              Expanded(
                child: GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  children: scenes.map((scene) {
                    final isSelected = _selectedScene == scene;
                    return GestureDetector(
                      onTap: _loading ? null : () => _start(scene),
                      child: Container(
                        decoration: BoxDecoration(
                          color: const Color(0xFF1A1A1A),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: isSelected
                                ? const Color(0xFFC9A84C)
                                : const Color(0xFF333333),
                            width: 1.5,
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            if (isSelected && _loading)
                              const SizedBox(
                                width: 32,
                                height: 32,
                                child: CircularProgressIndicator(
                                  color: Color(0xFFC9A84C),
                                  strokeWidth: 2,
                                ),
                              )
                            else
                              Text(
                                _sceneIcons[scene] ?? '',
                                style: const TextStyle(fontSize: 36),
                              ),
                            const SizedBox(height: 12),
                            Text(
                              scene,
                              style: TextStyle(
                                color: isSelected
                                    ? const Color(0xFFC9A84C)
                                    : const Color(0xFFF0EDE6),
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
  }
}
