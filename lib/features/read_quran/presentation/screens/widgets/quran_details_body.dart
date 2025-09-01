import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class QuranDetailsBody extends StatefulWidget {
  const QuranDetailsBody({
    super.key,
    required this.surahNumber,
    required this.surahName,
    required this.numberAyat,
  });
  final int surahNumber;
  final String surahName;
  final int numberAyat;
  @override
  State<QuranDetailsBody> createState() => _QuranDetailsBodyState();
}

class _QuranDetailsBodyState extends State<QuranDetailsBody> {
  List ayahs = [];

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchSurahAyat();
  }

  Future<void> fetchSurahAyat() async {
    try {
      final response = await Dio().get(
        'https://api.alquran.cloud/v1/surah/${widget.surahNumber}',
      );
      setState(() {
        ayahs = response.data['data']['ayahs'];

        isLoading = false;
      });
    } catch (e) {
      print('Error fetching ayat: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          SizedBox(height: 20),
          Row(
            children: [
              IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: Icon(
                  Icons.arrow_back,
                  size: 30,
                  color: const Color.fromARGB(255, 7, 78, 113),
                ),
              ),
              Spacer(),
              Text(
                'Read Quran',
                style: TextStyle(
                  fontSize: 30,
                  color: const Color.fromARGB(255, 7, 78, 113),
                  fontWeight: FontWeight.bold,
                ),
              ),
              Spacer(),
              Column(
                children: [
                  IconButton(
                    onPressed: () {},
                    icon: Icon(
                      Icons.settings,
                      size: 30,
                      color: const Color.fromARGB(255, 7, 78, 113),
                    ),
                  ),
                  Text(
                    'Settings',
                    style: TextStyle(
                      color: const Color.fromARGB(255, 7, 78, 113),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Container(
              width: double.infinity,
              height: 200,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: LinearGradient(
                  colors: [
                    Color.fromARGB(255, 13, 105, 150),
                    Color.fromARGB(255, 30, 100, 140),
                    Color.fromARGB(255, 6, 98, 144),
                    Color.fromARGB(255, 37, 127, 180),
                  ],
                ),
              ),
              child: Column(
                children: [
                  SizedBox(height: 20),
                  Text(
                    widget.surahName,
                    style: TextStyle(color: Colors.white, fontSize: 30),
                  ),
                  Text(
                    'verses ' + widget.numberAyat.toString(),
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.69),
                      fontSize: 20,
                    ),
                  ),
                  Divider(height: 40, indent: 70, endIndent: 70),
                  Text(
                    'بِسْمِ ٱللَّهِ ٱلرَّحْمَٰنِ ٱلرَّحِيمِ',
                    style: TextStyle(color: Colors.white, fontSize: 30),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child:
                isLoading
                    ? Center(child: CircularProgressIndicator())
                    : ListView.builder(
                      itemCount: ayahs.length,
                      itemBuilder: (context, index) {
                        return ListTile(
                          title: Text(
                            ayahs[index]['text'],
                            textAlign: TextAlign.right,
                            style: TextStyle(fontSize: 20),
                          ),
                          subtitle: Text(
                            'Ayah ${ayahs[index]['numberInSurah']}',
                          ),
                        );
                      },
                    ),
          ),
        ],
      ),
    );
  }
}
