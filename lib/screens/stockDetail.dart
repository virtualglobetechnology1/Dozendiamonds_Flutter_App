import 'dart:convert';
import 'package:candlesticks/candlesticks.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../constants/constants.dart';

class StockDetail extends StatefulWidget {
  const StockDetail({Key? key}) : super(key: key);

  @override
  State<StockDetail> createState() => _StockDetailState();
}

class _StockDetailState extends State<StockDetail> {
  List<Candle> candlesData = [];
  @override
  void initState() {
    fetchCandles().then((value) {
      setState(() {
        candlesData = value;
      });
    });
    super.initState();
  }

  Future<List<Candle>> fetchCandles() async {
    final uri = Uri.parse(
        "https://api.binance.com/api/v3/klines?symbol=BTCUSDT&interval=1h");
    final res = await http.get(uri);
    return (jsonDecode(res.body) as List<dynamic>)
        .map((e) => Candle.fromJson(e))
        .toList()
        .reversed
        .toList();
  }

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
              'lib/assets/images/first_news.jpg',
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
          Container(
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
                'lib/assets/images/first_news.jpg',
                height: 60,
                width: 60,
              ),
            ),
          ),
        ],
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
                    vertical: 5,
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                      color: Colors.black45,
                      borderRadius: BorderRadius.circular(4)),
                  height: double.infinity,
                  width: 110,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: index % 2 == 0
                        ? [
                            const Text(
                              'Facebook',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w100,
                                color: Colors.white70,
                              ),
                            ),
                            const Spacer(),
                            const Text(
                              'FB\n+22.00',
                              style: TextStyle(
                                color: Color.fromRGBO(0, 255, 0, 1),
                                height: 1.55,
                                fontSize: 12,
                                fontWeight: FontWeight.w100,
                              ),
                            )
                          ]
                        : [
                            const Text(
                              'NVIDIA',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w100,
                                color: Colors.white70,
                              ),
                            ),
                            const Spacer(),
                            const Text(
                              'NVDA\n-1.48',
                              style: TextStyle(
                                color: Color.fromRGBO(255, 0, 0, 1),
                                height: 1.55,
                                fontSize: 12,
                                fontWeight: FontWeight.w100,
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

  Widget bottomNavBarMaker() {
    return Container(
      height: 100,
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Expanded(
                child: Container(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      // backgroundColor: const Color(0xFF0099CC),
                    ),
                    child: const Text(
                      'Buy',
                      style: TextStyle(
                        fontSize: 17,
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  child: OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      side: const BorderSide(
                        color: Color(0xFF0099CC),
                      ),
                    ),
                    child: const Text(
                      'Sell',
                      style: TextStyle(
                        color: Color(0xFF0099CC),
                        fontSize: 17,
                      ),
                    ),
                  ),
                ),
              )
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
                          children: [
                            Text(
                              'AMD',
                              style: TextStyle(
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              'Advance Micr Devices Inc',
                              style: TextStyle(
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Column(
                              children: [
                                Text(
                                  '213',
                                  style: TextStyle(
                                      color: Colors.white, fontSize: 19),
                                ),
                                SizedBox(
                                  height: 2,
                                ),
                                Text(
                                  '-\$0.06',
                                  style: TextStyle(
                                      color: Colors.red, fontSize: 15),
                                )
                              ],
                            ),
                            SizedBox(
                              width: 7,
                            ),
                            Icon(
                              Icons.arrow_forward_ios,
                              color: Colors.white,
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
                              child: Candlesticks(
                                candles: candlesData,
                              ),
                            ),
                          ),
                          Container(
                            margin: const EdgeInsets.symmetric(
                                horizontal: 22, vertical: 5),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: const Text(
                              'News',
                              style:
                                  TextStyle(color: Colors.white, fontSize: 18),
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
                              style:
                                  TextStyle(color: Colors.white, fontSize: 18),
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
                              style:
                                  TextStyle(color: Colors.white, fontSize: 18),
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
                              style:
                                  TextStyle(color: Colors.white, fontSize: 18),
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
                    ),
                  ),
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
