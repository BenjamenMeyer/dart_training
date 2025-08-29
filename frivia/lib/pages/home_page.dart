import 'package:flutter/material.dart';
import 'game_page.dart';

class HomePage extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return _homepageState();
  }
}

class _homepageState extends State<HomePage> {
  late double _deviceHeight;
  late double _deviceWidth;

  String _difficulty = "Easy";
  double _sliderPosition = 1.0;
  int _totalRounds = 20;

  @override
  Widget build(BuildContext context) {
    var mediaSize = MediaQuery.of(context).size;
    _deviceHeight = mediaSize.height;
    _deviceWidth = mediaSize.width;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _appTitle(),
              _totalRoundQuery(),
              _slider(),
              _startGame(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _appTitle() {
    return const Text(
      "Frivia",
      style: TextStyle(
        fontSize: 48,
        color: Colors.white,
      ),
    );
  }

  Widget _totalRoundQuery() {
    return Column(
      children: [
        Text(
          "Total Rounds: $_totalRounds",
          style: TextStyle(
            fontSize: 24,
            color: Colors.white,
          ),
        ),
        Slider(
          value: _totalRounds.toDouble(),
          divisions: 94,
          min: 5.0,
          max: 100.0,
          onChanged: (double value) {
            setState(
              () {
                _totalRounds = value.toInt();
              }
            );
          }
        ),
      ],
    );
  }

  Widget _slider() {
    return Column(
      children: [
        Text(
          _difficulty,
          style: TextStyle(
            fontSize: 24,
            color: Colors.white,
          ),
        ),
        Slider(
          value: _sliderPosition,
          divisions: 2,
          min: 1.0,
          max: 3.0,
          onChanged: (double value) {
            setState(
              () {
                _sliderPosition = value;
                switch(value) {
                  case 1.0: _difficulty = "Easy"; break;
                  case 2.0: _difficulty = "Medium"; break;
                  case 3.0: _difficulty = "Hard"; break;
                  default: break;
                };
              }
            );
          }
        ),
      ],
    );
  }

  Widget _startGame() {
    return MaterialButton(
      height: _deviceHeight * 0.1,
      minWidth: _deviceWidth * 0.90,
      color: Colors.blue,
      child: const Text(
        "Start",
        style: TextStyle(
          color: Colors.white,
          fontSize: 30,
        ),
      ),
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (BuildContext _context) {
              return GamePage(
                difficulty: _difficulty.toLowerCase(),
                totalRounds: _totalRounds,
              );
            }
          ),
        );
      },
    );
  }
}