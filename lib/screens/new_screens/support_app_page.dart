import 'package:flutter/material.dart';

import '../../widgets/nav_drawer.dart';

class SupportAppPage extends StatelessWidget {
  final String title;
  final Function? updateIndex;
  const SupportAppPage(
      {super.key, required this.title, required this.updateIndex});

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
    );
  }
}
