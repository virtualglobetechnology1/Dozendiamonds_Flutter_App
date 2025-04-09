import 'package:dozen_diamond/global/constants/constants.dart';

import '../../ZN_stockDetail/screens/detail_particular_stock_page.dart';
// import '../../ZZZZZ_notUsed/screens/watchlist_static_page.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:tab_indicator_styler/tab_indicator_styler.dart';

class AllStockDetailPage extends StatefulWidget {
  const AllStockDetailPage({Key? key}) : super(key: key);

  @override
  State<AllStockDetailPage> createState() => _AllStockDetailPageState();
}

class _AllStockDetailPageState extends State<AllStockDetailPage> {
  String dropdownvalue = '1Day';
  List<String> list = <String>[
    '1Day',
    '5Day',
    '1Month',
    '6Month',
    '1Year',
    '5Year',
  ];
  final List<Color> gradientColors = [
    Colors.white,
    Colors.black38,
  ];

  AppBar appBarMaker() {
    return AppBar(
      elevation: 0,
      backgroundColor: Colors.transparent,
      centerTitle: true,
      title: const Text(
        'Stock',
        style: TextStyle(fontSize: 22),
      ),
      leading: IconButton(
        onPressed: (() {
          Navigator.pop(context);
        }),
        icon: const Icon(
          Icons.arrow_back_ios_new_sharp,
          size: 20,
        ),
      ),
    );
  }

