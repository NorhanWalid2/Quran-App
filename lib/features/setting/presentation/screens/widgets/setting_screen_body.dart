import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quran_app/core/theme_mode.dart';

class SettingsScreenBody extends StatefulWidget {
  const SettingsScreenBody({super.key});

  @override
  State<SettingsScreenBody> createState() => _SettingsScreenBodyState();
}

class _SettingsScreenBodyState extends State<SettingsScreenBody> {
  bool isDarkMode = false;
  double fontSize = 18;
  String selectedReciter = 'Mishary Alafasy';
  String selectedFont = 'Amiri';

  List<String> reciters = [
    'Mishary Alafasy',
    'Abdul Basit',
    'Saad Al-Ghamdi',
    'Maher Al-Muaiqly',
  ];

  List<String> fonts = ['Amiri', 'Uthmani', 'Quran'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        backgroundColor: const Color.fromARGB(255, 7, 78, 113),
        foregroundColor: Colors.white,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color.fromARGB(255, 246, 238, 230),
              Color.fromARGB(255, 233, 206, 180),
            ],
          ),
        ),
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Row(
              children: [
                Icon(Icons.dark_mode, color: Color.fromARGB(255, 7, 78, 113)),
                SizedBox(width: 24),

                Text(
                  'Dark Mode',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    //color: Theme.of(context).textTheme.bodyLarge!.color,
                  ),
                ),
                Spacer(),
                Switch(
                  value:
                      Provider.of<ThemeProvider>(context).themeMode ==
                      ThemeMode.dark,
                  onChanged: (value) {
                    Provider.of<ThemeProvider>(
                      context,
                      listen: false,
                    ).toggleTheme(value);
                  },
                ),
              ],
            ),
            const SizedBox(height: 10),

            _buildTile(
              icon: Icons.record_voice_over,
              title: 'Reciter',
              trailing: DropdownButton<String>(
                value: selectedReciter,
                items:
                    reciters.map((name) {
                      return DropdownMenuItem(value: name, child: Text(name));
                    }).toList(),
                onChanged: (val) {
                  setState(() {
                    selectedReciter = val!;
                  });
                },
              ),
            ),
            const SizedBox(height: 10),

            _buildTile(
              icon: Icons.text_fields,
              title: 'Font Size',
              trailing: Text('${fontSize.toInt()}'),
            ),
            Slider(
              min: 14,
              max: 30,
              value: fontSize,
              onChanged: (val) {
                setState(() {
                  fontSize = val;
                });
              },
            ),
            const SizedBox(height: 10),

            _buildTile(
              icon: Icons.font_download,
              title: 'Font Style',
              trailing: DropdownButton<String>(
                value: selectedFont,
                items:
                    fonts.map((font) {
                      return DropdownMenuItem(value: font, child: Text(font));
                    }).toList(),
                onChanged: (val) {
                  setState(() {
                    selectedFont = val!;
                  });
                },
              ),
            ),
            const Divider(height: 30),

            _buildTile(
              icon: Icons.info_outline,
              title: 'About App',
              onTap: () {},
            ),
            _buildTile(
              icon: Icons.help_outline,
              title: 'Help / FAQ',
              onTap: () {},
            ),
            _buildTile(
              icon: Icons.privacy_tip_outlined,
              title: 'Privacy Policy',
              onTap: () {},
            ),
            _buildTile(
              icon: Icons.logout,
              title: 'Logout',
              onTap: () {
                // Show confirmation dialog
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTile({
    required IconData icon,
    required String title,
    Widget? trailing,
    VoidCallback? onTap,
  }) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 8),
      leading: Icon(icon, color: const Color.fromARGB(255, 7, 78, 113)),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      trailing: trailing,
      onTap: onTap,
    );
  }
}
