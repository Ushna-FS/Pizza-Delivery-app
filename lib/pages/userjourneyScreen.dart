import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:media_kit/media_kit.dart';
import 'package:media_kit_video/media_kit_video.dart';
import 'package:pizza_store/routes/AppRoutes.dart';

class UserJourneyScreen extends StatefulWidget {
  const UserJourneyScreen({super.key});

  @override
  State<UserJourneyScreen> createState() => _UserJourneyScreenState();
}

class _UserJourneyScreenState extends State<UserJourneyScreen> {
  late final Player _player;
  late final VideoController _controller;

  @override
  void initState() {
    super.initState();

    // Initialize Player
    _player = Player();
    _controller = VideoController(_player);

    // Open the asset video in LOOP
    _player.open(
      Media('asset://assets/pizza.mp4'),
      play: true,
    );

    // Enable looping
    _player.setPlaylistMode(PlaylistMode.loop);
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Fullscreen video background
          SizedBox(
            width: screenSize.width,
            height: screenSize.height,
            child: Video(
              controller: _controller,
              fit: BoxFit.cover,
            ),
          ),

          // Overlay (black transparent layer)
          Container(color: Colors.black.withOpacity(0.5)),

          // Foreground content
          Center(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Text(
                    'WELCOME',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 40,
                      height: 1.2,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Your journey starts here...',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 18,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 30),
                  ElevatedButton(
                    onPressed: () {
                      Get.toNamed(AppRoutes.login);
                    },
                    child: const Text('Login'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