  Widget rebalanceFrequency() {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: 0,
        vertical: 5,
      ),
      padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 12),
      // decoration: BoxDecoration(
      //   border: Border.all(color: Colors.lightGreenAccent),
      //   borderRadius: BorderRadius.circular(7),
      // ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // const Icon(
          //   Icons.ssid_chart_sharp,
          //   color: Colors.white,
          // ),
          const SizedBox(
            width: 5,
          ),
          Center(
            child: Theme(
              data: Theme.of(context).copyWith(
                canvasColor: Colors.black,
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton(
                  // hint: Text("Rebalance Frequesncy"),
                  alignment: Alignment.center,
                  value: dropdownvalue,
                  icon: const Icon(
                    Icons.keyboard_arrow_down,
                    color: Colors.white,
                  ),
                  menuMaxHeight: 150,
                  autofocus: true,
                  isDense: false,
                  borderRadius: BorderRadius.circular(12),
                  elevation: 5,
                  items: list.map((String items) {
                    return DropdownMenuItem(
                      value: items,
                      child: Text(
                        items,
                        style: const TextStyle(
                          color: Colors.white,
                        ),
                      ),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    setState(() {
                      dropdownvalue = newValue!;
                    });
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget newsImageMaker() {
    return Container(
      margin: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: Colors.black26,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(15), topRight: Radius.circular(15)),
            child: Image.asset(
              'lib/global/assets/images/first_news.jpg',
              fit: BoxFit.fill,
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            child: const Text(
              'Digitaltrends.com 2 days ago',
              style: TextStyle(
                color: Colors.white54,
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
            child: const Text(
              "AMD Ryzen 6000:Everything we know about Zen 4 CPU'S",
              style: TextStyle(
                color: Colors.white70,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget tabController() {
    return DefaultTabController(
      length: 3,
      initialIndex: 0,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              TabBar(
                indicatorColor: Colors.white,
                tabs: const [
                  Tab(
                    text: "Daily",
                  ),
                  Tab(
                    text: "Monthly",
                  ),
                  Tab(
                    text: "Yearly",
                  ),
                ],
                labelColor: Colors.white,
                indicator: RectangularIndicator(
                  bottomLeftRadius: 100,
                  bottomRightRadius: 100,
                  topLeftRadius: 100,
                  topRightRadius: 100,
                  paintingStyle: PaintingStyle.stroke,
                  color: Colors.white54,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget trendTileMaker() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: Colors.black,
      ),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: MediaQuery.of(context).size.width * 0.7,
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                child: const Text(
                  'Digitaltrends.com 2 days ago',
                  style: TextStyle(
                    color: Colors.white54,
                  ),
                ),
              ),
              Container(
                width: MediaQuery.of(context).size.width * 0.7,
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                child: const Text(
                  "AMD Ryzen 6000:Everything we know about Zen 4 CPU'S",
                  style: TextStyle(
                    color: Colors.white70,
                  ),
                ),
              ),
            ],
          ),
          Flexible(
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(
                  color: Colors.grey,
                  width: 0.5,
                ),
                borderRadius: BorderRadius.circular(
                  15,
                ),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Image.asset(
                  'lib/global/assets/images/first_news.jpg',
                  height: 60,
                  width: 60,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget statsMaker() {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Container(
                margin: const EdgeInsets.all(5),
                child: const Text('Current Price'),
              ),
            ),
            Expanded(
              child: Container(
                margin: const EdgeInsets.all(5),
                child: const Text('91.595'),
              ),
            ),
            Expanded(
              child: Container(
                margin: const EdgeInsets.all(5),
                child: const Text('Low'),
              ),
            ),
            Expanded(
              child: Container(
                margin: const EdgeInsets.all(5),
                child: const Text('90.21'),
              ),
            ),
          ],
        ),
        Row(
          children: [
            Expanded(
              child: Container(
                margin: const EdgeInsets.all(5),
                child: const Text('Bid Price'),
              ),
            ),
            Expanded(
              child: Container(
                margin: const EdgeInsets.all(5),
                child: const Text('0'),
              ),
            ),
            Expanded(
              child: Container(
                margin: const EdgeInsets.all(5),
                child: const Text('Open Price'),
              ),
            ),
            Expanded(
              child: Container(
                margin: const EdgeInsets.all(5),
                child: const Text('91.18'),
              ),
            ),
          ],
        ),
        Row(
          children: [
            Expanded(
              child: Container(
                margin: const EdgeInsets.all(5),
                child: const Text('Mid'),
              ),
            ),
            Expanded(
              child: Container(
                margin: const EdgeInsets.all(5),
                child: const Text('0.0'),
              ),
            ),
            Expanded(
              child: Container(
                margin: const EdgeInsets.all(5),
                child: const Text('High'),
              ),
            ),
            Expanded(
              child: Container(
                margin: const EdgeInsets.all(5),
                child: const Text('92.29'),
              ),
            ),
          ],
        ),
        Row(
          children: [
            Expanded(
              child: Container(
                margin: const EdgeInsets.all(5),
                child: const Text('Volume'),
              ),
            ),
            Expanded(
              child: Container(
                margin: const EdgeInsets.all(5),
                child: const Text('335574'),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget stockCardMaker() {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 8,
      ),
      height: MediaQuery.of(context).size.height * 0.12,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: List.generate(
            10,
            ((index) => Container(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 5,
                    vertical: 3,
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                      color: Colors.black45,
                      borderRadius: BorderRadius.circular(4)),
                  height: MediaQuery.of(context).size.height * 0.10,
                  width: MediaQuery.of(context).size.width * 0.20,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: index % 2 == 0
                        ? [
                            const Flexible(
                              child: Text(
                                'Facebook',
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w100,
                                  color: Colors.white70,
                                ),
                              ),
                            ),
                            const Spacer(),
                            const Flexible(
                              child: Text(
                                'FB\n+22.00',
                                style: TextStyle(
                                  color: Color.fromRGBO(0, 255, 0, 1),
                                  height: 1.55,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w100,
                                ),
                              ),
                            )
                          ]
                        : [
                            const Flexible(
                              child: Text(
                                'NVIDIA',
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w100,
                                  color: Colors.white70,
                                ),
                              ),
                            ),
                            const Spacer(),
                            const Flexible(
                              child: Text(
                                'NVDA\n-1.48',
                                style: TextStyle(
                                  color: Color.fromRGBO(255, 0, 0, 1),
                                  height: 1.55,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w100,
                                ),
                              ),
                            )
                          ],
                  ),
                )),
          ),
        ),
      ),
    );
  }

  Widget barChartMaker() {
    return BarChart(
      BarChartData(
        gridData: FlGridData(show: false),
        borderData: FlBorderData(show: false),
        alignment: BarChartAlignment.spaceAround,
        barGroups: [
          BarChartGroupData(
            x: 0,
            barRods: [
              BarChartRodData(
                toY: 5000,
                width: 21,
                borderRadius: BorderRadius.zero,
                color: Colors.white,
              ),
            ],
          ),
          BarChartGroupData(
            x: 1,
            barRods: [
              BarChartRodData(
                toY: 1000,
                width: 21,
                borderRadius: BorderRadius.zero,
                color: Colors.white,
              ),
            ],
          ),
          BarChartGroupData(
            x: 2,
            barRods: [
              BarChartRodData(
                toY: 2000,
                width: 21,
                borderRadius: BorderRadius.zero,
                color: Colors.white,
              ),
            ],
          ),
        ],
        titlesData: FlTitlesData(
          show: true,
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              reservedSize: MediaQuery.of(context).size.width * 0.17,
              showTitles: true,
              getTitlesWidget: (value, meta) {
                List<String> titles = ["", "40%", ""];

                Widget text = RotatedBox(
                  quarterTurns: -1,
                  child: Text(
                    titles[value.toInt()],
                    style: const TextStyle(
                      color: Color.fromRGBO(0, 255, 0, 1),
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                );

                return SideTitleWidget(
                  space: 40,
                  axisSide: meta.axisSide,
                  child: text,
                );
              },
            ),
          ),
          topTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: MediaQuery.of(context).size.width * 0.17,
              getTitlesWidget: ((value, meta) {
                const style = TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w100,
                  fontSize: 13,
                );
                String text;
                if (value == 0) {
                  text = '41% Buy';
                } else if (value == 1) {
                  text = '28% Hold';
                } else if (value == 2) {
                  text = '18% Sell';
                } else {
                  return Container();
                }
                return SideTitleWidget(
                  axisSide: meta.axisSide,
                  space: 20,
                  child: RotatedBox(
                      quarterTurns: -1, child: Text(text, style: style)),
                );
              }),
            ),
          ),
          rightTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: false,
            ),
          ),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
        ),
      ),
    );
  }

  Widget bottomNavBarMaker() {
    double width = MediaQuery.of(context).size.width;
    return Container(
      height: MediaQuery.of(context).size.height * 0.15,
      color: const Color(0xFF15181F),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 7),
            child: Row(
              children: [
                Text(
                  'Avl.Bal:',
                  style: TextStyle(
                    color: Colors.grey,
                  ),
                ),
                SizedBox(
                  width: 3,
                ),
                Text(
                  '\$19,855.02',
                  style: TextStyle(
                      color: Color.fromRGBO(0, 255, 0, 1), fontSize: 20),
                ),
              ],
            ),
          ),
          Flexible(
            child: OutlinedButton(
              onPressed: () {
                // Navigator.push(
                //   context,
                //   MaterialPageRoute(
                //     builder: (context) => const WatchListStaticPage(),
                //   ),
                // );
              },
              style: OutlinedButton.styleFrom(
                padding:
                    const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                side: const BorderSide(
                  color: Color(0xFF0099CC),
                ),
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: width * 0.25,
                ),
                child: const Text(
                  'Add To List',
                  style: TextStyle(
                    color: Color(0xFF0099CC),
                    fontSize: 17,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: appBarMaker(),
      body: Column(
        children: [
          Expanded(
            child: ShaderMask(
              shaderCallback: (bounds) => LinearGradient(
                begin: const Alignment(0, 0.8),
                end: Alignment.bottomCenter,
                colors: [
                  kBackgroundColor,
                  kBackgroundColor.withOpacity(0),
                ],
              ).createShader(bounds),
              blendMode: BlendMode.dstATop,
              child: Column(
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 15, vertical: 7),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'HDFCBANK',
                              style: TextStyle(
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              'HDFC BANK LTD',
                              style: TextStyle(
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            rebalanceFrequency()
                            // IconButton(
                            //     onPressed: () => rebalanceFrequency(),
                            //     icon: Icon(
                            //       Icons.filter_alt,
                            //       color: Colors.white,
                            //     ))
                          ],
                        ),
                        Row(
                          children: [
                            Column(
                              children: [
                                Text(
                                  '156.02',
                                  style: TextStyle(
                                      color: Colors.white, fontSize: 19),
                                ),
                                SizedBox(
                                  height: 2,
                                ),
                                Text(
                                  '01.50%',
                                  style: TextStyle(
                                      color: Colors.green, fontSize: 15),
                                )
                              ],
                            ),
                            const SizedBox(
                              width: 0,
                            ),
                            IconButton(
                              icon: const Icon(
                                Icons.arrow_forward_ios,
                                color: Colors.white,
                              ),
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const ParticularStockDetailPage(),
                                  ),
                                );
                              },
                            )
                          ],
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                      child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          margin: const EdgeInsets.all(10),
                          height: MediaQuery.of(context).size.height * 0.35,
                          child: Theme(
                            data: ThemeData.dark(),
                            child: LineChartSample2(),

                            // child: Candlesticks(
                            //   candles: candlesData,
                            // ),
                          ),
                        ),
                        // tabController(),
                        const SizedBox(
                          height: 15,
                        ),
                        Container(
                          margin: const EdgeInsets.symmetric(
                              horizontal: 22, vertical: 5),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: const Text(
                            'News',
                            style: TextStyle(color: Colors.white, fontSize: 18),
                          ),
                        ),
                        newsImageMaker(),
                        trendTileMaker(),
                        trendTileMaker(),
                        trendTileMaker(),
                        trendTileMaker(),
                        Container(
                          margin: const EdgeInsets.symmetric(
                              horizontal: 22, vertical: 5),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: const Text(
                            '27 Analyst Ratings',
                            style: TextStyle(color: Colors.white, fontSize: 18),
                          ),
                        ),
                        RotatedBox(
                          quarterTurns: 1,
                          child: Container(
                            margin: const EdgeInsets.symmetric(
                                horizontal: 15, vertical: 5),
                            alignment: Alignment.center,
                            height: MediaQuery.of(context).size.width,
                            width: MediaQuery.of(context).size.height * 0.13,
                            child: barChartMaker(),
                          ),
                        ),
                        Container(
                          margin: const EdgeInsets.symmetric(
                              horizontal: 22, vertical: 5),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: const Text(
                            'Stats',
                            style: TextStyle(color: Colors.white, fontSize: 18),
                          ),
                        ),
                        Container(
                          margin: const EdgeInsets.symmetric(
                            horizontal: 15,
                            vertical: 8,
                          ),
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.black38,
                            borderRadius: BorderRadius.circular(7),
                          ),
                          child: statsMaker(),
                        ),
                        Container(
                          margin: const EdgeInsets.symmetric(
                              horizontal: 22, vertical: 5),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: const Text(
                            'People also own',
                            style: TextStyle(color: Colors.white, fontSize: 18),
                          ),
                        ),
                        Container(
                          margin: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 5,
                          ),
                          child: const Text(
                            'This list is based on the portfolios of people on DozenDiamond who own AMD. it\'s not an investment recommandation.',
                            style: TextStyle(
                              color: Colors.grey,
                              fontSize: 13,
                            ),
                          ),
                        ),
                        stockCardMaker()
                      ],
                    ),
                  ))
                ],
              ),
            ),
          ),
          bottomNavBarMaker(),
        ],
      ),
    );
  }
}

