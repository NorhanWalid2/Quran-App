import 'package:flutter/material.dart';
import 'package:quran_app/features/setting/presentation/screens/widgets/setting_screen_body.dart';

class SettingScreen extends StatelessWidget {
  const SettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: SettingsScreenBody());
  }
}
