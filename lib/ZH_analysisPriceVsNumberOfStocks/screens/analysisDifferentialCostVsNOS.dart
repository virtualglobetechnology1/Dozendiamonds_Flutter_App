import 'package:flutter/material.dart';

import '../../preview_microservice/widgets/top_navigation.dart';

class DifferentialCostVsNOS extends StatefulWidget {
  const DifferentialCostVsNOS({super.key});

  @override
  State<DifferentialCostVsNOS> createState() => _DifferentialCostVsNOSState();
}

class _DifferentialCostVsNOSState extends State<DifferentialCostVsNOS> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Center(
              child: Text(
                "Coming Soon",
                style: TextStyle(
                    fontSize: 20
                ),
              ),
            ),
        
            TopNavigation.TopBarNavigation(context),
          ],
        ),
      ),
    );
  }
}
