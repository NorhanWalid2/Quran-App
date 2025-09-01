import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quran_app/features/read_quran/presentation/manager/ayat_cubit/ayat_cubit.dart';
import 'package:quran_app/features/read_quran/presentation/manager/juz_cubit/juz_cubit.dart';
import 'package:quran_app/features/read_quran/presentation/manager/surah_cubit/surah_cubit.dart';
import 'package:quran_app/features/read_quran/presentation/screens/juz_details.dart';
import 'package:quran_app/features/read_quran/presentation/screens/quran_details.dart';

class TabBarr extends StatefulWidget {
  const TabBarr({super.key});

  @override
  State<TabBarr> createState() => _TabBarrState();
}

class _TabBarrState extends State<TabBarr> {
  int selectedTab = 0;
  // 0: Surah, 1: Juz, 2: Ayat
  List<String> tabs = ['Surah', 'Juz', 'Ayat'];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(5),
          decoration: BoxDecoration(
            color: Color.fromARGB(255, 222, 195, 170),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            children: List.generate(tabs.length, (index) {
              bool isSelected = selectedTab == index;
              return Expanded(
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedTab = index;
                    });
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 12, horizontal: 10),
                    decoration: BoxDecoration(
                      color: isSelected ? Colors.white : Colors.transparent,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Center(
                      child: Text(
                        tabs[index],
                        style: TextStyle(
                          color:
                              isSelected
                                  ? Color.fromARGB(255, 7, 78, 113)
                                  : Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
        SizedBox(height: 20),

        // Content based on selected tab
        Expanded(
          child: Builder(
            builder: (_) {
              if (selectedTab == 0) return _buildSurahList();
              if (selectedTab == 1) return _buildJuzList();
              return _buildAyatList();
            },
          ),
        ),
      ],
    );
  }
}

Widget _buildSurahList() {
  return BlocBuilder<SurahCubit, SurahState>(
    builder: (context, state) {
      if (state is SurahLoading) {
        return Center(child: CircularProgressIndicator());
      } else if (state is SurahFailure) {
        return Center(child: Text(state.errMessage));
      } else if (state is SurahSuccess) {
        final surahs = state.surahs;

        return ListView.builder(
          itemCount: surahs.length,
          itemBuilder: (context, index) {
            return ListTile(
              title: Text(
                '${surahs[index].englishName} - ${surahs[index].name}',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              subtitle: Text('Verses: ${surahs[index].numberOfAyahs}'),
              trailing: IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder:
                          (context) => QuranDetails(
                            surahNumber: surahs[index].number,
                            surahName: surahs[index].englishName,
                            numberAyat: surahs[index].numberOfAyahs,
                          ),
                    ),
                  );
                },
                icon: Icon(Icons.arrow_forward_ios, size: 16),
              ),
            );
          },
        );
      } else {
        return Center(child: Text('No data found.'));
      }
    },
  );
}

Widget _buildJuzList() {
  return ListView.builder(
    itemCount: 30, // عدد أجزاء القرآن
    itemBuilder: (context, index) {
      int juzNumber = index + 1;
      return ListTile(
        title: Text(
          'الجزء $juzNumber',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        trailing: Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder:
                  (context) => BlocProvider.value(
                    value: context.read<AllAyatCubit>(),
                    child: JuzDetails(juzNumber: juzNumber),
                  ),
            ),
          );
          // هنا هيكون التنقل لصفحة الآيات في الجزء ده (هنعملها في خطوة تانية)
        },
      );
    },
  );
}

// محتوى تبويب الآيات (مثال على آيات مشهورة)
Widget _buildAyatList() {
  return BlocBuilder<AllAyatCubit, AllAyatState>(
    builder: (context, state) {
      if (state is AllAyatLoading) {
        return Center(child: CircularProgressIndicator());
      } else if (state is AllAyatFailure) {
        return Center(child: Text(state.errMessage));
      } else if (state is AllAyatSuccess) {
        final ayat = state.ayahs;

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: ayat.length,
          itemBuilder: (context, index) {
            final ayah = ayat[index];
            return Directionality(
              textDirection: TextDirection.rtl,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Text(
                  '${ayah.text} ﴿${ayah.number}﴾',
                  style: TextStyle(fontSize: 20, fontFamily: 'Amiri'),
                ),
              ),
            );
          },
        );
      } else {
        return Center(child: Text('لا توجد بيانات'));
      }
    },
  );
}
