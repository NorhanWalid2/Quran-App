import 'package:flutter/material.dart';

class LAsrReadDetails extends StatelessWidget {
  const LAsrReadDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 180,
      //color: Color.fromARGB(255, 255, 223, 198),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        image: const DecorationImage(
          image: AssetImage(
            'assets/images/top-view-islamic-new-year-concept-with-copy-space.jpg',
          ), // حط هنا الخلفية الإسلامية
          fit: BoxFit.cover,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.menu_book,
                  color: const Color.fromARGB(255, 3, 69, 128),
                ),
                SizedBox(width: 10),
                Text('Last Read', style: TextStyle(fontSize: 15)),
              ],
            ),
            SizedBox(height: 20),
            Text(
              'الفاتحة',
              style: TextStyle(
                fontSize: 30,
                color: const Color.fromARGB(255, 7, 78, 113),
                fontWeight: FontWeight.bold,
              ),
            ),
            Spacer(),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: const Color.fromARGB(255, 10, 49, 115),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 4,
                ),
              ),
              onPressed: () {},
              icon: const Icon(Icons.play_arrow),
              label: const Text('Play Surah'),
            ),
          ],
        ),
      ),
    );
  }
}
