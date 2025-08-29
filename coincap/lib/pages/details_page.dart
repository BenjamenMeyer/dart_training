import 'package:flutter/material.dart';

class DetailsPage extends StatelessWidget {
  final Map exchangeRates;

  DetailsPage({required this.exchangeRates });

  @override
  Widget build(BuildContext context) {
    List<Row> items = exchangeRates.entries.map(
      (e) {
        String coinName = e.key;
        String coinValue = e.value.toString();
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          mainAxisSize: MainAxisSize.max,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
           Text(
              coinName,
              style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
           Text(
              coinValue,
              style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ],
        );
      },
    ).toList();
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            Text(
              "Exchange Rates",
              style: TextStyle(
                fontWeight: FontWeight.w800,
                fontSize: 32,
                color: Colors.white,
              ),
            ),
            GestureDetector(
              onDoubleTap: () {
                Navigator.pop(context);
              },
              child: ListView(
                children: items,
              ),
            ),
          ],
        )
      ),
    );
  }
}