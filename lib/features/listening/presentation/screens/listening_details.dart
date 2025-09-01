import 'package:flutter/material.dart';

class ListeningDetails extends StatelessWidget {
  const ListeningDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF0F0C29),
              Color(0xFF302B63),
              Color(0xFF24243e),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 30),

              // Album Art
              ClipRRect(
                borderRadius: BorderRadius.circular(30),
                child: Image.network(
                  'https://i.imgur.com/jxWqIBf.png', // Replace with your image
                  height: 250,
                  width: 250,
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(height: 30),

              // Song Title and Artist
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  children: [
                    const Text(
                      'Beautiful Now',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Zedd & Marshmello',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.7),
                        fontSize: 18,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Heart and Lyrics Row
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Row(
                  children: [
                    const Spacer(),
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white12,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      icon: const Icon(Icons.music_note),
                      label: const Text('Lyrics'),
                      onPressed: () {},
                    ),
                    const Spacer(),
                    const Icon(
                      Icons.favorite_border,
                      color: Colors.white,
                      size: 28,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Progress Bar
              SliderTheme(
                data: SliderThemeData(
                  activeTrackColor: Colors.white,
                  inactiveTrackColor: Colors.white24,
                  thumbColor: Colors.white,
                  trackHeight: 3,
                ),
                child: Slider(
                  value: 27,
                  max: 188, // total time in seconds (3:08)
                  onChanged: (value) {},
                ),
              ),

              // Duration Row
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text(
                      '0:27',
                      style: TextStyle(color: Colors.white),
                    ),
                    Text(
                      '3:08',
                      style: TextStyle(color: Colors.white),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // Player Controls
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: const [
                  Icon(Icons.shuffle, color: Colors.white, size: 28),
                  Icon(Icons.skip_previous, color: Colors.white, size: 36),
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.pause, color: Colors.black, size: 36),
                  ),
                  Icon(Icons.skip_next, color: Colors.white, size: 36),
                  Icon(Icons.repeat, color: Colors.white, size: 28),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}