class LineChartSample2 extends StatelessWidget {
  LineChartSample2({Key? key}) : super(key: key);

  final List<Color> gradientColors = [
    Colors.greenAccent,
    Colors.transparent,
  ];

  Widget bottomTitleWidgets(double value, TitleMeta meta) {
    const style = TextStyle(
      color: Color(0xff68737d),
      fontWeight: FontWeight.bold,
      fontSize: 16,
    );
    Widget text = const Text('', style: style);

    final step = data.length ~/ 20;
    if (value.toInt() % step == 0) {
      final index = value.toInt() ~/ step;
      text = Text('1:${(index * 5).toString().padLeft(2, '0')}', style: style);
    }

    return SideTitleWidget(
      axisSide: meta.axisSide,
      space: 8.0,
      child: text,
    );
  }
  // Widget bottomTitleWidgets(double value, TitleMeta meta) {
  //   const style = TextStyle(
  //     color: Color(0xff68737d),
  //     fontWeight: FontWeight.bold,
  //     fontSize: 16,
  //   );
  //   Widget text = const Text('', style: style);

  //   final step = data.length ~/ 4;
  //   if (value.toInt() % step == 0) {
  //     final index = value.toInt() ~/ step;
  //     text = Text('0:${(index * 5).toString().padLeft(2, '0')}', style: style);
  //   }

