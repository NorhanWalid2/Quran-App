import 'package:flutter/material.dart';
import 'package:quran_app/features/read_quran/presentation/screens/quran_details.dart';

class QuickAccess extends StatefulWidget {
  QuickAccess({super.key});

  @override
  State<QuickAccess> createState() => _QuickAccessState();
}

class _QuickAccessState extends State<QuickAccess> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _buildQuickAccessCard('Al-Kahf', index: 0),
          SizedBox(width: 12),
          _buildQuickAccessCard('Maryam', index: 1),
          SizedBox(width: 12),
          _buildQuickAccessCard('Al-‘Alā', index: 2),
        ],
      ),
    );
  }

  Widget _buildQuickAccessCard(String title, {required int index}) {
    bool isSelected = selectedIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedIndex = index;
        });

        // افتح شاشة الآيات
      },

      child: Container(
        width: 140,
        height: 45,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          color:
              isSelected ? const Color.fromARGB(255, 7, 78, 113) : Colors.white,
          border: Border.all(color: const Color.fromARGB(255, 7, 78, 113)),
        ),
        child: Text(
          title,
          style: TextStyle(
            color: isSelected ? Colors.white : Color.fromARGB(255, 7, 78, 113),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
