import 'package:flutter/material.dart';

import '../../preview_microservice/widgets/top_navigation.dart';

class AverageCostVsPrice extends StatefulWidget {
  const AverageCostVsPrice({super.key});

  @override
  State<AverageCostVsPrice> createState() => _AverageCostVsPriceState();
}

class _AverageCostVsPriceState extends State<AverageCostVsPrice> {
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
