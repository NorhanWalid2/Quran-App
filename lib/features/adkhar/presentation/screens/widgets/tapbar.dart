import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quran_app/features/adkhar/data/models/azkhar_model.dart';
import 'package:quran_app/features/adkhar/presentation/manager/azkhar_cubit.dart';

class TabBarr extends StatefulWidget {
  const TabBarr({super.key});

  @override
  State<TabBarr> createState() => _TabBarrState();
}

class _TabBarrState extends State<TabBarr> {
  int selectedTab = 0;
  // 0: Surah, 1: Juz, 2: Ayat
  List<String> tabs = ['Morning', 'Evening', 'Sleep'];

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
          child: IndexedStack(
            index: selectedTab,
            children: [
              _buildAzkarList(context, 'morning'),
              _buildAzkarList(context, 'evening'),
              _buildAzkarList(context, 'sleep'),
            ],
          ),
        ),
      ],
    );
  }
}

Widget _buildAzkarList(BuildContext context, String category) {
  return BlocBuilder<AzkarCubit, AzkarState>(
    builder: (context, state) {
      if (state is AzkarLoading) {
        return Center(child: CircularProgressIndicator());
      } else if (state is AzkarSuccess) {
        List<ZekrModel> data;
        if (category == 'morning') {
          data = state.azkar.morningAzkar;
        } else if (category == 'evening') {
          data = state.azkar.eveningAzkar;
        } else {
          data = state.azkar.sleepAzkar;
        }

        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: data.length,
          itemBuilder: (context, index) {
            final item = data[index];
            return Container(
              margin: const EdgeInsets.symmetric(vertical: 10),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 247, 220, 204),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    item.text,
                    style: TextStyle(fontSize: 20),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 20, 26, 59),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '${item.count}x',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      } else if (state is AzkarFailure) {
        return Center(child: Text('Error: ${state.err}'));
      } else {
        return SizedBox();
      }
    },
  );
}
