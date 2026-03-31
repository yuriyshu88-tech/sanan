import 'package:flutter/material.dart';
import '../models/puzzle.dart';
import 'end_screen.dart';
import 'scene_screen.dart';

class PuzzleScreen extends StatefulWidget {
  final List<PuzzleCase> cases;
  final String scene;
  const PuzzleScreen({super.key, required this.cases, required this.scene});

  @override
  State<PuzzleScreen> createState() => _PuzzleScreenState();
}

class _PuzzleScreenState extends State<PuzzleScreen> {
  int _currentIndex = 0;
  int? _selectedOption;
  bool _revealed = false;

  PuzzleCase get _current => widget.cases[_currentIndex];

  void _select(int index) {
    if (_revealed) return;
    setState(() { _selectedOption = index; });
  }

  void _reveal() {
    if (_selectedOption == null) return;
    setState(() { _revealed = true; });
  }

  void _next() {
    if (_currentIndex < widget.cases.length - 1) {
      setState(() {
        _currentIndex++;
        _selectedOption = null;
        _revealed = false;
      });
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const EndScreen()),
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
        child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    widget.scene,
                    style: const TextStyle(color: Color(0xFF888070), fontSize: 13),
                  ),
                  const Spacer(),
                  Text(
                    '${_currentIndex + 1} / ${widget.cases.length}',
                    style: const TextStyle(color: Color(0xFF888070), fontSize: 13),
                  ),
                  const SizedBox(width: 16),
                  GestureDetector(
                    onTap: () => showDialog(
                      context: context,
                      builder: (ctx) => AlertDialog(
                        backgroundColor: const Color(0xFF1A1A1A),
                        title: const Text('确认退出', style: TextStyle(color: Color(0xFFC9A84C))),
                        content: const Text('退出后本局进度将丢失。', style: TextStyle(color: Color(0xFFCCBFA8))),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(ctx),
                            child: const Text('继续推理', style: TextStyle(color: Color(0xFF888070))),
                          ),
                          TextButton(
                            onPressed: () => Navigator.pushAndRemoveUntil(
                              context,
                              MaterialPageRoute(builder: (_) => const SceneScreen()),
                              (route) => false,
                            ),
                            child: const Text('确认退出', style: TextStyle(color: Color(0xFFEF5350))),
                          ),
                        ],
                      ),
                    ),
                    child: const Text('退出', style: TextStyle(color: Color(0xFF888070), fontSize: 13)),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              LinearProgressIndicator(
                value: (_currentIndex + 1) / widget.cases.length,
                backgroundColor: const Color(0xFF333333),
                color: const Color(0xFFC9A84C),
              ),
              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  border: Border.all(color: const Color(0xFF8B1A1A)),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  '难度：${_current.difficulty}',
                  style: const TextStyle(color: Color(0xFF8B1A1A), fontSize: 12),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                _current.title,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFC9A84C),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                _current.background,
                style: const TextStyle(color: Color(0xFFF0EDE6), fontSize: 15, height: 1.8),
              ),
              const SizedBox(height: 16),
              if (_current.knownFacts.isNotEmpty) ..._current.knownFacts.map(
                (f) => Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('▸ ', style: TextStyle(color: Color(0xFFC9A84C))),
                      Expanded(
                        child: Text(f, style: const TextStyle(color: Color(0xFFCCBFA8), fontSize: 14, height: 1.6)),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF111111),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: const Color(0xFF2A2A2A)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: _current.statements.map((s) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: '${s.name}：',
                            style: const TextStyle(color: Color(0xFFC9A84C), fontSize: 14, fontWeight: FontWeight.bold),
                          ),
                          TextSpan(
                            text: s.text,
                            style: const TextStyle(color: Color(0xFFF0EDE6), fontSize: 14, height: 1.6),
                          ),
                        ],
                      ),
                    ),
                  )).toList(),
                ),
              ),
              const SizedBox(height: 28),
              Text(
                _current.question,
                style: const TextStyle(fontSize: 16, color: Color(0xFFF0EDE6), fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 16),
              ..._current.options.asMap().entries.map((entry) {
                final i = entry.key;
                final opt = entry.value;
                Color borderColor = const Color(0xFF333333);
                Color textColor = const Color(0xFFF0EDE6);
                if (_selectedOption == i && !_revealed) {
                  borderColor = const Color(0xFFC9A84C);
                  textColor = const Color(0xFFC9A84C);
                } else if (_revealed) {
                  if (i == _current.answerIndex) {
                    borderColor = const Color(0xFF2E7D32);
                    textColor = const Color(0xFF66BB6A);
                  } else if (i == _selectedOption) {
                    borderColor = const Color(0xFF8B1A1A);
                    textColor = const Color(0xFFEF5350);
                  }
                }
                return GestureDetector(
                  onTap: () => _select(i),
                  child: Container(
                    width: double.infinity,
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1A1A1A),
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(color: borderColor, width: 1.5),
                    ),
                    child: Text(opt, style: TextStyle(color: textColor, fontSize: 15)),
                  ),
                );
              }),
              const SizedBox(height: 8),
              if (!_revealed)
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _selectedOption != null ? _reveal : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFC9A84C),
                      disabledBackgroundColor: const Color(0xFF333333),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                    ),
                    child: const Text('揭晓答案', style: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.bold)),
                  ),
                ),
              if (_revealed) ..._buildExplanation(),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    ),
  );
  }

  List<Widget> _buildExplanation() {
    return [
      const SizedBox(height: 20),
      Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFF0A1A0A),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: const Color(0xFF2E7D32)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('解析', style: TextStyle(color: Color(0xFF66BB6A), fontSize: 14, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(_current.explanation, style: const TextStyle(color: Color(0xFFCCBFA8), fontSize: 14, height: 1.7)),
          ],
        ),
      ),
      const SizedBox(height: 20),
      SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: _next,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF1A1A1A),
            padding: const EdgeInsets.symmetric(vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(6),
              side: const BorderSide(color: Color(0xFFC9A84C)),
            ),
          ),
          child: Text(
            _currentIndex < widget.cases.length - 1 ? '下一案' : '查看结果',
            style: const TextStyle(color: Color(0xFFC9A84C), fontSize: 16),
          ),
        ),
      ),
    ];
  }
}