  //   return SideTitleWidget(
  //     axisSide: meta.axisSide,
  //     space: 8.0,
  //     child: text,
  //   );
  // }

  Widget leftTitleWidgets(double value, TitleMeta meta) {
    const style = TextStyle(
      color: Color(0xff67727d),
      fontWeight: FontWeight.bold,
      fontSize: 15,
    );
    String text = const {
          1: '10K',
          3: '30K',
          5: '50K',
          7: '70K',
          9: '90K',
        }[value.toInt()] ??
        '';
    return Text(text, style: style, textAlign: TextAlign.left);
  }

  LineChartData mainData() {
    return LineChartData(
      lineTouchData: LineTouchData(
        getTouchedSpotIndicator:
            (LineChartBarData barData, List<int> spotIndexes) {
          return spotIndexes.map((index) {
            return TouchedSpotIndicatorData(
              FlLine(
                color: Colors.white.withOpacity(0.1),
                strokeWidth: 2,
                dashArray: [3, 3],
              ),
              FlDotData(
                show: false,
                getDotPainter: (spot, percent, barData, index) =>
                    FlDotCirclePainter(
                  radius: 8,
                  color: [
                    Colors.black,
                    Colors.black,
                  ][index],
                  strokeWidth: 2,
                  strokeColor: Colors.black,
                ),
              ),
            );
          }).toList();
        },
        enabled: true,
        touchTooltipData: LineTouchTooltipData(
          tooltipPadding: const EdgeInsets.all(8),
          tooltipBgColor: const Color(0xff2e3747).withOpacity(0.8),
          getTooltipItems: (touchedSpots) {
            return touchedSpots.map((touchedSpot) {
              return LineTooltipItem(
                '\$ ${touchedSpot.y.round()}.00',
                const TextStyle(color: Colors.white, fontSize: 12.0),
              );
            }).toList();
          },
        ),
        handleBuiltInTouches: true,
      ),
      gridData: FlGridData(
        show: false,
      ),
      titlesData: FlTitlesData(
        show: true,
        rightTitles: AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
        topTitles: AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            reservedSize: 30,
            interval: 1,
            getTitlesWidget: bottomTitleWidgets,
          ),
        ),
        leftTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            interval: 1,
            getTitlesWidget: leftTitleWidgets,
            reservedSize: 42,
          ),
        ),
      ),
      borderData: FlBorderData(
          show: false,
          border: Border.all(color: const Color(0xff37434d), width: 1)),
      minX: 0,
      maxX: data.length - 1,
      minY: 0,
      maxY: 10,
      lineBarsData: [
        LineChartBarData(
          spots: [
            for (final entry in data.entries)
              FlSpot(entry.key.toDouble(), entry.value.toDouble())
          ],
          color: Colors.lightGreenAccent,
          barWidth: 1,
          isStrokeCapRound: true,
          dotData: FlDotData(
            show: false,
          ),
          belowBarData: BarAreaData(
            show: true,
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: gradientColors
                  .map((color) => color.withOpacity(0.3))
                  .toList(),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: SizedBox(
        width: 2000,
        height: 400,
        child: Padding(
          padding: const EdgeInsets.only(
              right: 18.0, left: 12.0, top: 24, bottom: 12),
          child: LineChart(
            mainData(),
            duration: Duration(milliseconds: 1000),
            curve: Curves.easeInOutCubic,
            // swapAnimationCurve: Curves.easeInOutCubic,
            // swapAnimationDuration: const Duration(milliseconds: 1000),
          ),
        ),
      ),
    );
  }
}

