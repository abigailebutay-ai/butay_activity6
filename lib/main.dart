import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: SoundBoardPage(),
  ));
}

class SoundBoardPage extends StatefulWidget {
  const SoundBoardPage({super.key});

  @override
  State<SoundBoardPage> createState() => _SoundBoardPageState();
}

class _SoundBoardPageState extends State<SoundBoardPage> {

  // ✅ Play sound (new instance every tap)
  void playSound(String fileName) async {
    try {
      final player = AudioPlayer();
      await player.play(AssetSource('sounds/$fileName'));
    } catch (e) {
      debugPrint("Error playing sound: $e");
    }
  }

  // ✅ Clickable button
  Widget buildKey({
    required Color color,
    required String soundFile,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () {
          debugPrint("Tapped: $soundFile"); // test tap
          playSound(soundFile);
        },
        child: Container(
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.black, width: 1.5),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE0E0E0),

      body: Center(
        child: Container(
          width: 320,
          height: 600,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(40),
            border: Border.all(color: Colors.black, width: 4),
          ),

          child: Column(
            children: [
              const SizedBox(height: 20),

              // 🔲 Notch
              Container(
                width: 60,
                height: 15,
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),

              const SizedBox(height: 30),

              // 🧠 Title
              const Text(
                'SOUND BOARD',
                style: TextStyle(
                  fontSize: 26,
                  fontFamily: 'Courier',
                  letterSpacing: 2,
                ),
              ),

              const SizedBox(height: 20),

              // 🔲 Button Grid
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
                  child: GridView.count(
                    crossAxisCount: 3,
                    crossAxisSpacing: 15,
                    mainAxisSpacing: 15,
                    childAspectRatio: 1,

                    children: [
                      // Row 1
                      buildKey(color: Color(0xFF4EE13F), soundFile: 'lutador.mp3'),
                      buildKey(color: Color(0xFF90EE90), soundFile: 'laugh.mp3'),
                      buildKey(color: Color(0xFFC1E1C1), soundFile: 'baby.mp3'),

                      // Row 2
                      buildKey(color: Color(0xFFE6D2A4), soundFile: 'damage.mp3'),
                      buildKey(color: Color(0xFFEBB447), soundFile: 'fart.mp3'),
                      buildKey(color: Color(0xFFE1A500), soundFile: 'pandesal.mp3'),

                      // Row 3
                      buildKey(color: Color(0xFFE33326), soundFile: 'mentality.mp3'),
                      buildKey(color: Color(0xFFE3867D), soundFile: 'ngakak.mp3'),
                      buildKey(color: Color(0xFFF2D3D3), soundFile: 'paldo.mp3'),

                      // Row 4
                      buildKey(color: Color(0xFFBDE3ED), soundFile: 'yapping.mp3'),
                      buildKey(color: Color(0xFF67CCF0), soundFile: 'hanggang.mp3'),
                      buildKey(color: Color(0xFF199AE0), soundFile: 'ringing.mp3'),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}