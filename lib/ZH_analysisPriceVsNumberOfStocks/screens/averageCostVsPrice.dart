import 'package:flutter/material.dart';

import '../../ZB_accountInfoBar/widgets/custom_home_app_bar_with_provider.dart';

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

            CustomHomeAppBarWithProvider(backButton: true, isForPop: true),
          ],
        ),
      ),
    );
  }
}
