import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quran_app/features/home/presentation/screens/home_screen.dart';
import 'package:quran_app/features/listening/presentation/manager/audio_cubit.dart';

class ListeningScreenBody extends StatefulWidget {
  ListeningScreenBody({super.key});
  @override
  State<ListeningScreenBody> createState() => _ListeningScreenBodyState();
}

class _ListeningScreenBodyState extends State<ListeningScreenBody> {
  late List<bool> isPlaying;

  final audioPlayer = AudioPlayer();
  final List<String> surahNames = [
    'Al-Fatihah',
    'Al-Baqarah',
    'Aal-E-Imran',
    'An-Nisa',
    'Al-Ma\'idah',
    'Al-An\'am',
    'Al-A\'raf',
    'Al-Anfal',
    'At-Tawbah',
    'Yunus',
    'Hud',
    'Yusuf',
    'Ar-Ra\'d',
    'Ibrahim',
    'Al-Hijr',
    'An-Nahl',
    'Al-Isra',
    'Al-Kahf',
    'Maryam',
    'Ta-Ha',
    'Al-Anbiya',
    'Al-Hajj',
    'Al-Mu\'minun',
    'An-Nur',
    'Al-Furqan',
    'Ash-Shu\'ara',
    'An-Naml',
    'Al-Qasas',
    'Al-Ankabut',
    'Ar-Rum',
    'Luqman',
    'As-Sajda',
    'Al-Ahzab',
    'Saba',
    'Fatir',
    'Ya-Sin',
    'As-Saffat',
    'Sad',
    'Az-Zumar',
    'Ghafir',
    'Fussilat',
    'Ash-Shura',
    'Az-Zukhruf',
    'Ad-Dukhan',
    'Al-Jathiya',
    'Al-Ahqaf',
    'Muhammad',
    'Al-Fath',
    'Al-Hujurat',
    'Qaf',
    'Adh-Dhariyat',
    'At-Tur',
    'An-Najm',
    'Al-Qamar',
    'Ar-Rahman',
    'Al-Waqi\'ah',
    'Al-Hadid',
    'Al-Mujadila',
    'Al-Hashr',
    'Al-Mumtahanah',
    'As-Saff',
    'Al-Jumu\'ah',
    'Al-Munafiqun',
    'At-Taghabun',
    'At-Talaq',
    'At-Tahrim',
    'Al-Mulk',
    'Al-Qalam',
    'Al-Haqqah',
    'Al-Ma\'arij',
    'Nuh',
    'Al-Jinn',
    'Al-Muzzammil',
    'Al-Muddaththir',
    'Al-Qiyamah',
    'Al-Insan',
    'Al-Mursalat',
    'An-Naba',
    'An-Nazi\'at',
    '\'Abasa',
    'At-Takwir',
    'Al-Infitar',
    'Al-Mutaffifin',
    'Al-Inshiqaq',
    'Al-Buruj',
    'At-Tariq',
    'Al-A\'la',
    'Al-Ghashiyah',
    'Al-Fajr',
    'Al-Balad',
    'Ash-Shams',
    'Al-Lail',
    'Ad-Duhaa',
    'Ash-Sharh',
    'At-Tin',
    'Al-\'Alaq',
    'Al-Qadr',
    'Al-Bayyina',
    'Az-Zalzalah',
    'Al-\'Adiyat',
    'Al-Qari\'ah',
    'At-Takathur',
    'Al-\'Asr',
    'Al-Humazah',
    'Al-Fil',
    'Quraish',
    'Al-Ma\'un',
    'Al-Kawthar',
    'Al-Kafirun',
    'An-Nasr',
    'Al-Masad',
    'Al-Ikhlas',
    'Al-Falaq',
    'An-Nas',
  ];
  @override
  void initState() {
    super.initState();
    isPlaying = List.filled(surahNames.length, false);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color.fromARGB(255, 246, 238, 230),
            Color.fromARGB(255, 233, 206, 180),
          ],
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Header Row
            Row(
              children: [
                IconButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return HomeScreen();
                        },
                      ),
                    );
                  },
                  icon: const Icon(
                    Icons.arrow_back,
                    size: 30,
                    color: Color.fromARGB(255, 7, 78, 113),
                  ),
                ),
                const Spacer(),
                const Text(
                  'Listen Quran',
                  style: TextStyle(
                    fontSize: 30,
                    color: Color.fromARGB(255, 7, 78, 113),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                Column(
                  children: const [
                    Icon(
                      Icons.settings,
                      size: 30,
                      color: Color.fromARGB(255, 7, 78, 113),
                    ),
                    Text(
                      'Settings',
                      style: TextStyle(
                        color: Color.fromARGB(255, 7, 78, 113),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Surah List
            Expanded(
              child: ListView.builder(
                itemCount: surahNames.length,
                itemBuilder: (context, index) {
                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    height: 70,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 6,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: Color.fromARGB(255, 7, 78, 113),
                          child: Text(
                            '${index + 1}',
                            style: const TextStyle(color: Colors.white),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Text(
                            surahNames[index],
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        BlocConsumer<SurahAudioCubit, SurahAudioState>(
                          listener: (context, state) async {
                            if (state is SurahAudioSuccess) {
                              final ayahs = state.surah.ayahs;

                              for (int i = 0; i < ayahs.length; i++) {
                                await audioPlayer.play(
                                  UrlSource(ayahs[i].audio),
                                );
                                // انتظر لغاية ما الآية تخلص قبل ما تشغل اللي بعدها
                                await audioPlayer.onPlayerComplete.first;
                              }
                            } else if (state is SurahAudioFailure) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text('فشل تحميل الصوت')),
                              );
                            }
                          },
                          builder: (context, state) {
                            return IconButton(
                              icon: Icon(
                                isPlaying[index]
                                    ? Icons.pause
                                    : Icons.play_arrow,
                              ),
                              onPressed: () {
                                setState(() {
                                  if (!isPlaying[index]) {
                                    // وقف كل السور التانية
                                    for (int i = 0; i < isPlaying.length; i++) {
                                      isPlaying[i] = false;
                                    }
                                    // شغل السورة اللي تم الضغط عليها
                                    isPlaying[index] = true;
                                    context
                                        .read<SurahAudioCubit>()
                                        .fetchSurahAudio(index + 1);
                                  } else {
                                    // لو ضغط تاني عليها، وقفها
                                    isPlaying[index] = false;
                                    audioPlayer.stop();
                                  }
                                });
                              },
                            );
                          },
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
