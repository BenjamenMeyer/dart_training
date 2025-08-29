import 'package:flutter/material.dart';
import 'package:frivia/providers/game_page_provider.dart';
import 'package:provider/provider.dart';

class GamePage extends StatelessWidget {
  late double _deviceHeight;
  late double _deviceWidth;

  GamePageProvider? _pageProvider;

  String difficulty;
  int totalRounds;
  GamePage(
    {
      required this.difficulty,
      required this.totalRounds,
    }
  );

  @override
  Widget build(BuildContext context) {
    var mediaSize = MediaQuery.of(context).size;
    _deviceWidth = mediaSize.width;
    _deviceHeight = mediaSize.height;
    return ChangeNotifierProvider(
      child: _buildUI(),
      create: (_context) => GamePageProvider(
        context: _context,
        totalRounds: totalRounds,
        difficulty: difficulty,
      ),
    );
  }

  Widget _buildUI() {
    return Builder(
      builder: (_context) {
        _pageProvider = _context.watch<GamePageProvider>();
        if (_pageProvider?.questionData != null) {
          return Scaffold(
            body: SafeArea(
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: _deviceHeight * 0.05,
                ),
                child: _gameUI(),
              ),
            ),
          );
        } else {
          return const Center(
            child: CircularProgressIndicator(
              color: Colors.white,
            ),
          );
        }
      }
    );
  }

  Widget _gameUI() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      mainAxisSize: MainAxisSize.max,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        _roundText(),
        _questionText(),
        Column(
          children: [
            _trueButton(),
            SizedBox(
              height: _deviceHeight * 0.01,
            ),
            _falseButton(),
          ],
        ),
      ],
    );
  }

  Widget _roundText() {
    var currentRound = _pageProvider!.getCurrentRound() + 1;
    return Text(
      "Round: $currentRound of $totalRounds",
      style: TextStyle(
        color: Colors.white,
        fontSize: 24,
      ),
    );
  }

  Widget _questionText() {
    return Text(
      _pageProvider!.getCurrentQuestionText(),
      style: const TextStyle(
        color: Colors.white,
        fontSize: 35,
        fontWeight: FontWeight.w400,
      ),
    );
  }

  Widget _falseButton() {
    return MaterialButton(
      onPressed: () {
        _pageProvider!.answerQuestion("False");
      },
      color: Colors.red,
      minWidth: _deviceWidth * 0.80,
      height: _deviceHeight * 0.10,
      child: const Text(
        "False",
        style: TextStyle(
          color: Colors.white,
          fontSize: 25,
        ),
      ),
    );
  }
  Widget _trueButton() {
    return MaterialButton(
      onPressed: () {
        _pageProvider!.answerQuestion("True");
      },
      color: Colors.green,
      minWidth: _deviceWidth * 0.80,
      height: _deviceHeight * 0.10,
      child: const Text(
        "True",
        style: TextStyle(
          color: Colors.white,
          fontSize: 25,
        ),
      ),
    );
  }
}