import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

void main() {
  runApp(const AnimalSoundboardApp());
}

class AnimalSoundboardApp extends StatelessWidget {
  const AnimalSoundboardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Sonidos de Animales',
      theme: ThemeData(primarySwatch: Colors.green),
      home: const SoundboardScreen(),
    );
  }
}

class SoundboardScreen extends StatefulWidget {
  const SoundboardScreen({super.key});

  @override
  State<SoundboardScreen> createState() => _SoundboardScreenState();
}

class _SoundboardScreenState extends State<SoundboardScreen> {
  final AudioPlayer _audioPlayer = AudioPlayer();

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  Widget _buildAnimalCard({
    required String nombre,
    required Color colorFondo,
    required String archivoAudio,
  }) {
    return GestureDetector(
      onTap: () async {
        await _audioPlayer.stop();
        await _audioPlayer.play(AssetSource('sounds/$archivoAudio'));
      },
      child: Container(
        decoration: BoxDecoration(
          color: colorFondo,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.volume_up_outlined,
              size: 36,
              color: Color(0xFF2C3E50),
            ),
            const SizedBox(height: 8),
            Text(
              nombre,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500,
                color: Color(0xFF2C3E50),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F7A4D),
        title: const Text(
          'Sonidos de Animales',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.count(
          crossAxisCount: 3,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          children: [
            _buildAnimalCard(
              nombre: 'Perro',
              colorFondo: const Color(0xFFF6C9B0),
              archivoAudio: 'sfx-animal-dog.mp3',
            ),
            _buildAnimalCard(
              nombre: 'Gato',
              colorFondo: const Color(0xFFD2C7F9),
              archivoAudio: 'sfx-animal-cat.mp3',
            ),
            _buildAnimalCard(
              nombre: 'Vaca',
              colorFondo: const Color(0xFFB5D4F1),
              archivoAudio: 'sfx-animal-cow.mp3',
            ),
            _buildAnimalCard(
              nombre: 'Caballo',
              colorFondo: const Color(0xFFF9C673),
              archivoAudio: 'horse.mp3',
            ),
            _buildAnimalCard(
              nombre: 'Oveja',
              colorFondo: const Color(0xFFD1CECB),
              archivoAudio: 'sfx-animal-sheep.mp3',
            ),
            _buildAnimalCard(
              nombre: 'Gallo',
              colorFondo: const Color(0xFFF4B8BB),
              archivoAudio: 'sfx-animal-cock.mp3',
            ),
            _buildAnimalCard(
              nombre: 'Pato',
              colorFondo: const Color(0xFFA3E1CB),
              archivoAudio: 'duck.mp3',
            ),
            _buildAnimalCard(
              nombre: 'Cerdo',
              colorFondo: const Color(0xFFF7C3D5),
              archivoAudio: 'sfx-animal-pig.mp3',
            ),
            _buildAnimalCard(
              nombre: 'León',
              colorFondo: const Color(0xFFBCE39C),
              archivoAudio: 'lion.mp3',
            ),
          ],
        ),
      ),
    );
  }
}
