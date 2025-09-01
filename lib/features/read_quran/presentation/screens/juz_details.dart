import 'package:flutter/material.dart';
import 'package:quran_app/features/read_quran/presentation/screens/widgets/juz_details_body.dart';

class JuzDetails extends StatelessWidget {
  const JuzDetails({super.key, required this.juzNumber});
  final int juzNumber;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: JuzDetailsBody(juzNumber: juzNumber)),
    );
  }
}
