import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quran_app/features/read_quran/data/models/ayat_model.dart';
import 'package:quran_app/features/read_quran/presentation/manager/ayat_cubit/ayat_cubit.dart';
import 'package:quran_app/features/read_quran/presentation/screens/quran_details.dart';

class JuzDetailsBody extends StatelessWidget {
  final int juzNumber;

  const JuzDetailsBody({super.key, required this.juzNumber});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color.fromARGB(255, 246, 238, 230),
              Color.fromARGB(255, 233, 206, 180),
            ],
          ),
        ),
        child: Column(
          children: [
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
            BlocBuilder<AllAyatCubit, AllAyatState>(
              builder: (context, state) {
                if (state is AllAyatLoading) {
                  return Center(child: CircularProgressIndicator());
                } else if (state is AllAyatFailure) {
                  return Center(child: Text(state.errMessage));
                } else if (state is AllAyatSuccess) {
                  final ayahs =
                      state.ayahs
                          .where((ayah) => ayah.juz == juzNumber)
                          .toList();

                  // نحصل على السور الفريدة داخل هذا الجزء
                  final surahMap = <int, Ayah>{};
                  for (var ayah in ayahs) {
                    surahMap[ayah.surahNumber] = ayah;
                  }

                  final surahs = surahMap.values.toList();

                  return Expanded(
                    child: ListView.builder(
                      itemCount: surahs.length,
                      itemBuilder: (context, index) {
                        final surah = surahs[index];
                        return ListTile(
                          title: Text('${surah.surahName}'),
                          trailing: Icon(Icons.arrow_forward_ios, size: 16),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder:
                                    (_) => QuranDetails(
                                      surahNumber: surah.surahNumber,
                                      surahName: surah.surahName,
                                      numberAyat:
                                          0, // ممكن تحط الرقم الحقيقي لو عندك
                                    ),
                              ),
                            );
                          },
                        );
                      },
                    ),
                  );
                } else {
                  return Center(child: Text('لا يوجد بيانات'));
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
