import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      //mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CircleAvatar(
          backgroundColor: const Color.fromARGB(255, 239, 240, 241),
          radius: 20,
          child: Icon(
            Icons.person,
            size: 25,
            color: const Color.fromARGB(255, 19, 89, 146),
          ),
        ),
        SizedBox(width: 10),
        Text(
          'Hi Norhan',
          style: TextStyle(
            fontSize: 20,
            color: const Color.fromARGB(185, 87, 106, 160),
            fontWeight: FontWeight.w400,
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
    );
  }
}
