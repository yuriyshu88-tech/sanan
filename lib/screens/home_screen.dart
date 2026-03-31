import 'package:flutter/material.dart';
import 'scene_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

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
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Spacer(flex: 2),
                const Text(
                  '三案',
                  style: TextStyle(
                    fontSize: 64,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFC9A84C),
                    letterSpacing: 16,
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  '你能找出矛盾所在吗？',
                  style: TextStyle(
                    fontSize: 16,
                    color: Color(0xFF888070),
                    letterSpacing: 4,
                  ),
                ),
                const Spacer(flex: 3),
                GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const SceneScreen()),
                  ),
                  child: Container(
                    width: 200,
                    height: 52,
                    decoration: BoxDecoration(
                      border: Border.all(color: const Color(0xFFC9A84C), width: 1.5),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: const Center(
                      child: Text(
                        '开始推理',
                        style: TextStyle(
                          color: Color(0xFFC9A84C),
                          fontSize: 18,
                          letterSpacing: 6,
                        ),
                      ),
                    ),
                  ),
                ),
                const Spacer(flex: 2),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
