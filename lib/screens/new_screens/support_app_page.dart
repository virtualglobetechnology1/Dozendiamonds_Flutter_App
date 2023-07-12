import 'package:flutter/material.dart';

class SupportAppPage extends StatelessWidget {
  final String title;
  const SupportAppPage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
          elevation: 0,
          backgroundColor: const Color(0xFF15181F),
          centerTitle: true,
          title: Text(title)),
      backgroundColor: const Color(0xFF15181F),
    );
  }
}
