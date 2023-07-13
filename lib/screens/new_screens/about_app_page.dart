import 'package:flutter/material.dart';

import '../../widgets/nav_drawer.dart';

class AboutAppPage extends StatelessWidget {
  final String title;
  final Function? updateIndex;
  const AboutAppPage({super.key, required this.title, this.updateIndex});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: NavigationDrawerWidget(updateIndex: updateIndex),
      extendBodyBehindAppBar: true,
      appBar: AppBar(
          elevation: 0,
          backgroundColor: const Color(0xFF15181F),
          centerTitle: true,
          title: Text(title)),
      backgroundColor: const Color(0xFF15181F),
      body: const Center(),
    );
  }
}