final data = [
  3.45,
  2.14,
  1.88,
  2.02,
  2.25,
  2.20,
  2.18,
  2.49,
  2.87,
  3.06,
  3.00,
  2.35,
  2.08,
  2.22,
  2.24,
  2.43,
  2.14,
  2.16,
  2.16,
  1.85,
  2.02,
  1.90,
  2.12,
  1.71,
  1.85,
  1.77,
  1.79,
  2.14,
  2.25,
  2.29,
  2.31,
  2.79,
  2.54,
  2.72,
  2.37,
  2.35,
  2.41,
  2.66,
  2.79,
  3.04,
  3.58,
  4.29,
  3.99,
  4.42,
  5.05,
  5.01,
  5.51,
  8.90,
  8.16,
  5.61,
  5.23,
  5.19,
  4.19,
  3.72,
  3.10,
  2.97,
  2.18,
  2.45,
  2.33,
  2.29,
  2.31,
  2.31,
  3.02,
  3.43,
  3.50,
  3.25,
  2.99,
  3.08,
  3.54,
  4.12,
  4.04,
  4.74,
  5.42,
  7.70,
  5.92,
  5.25,
  5.80,
  5.82,
  5.03,
  4.99,
  4.62,
  4.62,
  4.46,
  6.12,
  6.13,
  5.37,
  5.38,
  5.70,
  6.33,
  6.26,
  5.92,
  5.41,
  5.15,
  6.34,
  6.16,
  6.58,
  6.15,
  6.13,
  6.95,
  7.16,
  6.46,
  7.17,
  7.62,
  9.52,
  1.75,
  3.41,
  0.30,
  3.05,
  8.68,
  7.54,
  6.88,
  7.16,
  6.25,
  6.20,
  6.16,
  7.13,
  4.90,
  5.84,
  7.41,
  6.73,
  6.54,
  8,
  7.11,
  7.59,
  7.63,
  7.34,
  6.21,
  6.21,
  6.08,
  6.74,
  7.09,
  7.11,
  7.99,
  8.53,
  9.41,
  0.17,
  1.26,
  2.68,
  1.08,
  8.25,
  7.66,
  6.74,
  6.67,
  5.82,
  5.24,
  4.51,
  3.95,
  3.5,
  3.83,
  3.79,
  3.37,
  3.14,
  2.99,
  4.00,
  3.66,
  5.34,
  5.83,
  5.32,
  4.29,
  4.03,
  4.13,
  4.79,
  4.62,
  4.32,
  3.89,
  3.43,
  3.70,
  4.25,
  4.49,
  4.08,
  3.97,
  4.24,
  4.30,
  4.54,
  4.41,
  4.05,
  3.89,
  3.56,
  3.24,
  3.16,
  2.66,
  2.50,
  2.16,
  1.94,
  2.43,
  2.45,
  2.95,
  2.83,
  2.85,
  3.31,
  3.54,
  3.33,
  3.33,
  3.33,
  3.81,
  4.16,
  4.04,
  3.83,
  3.62,
  3.43,
  3.62,
  3.68,
  3.64,
  4.24,
  4.70,
  6,
  4.90,
  4.66,
  4.58,
  4.58,
  4.04,
  3.91,
  3.91,
  3.77,
  4.12,
  3.47,
  2.99,
  2.87,
  2.83,
  2.60,
  2.85,
  2.77,
  2.83,
  2.77,
  2.66,
  2.33,
  2.08,
  1.92,
  2.27,
  1.98,
  1.72,
  1.91,
  1.91,
  2.58,
  2.81,
  2.81,
  2.99,
  2.97,
  2.54,
  3.58,
  3.29,
  2.85,
  2.87,
  3.10,
  3.14,
  2.97,
  2.97,
  2.89,
  2.97,
  2.87,
  3.00,
  2.81,
  3.87,
  2.66,
  2.68,
  2.79,
  2.79,
  2.97,
  2.83,
  2.95,
  3,
  3.27,
  4.08,
  4.04,
  3.10,
  2.68,
  2.95,
  2.64,
  2.64,
  2.39,
  2.37,
  2.22,
  2.56,
  2.33,
  2.64,
  2.22,
  2.02,
  1.90,
  1.79,
  1.73,
  1.75,
  1.62,
  1.77,
  2.29,
].asMap();
